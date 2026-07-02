// ItemOps.as — Item (anchored object) placement and item model discovery.
//
// Items are free-placed: positions are float GAME units, not grid cells.
//   x_game = grid_x * 32 (+16 for cell centre)
//   y_game = (grid_y - 8) * 8          <-- note the -8: grid Y 9 = game Y 8
//   z_game = grid_z * 32 (+16 for cell centre)
// Rotations (yaw/pitch/roll) are radians.
//
// Placement technique adapted from XertroV's Editor++ / Item Placement
// Toolbox (MIT): construct a fresh CGameCtnAnchoredObject, point it at a
// CGameItemModel via reflected memory offsets, append it to the map's
// AnchoredObjects buffer, then place+remove a dummy macroblock so the
// editor's item manager registers the new object.

namespace ItemOps {

    // Reflected member offset, or 0xFFFF when unavailable.
    uint16 _GetOffset(const string&in className, const string&in memberName) {
        auto ty = Reflection::GetType(className);
        if (ty is null) return 0xFFFF;
        auto memb = ty.GetMember(memberName);
        if (memb is null) return 0xFFFF;
        return memb.Offset;
    }

    // -----------------------------------------------------------------------
    // Item model lookup via the global catalog (covers official + custom
    // items known to the current game session).
    // -----------------------------------------------------------------------
    CGameItemModel@ FindItemModel(const string&in name) {
        auto app = GetApp();
        if (app.GlobalCatalog is null) return null;
        auto catalog = app.GlobalCatalog;

        for (uint c = 0; c < catalog.Chapters.Length; c++) {
            auto chapter = catalog.Chapters[c];
            for (int i = int(chapter.Articles.Length) - 1; i >= 0; i--) {
                auto art = chapter.Articles[i];
                if (art.Name != name) continue;
                if (art.LoadedNod is null) art.Preload();
                auto model = cast<CGameItemModel>(art.LoadedNod);
                if (model !is null) return model;
            }
        }
        return null;
    }

    // -----------------------------------------------------------------------
    // After appending to map.AnchoredObjects the editor does not yet know
    // about the item. Placing and removing a throw-away macroblock makes the
    // editor rescan; AutoSave+Undo+Redo is the fallback refresh.
    // -----------------------------------------------------------------------
    void _RefreshItems(CGameCtnEditorFree@ editor) {
        auto pmt = cast<CSmEditorPluginMapType>(editor.PluginMapType);
        CGameCtnMacroBlockInfo@ mb = null;
        if (pmt !is null) {
            @mb = pmt.GetMacroblockModelFromFilePath(
                "Stadium\\Macroblocks\\LightSculpture\\Spring\\FlowerWhiteSmall.Macroblock.Gbx");
        }
        if (mb !is null) {
            pmt.PlaceMacroblock_NoDestruction(mb, int3(0, 24, 0),
                CGameEditorPluginMap::ECardinalDirections::North);
            pmt.RemoveMacroblock(mb, int3(0, 24, 0),
                CGameEditorPluginMap::ECardinalDirections::North);
        } else {
            auto basePmt = editor.PluginMapType;
            basePmt.AutoSave();
            basePmt.Undo();
            basePmt.Redo();
        }
    }

    string _WaypointTag(CGameItemModel::EnumWaypointType wp) {
        if (wp == CGameItemModel::EnumWaypointType::Start)       return "Spawn";
        if (wp == CGameItemModel::EnumWaypointType::Finish)      return "Goal";
        if (wp == CGameItemModel::EnumWaypointType::Checkpoint)  return "Checkpoint";
        if (wp == CGameItemModel::EnumWaypointType::StartFinish) return "StartFinish";
        return "";
    }

