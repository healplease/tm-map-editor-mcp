// Server.as — TCP socket server.
// Listens on 127.0.0.1:9000 (localhost only — never exposed to LAN).
// Accepts one client at a time; reads newline-delimited JSON commands
// and writes newline-delimited JSON responses.

namespace Server {

    const string HOST = "127.0.0.1";
    const uint16  PORT = 9000;

    bool g_running = false;
    Net::Socket@ g_server = null;
    Net::Socket@ g_client = null;

    // -----------------------------------------------------------------------
    // Main server loop — called from Main() coroutine
    // -----------------------------------------------------------------------
    void Run() {
        @g_server = Net::Socket();

        if (!g_server.Listen(HOST, PORT)) {
            warn("[MCP] Failed to bind on " + HOST + ":" + PORT
                 + ". Is another instance already running?");
            return;
        }

        g_running = true;
        print("[MCP] Listening on " + HOST + ":" + PORT);

        while (true) {
            // ------------------------------------------------------------------
            // Accept a new connection if we have none (or the previous one died)
            // ------------------------------------------------------------------
            if (g_client is null || g_client.IsHungUp()) {
                if (g_client !is null) {
                    print("[MCP] Client disconnected. Waiting for new connection...");
                    ActionLog::LogConnect("Client disconnected");
                    g_client.Close();
                    @g_client = null;
                }

                @g_client = g_server.Accept();
                if (g_client !is null) {
                    print("[MCP] Client connected from " + g_client.GetRemoteIP());
                    ActionLog::LogConnect("Client connected");
                }
            }

            // ------------------------------------------------------------------
            // Drain the receive buffer — each line is one JSON command
            // ------------------------------------------------------------------
            if (g_client !is null && g_client.Available() > 0) {
                string line;
                while (g_client.ReadLine(line)) {
                    line = line.Trim();
                    if (line.Length == 0) continue;

                    string response = Commands::Dispatch(line);

                    // Send response — WriteLine appends '\n' automatically
                    if (!g_client.WriteLine(response)) {
                        warn("[MCP] Failed to write response to client.");
                    }
                }
            }

            yield(); // return control to the game for one frame
        }
    }

} // namespace Server
