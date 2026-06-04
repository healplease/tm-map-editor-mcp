// MapState.as — Reads and serialises the current map state.
//
// Returns all placed blocks with their name, coordinates, and direction,
// plus the map's declared grid size.

namespace MapState {

    string GetMapState(const string&in id, CGameCtnEditorFree@ editor) {
        auto map = editor.Challenge;
        if (map is null) {
            return Commands::MakeError(id, "No map is currently loaded");
        }

        // ----------------------------------------------------------------
        // Map size
        // ----------------------------------------------------------------
        Json::Value@ size = Json::Object();
        size["x"] = int(map.Size.x);
        size["y"] = int(map.Size.y);
        size["z"] = int(map.Size.z);

        // ----------------------------------------------------------------
        // Placed blocks
        // ----------------------------------------------------------------
        Json::Value@ blocks = Json::Array();

        for (uint i = 0; i < map.Blocks.Length; i++) {
            CGameCtnBlock@ block = map.Blocks[i];

            // Skip blocks with no BlockInfo (can happen with ghost/free blocks)
            if (block.BlockInfo is null) continue;

            string name = string(block.BlockInfo.IdName);

            // Skip internal/editor placeholder blocks
            if (name == "" || name == "Unassigned") continue;

            // Skip the default 48×48 Grass ground grid — it's always present,
            // non-interactable, and just adds noise for agents.
            if (name == "Grass") continue;

            Json::Value@ b = Json::Object();
            b["name"]      = name;
            b["x"]         = int(block.CoordX);
            b["y"]         = int(block.CoordY);
            b["z"]         = int(block.CoordZ);
            // block.Dir is CGameEditorPluginMap::ECardinalDirections (0=North … 3=West)
            b["direction"] = int(block.Dir);

            blocks.Add(b);
        }

        Json::Value@ data = Json::Object();
        data["map_size"]     = size;
        data["block_count"]  = int(blocks.Length);
        data["blocks"]       = blocks;

        return Commands::MakeSuccess(id, data);
    }

} // namespace MapState
