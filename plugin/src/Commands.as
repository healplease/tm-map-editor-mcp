// Commands.as — JSON command dispatcher.
// Parses incoming JSON, routes to the correct handler, returns a JSON string.
//
// Protocol:
//   Request:  {"id":"<uuid>","action":"<name>","params":{...}}
//   Response: {"id":"<uuid>","success":true,"data":{...}}
//             {"id":"<uuid>","success":false,"error":"<message>"}

namespace Commands {

    // -----------------------------------------------------------------------
    // Entry point — called by Server::Run() for every received line
    // -----------------------------------------------------------------------
    string Dispatch(const string&in raw) {
        Json::Value@ cmd = Json::Parse(raw);

        if (cmd is null) {
            return MakeError("", "Invalid JSON: " + raw);
        }

        string id     = cmd.HasKey("id")     ? string(cmd["id"])     : "";
        string action = cmd.HasKey("action") ? string(cmd["action"]) : "";

        Json::Value@ params = cmd.HasKey("params") ? cmd["params"] : Json::Object();

        // Commands that work in any game state (menus, loading, editor)
        if      (action == "list_maps")         return MapOps::ListMaps(id, params);
        else if (action == "switch_map")        return MapOps::SwitchMap(id, params);
        else if (action == "get_editor_status") return MapOps::GetEditorStatus(id);

        // Guard: all remaining commands require an open map editor
        auto editor = cast<CGameCtnEditorFree>(GetApp().Editor);
        if (editor is null) {
            return MakeError(id, "Not in editor — open the Map Editor first"
                + (MapOps::g_switchStatus == "switching"
                   ? " (map switch in progress — poll get_editor_status)" : ""));
        }

        if      (action == "place_block")         return BlockOps::PlaceBlock(id, params, editor);
        else if (action == "remove_block")         return BlockOps::RemoveBlock(id, params, editor);
        else if (action == "get_map_state")        return MapState::GetMapState(id, editor);
        else if (action == "find_waypoints")       return MapState::FindWaypoints(id, editor);
        else if (action == "get_blocks_in_area")   return MapState::GetBlocksInArea(id, params, editor);
        else if (action == "get_items")            return MapState::GetItems(id, params, editor);
        else if (action == "place_item")           return ItemOps::PlaceItem(id, params, editor);
        else if (action == "get_available_items")  return ItemOps::GetAvailableItems(id, params, editor);
        else if (action == "get_available_blocks") return BlockInventory::GetAvailableBlocks(id, editor);
        else if (action == "save_map")             return DoSaveMap(id, editor);
        else if (action == "get_block_info")       return BlockOps::GetBlockInfo(id, params, editor);
        else                                       return MakeError(id, "Unknown action: " + action);
    }

    // -----------------------------------------------------------------------
    // Helpers — used by all handlers
    // -----------------------------------------------------------------------
    string MakeError(const string&in id, const string&in msg) {
        Json::Value@ resp = Json::Object();
        resp["id"]      = id;
        resp["success"] = false;
        resp["error"]   = msg;
        ActionLog::LogError("cmd", msg);
        return Json::Write(resp);
    }

    string MakeSuccess(const string&in id, Json::Value@ data = null) {
        Json::Value@ resp = Json::Object();
        resp["id"]      = id;
        resp["success"] = true;
        if (data !is null) {
            resp["data"] = data;
        } else {
            resp["data"] = Json::Object();
        }
        return Json::Write(resp);
    }

    // -----------------------------------------------------------------------
    // save_map implementation
    // -----------------------------------------------------------------------
    string DoSaveMap(const string&in id, CGameCtnEditorFree@ editor) {
        editor.ButtonSaveOnClick();
        ActionLog::LogSave();
        return MakeSuccess(id);
    }

} // namespace Commands
