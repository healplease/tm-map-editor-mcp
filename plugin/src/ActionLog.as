// ActionLog.as — On-screen activity log widget.
//
// Shows the last N MCP actions as a small overlay window.
// The window can be closed (X button) and re-opened via the Openplanet
// overlay menu item "TM Map Editor MCP > Show Action Log".
// Visibility can also be toggled in Openplanet plugin settings.

namespace ActionLog {

    // -----------------------------------------------------------------------
    // Settings (saved by Openplanet automatically)
    // -----------------------------------------------------------------------
    [Setting category="TM Map Editor MCP" name="Show Action Log" description="Display the on-screen MCP action log overlay"]
    bool g_visible = true;

    [Setting category="TM Map Editor MCP" name="Max log entries" description="Maximum number of entries shown in the log" min="5" max="50"]
    int g_maxEntries = 20;

    [Setting category="TM Map Editor MCP" name="Log window opacity" description="Background opacity of the log window (0=transparent, 1=opaque)" min="0.0" max="1.0"]
    float g_opacity = 0.75f;

    [Setting category="TM Map Editor MCP" name="Show Hover Inspector" description="Show the name and grid coordinates of the block under the editor cursor"]
    bool g_showHover = true;

    // -----------------------------------------------------------------------
    // Internal state
    // -----------------------------------------------------------------------
    array<string> g_entries;

    // Colour palette for entry types (ABGR format used by Dear ImGui / Openplanet)
    const vec4 COL_PLACE   = vec4(0.4f, 1.0f, 0.4f, 1.0f);   // green  — place_block
    const vec4 COL_REMOVE  = vec4(1.0f, 0.5f, 0.3f, 1.0f);   // orange — remove_block
    const vec4 COL_SAVE    = vec4(0.4f, 0.8f, 1.0f, 1.0f);   // cyan   — save_map
    const vec4 COL_ERROR   = vec4(1.0f, 0.3f, 0.3f, 1.0f);   // red    — errors
    const vec4 COL_INFO    = vec4(0.85f, 0.85f, 0.85f, 1.0f); // grey   — misc info
    const vec4 COL_CONNECT = vec4(1.0f, 1.0f, 0.4f, 1.0f);   // yellow — connect/disconnect
    const vec4 COL_HOVER   = vec4(1.0f, 0.85f, 0.2f, 1.0f);  // gold   — hovered block

    // Entry type tag stored as first char: '+' place, '-' remove, 's' save, '!' error, 'i' info, 'c' connect
    void _Push(const string&in tag, const string&in msg) {
        string entry = tag + msg;
        g_entries.InsertLast(entry);
        while (int(g_entries.Length) > g_maxEntries) {
            g_entries.RemoveAt(0);
        }
    }

    // -----------------------------------------------------------------------
    // Public API — called from BlockOps, Commands, Server
    // -----------------------------------------------------------------------
    void LogPlace(const string&in blockName, int x, int y, int z, int dir) {
        const string dirName = _DirName(dir);
        _Push("+", "Placed " + blockName + " @ (" + x + "," + y + "," + z + ") " + dirName);
    }

    void LogPlaceItem(const string&in itemName, vec3 pos) {
        _Push("+", "Placed item " + itemName + " @ ("
            + Text::Format("%.1f", pos.x) + ","
            + Text::Format("%.1f", pos.y) + ","
            + Text::Format("%.1f", pos.z) + ")");
    }

    void LogRemove(int x, int y, int z) {
        _Push("-", "Removed @ (" + x + "," + y + "," + z + ")");
    }

    void LogSave() {
        _Push("s", "Map saved");
    }

    void LogError(const string&in action, const string&in msg) {
        _Push("!", action + " ERROR: " + msg);
    }

    void LogInfo(const string&in msg) {
        _Push("i", msg);
    }

    void LogConnect(const string&in msg) {
        _Push("c", msg);
    }

