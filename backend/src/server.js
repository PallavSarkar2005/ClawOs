require("./config/env").getEnv();

const http = require("http");
const app = require("./app");
const { attachTerminalWs } = require("./services/terminal-ws.service");
const { startIndexingWorker, startMemoryScheduler } = require("./memory");
const { initKnowledgeEngine } = require("./knowledge");
const { initIntelligence } = require("./intelligence");
const { getEnv } = require("./config/env");
const terminalService = require("./services/terminal.service");
const { initToolPlatform } = require("./tools");
const { initWorkflowEngine } = require("./workflows");
const { initObservability } = require("./observability");

const prisma = require("./database/prisma");

const { PORT } = getEnv();
const HOST = process.env.HOST || "0.0.0.0";

const server = http.createServer(app);
attachTerminalWs(server);
startIndexingWorker();
startMemoryScheduler();
initKnowledgeEngine().catch((e) => console.warn("[knowledge] init:", e.message));
initIntelligence();
initObservability();

initToolPlatform({ hotReload: true, loadMcp: true }).catch((e) => {
  console.warn("[tools] init warning:", e.message);
});

initWorkflowEngine().catch((e) => console.warn("[workflows] init:", e.message));

let shuttingDown = false;

async function shutdown(signal) {
  if (shuttingDown) return;
  shuttingDown = true;
  console.log(`[shutdown] ${signal} — cleaning up`);
  try {
    for (const [id] of terminalService.sessions) {
      terminalService.kill(id);
    }
  } catch {
    /* ignore */
  }

  const forceTimer = setTimeout(() => {
    console.error("[shutdown] forced exit after timeout");
    process.exit(1);
  }, 10000);
  forceTimer.unref?.();

  server.close(async () => {
    try {
      await prisma.$disconnect();
    } catch {
      /* ignore */
    }
    clearTimeout(forceTimer);
    process.exit(0);
  });
}

process.on("SIGINT", () => {
  void shutdown("SIGINT");
});
process.on("SIGTERM", () => {
  void shutdown("SIGTERM");
});

server.on("error", (err) => {
  if (err.code === "EADDRINUSE") {
    console.error(
      `[FATAL] Port ${PORT} is already in use. Stop the other Node process (or change PORT in .env), then restart.`,
    );
    process.exit(1);
  }
  console.error("[FATAL] Server error:", err.message);
  process.exit(1);
});

server.listen(PORT, HOST, () => {
  console.log(`Server running on http://${HOST}:${PORT}`);
  console.log(`Terminal WS at ws://${HOST}:${PORT}/ws/terminal`);
});
