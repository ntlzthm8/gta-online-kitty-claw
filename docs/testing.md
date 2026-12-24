# Gameplay test log

Status as of December 25, 2026. Counts were reported by the tester and are not an exported game statistic. Images of clothing unlock notifications were observed, but personal screenshots and local logs are not included.

## Results

| Target | Preset W/D (ms) | Mode | Attempts | Result |
| --- | --- | --- | ---: | --- |
| Humpy | 453 / 2067 | 3×3 local scan | ~80 | Clothing unlocked |
| Muffy | 261 / 3533 | Center | ~20 | Clothing unlocked |
| Saki | 1748 / 3867 | Center | 27 | Clothing unlocked |
| Poopie | 1783 / 2333 or 2916 / 1533 | Pending | — | Not yet confirmed |
| Smokey | 2347 / 333 | Pending | — | Not yet confirmed |
| Grindy | 4136 / 267 | Pending | — | Not yet confirmed |
| Princess Robot Bubblegum | 4250 / 2000 | Pending | — | Not yet confirmed |
| Shiny Wasabi Kitty | 4250 / 3867 | Pending | — | Not yet confirmed |
| Master Hentai | 3162 / 3267 | Pending | — | Not yet confirmed |

**Confirmed distinct unlocks: 3/9; approximately 127 attempts after the physics workaround.**

## Lessons

- The earlier global sweep was inefficient and was also run while toy contact physics was not working.
- Repositioning the cabinet and leaving/re-entering the arcade restored visible toy reactions in the test session.
- The targeted presets were visibly close to the intended toys. Center mode yielded Muffy and Saki without a local sweep.
- Do not interpret wiggle animations or the CSV sequence counter as proof of a valid RNG roll.
- These results are one person's gameplay observations, not a controlled statistical estimate of the win probability.

## Next tests

Verify the remaining six plushie types, log the settings that produce unlocks, then consider optional visual win detection. No automatic win detection or background mode is currently implemented.
