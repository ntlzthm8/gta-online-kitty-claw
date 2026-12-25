# Gameplay test log

Status as of December 26, 2026. Counts were reported by the tester and are not an exported game statistic. Images of clothing unlock notifications were observed, but personal screenshots and local logs are not included.

## Results

| Target | Nominal preset W/D (ms) | Mode | Reported attempts / submissions | Result |
| --- | --- | --- | ---: | --- |
| Humpy | 453 / 2067 | 3×3 local scan | ~80 | Unlocked |
| Muffy | 261 / 3533 | Center | ~20 | Unlocked |
| Saki | 1748 / 3867 | Center | 27 | Unlocked |
| Poopie (F9 #4) | 1783 / 2333 | Winning mode not recorded | 69 | Unlocked; final Sent counter |
| Smokey | 2347 / 333 | Center, then 3×3 | 153 | Unlocked on local scan |
| Grindy | 4136 / 267 | Center | 57 | Unlocked |
| Princess Robot Bubblegum | 4250 / 2000 | Center and other attempts; winning mode not recorded | 337 | Unlocked |
| Shiny Wasabi Kitty | 6000 / 6000 | Full travel; earlier center and scan | 542 | Unlocked; ~142 after timing correction |
| Master Hentai | 3162 / 3267 | Center | 217 | Unlocked |

**Confirmed distinct unlocks: 9/9; approximately 1,502 reported submissions across all nine targets.** These totals include unsuccessful attempts on the successful targets and are not counts of valid RNG rolls.

## Target-specific observations

- Poopie: the claw appeared to contact Master Hentai while aiming at Poopie #4. Poopie was subsequently unlocked; the displayed cumulative Sent counter was 69. The exact winning attempt and mode are unknown. The alternate Poopie B preset was not independently validated.
- Smokey: 120 center attempts were unsuccessful. A switch to the 3×3 scan produced the unlock around the 32nd scan attempt; the reported overall total was 153.
- Princess Robot Bubblegum: at an earlier checkpoint there were 205 attempts, including 150 in center mode. The reported final total was 337.
- Wasabi: after 400+ attempts in center and scan modes, manual control appeared to reach farther than the automation. In a local experiment, holding W and D for 6000 ms each reached the physical stops and improved alignment. The tester subsequently reported a Wasabi clothing and arcade item unlock and a total of 542 attempts, estimating about 142 after the timing correction. The script now uses 6000/6000 ms as the default Wasabi preset and permits those durations in calibration. The split is approximate and no individual attempt log was exported.

## Lessons

- The earlier global sweep was inefficient and was also run while toy contact physics was not working.
- Repositioning the cabinet and leaving/re-entering the arcade restored visible toy reactions in the test session.
- The targeted presets were visibly close to the intended toys. Center mode worked for several targets; a local scan helped in other cases.
- Compare automated movement with manual movement, especially for edge targets. Nominal travel times may not reach the physical stop in actual gameplay.
- Do not interpret wiggle animations or the CSV sequence counter as proof of a valid RNG roll.
- These results are one person's gameplay observations, not a controlled statistical estimate of the win probability.

## Completion and next steps

All nine distinct plushie types are confirmed unlocked. Consider optional visual win detection later. No automatic win detection or background mode is currently implemented.
