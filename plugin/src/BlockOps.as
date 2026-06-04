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
        ActionLog::LogPlace(blockName, x, y, z, dir);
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
        ActionLog::LogRemove(x, y, z);
        return Commands::MakeSuccess(id, data);
    }

    // -----------------------------------------------------------------------
    // get_block_info — query footprint, spawn, and clip connection data
    // from the live CGameCtnBlockInfo API for a named block.
    // -----------------------------------------------------------------------
    string GetBlockInfo(const string&in id, Json::Value@ params, CGameCtnEditorFree@ editor) {
        if (!params.HasKey("block_name")) {
            return Commands::MakeError(id, "get_block_info requires: block_name");
        }

        string blockName = string(params["block_name"]);

        auto pmt = editor.PluginMapType;
        if (pmt is null) {
            return Commands::MakeError(id, "Editor plugin map type unavailable");
        }

        CGameCtnBlockInfo@ bi = pmt.GetBlockModelFromName(blockName);
        if (bi is null) @bi = BlockInventory::GetBlockInfo(blockName);
        if (bi is null) {
            return Commands::MakeError(id, "Block not found: " + blockName
                + (!BlockInventory::g_loadComplete ? " (inventory still loading)" : ""));
        }

        auto@ v = bi.VariantBaseGround;
        if (v is null) {
            return Commands::MakeError(id, "No ground variant for: " + blockName);
        }

        Json::Value@ data = Json::Object();
        data["name"]    = blockName;
        data["is_road"] = bi.IsRoad;

        // Waypoint type
        string wp = "None";
        if      (bi.WaypointType == CGameCtnBlockInfo::EWayPointType::Start)       wp = "Start";
        else if (bi.WaypointType == CGameCtnBlockInfo::EWayPointType::Finish)      wp = "Finish";
        else if (bi.WaypointType == CGameCtnBlockInfo::EWayPointType::Checkpoint)  wp = "Checkpoint";
        else if (bi.WaypointType == CGameCtnBlockInfo::EWayPointType::StartFinish) wp = "StartFinish";
        data["waypoint_type"] = wp;

        // Footprint (grid cells occupied, in the default dir=0 frame)
        Json::Value@ sz = Json::Object();
        sz["x"] = int(v.Size.x);
        sz["y"] = int(v.Size.y);
        sz["z"] = int(v.Size.z);
        data["size"] = sz;

        // Bounding box (block-local grid coords, dir=0 frame)
        Json::Value@ bbMin = Json::Object();
        bbMin["x"] = int(v.OffsetBoundingBoxMin.x);
        bbMin["y"] = int(v.OffsetBoundingBoxMin.y);
        bbMin["z"] = int(v.OffsetBoundingBoxMin.z);
        data["bb_min"] = bbMin;

        Json::Value@ bbMax = Json::Object();
        bbMax["x"] = int(v.OffsetBoundingBoxMax.x);
        bbMax["y"] = int(v.OffsetBoundingBoxMax.y);
        bbMax["z"] = int(v.OffsetBoundingBoxMax.z);
        data["bb_max"] = bbMax;

        // Spawn position and yaw (block-local game units, dir=0 frame).
        // SpawnTrans is in game units (1 grid unit = 32 for X/Z, 8 for Y).
        // SpawnYaw: 0 = North (−Z), π/2 ≈ 1.571 = West (−X), π = South (+Z), 3π/2 = East (+X).
        Json::Value@ spawn = Json::Object();
        spawn["x"]     = v.SpawnTrans.x;
        spawn["y"]     = v.SpawnTrans.y;
        spawn["z"]     = v.SpawnTrans.z;
        spawn["yaw"]   = v.SpawnYaw;
        spawn["pitch"] = v.SpawnPitch;
        spawn["roll"]  = v.SpawnRoll;
        data["spawn"] = spawn;

        // Connection clips per face in the dir=0 frame (summed across all unit cells).
        // A face with clips > 0 can connect to an adjacent block.
        // When placed with direction D, rotate: actual_face = (local_face + D) % 4
        //   where N=0, E=1, S=2, W=3.
        int totN = 0, totE = 0, totS = 0, totW = 0;
        Json::Value@ units = Json::Array();

        for (uint i = 0; i < v.BlockUnitInfos.Length; i++) {
            auto@ u = v.BlockUnitInfos[i];
            totN += u.ClipCount_North;
            totE += u.ClipCount_East;
            totS += u.ClipCount_South;
            totW += u.ClipCount_West;

            Json::Value@ uj  = Json::Object();
            Json::Value@ off = Json::Object();
            off["x"] = int(u.OffsetE.x);
            off["y"] = int(u.OffsetE.y);
            off["z"] = int(u.OffsetE.z);
            uj["offset"]      = off;
            uj["clips_north"] = u.ClipCount_North;
            uj["clips_east"]  = u.ClipCount_East;
            uj["clips_south"] = u.ClipCount_South;
            uj["clips_west"]  = u.ClipCount_West;
            units.Add(uj);
        }

        data["clips_north"] = totN;
        data["clips_east"]  = totE;
        data["clips_south"] = totS;
        data["clips_west"]  = totW;
        data["unit_count"]  = int(v.BlockUnitInfos.Length);
        data["units"]       = units;

        return Commands::MakeSuccess(id, data);
    }

} // namespace BlockOps
