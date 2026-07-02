// MapState.as — Reads and serialises the current map state.
//
// Commands:
//   get_map_state      — every placed block (large on decorated maps!)
//   find_waypoints     — Start / Finish / Checkpoint / StartFinish blocks AND items
//   get_blocks_in_area — blocks inside a bounding box, with optional name
//                        filter and pagination
//   get_items          — anchored objects (items), with optional bounding box,
//                        name filter and pagination

namespace MapState {

    // -----------------------------------------------------------------------
    // Shared helpers
    // -----------------------------------------------------------------------

    // Serialise one block, or return null for placeholder/ground blocks that
    // should be hidden from agents.
    Json::Value@ _SerializeBlock(CGameCtnBlock@ block) {
        // Skip blocks with no BlockInfo (can happen with ghost/free blocks)
        if (block.BlockInfo is null) return null;

        string name = string(block.BlockInfo.IdName);

        // Skip internal/editor placeholder blocks and the default 48×48 Grass
        // ground grid — always present, non-interactable, just noise.
        if (name == "" || name == "Unassigned" || name == "Grass") return null;

        Json::Value@ b = Json::Object();
        b["name"]      = name;
        b["x"]         = int(block.CoordX);
        b["y"]         = int(block.CoordY);
        b["z"]         = int(block.CoordZ);
        // block.Dir is CGameEditorPluginMap::ECardinalDirections (0=North … 3=West)
        b["direction"] = int(block.Dir);
        return b;
    }

    string _WaypointName(CGameCtnBlockInfo::EWayPointType wp) {
        if (wp == CGameCtnBlockInfo::EWayPointType::Start)       return "Start";
        if (wp == CGameCtnBlockInfo::EWayPointType::Finish)      return "Finish";
        if (wp == CGameCtnBlockInfo::EWayPointType::Checkpoint)  return "Checkpoint";
        if (wp == CGameCtnBlockInfo::EWayPointType::StartFinish) return "StartFinish";
        return "None";
    }

    string _ItemWaypointName(CGameItemModel::EnumWaypointType wp) {
        if (wp == CGameItemModel::EnumWaypointType::Start)       return "Start";
        if (wp == CGameItemModel::EnumWaypointType::Finish)      return "Finish";
        if (wp == CGameItemModel::EnumWaypointType::Checkpoint)  return "Checkpoint";
        if (wp == CGameItemModel::EnumWaypointType::StartFinish) return "StartFinish";
        return "None";
    }

    // Serialise one anchored object (item). Positions are float game units;
    // grid_x/y/z are the enclosing grid cell (X/Z ÷ 32, Y ÷ 8).
    Json::Value@ _SerializeItem(CGameCtnAnchoredObject@ item) {
        if (item.ItemModel is null) return null;

        string name = string(item.ItemModel.IdName);
        if (name == "") return null;

        vec3 pos = item.AbsolutePositionInMap;

        Json::Value@ it = Json::Object();
        it["name"]   = name;
        it["x"]      = pos.x;
        it["y"]      = pos.y;
        it["z"]      = pos.z;
        it["grid_x"] = int(Math::Floor(pos.x / 32.0f));
        it["grid_y"] = int(Math::Floor(pos.y / 8.0f));
        it["grid_z"] = int(Math::Floor(pos.z / 32.0f));
        it["yaw"]    = item.Yaw;
        it["pitch"]  = item.Pitch;
        it["roll"]   = item.Roll;

        string wp = _ItemWaypointName(item.ItemModel.WaypointType);
        if (wp != "None") it["waypoint_type"] = wp;
        return it;
    }

    // -----------------------------------------------------------------------
    // get_map_state
    // -----------------------------------------------------------------------
    string GetMapState(const string&in id, CGameCtnEditorFree@ editor) {
        auto map = editor.Challenge;
        if (map is null) {
            return Commands::MakeError(id, "No map is currently loaded");
        }

        Json::Value@ size = Json::Object();
        size["x"] = int(map.Size.x);
        size["y"] = int(map.Size.y);
        size["z"] = int(map.Size.z);

        Json::Value@ blocks = Json::Array();
        for (uint i = 0; i < map.Blocks.Length; i++) {
            Json::Value@ b = _SerializeBlock(map.Blocks[i]);
            if (b !is null) blocks.Add(b);
        }

        Json::Value@ data = Json::Object();
        data["map_size"]     = size;
        data["block_count"]  = int(blocks.Length);
        data["blocks"]       = blocks;
        data["item_count"]   = int(map.AnchoredObjects.Length);

        return Commands::MakeSuccess(id, data);
    }

