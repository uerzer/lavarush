# HANDOFF — Lava Rush Roblox Project

## Project
- **Name:** Lava Rush — short-round parkour obby where lava rises and kills players who don't climb fast enough
- **Goal:** Viral retention-friendly Roblox experience for TikTok/Shorts clips
- **GitHub:** `https://github.com/uerzer/lavarush` (public)
- **Local path:** `/Users/admin/lavarush`
- **Tech stack:** Rojo + Luau, Roblox Studio place

## Files (all committed & pushed)
```
default.project.json           # Rojo project mapping
README.md
PROJECT_STATUS.md
src/ServerScriptService/
  GameManager.server.lua       # 90s rounds, intermission, win awards, tutorial gating
  Lava.server.lua              # Rising kill-lava with reset
  Checkpoints.server.lua       # Touch-to-respawn
  DisappearingPlatforms.server.lua  # Vanishing parkour blocks
  Leaderstats.server.lua       # Wins / Best
  Consumables.server.lua       # Revive / SpeedBoost / ExtraLife (Dev Product IDs needed)
  DataStore.server.lua         # Persistent stats
src/StarterPlayer/StarterPlayerScripts/
  RoundUI.client.lua           # Ultra-minimal timer + announcements + share button
  Onboarding.client.lua        # Basic text tutorial (superseded by cinematic)
  CinematicOnboarding.client.lua # Gray-screen spotlight tutorial (not yet tested)
src/ReplicatedStorage/
  RoundEvent.remote.lua        # Server→client announcements/timer
src/Workspace/
  Lava.part.lua
  SpawnLocation.part.lua
  Checkpoints/Checkpoint1.part.lua
  DisappearingPlatforms/Platform1.part.lua
```

## Auto-save cron
- Job ID: `ab35b5210b75`, name `lavarush-auto-save`
- Schedule: every 30 minutes
- Script: `~/.hermes/scripts/lavarush-autosave.sh`
- Action: `git add -A && git commit && git push origin main`
- Next run: auto

## What's blocked / needs human action
1. **Roblox Studio playtest** — I cannot launch Studio or play on-device. Need someone to open the place, hit Test/Play, walk through the tutorial, verify collision + spawn height, then publish via File → Publish to Roblox.
2. **Developer Product IDs** — `Consumables.server.lua` has placeholder IDs (0). Must set real IDs from Roblox Creator Dashboard for Revive, SpeedBoost, ExtraLife.
3. **Publish & visibility** — Make the experience public so mobile players can join.
4. **Claude Code auth** — `claude auth login` not completed. GCP Vertex restricted, gateway 404, ANTHROPIC_API_KEY empty. Need an Anthropic API key set in env or `claude auth login` via browser.

## Design decisions (from user feedback)
- UI: ultra-minimal (small timer top-left, brief announcements, hidden share button until tutorial done) — user said previous version was "clutter"
- Onboarding: cinematic spotlight system (gray overlay, spotlight follows targets, camera pans, step-by-step) — written but untested
- Models: user said Blender models are "shit," legs sink into floor, no collision — needs replacement with Toolbox asset packs or Studio primitives
- Game loop: 90s rounds, last survivor wins, wins leaderboard
- Monetization: consumables (revive, speed boost, extra life), not game passes

## Repos on this machine
- `uerzer/lavarush` (public) — this project
- `uerzer/pack-thieves` (private) — pack-ripping heist game, user called it "slop incomplete"
- `uerzer/funnel-machine` (private) — quiz funnel factory
- `uerzer/the-boys` (private)
- `uerzer/cartoon-series-pipeline` (public) — Unity cartoon pipeline

## What to tell Claude next
Focus on: (1) fixing models/collision, (2) completing onboarding, (3) setting up consumables + analytics, (4) content strategy for distribution. The game is built but untested and unpublished.
