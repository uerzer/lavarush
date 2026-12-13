# Lava Rush — Viral Roblox Oobby (Rojo + Luau)

Short, chaotic parkour rounds where lava rises and kills players who don't climb fast enough. Rounds last ~90s — perfect for TikTok / YouTube Shorts rage clips.

## Project layout

```
/lavarush
├── default.project.json          # Rojo project file
├── README.md                     # this file
└── src/
    ├── ServerScriptService/
    │   ├── Leaderstats.server.lua      # Wins / Best leaderboard
    │   ├── Lava.server.lua             # Rising lava + kill touch
    │   ├── Checkpoints.server.lua      # Touch checkpoint to set respawn
    │   ├── DisappearingPlatforms.server.lua  # Vanishing parkour blocks
    │   └── GameManager.server.lua      # 90s round loop + win awards
    ├── ReplicatedStorage/
    │   └── RoundEvent.remote.lua       # Server→client timer/announcements
    ├── StarterPlayer/
    │   └── StarterPlayerScripts/
    │       └── RoundUI.client.lua      # Timer + announce HUD
    └── Workspace/
        ├── Lava.part.lua               # The rising lava part
        ├── Checkpoints/                # folder of checkpoint parts
        ├── DisappearingPlatforms/      # folder of vanishing parts
        └── SpawnLocation.part.lua      # default spawn
```

## How to run

1. **Install Rojo** (if you haven't): `npm install -g rojo` or `cargo install rojo` (https://rojo.space).
2. **Open Roblox Studio** → create a new Baseplate place → place it in Play Solo / Edit mode.
3. **Link Rojo**: in Studio, open the Output window, run:
   ```
   rojo serve default.project.json
   ```
   Then in Studio, press the Rojo connect button (or use the Rojo plugin) to sync the tree into the place.
4. **Press Play** to test.

## Required Workspace parts (create manually in Studio if not using Rojo part files)

- **Lava** — Anchored Part, Neon material, red, at the bottom of your obby tower. CanCollide off.
- **Checkpoints** — a Folder named `Checkpoints` containing anchored parts players touch to set their respawn.
- **DisappearingPlatforms** — a Folder named `DisappearingPlatforms` containing parkour blocks that vanish after touch.
- **SpawnLocation** — default spawn at the bottom/start of the tower.

## Viral hooks already built in

- **Rising lava** — constant pressure, no camping.
- **90-second rounds** — short enough to replay and share.
- **Last survivor wins** + Wins leaderboard — encourages replay.
- **Disappearing platforms** — panic moments great for clips.
- **On-screen timer + announcements** — tension for viewers.

## Customize

Edit `ROUND_TIME` and `INTERMISSION` in `GameManager.server.lua` to speed up or slow down rounds. Tweak `SPEED` and `RISE_AMOUNT` in `Lava.server.lua` to change how fast the lava climbs.