    // -----------------------------------------------------------------------
    // find_waypoints — return all gameplay-critical gates:
    // Start, Finish, Checkpoint, StartFinish (= multilap start/finish),
    // whether they are placed as grid blocks or as anchored items.
    // Each entry has source: "block" | "item".
    // -----------------------------------------------------------------------
    string FindWaypoints(const string&in id, CGameCtnEditorFree@ editor) {
        auto map = editor.Challenge;
        if (map is null) {
            return Commands::MakeError(id, "No map is currently loaded");
        }

        Json::Value@ arr = Json::Array();
        for (uint i = 0; i < map.Blocks.Length; i++) {
            CGameCtnBlock@ block = map.Blocks[i];
            if (block.BlockInfo is null) continue;
            if (block.BlockInfo.WaypointType == CGameCtnBlockInfo::EWayPointType::None) continue;

            Json::Value@ b = _SerializeBlock(block);
            if (b is null) continue;
            b["waypoint_type"] = _WaypointName(block.BlockInfo.WaypointType);
            b["source"]        = "block";
            arr.Add(b);
        }

        for (uint i = 0; i < map.AnchoredObjects.Length; i++) {
            CGameCtnAnchoredObject@ item = map.AnchoredObjects[i];
            if (item.ItemModel is null) continue;
            if (item.ItemModel.WaypointType == CGameItemModel::EnumWaypointType::None) continue;

            Json::Value@ it = _SerializeItem(item);
            if (it is null) continue;
            it["source"] = "item";
            arr.Add(it);
        }

        Json::Value@ data = Json::Object();
        data["waypoints"] = arr;
        data["count"]     = int(arr.Length);
        return Commands::MakeSuccess(id, data);
    }

    // -----------------------------------------------------------------------
    // get_blocks_in_area — blocks whose grid coord lies inside the inclusive
    // box [x_min..x_max] × [y_min..y_max] × [z_min..z_max].
    // Params:
    //   x_min, y_min, z_min, x_max, y_max, z_max (required)
    //   name_contains (optional): case-insensitive substring filter
    //   limit  (optional, default 500): max blocks returned
    //   offset (optional, default 0):   skip the first N matches (pagination)
    // -----------------------------------------------------------------------
    string GetBlocksInArea(const string&in id, Json::Value@ params, CGameCtnEditorFree@ editor) {
        auto map = editor.Challenge;
        if (map is null) {
            return Commands::MakeError(id, "No map is currently loaded");
        }

        if (!params.HasKey("x_min") || !params.HasKey("y_min") || !params.HasKey("z_min")
         || !params.HasKey("x_max") || !params.HasKey("y_max") || !params.HasKey("z_max")) {
            return Commands::MakeError(id,
                "get_blocks_in_area requires: x_min, y_min, z_min, x_max, y_max, z_max");
        }

        int xMin = int(params["x_min"]), xMax = int(params["x_max"]);
        int yMin = int(params["y_min"]), yMax = int(params["y_max"]);
        int zMin = int(params["z_min"]), zMax = int(params["z_max"]);

        // Be lenient about swapped bounds
        if (xMin > xMax) { int t = xMin; xMin = xMax; xMax = t; }
        if (yMin > yMax) { int t = yMin; yMin = yMax; yMax = t; }
        if (zMin > zMax) { int t = zMin; zMin = zMax; zMax = t; }

        string nameFilter = params.HasKey("name_contains")
            ? string(params["name_contains"]).ToLower() : "";

        int limit  = params.HasKey("limit")  ? int(params["limit"])  : 500;
        int offset = params.HasKey("offset") ? int(params["offset"]) : 0;
        if (limit  < 0) limit  = 0;
        if (offset < 0) offset = 0;

        Json::Value@ arr = Json::Array();
        int matched = 0;

        for (uint i = 0; i < map.Blocks.Length; i++) {
            CGameCtnBlock@ block = map.Blocks[i];
            if (block.BlockInfo is null) continue;

            int bx = int(block.CoordX), by = int(block.CoordY), bz = int(block.CoordZ);
            if (bx < xMin || bx > xMax || by < yMin || by > yMax || bz < zMin || bz > zMax) continue;

            Json::Value@ b = _SerializeBlock(block);
            if (b is null) continue;

            if (nameFilter.Length > 0
                && string(block.BlockInfo.IdName).ToLower().IndexOf(nameFilter) < 0) continue;

            // b is a match — apply pagination window
            if (matched >= offset && int(arr.Length) < limit) {
                arr.Add(b);
            }
            matched++;
        }

        Json::Value@ data = Json::Object();
        data["blocks"]         = arr;
        data["returned"]       = int(arr.Length);
        data["total_matching"] = matched;
        data["offset"]         = offset;
        data["limit"]          = limit;
        data["has_more"]       = (offset + int(arr.Length)) < matched;
        return Commands::MakeSuccess(id, data);
    }

