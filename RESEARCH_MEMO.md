# Lava Rush — Research Memo: Retention, Monetization, Viral Mechanics

## Top 5 Mechanics to Copy (from top Roblox obby/RNG games)

### 1. Skip Stage at Moment of Failure (highest-converting product)
Source: Tower of Hell, Barry's Prison Run, ROLearn obby case studies
- Sell "skip this stage" when a player fails the same jump 3–6 times
- Median obby developer product: ~50 Robux; 2/3 of obby stores sell stage skip
- Risk: players downvote if stages feel unfair rather than hard — keep difficulty fair

### 2. Checkpoint Saver (retention habit)
- Retains progress between sessions; turns one-off run into returning habit
- Works with your existing Checkpoints.server.lua — add a paid version that persists

### 3. Speed/Gravity Perks (completionist audience)
- 2x speed, gravity coils that trivialize hard sections
- Sell to completionists, not frustrated players
- Your SpeedBoost consumable already covers this

### 4. RNG Roll + Rebirth Loop (Slime RNG model)
- Roll for rare items (slimes/packs), deploy them, earn currency, upgrade luck
- Rebirth: reset progress for permanent multiplier — compounding retention
- Slime RNG: 538M visits, 195 players avg CCU, 14.8 min session, $640–$5,100/mo est
- Pack-ripping (Pack Thieves/your thumbnail): 0.3% secret drop, rare reveal hype

### 5. Invite-a-Friend Bonus (distribution hook)
- "Invite a friend for double rewards" — soft social prompt, not blocking
- Your Share button covers this — make it give in-game bonus when they accept

## Consumable Pricing Tiers (Robux)

| Product | Price (Robux) | Effect | When to Sell |
|---------|--------------|--------|--------------|
| Revive | 29 | Full health after lava death | Post-death screen |
| Speed Boost | 49 | 2x walkspeed for 60s | Before hard section |
| Extra Life | 79 | Survive one lava touch | Pre-round shop |
| Skip Stage | 50 | Bypass current obstacle | On repeated failure |
| Checkpoint Saver | 99 | Persist spawn between sessions | At checkpoint touch |

Slime RNG price range: R$9 to R$819,200 — wide ladder from impulse to whale. Start low (R$29–R$99), add expensive whales later.

## Onboarding Flow That Works (FTUE)

**Critical: first 60 seconds determine D1 retention.**

```
Spawn → immediate controllable moment → first success guaranteed → visual reward → first mission
```

For Lava Rush specifically:
1. Spawn in safe starter zone (not on lava tower)
2. Player moves/jumps within 10 seconds (no cutscene, no text wall)
3. First checkpoint touch = guaranteed success + visual confetti
4. Round starts after tutorial — player already knows the loop
5. End first session with something unfinished (next round teaser)

Your CinematicOnboarding.client.lua has a skip button and gray overlay — keep it under 30 seconds total, or players bounce. Roblox docs: "Lengthy, detailed tutorials are liable to bore users."

## Viral Mechanics for TikTok/YouTube Shorts

| Hook | Implementation |
|------|---------------|
| 0.3% secret drop | Pack-ripping reveal with glowing halo (your thumbnail concept) |
| Last survivor rage clip | 90s round, screen shake on death, crown on winner |
| Round timer pressure | <10s = timer pulses red, vignette tightens |
| Share button incentive | In-game bonus for inviting friend (double luck/next round) |
| Disappearing platforms | Panic moment = clip-worthy |

**Design rule:** Obby session length is short (9.6 min median, obby/platformer genre). That's a feature — short rounds = replayable = clip-friendly.

## D7 Retention Benchmarks

| D7 | Verdict |
|----|---------|
| <5% | Game broken — fix loop before promoting |
| 5–10% | Acceptable for obby |
| 10–20% | Decent, missing return reason |
| 20–30% | Good, algorithm-friendly |
| 30%+ | Strong |

Biggest D7 killer: poor FTUE. You have 30 seconds to convince a player to stay.

## What to Build Next (in order)

1. Fix collision + spawn height (legs sinking, no collision on assets)
2. Set Developer Product IDs in Consumables.server.lua (Revive 29, SpeedBoost 49, ExtraLife 79)
3. Trim CinematicOnboarding to <30 seconds total
4. Publish to Roblox → public → mobile test
5. Add daily reward (lowest-effort highest-retention feature)
6. Add skip-stage product at moment of failure

## Files to Reference
- `/Users/admin/lavarush/src/ServerScriptService/Consumables.server.lua` — set product IDs
- `/Users/admin/lavarush/src/ServerScriptService/GameManager.server.lua` — round loop, tutorial gate
- `/Users/admin/lavarush/src/StarterPlayer/StarterPlayerScripts/CinematicOnboarding.client.lua` — trim to <30s
- `/Users/admin/lavarush/src/Workspace/` — part files for collision fixes
- GitHub: `https://github.com/uerzer/lavarush`
