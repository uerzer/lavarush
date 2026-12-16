# PROMPT FOR QUAD — Lava Rush Handover

Copy and paste the block below into quad.

---

You are taking over the **Lava Rush** Roblox project. Here is the full state:

## What's Built (all committed to GitHub `uerzer/lavarush`, public)
**Stack:** Rojo + Luau, Roblox Studio place. Short-round parkour obby where rising lava kills players who don't climb; last survivor wins; ~90s rounds.

**Server scripts** (`src/ServerScriptService/`):
- `GameManager.server.lua` — round loop (90s round + 5s intermission), win awards, tutorial gating, round announcements via RemoteEvent
- `Lava.server.lua` — rising kill-lava that resets after reaching top height
- `Checkpoints.server.lua` — touch checkpoint to set respawn point
- `DisappearingPlatforms.server.lua` — vanishing parkour blocks
- `Leaderstats.server.lua` — Wins / Best leaderboard
- `Consumables.server.lua` — Revive / SpeedBoost / ExtraLife (Developer Product IDs are placeholders = 0, must be set from Creator Dashboard)
- `DataStore.server.lua` — persistent Wins/Best across sessions

**Client scripts** (`src/StarterPlayer/StarterPlayerScripts/`):
- `RoundUI.client.lua` — ultra-minimal HUD: small timer top-left, brief announcements, share button hidden until tutorial done
- `CinematicOnboarding.client.lua` — gray-screen spotlight tutorial highlighting move/jump/lava/checkpoints with camera pans, step-by-step, skip button

**Workspace parts** (`src/Workspace/`): Lava, SpawnLocation, Checkpoint1, Platform1

**Config:** `default.project.json` (Rojo mapping), `README.md`, `PROJECT_STATUS.md`

## What's Blocked (needs your action)
1. **Studio playtest** — Open the place, hit Test/Play, walk through tutorial, verify collision + spawn height (legs sink into floor, assets have no collision)
2. **Dev Product IDs** — Edit `Consumables.server.lua`, replace placeholder IDs with real ones from Roblox Creator Dashboard
3. **Publish** — File → Publish to Roblox → name "Lava Rush" → make public for mobile players
4. **Models** — Blender FBX exports described as low quality; consider Toolbox asset packs or Studio primitives instead

## Auto-Save
Cron job `lavarush-auto-save` (ID `ab35b5210b75`) runs every 30 minutes: `git add -A && git commit && git push origin main` for `/Users/admin/lavarush`

## Other Repos on This Machine
- `uerzer/pack-thieves` (private) — user called it "slop incomplete," needs redesign
- `uerzer/funnel-machine` (private) — quiz funnel factory
- `uerzer/cartoon-series-pipeline` (public) — Unity cartoon pipeline
- Info products: 17 niches, Netlify deployed, needs live Stripe keys

## Immediate Priorities
1. Playtest in Studio → fix collision/models → publish
2. Set Dev Product IDs → test consumables
3. Publish to Roblox → mobile test
4. Then: distribution (TikTok/Shorts clips of rage moments)

## Files to Read First
- `HANDOFF.md` — full technical handover
- `RESEARCH_MEMO.md` — retention/monetization best practices from top Roblox obby/RNG games
- `PROJECT_STATUS.md` — current status summary

---

That's everything. Push the file and give me the path.
