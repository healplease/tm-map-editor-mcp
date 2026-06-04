// Main.as — Plugin entry point.
// Waits for the map editor to open, then starts the TCP server loop.

void Main() {
    print("[MCP] TM Map Editor MCP plugin loaded. Waiting for map editor...");

    // Wait until the map editor is open
    while (true) {
        auto editor = cast<CGameCtnEditorFree>(GetApp().Editor);
        if (editor !is null) break;
        sleep(500);
    }

    print("[MCP] Map editor detected. Starting block inventory load + MCP bridge...");
    BlockInventory::StartLoading();  // runs in background coroutine — no lag
    Server::Run();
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
