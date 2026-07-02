// MapOps.as — Map listing, switching, and editor status.
//
// These commands work WITHOUT an open editor (they are routed before the
// "Not in editor" guard in Commands.as), because switching maps inherently
// passes through the main menu where GetApp().Editor is null.
//
// switch_map is asynchronous: it starts a coroutine and returns immediately.
// Clients poll get_editor_status until switch_status returns to "idle"
// (success) or "error".

namespace MapOps {

    // Switch state machine: "idle" | "switching" | "error"
    string g_switchStatus = "idle";
    string g_switchError  = "";
    string g_switchTarget = "";
    bool   g_saveFirst    = false;

    // -----------------------------------------------------------------------
    // list_maps — enumerate *.Map.Gbx files under the user's Maps folder.
    // Paths are returned relative to the Maps folder, which is exactly the
    // format EditMap() expects.
    // -----------------------------------------------------------------------
    string ListMaps(const string&in id, Json::Value@ params) {
        string mapsRoot = IO::FromUserGameFolder("Maps");
        string prefix = mapsRoot.Replace("\\", "/");
        if (!prefix.EndsWith("/")) prefix += "/";

        string[]@ files = IO::IndexFolder(mapsRoot, true);

        Json::Value@ arr = Json::Array();
        for (uint i = 0; i < files.Length; i++) {
            string full = files[i].Replace("\\", "/");
            if (!full.ToLower().EndsWith(".map.gbx")) continue;

            string rel = full.StartsWith(prefix) ? full.SubStr(prefix.Length) : full;

            Json::Value@ entry = Json::Object();
            entry["path"] = rel;
            int slash = rel.LastIndexOf("/");
            entry["name"] = slash >= 0 ? rel.SubStr(slash + 1) : rel;
            arr.Add(entry);
        }

        Json::Value@ data = Json::Object();
        data["maps"]  = arr;
        data["count"] = int(arr.Length);
        return Commands::MakeSuccess(id, data);
    }

    // -----------------------------------------------------------------------
    // switch_map — leave the current editor session and open another map.
    // Params:
    //   map        (required): path relative to the Maps folder, from list_maps
    //   save_first (optional): trigger an editor save before leaving.
    //                          Default false — leaving DISCARDS unsaved changes.
    // -----------------------------------------------------------------------
    string SwitchMap(const string&in id, Json::Value@ params) {
        if (!params.HasKey("map")) {
            return Commands::MakeError(id, "switch_map requires: map (path relative to Maps folder)");
        }
        if (g_switchStatus == "switching") {
            return Commands::MakeError(id, "Already switching to '" + g_switchTarget
                + "' — poll get_editor_status until it finishes.");
        }

        string map = string(params["map"]);
        string abs = IO::FromUserGameFolder("Maps/" + map);
        if (!IO::FileExists(abs)) {
            return Commands::MakeError(id, "Map file not found: " + map
                + ". Use list_maps() for valid paths.");
        }

        g_switchTarget = map;
        g_saveFirst    = params.HasKey("save_first") ? bool(params["save_first"]) : false;
        g_switchStatus = "switching";
        g_switchError  = "";
        startnew(CoroutineFunc(_SwitchCoroutine));

        ActionLog::LogInfo("Switching to map: " + map);

        Json::Value@ data = Json::Object();
        data["status"] = "switching";
        data["map"]    = map;
        data["note"]   = "Poll get_editor_status until switch_status is 'idle'.";
        return Commands::MakeSuccess(id, data);
    }

    // -----------------------------------------------------------------------
    // get_editor_status — report editor presence and switch progress.
    // Safe to call in any game state.
    // -----------------------------------------------------------------------
    string GetEditorStatus(const string&in id) {
        auto editor = cast<CGameCtnEditorFree>(GetApp().Editor);

        Json::Value@ data = Json::Object();
        data["in_editor"]        = editor !is null;
        data["switch_status"]    = g_switchStatus;
        data["switch_error"]     = g_switchError;
        data["switch_target"]    = g_switchTarget;
        data["inventory_loaded"] = BlockInventory::g_loadComplete;

        if (editor !is null && editor.Challenge !is null) {
            data["map_name"] = string(editor.Challenge.MapName);
            if (editor.Challenge.MapInfo !is null) {
                data["map_file"] = string(editor.Challenge.MapInfo.FileName);
            }
        }
        return Commands::MakeSuccess(id, data);
    }

    // -----------------------------------------------------------------------
    // The actual switch sequence — runs as a coroutine across many frames.
    // -----------------------------------------------------------------------
    void _SwitchCoroutine() {
        auto app = cast<CTrackMania>(GetApp());

        auto editor = cast<CGameCtnEditorFree>(app.Editor);
        if (g_saveFirst && editor !is null) {
            editor.ButtonSaveOnClick();
            // Give the save dialog / write a moment before tearing the editor down
            sleep(1500);
        }

        // BackToMainMenu discards unsaved changes without a confirmation dialog
        app.BackToMainMenu();

        uint deadline = Time::Now + 30000;
        while (!app.ManiaTitleControlScriptAPI.IsReady) {
            if (Time::Now > deadline) {
                _Fail("Timed out waiting for the main menu (30s).");
                return;
            }
            yield();
        }

        app.ManiaTitleControlScriptAPI.EditMap(g_switchTarget, "", "");

        deadline = Time::Now + 90000;
        while (cast<CGameCtnEditorFree>(app.Editor) is null) {
            if (Time::Now > deadline) {
                _Fail("Timed out waiting for the editor to load '" + g_switchTarget + "' (90s).");
                return;
            }
            yield();
        }

        // Editor exists; wait for the map itself to be attached
        deadline = Time::Now + 15000;
        while (true) {
            auto ed = cast<CGameCtnEditorFree>(app.Editor);
            if (ed !is null && ed.Challenge !is null) break;
            if (Time::Now > deadline) {
                _Fail("Editor opened but the map never attached.");
                return;
            }
            yield();
        }

        g_switchStatus = "idle";
        print("[MCP] Switched to map: " + g_switchTarget);
        ActionLog::LogInfo("Now editing: " + g_switchTarget);
    }

    void _Fail(const string&in msg) {
        g_switchStatus = "error";
        g_switchError  = msg;
        warn("[MCP] switch_map failed: " + msg);
        ActionLog::LogError("switch_map", msg);
    }

} // namespace MapOps
