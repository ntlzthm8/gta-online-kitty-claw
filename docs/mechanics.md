# Mechanics research

The targeting approach was derived from public third-party decompilation references; no Rockstar game code or assets are distributed here. This is behavioral analysis only. Decompiled builds are not original Rockstar source and may contain errors.

## Movement and positioning

The cabinet's movement logic has a nominal speed of approximately 0.15 game units/s, scaled by the game time step. Forward travel begins near Y = −0.097 and ends near Y = 0.54; rightward travel begins near X = −0.29 and ends near X = 0.29. This gives approximate nominal maximum durations of 4.25 s (W) and 3.87 s (D). Frame timing and physical state may change the observed result.

For each plushie, the initial placement and a model-specific grab offset were used to estimate W/D durations. For an edge target, holding the input longer than the nominal travel duration can ensure that the claw reaches its physical stop. The result is a starting point, not a measured live world position.

## Win conditions

The analyzed logic first checks physical contact with a valid visible plushie. It then compares a transformed claw grab point against the candidate object position; the 3D distance must be below 0.035 game units before the RNG check can occur. Toy movement by itself does not prove that the distance test passed.

The matching data archives define these default RNG range parameters:

| Category | Default range | Approximate chance per valid roll* |
| --- | ---: | ---: |
| Six common types | 50 | 2% |
| Shiny Wasabi Kitty | 100 | 1% |
| Princess Robot Bubblegum | 150 | 0.67% |
| Master Hentai | 200 | 0.5% |

*Assuming a uniform integer RNG with an exclusive upper bound. These are build defaults, not verified live server settings. The live tunables and probability of reaching a valid roll are unknown. No win is guaranteed after a fixed number of attempts.

## Physics

The initial coordinate of Wasabi is at or beyond the nominal movement limits, even before the model-specific offset is considered. Its live physical position can change. Community reports suggest that repositioning the cabinet and re-entering the arcade can resolve physics issues. In our gameplay session, the toys initially did not react to contact; after repositioning and re-entering, they did, and all nine distinct plushie types were subsequently won using the targeted script.

The nominal travel durations are estimates, not guaranteed effective input durations. During Wasabi testing, the tester reported that manual control reached farther than the published timing preset. A local experiment with W and D held for 6 s each reached both physical stops and improved alignment. The tester then won Wasabi after roughly 142 further attempts (542 total). This does not extend the game's geometric travel limits or imply that each attempt passed the distance check. The released Wasabi preset and input-duration caps now allow 6 s per axis; the other target presets are unchanged.

## Sources

- [Archived decompilation — cabinet script](https://github.com/root-cause/v-decompiled-scripts/blob/master/am_mp_arcade_claw_crane.c): placement (lines 5197–5228), capture (86599–86740), offsets (86783–86832), movement logic (86976–87246).
- [Archived decompilation — tunables](https://github.com/root-cause/v-decompiled-scripts/blob/master/tuneables_processing.c#L27396-L27399): named default RNG parameters.
- [Tessio — Legacy and Enhanced decompilation archive](https://github.com/Tessio/v-decompiled-scripts): independent cross-check of the capture logic and default tunable mapping.
- [Community report — arcade slot and physics workaround](https://www.reddit.com/r/gtaonline/comments/1ndo2h7/).

One other Enhanced archive had inconsistent global indices between its claw script and tunable table; it was not used as evidence for RNG values.
