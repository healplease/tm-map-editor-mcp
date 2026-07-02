// Main.as — Plugin entry point.
// Waits for the map editor to open, then starts the TCP server loop.

void Main() {
    print("[MCP] TM Map Editor MCP plugin loaded. Starting MCP bridge...");

    // The block inventory needs the game files, not the editor, but loading it
    // once the editor first opens keeps startup lag out of the main menu.
    startnew(_WatchForEditor);

    // The TCP server runs regardless of editor state so that list_maps,
    // switch_map and get_editor_status work from the main menu too.
    Server::Run();
}

// Waits for the first editor session, then kicks off the inventory load.
// StartLoading() is idempotent; Fids handles stay valid across map switches.
void _WatchForEditor() {
    while (cast<CGameCtnEditorFree>(GetApp().Editor) is null) {
        sleep(500);
    }
    print("[MCP] Map editor detected. Loading block inventory...");
    BlockInventory::StartLoading();  // runs in background coroutine — no lag
}

// Called every rendered frame — keep lightweight
void Update(float dt) {
    // Nothing needed here; all work is in the Main() coroutine
}

// Render the action log overlay window
void Render() {
    ActionLog::Render();
}

// Openplanet overlay menu entries
void RenderMenu() {
    if (UI::BeginMenu("TM Map Editor MCP")) {
        UI::Text(Server::g_running ? "Status: \xf00c Connected" : "Status: \xf00d Disconnected");
        UI::Separator();
        ActionLog::RenderMenu();
        UI::EndMenu();
    }
}
