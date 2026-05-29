// BlockInventory.as — Lazy block info loader using Fids tree traversal.
//
// Loads CGameCtnBlockInfo handles from the game's file system in a background
// coroutine, yielding every 15 ms so the 1000 ms script timeout is never hit.
// Source folder: GameData/Stadium/GameCtnBlockInfo/GameCtnBlockInfoClassic
//
// Based on the approach used by XertroV's Editor++ plugin.

namespace BlockInventory {

    // Block info cache populated by _LoadCoroutine
    string[]             g_names;
    CGameCtnBlockInfo@[] g_infos;

    bool g_loadStarted  = false;
    bool g_loadComplete = false;
    uint g_lastYield    = 0;

    // -----------------------------------------------------------------------
    // Called from Main.as once the map editor is open.
    // Returns immediately; actual loading runs in a startnew() coroutine.
    // -----------------------------------------------------------------------
    void StartLoading() {
        if (g_loadStarted) return;
        g_loadStarted = true;
        startnew(CoroutineFunc(_LoadCoroutine));
    }

    // -----------------------------------------------------------------------
    // Background coroutine — walks the Fids folder tree with periodic yields
    // -----------------------------------------------------------------------
    void _LoadCoroutine() {
        print("[MCP] Loading block inventory from game files...");
        uint startTime = Time::Now;
        g_lastYield = startTime;

        auto folder = Fids::GetGameFolder(
            "GameData/Stadium/GameCtnBlockInfo/GameCtnBlockInfoClassic");

        if (folder is null) {
            warn("[MCP] Block inventory: could not open GameCtnBlockInfoClassic folder.");
            g_loadComplete = true;
            return;
        }

        _IngestFolder(folder);

        g_loadComplete = true;
        print("[MCP] Block inventory ready: " + g_names.Length
              + " blocks loaded in " + (Time::Now - startTime) + " ms.");
    }

    void _IngestFolder(CSystemFidsFolder@ folder) {
        // Process all block files in this folder
        for (uint i = 0; i < folder.Leaves.Length; i++) {
            auto bi = cast<CGameCtnBlockInfo>(Fids::Preload(folder.Leaves[i]));
            if (bi !is null) {
                g_names.InsertLast(bi.IdName);
                g_infos.InsertLast(bi);
            }
            _MaybeYield();
        }
        // Recurse into sub-folders
        for (uint i = 0; i < folder.Trees.Length; i++) {
            _IngestFolder(folder.Trees[i]);
        }
    }

    void _MaybeYield() {
        if (Time::Now - g_lastYield > 15) {
            yield();
            g_lastYield = Time::Now;
        }
    }

    // -----------------------------------------------------------------------
    // Look up a block info by name — used by BlockOps::PlaceBlock
    // Returns null if not found or not yet loaded.
    // -----------------------------------------------------------------------
    CGameCtnBlockInfo@ GetBlockInfo(const string&in name) {
        for (uint i = 0; i < g_names.Length; i++) {
            if (g_names[i] == name) return g_infos[i];
        }
        return null;
    }

    // -----------------------------------------------------------------------
    // get_available_blocks command handler
    // -----------------------------------------------------------------------
    string GetAvailableBlocks(const string&in id, CGameCtnEditorFree@ editor) {
        Json::Value@ arr = Json::Array();

        if (g_names.Length > 0) {
            // Return actual names from the loaded Fids cache
            for (uint i = 0; i < g_names.Length; i++) {
                arr.Add(g_names[i]);
            }
        } else {
            // Loading still in progress — return hardcoded fallback list

        // ----------------------------------------------------------------
        // Tech (Stadium surface) Roads
        // ----------------------------------------------------------------
        arr.Add("RoadTechStraight");
        arr.Add("RoadTechStraightX2");
        arr.Add("RoadTechStraightX4");
        arr.Add("RoadTechCurve2");          // 90° curve
        arr.Add("RoadTechCurve3");          // S-curve / chicane
        arr.Add("RoadTechSlope2Start");     // Ramp start (bottom)
        arr.Add("RoadTechSlope2End");       // Ramp end (top)
        arr.Add("RoadTechSlope2Straight"); // Mid-slope straight
        arr.Add("RoadTechBankLeft");
        arr.Add("RoadTechBankRight");
        arr.Add("RoadTechTiltLeft");
        arr.Add("RoadTechTiltRight");
        arr.Add("RoadTechLoop");            // Full loop-the-loop
        arr.Add("RoadTechWall");

        // ----------------------------------------------------------------
        // Dirt Roads
        // ----------------------------------------------------------------
        arr.Add("RoadDirtStraight");
        arr.Add("RoadDirtStraightX2");
        arr.Add("RoadDirtCurve2");
        arr.Add("RoadDirtSlope2Start");
        arr.Add("RoadDirtSlope2End");
        arr.Add("RoadDirtBankLeft");
        arr.Add("RoadDirtBankRight");

        // ----------------------------------------------------------------
        // Grass / Ice Roads
        // ----------------------------------------------------------------
        arr.Add("RoadIceStraight");
        arr.Add("RoadIceCurve2");

        // ----------------------------------------------------------------
        // Special / Gameplay blocks
        // ----------------------------------------------------------------
        arr.Add("StartLine");
        arr.Add("FinishLine");
        arr.Add("Checkpoint");
        arr.Add("Turbo");
        arr.Add("TurboRamp");
        arr.Add("Bumper");
        arr.Add("ReactorBoost");
        arr.Add("ReactorBoost2");
        arr.Add("SlowMotion");
        arr.Add("Fragile");
        arr.Add("NoBrakes");
        arr.Add("NoEngine");

        // ----------------------------------------------------------------
        // Platform / Decoration
        // ----------------------------------------------------------------
        arr.Add("PlatformTechFloor");
        arr.Add("PlatformTechSlope2Start");
        arr.Add("PlatformTechSlope2End");
        arr.Add("PlatformDirtFloor");
        arr.Add("DecoHill");
        arr.Add("DecoWall");
        arr.Add("DecoTree");
        }

        Json::Value@ data = Json::Object();
        data["blocks"] = arr;
        data["loaded"] = g_loadComplete;
        return Commands::MakeSuccess(id, data);
    }

} // namespace BlockInventory