    // -----------------------------------------------------------------------
    // place_item
    // Params:
    //   item_name (required)          — exact catalog name, case-sensitive
    //   x, y, z (floats, game units)  — OR grid_x/grid_y/grid_z (ints; item
    //     is placed at the centre of that grid cell, on its floor)
    //   yaw, pitch, roll (optional floats, radians, default 0)
    //   waypoint_order (optional int) — Order for waypoint items, default 0
    // -----------------------------------------------------------------------
    string PlaceItem(const string&in id, Json::Value@ params, CGameCtnEditorFree@ editor) {
        if (!params.HasKey("item_name")) {
            return Commands::MakeError(id, "place_item requires: item_name");
        }
        string itemName = string(params["item_name"]);

        bool hasAbs  = params.HasKey("x") && params.HasKey("y") && params.HasKey("z");
        bool hasGrid = params.HasKey("grid_x") && params.HasKey("grid_y") && params.HasKey("grid_z");
        if (!hasAbs && !hasGrid) {
            return Commands::MakeError(id,
                "place_item requires either x/y/z (game units) or grid_x/grid_y/grid_z");
        }

        vec3 pos;
        if (hasAbs) {
            pos = vec3(float(params["x"]), float(params["y"]), float(params["z"]));
        } else {
            // Centre of the grid cell, at its floor level
            pos = vec3(
                float(int(params["grid_x"])) * 32.0f + 16.0f,
                float(int(params["grid_y"]) - 8) * 8.0f,
                float(int(params["grid_z"])) * 32.0f + 16.0f);
        }

        float yaw   = params.HasKey("yaw")   ? float(params["yaw"])   : 0.0f;
        float pitch = params.HasKey("pitch") ? float(params["pitch"]) : 0.0f;
        float roll  = params.HasKey("roll")  ? float(params["roll"])  : 0.0f;

        auto map = editor.Challenge;
        if (map is null) {
            return Commands::MakeError(id, "No map is currently loaded");
        }

        CGameItemModel@ model = FindItemModel(itemName);
        if (model is null) {
            return Commands::MakeError(id, "Item not found: " + itemName
                + ". Use get_available_items() for valid names (case-sensitive).");
        }

        uint16 oItemModel = _GetOffset("CGameCtnAnchoredObject", "ItemModel");
        if (oItemModel == 0xFFFF) {
            return Commands::MakeError(id,
                "Reflection failed for CGameCtnAnchoredObject.ItemModel — game update?");
        }

        auto ao = CGameCtnAnchoredObject();

        // Point the anchored object at the item model (read-only property, so
        // set via memory) and take a reference on the model.
        Dev::SetOffset(ao, oItemModel, model);
        model.MwAddRef();

        // Item model ident directly after the vtable area: {id, collection,
        // author}. Collection 0x1a = Stadium. Same constants as Editor++.
        Dev::SetOffset(ao, 0x18, model.Id.Value);
        Dev::SetOffset(ao, 0x1c, uint(0x1a));
        Dev::SetOffset(ao, 0x20, model.Author.Value);

        // Unique "block id" must equal the new nod id for picking to work.
        uint nodId = Dev::GetOffsetUint32(ao, oItemModel + 0xC);
        Dev::SetOffset(ao, oItemModel + 0x14, nodId);

        ao.AbsolutePositionInMap = pos;
        ao.Pitch = pitch;
        ao.Yaw   = yaw;
        ao.Roll  = roll;
        ao.Scale = 1.0f;
        ao.IsFlying = true;
        ao.BlockUnitCoord = nat3(
            uint(Math::Floor(pos.x / 32.0f)),
            uint(Math::Floor(pos.y / 8.0f + 8.0f)),
            uint(Math::Floor(pos.z / 32.0f)));

        // Waypoint items (checkpoint/finish/start gates) need a special
        // property nod or the gate has no gameplay function after saving.
        string wpTag = _WaypointTag(model.WaypointType);
        if (wpTag != "") {
            uint16 oWsp = _GetOffset("CGameCtnAnchoredObject", "WaypointSpecialProperty");
            if (oWsp == 0xFFFF) {
                return Commands::MakeError(id,
                    "Reflection failed for WaypointSpecialProperty — game update?");
            }
            auto wsp = CGameWaypointSpecialProperty();
            wsp.Tag   = wpTag;
            wsp.Order = params.HasKey("waypoint_order") ? uint(int(params["waypoint_order"])) : 0;
            Dev::SetOffset(ao, oWsp, wsp);
            wsp.MwAddRef();
        }

        map.AnchoredObjects.Add(ao);
        _RefreshItems(editor);

        Json::Value@ data = MapState::_SerializeItem(ao);
        if (data is null) @data = Json::Object();
        data["item_count"] = int(map.AnchoredObjects.Length);
        ActionLog::LogPlaceItem(itemName, pos);
        return Commands::MakeSuccess(id, data);
    }

    // -----------------------------------------------------------------------
    // get_available_items — list item names from the global catalog.
    // Params (all optional):
    //   name_contains: case-insensitive substring filter
    //   limit (default 500), offset (default 0)
    // -----------------------------------------------------------------------
    string GetAvailableItems(const string&in id, Json::Value@ params, CGameCtnEditorFree@ editor) {
        auto app = GetApp();
        if (app.GlobalCatalog is null) {
            return Commands::MakeError(id, "Global catalog unavailable");
        }
        auto catalog = app.GlobalCatalog;

        string nameFilter = params.HasKey("name_contains")
            ? string(params["name_contains"]).ToLower() : "";
        int limit  = params.HasKey("limit")  ? int(params["limit"])  : 500;
        int offset = params.HasKey("offset") ? int(params["offset"]) : 0;
        if (limit  < 0) limit  = 0;
        if (offset < 0) offset = 0;

        Json::Value@ arr = Json::Array();
        int matched = 0;

        for (uint c = 0; c < catalog.Chapters.Length; c++) {
            auto chapter = catalog.Chapters[c];
            for (uint i = 0; i < chapter.Articles.Length; i++) {
                string name = chapter.Articles[i].Name;
                if (name == "") continue;
                if (nameFilter.Length > 0 && name.ToLower().IndexOf(nameFilter) < 0) continue;

                if (matched >= offset && int(arr.Length) < limit) {
                    Json::Value@ entry = Json::Object();
                    entry["name"]    = name;
                    entry["chapter"] = int(c);
                    arr.Add(entry);
                }
                matched++;
            }
        }

        Json::Value@ data = Json::Object();
        data["items"]          = arr;
        data["returned"]       = int(arr.Length);
        data["total_matching"] = matched;
        data["offset"]         = offset;
        data["limit"]          = limit;
        data["has_more"]       = (offset + int(arr.Length)) < matched;
        data["chapter_count"]  = int(catalog.Chapters.Length);
        return Commands::MakeSuccess(id, data);
    }

} // namespace ItemOps