    // -----------------------------------------------------------------------
    // Rendering — called from Main::Render()
    // -----------------------------------------------------------------------
    void Render() {
        if (!g_visible) return;

        // Semi-transparent background via window bg colour override
        UI::PushStyleColor(UI::Col::WindowBg, vec4(0.05f, 0.05f, 0.05f, g_opacity));

        int flags = UI::WindowFlags::NoCollapse
                  | UI::WindowFlags::NoFocusOnAppearing
                  | UI::WindowFlags::NoNav;

        bool open = g_visible;
        if (UI::Begin("MCP Action Log", open, flags)) {
            if (!open) {
                // User clicked the X — hide window
                g_visible = false;
            }

            if (g_entries.Length == 0) {
                UI::TextDisabled("(no actions yet)");
            } else {
                // Show newest entries at the top
                for (int i = int(g_entries.Length) - 1; i >= 0; i--) {
                    string e = g_entries[i];
                    if (e.Length == 0) continue;
                    string tag = e.SubStr(0, 1);
                    string text = e.SubStr(1);

                    vec4 col = COL_INFO;
                    if      (tag == "+") col = COL_PLACE;
                    else if (tag == "-") col = COL_REMOVE;
                    else if (tag == "s") col = COL_SAVE;
                    else if (tag == "!") col = COL_ERROR;
                    else if (tag == "c") col = COL_CONNECT;

                    UI::PushStyleColor(UI::Col::Text, col);
                    UI::Text(text);
                    UI::PopStyleColor();
                }
            }

            UI::Separator();
            if (UI::Button("Clear")) {
                g_entries.Resize(0);
            }

            // ----------------------------------------------------------------
            // Hover Inspector
            // ----------------------------------------------------------------
            if (g_showHover) {
                UI::Separator();
                UI::TextDisabled("Hover Inspector");

                auto editor = cast<CGameCtnEditorFree>(GetApp().Editor);
                if (editor !is null) {
                    auto pmt = editor.PluginMapType;
                    auto map = editor.Challenge;
                    if (pmt !is null && map !is null) {
                        int cx = int(pmt.Cursor.Coord.x);
                        int cy = int(pmt.Cursor.Coord.y);
                        int cz = int(pmt.Cursor.Coord.z);

                        CGameCtnBlock@ found = null;
                        for (uint i = 0; i < map.Blocks.Length; i++) {
                            auto b = map.Blocks[i];
                            if (b.BlockInfo is null) continue;
                            string bname = string(b.BlockInfo.IdName);
                            if (bname == "" || bname == "Unassigned" || bname == "Grass") continue;
                            if (int(b.CoordX) == cx && int(b.CoordY) == cy && int(b.CoordZ) == cz) {
                                @found = b;
                                break;
                            }
                        }

                        if (found !is null) {
                            string bname = string(found.BlockInfo.IdName);
                            string bdir  = _DirName(int(found.Dir));
                            UI::PushStyleColor(UI::Col::Text, COL_HOVER);
                            UI::Text(bname);
                            UI::Text("(" + cx + ", " + cy + ", " + cz + ") dir=" + bdir);
                            UI::PopStyleColor();
                        } else {
                            UI::TextDisabled("Cursor @ (" + cx + ", " + cy + ", " + cz + ")");
                            UI::TextDisabled("(no block)");
                        }
                    }
                }
            }
        }
        UI::End();

        UI::PopStyleColor(); // WindowBg
    }

    // -----------------------------------------------------------------------
    // Menu entry — called from Main::RenderMenu()
    // -----------------------------------------------------------------------
    void RenderMenu() {
        if (UI::MenuItem("Show Action Log", "", g_visible)) {
            g_visible = !g_visible;
        }
        if (UI::MenuItem("Show Hover Inspector", "", g_showHover)) {
            g_showHover = !g_showHover;
        }
    }

    // -----------------------------------------------------------------------
    // Helpers
    // -----------------------------------------------------------------------
    string _DirName(int d) {
        if (d == 0) return "N";
        if (d == 1) return "E";
        if (d == 2) return "S";
        return "W";
    }
}
