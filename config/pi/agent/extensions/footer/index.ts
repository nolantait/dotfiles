import type { ExtensionAPI } from "@earendil-works/pi-coding-agent";
import { truncateToWidth, visibleWidth } from "@earendil-works/pi-tui";

const BAR_WIDTH = 20;
const MIN_BAR_WIDTH = 5;

function formatTokens(n: number): string {
  if (n < 1000) return `${n}`;
  if (n < 1_000_000) return `${(n / 1000).toFixed(1)}k`;
  return `${(n / 1_000_000).toFixed(1)}M`;
}

export default function (pi: ExtensionAPI) {
  let redraw = () => {};

  pi.on("thinking_level_select", async () => redraw());
  pi.on("session_shutdown", async () => {
    redraw = () => {};
  });

  pi.on("session_start", async (_event, ctx) => {
    if (!ctx.hasUI) return;

    ctx.ui.setFooter((tui, theme, footerData) => {
      redraw = () => tui.requestRender();
      const unsub = footerData.onBranchChange(() => tui.requestRender());

      return {
        dispose: unsub,
        invalidate() {},
        render(width: number): string[] {
          let cost = 0;

          for (const e of ctx.sessionManager.getBranch()) {
            if (e.type === "message" && e.message.role === "assistant") {
              cost += e.message.usage.cost.total;
            }
          }

          const contextUsage = ctx.getContextUsage();
          const used = contextUsage?.tokens ?? 0;
          const contextWindow =
            contextUsage?.contextWindow ?? ctx.model?.contextWindow ?? 0;

          // percent is null when the token count is unknown, e.g. right after compaction
          const percentUsed = Math.min(
            100,
            Math.max(
              0,
              contextUsage?.percent ??
                (contextWindow > 0 ? (used / contextWindow) * 100 : 0),
            ),
          );

          const barColor =
            percentUsed >= 80
              ? "error"
              : percentUsed >= 50
                ? "warning"
                : "success";

          const bar = (size: number) => {
            const filled = Math.round((percentUsed / 100) * size);
            return (
              theme.fg(barColor, "█".repeat(filled)) +
              theme.fg("dim", "░".repeat(size - filled))
            );
          };

          const branch = footerData.getGitBranch();
          const branchComponent = theme.fg(
            "mdLink",
            branch ? `⎇ ${branch}` : "no git",
          );

          // The thinking level only means something for models that can think
          const thinking = ctx.model?.reasoning
            ? theme.fg("muted", ` · ${pi.getThinkingLevel()}`)
            : "";
          const modelComponent =
            theme.fg(
              "accent",
              `${ctx.model?.provider ?? "?"}/${ctx.model?.id ?? "none"}`,
            ) + thinking;

          const contextComponent = (barSize: number) =>
            theme.fg("muted", "Context: [") +
            bar(barSize) +
            theme.fg("muted", "] ") +
            theme.fg(
              "mdCode",
              `${formatTokens(used)}/${formatTokens(contextWindow)}`,
            ) +
            theme.fg(barColor, ` (${percentUsed.toFixed(0)}%)`);

          const free = !ctx.model?.cost?.input && !ctx.model?.cost?.output;
          const formattedCost = free
            ? undefined
            : theme.fg("success", `$${cost.toFixed(3)}`);

          const costComponent =
            [formattedCost].filter(Boolean).join(theme.fg("dim", " · ")) ||
            undefined;

          // Other extensions' statuses (setStatus) go last, sorted by key and on one line, like in Pi's own footer
          const statuses = [...footerData.getExtensionStatuses()]
            .sort(([a], [b]) => a.localeCompare(b))
            .map(([, text]) => text.replace(/\s+/g, " ").trim())
            .filter(Boolean);

          const separator = theme.fg("dim", " │ ");
          const line = (barSize: number) =>
            [
              modelComponent,
              branchComponent,
              contextComponent(barSize),
              costComponent,
            ]
              .filter(Boolean)
              .join(separator);

          // Shrink the bar before cutting anything off, so the cost stays visible in narrow windows
          const overflow = visibleWidth(line(BAR_WIDTH)) - width;
          const barSize = Math.max(
            MIN_BAR_WIDTH,
            BAR_WIDTH - Math.max(0, overflow),
          );

          // Statuses only show when they fit whole
          let out = line(barSize);
          for (const status of statuses) {
            if (visibleWidth(out + separator + status) > width) break;
            out += separator + status;
          }

          return [truncateToWidth(out, width)];
        },
      };
    });
  });
}
