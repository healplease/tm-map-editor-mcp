// BlockOps.as — Block placement and removal.
//
// Coordinate system:
//   Each integer X/Z step = 32 game units.
//   Each integer Y step   =  8 game units.
//   Y = 9 is the default ground level in a standard 40-block-high map.
//
// Directions (CGameEditorPluginMap::ECardinalDirections):
//   0 = North, 1 = East, 2 = South, 3 = West

namespace BlockOps {

    // -----------------------------------------------------------------------
    // place_block
    // -----------------------------------------------------------------------
    string PlaceBlock(const string&in id, Json::Value@ params, CGameCtnEditorFree@ editor) {
        if (!params.HasKey("block_name") || !params.HasKey("x")
         || !params.HasKey("y")          || !params.HasKey("z")) {
            return Commands::MakeError(id, "place_block requires: block_name, x, y, z");
        }

        string blockName = string(params["block_name"]);
        int x = int(params["x"]);
        int y = int(params["y"]);
        int z = int(params["z"]);
        int dir = params.HasKey("direction") ? int(params["direction"]) : 0;

        // Clamp direction to valid range
        dir = dir % 4;
        if (dir < 0) dir += 4;

        auto pmt = editor.PluginMapType;
        if (pmt is null) {
            return Commands::MakeError(id, "Editor plugin map type unavailable");
        }

        // Use the editor's built-in block model lookup first (fast, works for
        // pre-loaded blocks), then fall back to the Fids-based inventory cache.
        CGameCtnBlockInfo@ blockInfo = pmt.GetBlockModelFromName(blockName);
        if (blockInfo is null) {
            @blockInfo = BlockInventory::GetBlockInfo(blockName);
        }
        if (blockInfo is null) {
            return Commands::MakeError(id, "Block not found: " + blockName
                + ". Use get_available_blocks() for valid names."
                + (!BlockInventory::g_loadComplete
                   ? " (inventory still loading — try again in a moment)" : ""));
        }

        int3 coord  = int3(x, y, z);
        auto dirEnum = CGameEditorPluginMap::ECardinalDirections(dir);

        bool placed = pmt.PlaceBlock(blockInfo, coord, dirEnum);
        if (!placed) {
            // Attempt with NoDestruction variant as fallback
            placed = pmt.PlaceBlock_NoDestruction(blockInfo, coord, dirEnum);
        }

        if (!placed) {
            return Commands::MakeError(id, "Placement failed for '" + blockName
                + "' at (" + x + "," + y + "," + z + ")."
                + " Position may be occupied or out of bounds.");
        }

        Json::Value@ data = Json::Object();
        data["block_name"] = blockName;
        data["x"]          = x;
        data["y"]          = y;
        data["z"]          = z;
        data["direction"]  = dir;
        return Commands::MakeSuccess(id, data);
    }

    // -----------------------------------------------------------------------
    // remove_block
    // -----------------------------------------------------------------------
    string RemoveBlock(const string&in id, Json::Value@ params, CGameCtnEditorFree@ editor) {
        if (!params.HasKey("x") || !params.HasKey("y") || !params.HasKey("z")) {
            return Commands::MakeError(id, "remove_block requires: x, y, z");
        }

        int x = int(params["x"]);
        int y = int(params["y"]);
        int z = int(params["z"]);

        auto pmt = editor.PluginMapType;
        if (pmt is null) {
            return Commands::MakeError(id, "Editor plugin map type unavailable");
        }

        int3 coord = int3(x, y, z);

        // RemoveBlock only takes a coordinate — no direction parameter.
        bool removed = pmt.RemoveBlock(coord);

        if (!removed) {
            return Commands::MakeError(id, "No block found at ("
                + x + "," + y + "," + z + ")");
        }

        Json::Value@ data = Json::Object();
        data["x"] = x;
        data["y"] = y;
        data["z"] = z;
        return Commands::MakeSuccess(id, data);
    }

} // namespace BlockOps
