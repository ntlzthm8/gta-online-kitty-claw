# GTA Online · Kitty Claw

![AutoHotkey](https://img.shields.io/badge/AutoHotkey-v2-334455?logo=autohotkey&logoColor=white)
![Platform](https://img.shields.io/badge/platform-Windows-0078D4)
![Status](https://img.shields.io/badge/status-gameplay%20tested-2EA44F)

**Targeted keyboard automation for the Shiny Wasabi Kitty Claw arcade machine in GTA Online.**

[Русская документация](README.ru.md) · [Mechanics research](docs/mechanics.md) · [Test results](docs/testing.md)

Instead of sweeping the entire machine blindly, this script uses calculated movement timings for individual plushies. It sends ordinary keyboard input only; it does not read or modify game memory, inject code, change RNG or bypass game protections.

> **Important:** GTA Online's rules may restrict input automation. Use at your own discretion. This is an unofficial fan-made project, not affiliated with Rockstar Games.

## Quick start

1. Install [AutoHotkey v2](https://www.autohotkey.com/).
2. Download [KittyClaw_Targeted.ahk](KittyClaw_Targeted.ahk) using GitHub's file download button, or download the repository as a ZIP and extract it to a writable folder.
3. In GTA Online, place the claw machine in the first arcade slot near the restroom if possible. Exit the arcade and enter again, particularly if it is your spawn location.
4. Launch the script. Stand in front of the cabinet with the interaction prompt visible.
5. Press **F9** and select a plushie, then return focus to the game. Use **F5** for one test attempt.
6. Confirm the claw reaches the target and the toy reacts to contact. Press **F6** to run up to 50 attempts. Stop after a win using **F7**.

The script starts only when the foreground window belongs to a supported GTA V executable. Switching away from that window stops the active batch. It cannot run in the background.

## Controls

| Key | Action |
| --- | --- |
| F5 | One test attempt |
| F6 | Start a batch of 50 attempts; press again to stop |
| F7 | Stop and release the held key |
| F8 | Exit |
| F9 | Select a target |
| F10 | Toggle center / 3×3 local scan |
| F11 | Calibrate the selected target's W and D durations (milliseconds) |

## Target presets

These are starting estimates, not universal guaranteed positions. All nine distinct plushie types have now been unlocked in gameplay using the targeted script. These are nominal presets; see the test log for mode and count details.

| F9 ID | Plushie | W (ms) | D (ms) | Status |
| ---: | --- | ---: | ---: | --- |
| 1 | Humpy | 453 | 2067 | Won, local scan |
| 2 | Muffy | 261 | 3533 | Won, center |
| 3 | Saki | 1748 | 3867 | Won, center |
| 4 | Poopie A | 1783 | 2333 | Won; mode not recorded |
| 5 | Smokey | 2347 | 333 | Won, local scan |
| 6 | Grindy | 4136 | 267 | Won, center |
| 7 | Princess Robot Bubblegum | 4250 | 2000 | Won; final mode not recorded |
| 8 | Shiny Wasabi Kitty (edge) | 6000 | 6000 | Won, full travel |
| 9 | Master Hentai | 3162 | 3267 | Won, center |
| 10 | Poopie B | 2916 | 1533 | Alternate position |

## Gameplay results

**9/9 distinct plushie types unlocked.** Approximately 1,502 reported submissions across all nine targets, including unsuccessful attempts. This is one tester's reported gameplay data, not a measured drop rate. See the [complete test log](docs/testing.md).

For Wasabi, the tester observed that the published nominal durations could stop short of the manually reachable corner. Holding W/D for 6000 ms each reached both stops and improved alignment. The tester then won Wasabi after approximately 142 further attempts, 542 total. The released preset and calibration limits now support 6000 ms per axis. Use center mode for this target. If upgrading with an existing `KittyClaw.ini`, select target 8 and use F11 to set `6000,6000` if an earlier calibration is saved.

## Operating modes

- **Center (default):** repeat the selected W/D timing pair. Recommended as a starting point.
- **Local scan:** cycle through the center and eight surrounding points at ±75 ms per axis. Use this to account for small timing or position differences.

The claw moves forward (W), then right (D), then descends (Enter). The script allows six seconds after E, 350 ms between movement stages, and 18 seconds after Enter.

## Troubleshooting

| Symptom | What to check |
| --- | --- |
| Toy never moves when touched | Relocate cabinet to the first slot near the restroom; leave and re-enter the arcade, then make one test attempt. |
| Claw misses the toy | With F11, adjust W/D by 25–100 ms and test with F5. |
| Toy wiggles but does not drop | Contact does not guarantee a valid RNG roll. Repeat the attempt or try the local scan. |
| Shiny Wasabi Kitty is difficult to reach | Use the 6000/6000 ms preset in center mode; verify both physical stops. Its initial position may still require physical displacement. |
| Script stops when switching applications | Intended behavior: the game must stay in focus. |
| F6 does not start | Confirm GTA V is foreground and its process is GTA5.exe or GTA5_Enhanced.exe. |

## Local files

The following files are generated alongside the script and excluded from Git:

- `KittyClaw.ini` — selected target, mode, per-target timings and cumulative counts.
- `KittyClaw_attempts.csv` — timestamp, target, W/D timing and cumulative submitted input sequences.

The counter is not a verified in-game attempt or win counter. Victory detection is manual: check the clothing unlock, the arcade office plushie display or casino penthouse decorations.

## Current limitations

- No automatic win detection.
- No background operation or anti-cheat bypass.
- Actual win rates can vary with live game tunables, and physics may shift toy positions.
- All nine distinct plushie unlocks have been confirmed in one tester's gameplay; the alternate Poopie position has not been independently validated.

See [mechanics](docs/mechanics.md) and [testing](docs/testing.md) for the reasoning and observed results.