    // -----------------------------------------------------------------------
    // get_items — anchored objects (items), optionally restricted to a grid
    // bounding box. Items include waypoint items (checkpoints/finishes placed
    // as items), boosts/effect items, and pure scenery items.
    // Params (all optional):
    //   x_min, y_min, z_min, x_max, y_max, z_max — grid-coord box; only applied
    //     when all six are present
    //   name_contains: case-insensitive substring filter
    //   waypoints_only: only return items whose model has a waypoint type
    //   limit  (default 500), offset (default 0): pagination
    // -----------------------------------------------------------------------
    string GetItems(const string&in id, Json::Value@ params, CGameCtnEditorFree@ editor) {
        auto map = editor.Challenge;
        if (map is null) {
            return Commands::MakeError(id, "No map is currently loaded");
        }

        bool hasBox = params.HasKey("x_min") && params.HasKey("y_min") && params.HasKey("z_min")
                   && params.HasKey("x_max") && params.HasKey("y_max") && params.HasKey("z_max");

        int xMin = 0, xMax = 0, yMin = 0, yMax = 0, zMin = 0, zMax = 0;
        if (hasBox) {
            xMin = int(params["x_min"]); xMax = int(params["x_max"]);
            yMin = int(params["y_min"]); yMax = int(params["y_max"]);
            zMin = int(params["z_min"]); zMax = int(params["z_max"]);
            if (xMin > xMax) { int t = xMin; xMin = xMax; xMax = t; }
            if (yMin > yMax) { int t = yMin; yMin = yMax; yMax = t; }
            if (zMin > zMax) { int t = zMin; zMin = zMax; zMax = t; }
        }

        string nameFilter = params.HasKey("name_contains")
            ? string(params["name_contains"]).ToLower() : "";
        bool waypointsOnly = params.HasKey("waypoints_only")
            ? bool(params["waypoints_only"]) : false;

        int limit  = params.HasKey("limit")  ? int(params["limit"])  : 500;
        int offset = params.HasKey("offset") ? int(params["offset"]) : 0;
        if (limit  < 0) limit  = 0;
        if (offset < 0) offset = 0;

        Json::Value@ arr = Json::Array();
        int matched = 0;

        for (uint i = 0; i < map.AnchoredObjects.Length; i++) {
            CGameCtnAnchoredObject@ item = map.AnchoredObjects[i];
            if (item.ItemModel is null) continue;

            if (waypointsOnly
                && item.ItemModel.WaypointType == CGameItemModel::EnumWaypointType::None) continue;

            if (nameFilter.Length > 0
                && string(item.ItemModel.IdName).ToLower().IndexOf(nameFilter) < 0) continue;

            if (hasBox) {
                vec3 pos = item.AbsolutePositionInMap;
                int gx = int(Math::Floor(pos.x / 32.0f));
                int gy = int(Math::Floor(pos.y / 8.0f));
                int gz = int(Math::Floor(pos.z / 32.0f));
                if (gx < xMin || gx > xMax || gy < yMin || gy > yMax || gz < zMin || gz > zMax) continue;
            }

            Json::Value@ it = _SerializeItem(item);
            if (it is null) continue;

            if (matched >= offset && int(arr.Length) < limit) {
                arr.Add(it);
            }
            matched++;
        }

        Json::Value@ data = Json::Object();
        data["items"]          = arr;
        data["returned"]       = int(arr.Length);
        data["total_matching"] = matched;
        data["offset"]         = offset;
        data["limit"]          = limit;
        data["has_more"]       = (offset + int(arr.Length)) < matched;
        return Commands::MakeSuccess(id, data);
    }

} // namespace MapState
