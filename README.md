# agy-workflow

Multi-agent orchestration workspace running **Paseo** (`@getpaseo/cli`) across **Antigravity (`agy acp`)** and **OpenCode v2**, with unified **`pi_search`** MCP access across every stage.

## Architecture

1. **Architect & Orchestrator (`architect-neon`)**: Antigravity `gemini-4-neon` (`high` thinking) with full Paseo orchestration tools and `pi_search` MCP. Plans tasks, creates isolated git worktrees, delegates implementation, and triggers review.
2. **Implementer (`implementer-muse` / `implementer-deepseek`)**: Bounded `opencode-worker` (extends `opencode`, `paseoTools.enabled = false`) running `openrouter/meta/muse-ember` (`max`) or `openrouter/deepseek/deepseek-v4.1-flash-1017` in `build` mode against the live OpenCode v2 server (`pi_search`, `audit-logger`, `permission-guard.js`).
3. **Reviewer (`reviewer-sonnet`)**: Antigravity `claude-sonnet-5-5` (`high` thinking, separate Claude quota bucket) running read-only audits against the implementer's worktree diff and `pi_search`.

## Files

- `config/paseo.config.json` → synced to `/root/.paseo/config.json` (no secrets; `PASEO_PASSWORD` lives in `/etc/paseo.env`).
- `mcp/agy_mcp_config.json` → synced to `/root/.gemini/config/mcp_config.json`.
- `systemd/paseo.service` → synced to `/etc/systemd/system/paseo.service`.
- `scripts/sync.sh` → deploys repo configs and hot-reloads Paseo (`paseo reload`).
- `scripts/verify.sh` → validates JSON configs, `paseo.service`, `127.0.0.1:6767/api/health`, `paseo.lickjai.date` host routing, and `agy mcp list`.

## Editing Agent Profiles & `systemPrompt`

- **Via UI (Web/Mobile):** Open **Settings → Host → Agent profiles**, edit the profile's **System prompt**, **Model**, or **When to use** notes, and save (applies immediately to newly launched agents; no restart needed).
- **Via Git:** Edit `config/paseo.config.json` and run `./scripts/sync.sh` (hot-reloads `agentProfiles` via `paseo reload` without interrupting active sessions).

## Cloudflare Tunnel & Mobile Pairing

- **Cloudflare Zero Trust:** Add a Public Hostname on your existing `pi` tunnel (`paseo.lickjai.date` → `HTTP` → `http://127.0.0.1:6767`). Avoid placing a Cloudflare Access HTML gate in front of it if connecting the mobile app directly over HTTPS.
- **Web UI Password:** Stored in `/etc/paseo.env` (`cat /etc/paseo.env` on the host).
- **Mobile E2E Relay Pairing:** Run `set -a && . /etc/paseo.env && set +a && paseo daemon pair` in SSH and scan the QR code or paste the pairing link into the Paseo iOS/Android app.
