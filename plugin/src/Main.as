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

// Optional: show a small status indicator in the Openplanet overlay menu
void RenderMenu() {
    if (UI::MenuItem("TM Map Editor MCP", "", Server::g_running)) {
        // Toggle could pause/resume server — left as future enhancement
    }
}
