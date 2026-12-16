# HANDOFF — QUAD

## Active Projects

### 1. Lava Rush (Roblox) — PRIMARY FOCUS
- **GitHub:** `https://github.com/uerzer/lavarush` (public)
- **Local:** `/Users/admin/lavarush`
- **Stack:** Rojo + Luau, Roblox Studio
- **Status:** Built but untested/published. 90s rising-lava obby, last-survivor wins.
- **Files:** GameManager, Lava, Checkpoints, DisappearingPlatforms, Leaderstats, Consumables, DataStore, RoundUI (minimal HUD), CinematicOnboarding (spotlight tutorial, untested)
- **Blocked:** Needs Studio playtest, Dev Product IDs set in Consumables.server.lua, publish to Roblox
- **Auto-save:** cron job `lavarush-auto-save` (every 30 min, job `ab35b5210b75`)

### 2. Pack Thieves (Roblox) — PRIVATE
- **GitHub:** `https://github.com/uerzer/pack-thieves` (private)
- **Status:** User called it "slop incomplete" — pack-ripping unboxing game, needs redesign
- **Local:** unknown path (need to locate)

### 3. Info Product Funnel
- **Local:** `/Users/admin/ink-studio/projects/info-product/`
- **Status:** 17 niches, all sanitized, critic_audit PASS (P0=0, P1=0), deployed to Netlify
- **Assets:** 65 PDFs + 65 DOCXs + 143 HTML pages + 195 YouTube scripts
- **Blocked:** 170 Stripe sandbox Payment Links need live keys to go live

### 4. Cartoon Series Pipeline (Unity)
- **GitHub:** `https://github.com/uerzer/cartoon-series-pipeline` (public)
- **Local:** `/Users/admin/ink-studio/projects/cartoon-series-pipeline/`
- **Status:** Unity URP deterministic cartoon pipeline, shot manifest, FFmpeg assembly

### 5. Hermes Agent Environment
- **Local:** `/Users/admin/.hermes/`
- **Active profile:** default
- **MCP proxy:** `https://laptop-mjlfpgeo.tailc991ce.ts.net/` (Admin Bridge, not yet authorized)
- **Claude Code CLI:** installed at `/Users/admin/.local/bin/claude`, NOT authenticated
- **Gemini keys:** 5 keys in `~/.hermes/gemini_keys.env`
- **KIMI_API_KEY:** set in `~/.zshrc`

## Immediate Priorities (for QUAD)
1. **Lava Rush:** Playtest in Studio → fix collision/models → set Dev Product IDs → publish → mobile test
2. **Pack Thieves:** Diagnose "incomplete/slop" issues → redesign or sunset
3. **Info Products:** Switch Stripe sandbox → live keys to start revenue
4. **Claude Code:** Authenticate (`claude auth login` or `ANTHROPIC_API_KEY` env) to unlock Opus-tier delegation
5. **Admin Bridge:** Authorize MCP connection in Hermes Desktop to `https://laptop-mjlfpgeo.tailc991ce.ts.net/mcp`

## Auto-Save Pattern (replicate for other repos)
Script at `~/.hermes/scripts/<name>-autosave.sh`:
```bash
cd <repo-path> && git add -A && git commit -m "Auto-save: $(date -u +%Y-%m-%dT%H:%M:%SZ)" && git push origin main
```
Cron: `cronjob_manage` action=create, schedule="30m", no_agent=true, script=<name>

## What QUAD Should Know
- User is on WhatsApp, prefers terse direct answers, hates essays
- Token exhaustion is a real concern — auto-save cron mitigates work loss
- Games need distribution (Roblox) more than perfect code
- Video/cartoon pipeline is exploratory; info products are the revenue path
