# Colorbee — Build Status

**Read this first in a new session.** It's the running record of what's built, what isn't, and what's next.
Update it at the end of every stage or significant change, and commit it with that work.

- **What to build:** [FRD.md](FRD.md) (behavior), decision log in FRD §23.
- **How to build it:** [../CLAUDE.md](../CLAUDE.md).
- **What it looks like:** [Design/](Design/) mockups.

_Last updated: 2026-12-17 · 898 core tests and 427 app tests passing (the overnight monkey of 2026-12-16, after the blurred-text fix, ran the full 8 hours, 19,432 pictures and 1,165,920 steps, and broke no rule, the fifth fully clean night; the overnight monkey of 2026-12-15 ran the full 8 hours, 15,143 pictures, with no crash or freeze; one real finding, fixed (Leah: "redraw sharp"), waiting for her hand test: Undo on Active Layer on a blurred text layer, then ⌘Z back past an older layer change, left the words over blurred pixels; they're now drawn sharp; its other finding, a settings-folder write, was my own app tests running alongside it; stage 37b started: Colorbee is renamed Colorbee Paint everywhere people see it, waiting for Leah's hand test; Leah answered Q37.4 to Q37.7 for stage 37b: free, renamed Colorbee Paint, support on GitHub Pages, US only, after the beta 9 checklist; the Undo on Active Layer fix for a deleted mask passed Leah's hand test 2026-12-15; the overnight monkey of 2026-12-14 ran the full 8 hours, 20,436 pictures and 1,226,160 steps, and broke no rule, the fourth fully clean night; the overnight monkey of 2026-12-08 ran the full 8 hours, 19,876 pictures, with no crash or freeze; its two findings were the monkey's own, a refused edit of turned text and an undo and redo of Duplicate Page in one burst, fixed; the overnight monkey after the fix ran the full 8 hours, 20,223 pictures and 1,213,380 steps, and broke no rule, the third fully clean night; the overnight monkey of 2026-12-07 found a crash, fixed: Undo on Active Layer on Delete Mask or Apply Mask after an older resize, crop or turn left the mask the wrong size once ⌘Z went back past it; it now refuses that case (Leah, FRD §23 2026-12-07); the overnight monkey of 2026-12-06 ran the full 8 hours, 17,146 pictures, with no crash or freeze; its one finding was the monkey's own, a slow Remove fill outlasting its wait, fixed; the overnight monkey of 2026-12-04 ran the full 8 hours, 20,656 pictures, with no crash or freeze; its one finding was the monkey's own, the empty Clipboard History folder made after beta 9 moved Leah's settings into its sandbox, fixed; beta 0.9.0 (9) tagged `v0.9.0-beta.9` (Leah), the first sandboxed beta; stage 37a built: betas are sandboxed, settings move into the sandbox on first launch, a project keeps a bookmark back to its picture's file across relaunches, `make sandbox-check` passes all 7 of its checks inside the sandbox, and a help section on "Not Opened"; its hand test waits for beta 9; the daytime monkey of 2026-12-03 ran the full 8 hours, 6,533 pictures and 391,980 steps with no crash or freeze; its one finding, history scratch files left open, was the test run's own: XCTest never empties the autorelease pool the monkey runs in, so AppKit kept some canvas views; held pictures now give up their histories, and a 20-minute check (739 pictures) broke no rule with 0 scratch files open; every hand test waiting passed (Leah, 2026-12-03), so stage 37, the Mac App Store, is next: every build sandboxed, Developer ID betas stop once Colorbee is on the store, and a week of everyday use on the sandboxed build plus the hand-test checklist before 37b (Leah, FRD §23 2026-12-03); the overnight monkey of 2026-12-02 ran the full 8 hours, 14,198 pictures and 851,880 steps, and broke no rule, the second fully clean night; the daytime monkey of 2026-12-02 ran the full 8 hours, 7,269 pictures and 436,140 steps with no crash or freeze and no Colorbee bug; Leah's own Colorbee changed a preference and Clipboard History, which the monkey then reported after every episode and so stopped checking open files and the network; it now reports such a change once and keeps checking; one files-left-open finding, 1 over its limit, couldn't be traced, so that finding now lists the files; the overnight monkey of 2026-12-01 ran the full 8 hours, 17,232 pictures and 1,033,895 steps with no crash or freeze; its one finding was the monkey's own: its Pixelate check treated a thin lasso's separate pieces as one, though Batch Redact pixelates each piece by itself, fixed; the overnight monkey of 2026-11-30 ran the full 8 hours, 17,629 pictures and 1,057,716 steps with no crash or freeze; one finding was another copy of Colorbee saving its tool settings, and one a borderline Adjust Photo screen check on very steep settings, now allowed for; the overnight monkey of 2026-11-29 ran the full 8 hours, 14,860 pictures and 891,600 steps, and broke no rule, the first fully clean night; the overnight monkey of 2026-11-27 ran the full 8 hours, 6,736 pictures and 404,111 steps with no crash or freeze; two findings were Leah's own Colorbee changing its settings while it ran, and one was the monkey's: ⌘Z inside a burst of input before pixels were lifted, which its float record didn't allow for, fixed; the monkey run started 2026-11-26 got about 3 h 15 min before a power outage put the Mac to sleep, with no crash or freeze; its one finding was the monkey's own: Merge Adjustment wasn't on its list of merges, fixed; beta 0.9.0 (8) tagged `v0.9.0-beta.8` (Leah); the overnight monkey of 2026-11-26 ran the full 8 hours, 17,335 pictures and 1,040,100 steps with no crash or freeze, the third such night; its one finding was the monkey's own: ⌘Z inside a burst of input undid steps from before it, which its undo record didn't allow for, fixed; the overnight monkey of 2026-11-25 ran the full 8 hours, 8,396 pictures and 503,760 steps with no crash or freeze; its one finding was the monkey's own: its memory allowance missed a Drop Shadow that grew the picture just before the end's undo and redo of everything, fixed; the full 8-hour monkey of 2026-11-24 ran clean, 16,984 pictures and 1,018,981 steps with no crash or freeze; of its three findings one was real, a renamed layer's mask keeping redacted words in its hidden name, fixed: every redaction names a covered layer's mask after the layer (Leah, FRD §23 2026-11-25); two were the monkey's mistakes, fixed, and a 10-minute check broke no rule; the second overnight monkey of 2026-11-24 froze after 54 min on a damaged HEIC that Apple's decoder loops on forever; reading a picture now gives up after 10 seconds and says it may be damaged (Leah, FRD §23 2026-11-24); the overnight monkey of 2026-11-24 broke no rule for 4 h 15 min, then found a crash: Shift-dragging a handle of a shape with no width or height divided by zero; fixed, such a box stretches freely (Leah, FRD §23 2026-11-24); the overnight monkey of 2026-11-22 triaged: 20 findings, all replayed; fixed a small callout with a thick outline vanishing, a drag whose mouse-up was lost leaving a selection move off the undo list, and a drag carrying over to a page ⇧⌘Z brought back; Align and Distribute allowed on a layer with transparent pixels locked (Leah, FRD §23 2026-11-23); 15 were the monkey's own mistakes, from 6 causes, fixed; a 10-minute monkey then found one more of its own, Esc after two nudges made in one burst of input, fixed, and the next 10 minutes broke no rule; the overnight monkey of 2026-11-23 found a crash, fixed (Luminance and Color Range read the layer in the background while a flip freed it; they now read a copy), an outline as thick as a square box drawing nothing, fixed (it fills the shape, inside the box; Leah, FRD §23 2026-11-24), and two monkey mistakes, fixed; the monkey's second hardening round: Trim, Revert Layer, drops, History panel jumps, wand, lasso, badges, Measure, Eyedropper, open-object handles, Copy Text and several subjects; Before/After ends a drag under way, and Leah's four other monkey answers recorded in FRD §23; the monkey hardened for the App Store: raw input, damaged files, hygiene, saving, leaks, limits, four new rules and a Release run, [Review/monkey-hardening.md](Review/monkey-hardening.md); the build has no warnings again: opening files is marked as main-thread work, and noting a saved file's name may run off it; stage 36 passed Leah's hand test 2026-11-21: Settings ▸ General ▸ Make Colorbee the default for, eight checkboxes from JPEG to PDF, macOS asks before each change and Keep is no error; the Mac App Store planned as stage 37; stage 35 passed Leah's hand test 2026-11-21: curved text, a Curve slider for one smooth arc; review round 13 fixed and passed Leah's hand test 2026-11-21: the original file is never written with a project, a faded or blank picture, Batch Redact refuses a piece off the picture, the tool settings file can't crash Colorbee, Esc mid hand drag is its own step ([Review/RESULTS.md](Review/RESULTS.md)); stage 34 passed Leah's hand test 2026-11-21; stage 34c: a picture goes back to its file once it's one plain layer again, and new windows start with the tool settings last used; stage 34b: Esc on floating pixels goes back to before the lift or paste, placed text keeps your layer active, hidden layers refuse pixel changes, Batch Redact needs a selection, a 5-minute monkey run with Esc broke no rule; stage 34a: Adjust Photo's own undo, and Esc asks before discarding; usability review planned as stage 34; Straighten no longer crashes on a picture with a layer mask; the monkey checks PNG and PDF exports and drives effect dialogs, racing them; known-good pictures for Adjust Photo; the screen blurs as the export does, so strong Adjust Photo settings look the same on screen and exported; the monkey builds whole random Adjust Photo settings, applies the dialog on selections and checks screen against export; a blur inside a selection keeps a flat color flat; the monkey's memory rule allows for a picture that just shrank; pixel commands with new text still open are refused; monkey audit: redactions proven to cover, larger pictures, shapes and text left open; AH 4, 5, 7: stricter monkey rules for background saves, redactions and Forget History; AH 2: the monkey checks undo exactly on every page; menu tidy-up: adjustment layers grouped, New Snapshot moved, subject commands in the layer right-click menu; review round 12, session AF's three fixes; untangling ignores cut-off subjects; Refine Edge; subject outlines, untangling, Shift-click and the wand's Object mode; a redaction deletes History Snapshots, after asking; review round 11, tiers 1, 2 and 4 done; stage 31 passed Leah's test); the full `make perf` passed 2026-11-01 (20 tests in 52 s; the 8000 × 8000 soak's slowest step Flatten 0.63 s, history 334 MB in memory)_

## Waiting for Leah's tests

Each link jumps to that test's numbered steps. When a test passes, its line comes off this list.

- [Undo on Active Layer and blurred text](#test-undo-on-active-layer-and-blurred-text), in a `make run` build
- [The rename to Colorbee Paint](#test-the-rename-to-colorbee-paint), in a `make run` build
- [Stage 37a: the sandboxed beta 9](#test-stage-37a-the-sandboxed-beta-9), once beta 9 is installed, plus a week of everyday use on it (Q37.3)

---

## Working agreements with Leah

- Leah is the PM and only user; Claude is the only engineer. Functional decisions are hers: ask, then record the answer in FRD §23.
- **Full scope.** Never propose cutting features to save time. Colorbee is a paint program first; no mind-mapping or structured-diagram features.
- **Say the recommended model and effort before each stage** (Opus throughout; high for design-heavy work, medium for routine UI).
- Log any behavior choices Claude makes on its own in FRD §23, phrased "veto any".
- **Waterfall, internal testing first** (Leah, 2026-10-28): no betas along the way. The next beta is cut only when every stage is built and Leah has tested all of it ("fully done and buttoned up"). Don't suggest a beta before then.
- Prefer plain explanations. Leah tests features by hand and reports back; give her a short "please try" list after each stage.
- **Keep "Waiting for Leah's tests" at the top current:** add each new test there with a link to its steps (a `### Test: …` heading), and remove it when it passes. Also give Leah the steps in chat; the file is long.
- Work locally (no cloud sessions: the build needs macOS and Xcode). The repo is public on GitHub at github.com/ohrealleah-lab/Colorbee so employers can see it: keep commits and docs presentable, never commit secrets or personal data, and push after each commit.

## Build order progress (FRD §20)

| Stage | Status | Notes |
|---|---|---|
| 1. Walking skeleton | ✅ Done | Canvas, brush, undo, paste, PNG, benchmark |
| 2. Core model | ✅ Done | Selections, floating selection, history with disk spill, pixel grid |
| 3a. Everyday tools | ✅ Done | Pencil, marker, eraser and color eraser, fill, eyedropper, lasso, blur, pixelate, formats |
| 3b. Editable objects | ✅ Done | Crop, resize handles, 5 shapes plus arrow, text tool |
| 4. Redaction | ✅ Done | Magic wand, batch redact, Auto-Redact, Before/After, export presets |
| 5a. Full toolset (routine) | ✅ Done | All 23 shapes plus rotation, gradient, rotate/flip, symmetry, measure, adjustments, sharpen, D key |
| 5b. Full toolset (hard) | ✅ Done | 6 brushes, pressure, textured shape styles, Resize/Skew |
| 5c. Interface (mockup look) | ✅ Done | Glass toolbar, palette bar with wells and custom colors, status bar with zoom slider, Magnifier |
| 6a. Layers | ✅ Done | Layers panel, Layer menu, 17 blend modes, lock, opacity, merges, Copy Merged |
| 6b. Adjustment layers, per-layer undo, .colorproj | ✅ Done | Adjustments panel, Undo on Active Layer, Revert Layer, .colorproj |
| 7a. Integration: canvas, clipboard, history, sharing | ✅ Done | Medium |
| 7b. Palettes, text styles, Settings, Finder | ✅ Done | Medium |
| 7c. Shortcut editor | ✅ Done | **High** |
| 8. Hardening | ✅ Done | Medium |
| 9. Photo editing | ✅ Done | High |
| 10a. Pages | ✅ Done | High |
| 10b. PDF output, Auto-Redact on every page | ✅ Done | High |
| 11. Import from iPhone or iPad | ❌ Removed 2026-10-19 (Leah): struck from the FRD, app code deleted | — |
| 12. RAW photos | ✅ Done | High |
| 13a. Copy Text, Step Badges, Redact Brush | ✅ Done; all passed Leah's tests 2026-10-10 | Medium |
| 13b. Match Surroundings: trial build, then Remove and Spot Heal | ✅ Done; passed Leah's tests 2026-10-10 (Remove for simple backgrounds; Clone Stamp for busy spots) | **High** |
| 13c. Clone Stamp, local brushes, Remove Red-Eye | ✅ Done; passed Leah's tests 2026-10-10 | Medium |
| 13d. Soft selections (feather) | ✅ Done; passed Leah's test 2026-10-10 | **High** |
| Only the layer below (adjustment clipping) | ✅ Done; passed Leah's test 2026-10-10 | High |
| 14 · 1a. Adjust Photo groundwork (FR-9.7 rule) | ✅ Done; passed Leah's test 2026-10-27 | High |
| 14 · 1b. Whites and the white-balance eyedropper (FR-9.7 item 1) | ✅ Done; passed Leah's test 2026-10-28 | High |
| 14 · 2. Same as Last, and copy and paste settings | ✅ Done; passed Leah's test 2026-10-28 | High |
| 14 · 3. Texture and Dehaze | ✅ Done; passed Leah's test 2026-10-28 | High |
| 14 · 4. Color Mixer and Black & White | ✅ Done; passed Leah's test 2026-10-28 | High |
| 14 · 5. Color Grading | ✅ Done; passed Leah's test 2026-10-28 | High |
| 14 · 6. Point Color | ✅ Done; passed Leah's test 2026-10-28 | High |
| 14 · 7. Expand, Contract and Smooth | ✅ Done; passed Leah's test 2026-10-28 | High |
| 14 · 8. Paste in Place | ✅ Done; passed Leah's test 2026-10-28 | Medium |
| 14 · 9. Color Range and Luminance Range | ✅ Done; passed Leah's test 2026-10-28 | High |
| 14 · 10. Graduated selection | ✅ Done; passed Leah's test 2026-10-28 | High |
| 14 · 11. .cube looks | ✅ Done; passed Leah's test 2026-10-28 | High |
| 14 · 12. History Snapshots | ✅ Done; passed Leah's test 2026-10-28 | High |
| 14 · 13. Sharpening and Noise Reduction in detail | ✅ Done; passed Leah's test 2026-10-28 | High |
| 14 · 14. Vignette and Grain | ✅ Done; passed Leah's test 2026-10-28 | Medium |
| 14 · 15. Tone curve and clipping warnings | ✅ Done; passed Leah's test 2026-10-28 | High |
| 14 · 16. Drag on the picture to adjust | ✅ Done; passed Leah's test 2026-10-28 | High |
| 14 · 17. Photo geometry | ✅ Done; passed Leah's test 2026-10-28 | Medium |
| 14 · 18a. Trim | ✅ Done; passed Leah's test 2026-10-28 | Medium |
| 14 · 18b. Canvas Size anchor | ✅ Done; passed Leah's test 2026-10-28 | Medium |
| 14 · 19. Export: color space and Limit file size | ✅ Done; passed Leah's test 2026-10-28 | High |
| 14 · 20. Color readout and Eyedropper sample size | ✅ Done; passed Leah's test 2026-10-28 | Medium |
| 14 · 21. Auto-redact faces | ✅ Done; passed Leah's test 2026-10-28 | High |
| 14 · 22. Select All Layers, isolate a layer, Stamp Visible | ✅ Done; passed Leah's test 2026-10-29 | Medium |
| 14 · 23. Lock transparent pixels | ✅ Done; passed Leah's test 2026-10-29 | High |
| 14 · 24. Align and Distribute | ✅ Done; passed Leah's test 2026-10-29 | High |
| 14 · 25. Layer groups 1: groups in the document | ✅ Done; passed Leah's test 2026-10-30 | High |
| 14 · 26. Layer groups 2: working with groups | ✅ Done; passed Leah's test 2026-10-30 | High |
| 14 · 27. Layer masks 1: pixel layers | ✅ Done; passed Leah's test 2026-10-31 | High |
| 14 · 28a. Layer masks 2: adjustment layers, mask tools | ✅ Done; passed Leah's test 2026-10-31 | High |
| 14 · 28b. Masks on groups, clipping for pixel layers | ✅ Done; passed Leah's test 2026-10-31 | High |
| 14 · 29. Re-editable text 1: text layers | ✅ Done; passed Leah's test 2026-10-31 | High |
| 14 · 30. Re-editable text 2: when text becomes pixels | ✅ Done; passed Leah's test 2026-10-31 | High |
| 14 · 31. Stroke smoothing | ✅ Done; passed Leah's test 2026-10-31 ("feels great") | High |
| 14 · 32. Overnight monkey test | Built 2026-10-31. Full 8 hours with every new rule passed 2026-11-11 apart from two borderline screen checks, since allowed for. 8-hour runs on 2026-11-01 (12 rules broken, since fixed) and 2026-11-02 (1, fixed). Audited 2026-11-09 ([Review/monkey-gaps.md](Review/monkey-gaps.md)). Hardened for the App Store 2026-11-21 ([Review/monkey-hardening.md](Review/monkey-hardening.md)): raw input through the canvas view, damaged and unusual files, preferences, disk and network hygiene, saving through the document, leaks, limits, new rules (marked edited, snapshots, locks, references) and `make monkey-release`. 2 h 48 min with the newest rules that day (stopped by an app relaunch; 554,609 steps) found the open-text bug, fixed. The full 8 hours that night (40,938 pictures, 2,456,244 steps) found the speckled blur, fixed, and one false alarm in the monkey's memory rule, fixed. The 8 hours on 2026-11-22 stopped at its 20-finding limit after 1 h 51 min (3,587 pictures): 4 real bugs from 3 causes, 1 question for Leah (Align with transparent pixels locked) and 15 of the monkey's own mistakes from 6 causes, all fixed 2026-11-23. A 10-minute check then found one more monkey mistake (it guessed the wrong step for where floating began when one burst of input made several steps), fixed; the next 10 minutes (126 pictures) broke no rule. The 8 hours on 2026-11-23 stopped after 2 h 40 min (4,450 pictures) on a crash in the Luminance Range preview; it and an outline drawing nothing on a small square were fixed 2026-11-24, with two monkey mistakes. The 8 hours on 2026-11-24 broke no rule for 4 h 15 min, then crashed on Shift-dragging a handle of a shape with no width, fixed the same day. The next 8 hours froze after 54 min on a damaged HEIC (Apple's decoder loops forever on it), and sat stuck until stopped; reading a picture now gives up after 10 seconds. The full 8 hours that night ran clean (16,984 pictures, 1,018,981 steps, no crash or freeze): a renamed layer's mask kept redacted words in its hidden name, fixed 2026-11-25, and two monkey mistakes, fixed; a 10-minute check then (275 pictures) broke no rule. The 8 hours on 2026-11-25 (8,396 pictures, 503,760 steps) found no Colorbee bug: one monkey mistake, its memory allowance measured the picture only before each step, so it missed a Drop Shadow that grew it just before the end's undo and redo of everything; fixed, and a 10-minute check (288 pictures) broke no rule. The 8 hours on 2026-11-26 (17,335 pictures, 1,040,100 steps) found no Colorbee bug: one monkey mistake, ⌘Z inside a burst of input undid steps from before it and its undo record didn't allow for that; fixed, and a 10-minute check (273 pictures) broke no rule. The run started 2026-11-26 ran only about 3 h 15 min (a power outage left the Mac on battery and it slept; 3,336 pictures, 200,153 steps) with no crash or freeze: one monkey mistake, it didn't count Merge Adjustment as a merge, which may paint into a layer's locked clear area like Merge Down; fixed, and the seed replays clean. The 8 hours on 2026-11-27 (6,736 pictures, 404,111 steps) found no Colorbee bug and no crash or freeze: two findings were Leah's own Colorbee writing its Clipboard History and Open panel folder around noon (they replay clean), and one monkey mistake, ⌘Z inside a burst of input undid a step from before it, so pixels lifted later in the burst didn't float from the picture before the burst; fixed, the seed replays clean. The 8 hours on 2026-11-29 (14,860 pictures, 891,600 steps, about 25 minutes of it asleep with the lid shut) broke no rule: the first fully clean night. The 8 hours on 2026-11-30 (17,629 pictures, 1,057,716 steps) found no Colorbee bug and no crash or freeze: one finding was another copy of Colorbee saving its tool settings (it replays clean), and one a borderline screen check, a Point Color over Warmth moving one level by 14 and the screen's color table landing 1.53 levels off on average against 1.5; very steep settings (10 or more) now allow 2, fixed, the seed replays clean. The 8 hours on 2026-12-01 (17,232 pictures, 1,033,895 steps) found no Colorbee bug and no crash or freeze: one monkey mistake, its Pixelate check grouped blocks across a thin lasso's separate pieces, though Batch Redact pixelates each piece by itself (AC-8); fixed, the seed replays clean. The 8 hours on 2026-12-02, in the daytime (7,269 pictures, 436,140 steps), found no Colorbee bug and no crash or freeze: Leah's own Colorbee changed a preference and Clipboard History around 11 AM, and the monkey then reported that after every episode and skipped its open-files and network checks for the rest of the run; it now reports such a change once and watches from the new settings. One files-left-open finding (117 against 116, once, not again) couldn't be traced; that finding now lists the files by folder. The 8 hours that night (14,198 pictures, 851,880 steps) broke no rule: the second fully clean night, with the open-files and network checks running all night. The 8 hours on 2026-12-03, in the daytime (6,533 pictures, 391,980 steps), had no crash or freeze; one finding, seen 2,185 times: history scratch files left open, 265 against 7 at the start, 258 of them `colorbee-history-….bin` in the temporary folder. 883 episodes (one in seven, against one in eleven the night before) left their editor held, each with its scratch file open. Traced 2026-12-03 with `leaks --traceTree`: they are never let go, because AppKit autoreleases the canvas view in many steps and XCTest's wait, which the monkey runs inside, never empties its autorelease pool; Colorbee's own event loop does after every event. The monkey now clears a held picture's histories after its episode, closing their scratch files, and its report ends with a "Held pictures" section; a 20-minute check (739 pictures, 44,340 steps) broke no rule, 53 held and 0 scratch files open. The overnight run of 2026-12-04 ran the full 8 hours (20,656 pictures, 1,239,360 steps) with no crash or freeze; its one finding was the monkey's own: beta 9's first launch had moved Leah's settings folder into its sandbox, so Clipboard History's first use made a new empty folder in the old place, read as the monkey writing. The monkey now lets Clipboard History make its folder before its "before" snapshot, and the "Held pictures" list leaves out steps too rare to mean anything (Leah, FRD §23 2026-12-05). The 8 hours on 2026-12-06 (Leah's run; 17,146 pictures, 1,028,758 steps) had no crash or freeze; one finding, the monkey's own: a Remove fill over most of a picture took longer than the monkey's 10-second wait after raw input, so its step landed inside the next step, an Auto-Redact, whose Apply rightly refused (the picture changed after it was read). The monkey now waits up to a minute for a fill (Leah, FRD §23 2026-12-06). The night of 2026-12-07 found a real crash after 1 h 35 min (seed 1796679468): Undo on Active Layer on Delete Mask, after an older Canvas Size, then ⌘Z back past the resize left the mask the wrong size. Fixed: Undo on Active Layer refuses that case (Leah, FRD §23 2026-12-07). The 8 hours after the fix, overnight 2026-12-07 to 12-08 (20,223 pictures, 1,213,380 steps), broke no rule: the third fully clean night. The 8 hours on 2026-12-08 (19,876 pictures, 1,192,511 steps) had no crash or freeze; both findings were the monkey's own: it took a box already open for a turned text layer whose edit Colorbee rightly refused, and it read an undo and its redo of Duplicate Page in one burst as a mark with nothing changed, though the two cancel out. Both fixed (Leah, FRD §23 2026-12-09); the seeds replay clean. The 8 hours on 2026-12-14 (20,436 pictures, 1,226,160 steps) broke no rule: the fourth fully clean night ; 2026-12-15 (15,143 pictures, 908,580 steps), no crash or freeze: a settings-folder write that didn't come back on replay (my app tests ran in a second checkout during it), and one real finding, fixed: Undo on Active Layer on a blurred text layer, then ⌘Z back past an older layer change, left the layer's words over blurred pixels; they're now drawn sharp (Leah); 2026-12-16 (19,432 pictures, 1,165,920 steps) broke no rule: the fifth fully clean night | High |
| 14 · 33. Code reviews (Leah, 2026-10-31) | Round 10 done, fixed, and passed Leah's test 2026-10-31 ([Review/RESULTS.md](Review/RESULTS.md)); the stricter monkey's new reports are being sorted | High |
| 14 · 33b. Review round 11: refactoring and reuse (Leah, 2026-10-31) | Tiers 1, 2 and 4 done 2026-11-01 (the rest of tier 4 left as not worth the churn; R5, AB 5 and AD 8 with Leah / tier 3). The monkey after tier 1 found 5 older bugs, fixed; 5 minutes after tier 2 found none ([Review/RANKED-12.md](Review/RANKED-12.md)) | High |
| 14 · 33c. Review round 12: refactors checked, subjects, redaction safety (Leah, 2026-11-02) | Sessions AF, AG, AH done ([Review/PLAN-13.md](Review/PLAN-13.md)). Fixed and passed Leah's tests 2026-11-02: AF's three, and tier 1 (AH 1, AG 1, AG 2), plus AH 3 and AH 8. AH 2 fixed 2026-11-07: the monkey keeps an undo line per page, so episodes with pages check undo and redo exactly again (a self-test proves it catches a wrong picture after another page was shown). AH 4, 5 and 7 fixed 2026-11-08: background saves now encode while the next steps edit; after a redaction every page it changed is checked for snapshots, Cancel is answered sometimes and must change nothing, and the monkey's words include an email and an IP address so Auto-Redact finds something; Forget History also checks page undo and Before/After's As Opened. A 5-minute monkey (615 pictures) broke no rule. The rest (AG 3 to 7, AH 6) set aside by Leah 2026-11-08 as not worth doing; seven `ImageDocument.swift` Release warnings left on purpose | High |
| 14 · 34. Usability review fixes (Leah, 2026-11-20) | 34a built 2026-11-20 (Adjust Photo: ⌘Z and ⇧⌘Z inside the panel, `PhotoPanelSteps`; Esc asks before discarding). 34b built 2026-11-20 (`SelectionActions.cancelFloating`, `Canvas.isHidden`, `Editor.pressEscape`; the monkey presses Esc). 34c built 2026-11-20 (`OriginalFile`, `ImageDocument.followLayers`, `ToolSettings` and `ToolSettingsStore`). All three passed Leah's hand test together on 2026-11-21; code review round 13 next ([Review/PLAN-14.md](Review/PLAN-14.md)) ([Development-Plan.md](Development-Plan.md), stage 34) | High (34c medium) |
| 14 · 33d. Review round 13: stage 34 (Leah, 2026-11-21) | Sessions AI, AJ, AK done ([Review/PLAN-14.md](Review/PLAN-14.md)). 19 fixed, 2 left, 1 hand check ([Review/RESULTS.md](Review/RESULTS.md)); passed Leah's hand test 2026-11-21 | High |
| 15 · 35. Curved text (Leah, 2026-11-21) | ✅ Done; passed Leah's hand test 2026-11-21. Curve slider in the Text options bar (−100 to 100, ±100 a half circle), one smooth arc, lines nested like rainbow bands; underline, strikethrough and Opaque follow the curve; an Editable text layer keeps its curve and reopens with it (`TextArc`, `TextRenderer+Curve.swift`, FRD FR-6.4) | High |
| 16 · 36. Make Colorbee the default for (Leah, 2026-11-21) | ✅ Done; passed Leah's hand test 2026-11-21. Settings ▸ General: checkboxes for JPEG, PNG, HEIC and HEIF, TIFF, GIF, BMP, WebP and PDF, and Check All; unchecking goes back to the app used before, or Preview; macOS asks before each change and Keep is quietly left as it was (`DefaultApps.swift`, FRD FR-14.3) | Medium |
| 16 · 37. Mac App Store (Leah, 2026-11-21) | 37a built 2026-12-03: every copy Leah uses is sandboxed (`Colorbee.entitlements`: user-selected files, app-scope bookmarks, print; `make beta` refuses an unsandboxed build); test builds stay unsandboxed (Leah, 2026-12-03). `container-migration.plist` moves the settings folder and preferences into the sandbox on first launch. A picture that became a project keeps a security-scoped bookmark to its file, so it can go back to it after a relaunch (`ImageDocument`). `make sandbox-check` (`SandboxCheck.swift`, `Scripts/sandbox-check.sh`) builds a throwaway sandboxed copy and checks settings, scratch files, history on disk, help, text recognition, going back to a file and saving into it, and bookmarks: all 7 pass. Help: Troubleshooting ▸ "Not Opened". 37b started 2026-12-15 (only Submit waits for the beta 9 checklist): renamed Colorbee Paint everywhere people see it (menus, messages, Help, Finder's kinds, the beta note; the bundle ID, file extensions and settings folder stay); the help picture of the app menu still needs taking again. The listing, the support page and the privacy policy are drafted in [AppStore/Listing.md](AppStore/Listing.md) and `Docs/AppStore/site/`, for Leah to edit; not yet published (they wait for the support email and the copyright name). Next: `make appstore`. 37b answers: free, renamed Colorbee Paint in the app too, GitHub Pages with a Colorbee email, English in the US only (Leah, FRD §23 2026-12-15); no TestFlight, version 1.0 (Leah, FRD §23 2026-12-15) | High |
| Help (FR-14.6) | ✅ Done; Leah read the whole book 2026-10-19. Phases 1–3 passed (all eight task guides; Leah, 2026-10-11). Phase 4 passed (the reference; Leah, 2026-10-11). Phase 5 passed (the ? buttons; Leah, 2026-10-17). Window, toolbar, palette bar and shortcuts pictures retaken 2026-10-16 to 10-17. Phase 6 passed (accuracy review M and Q, all fixed; Leah, 2026-10-19) | Medium (phase 6 high; review plan: `Docs/Review/PLAN-6.md`, sessions M and Q) |

## What's built

**Lightroom-style photo editing (FR-9.7, `Docs/Development-Plan.md`)**
- Stage 1a (2026-10-27): saved filters live in `Photo Filters.json`, copied once from `Filters.json`, which beta 7 keeps
  using. Test builds keep theirs in Application Support ▸ Colorbee Test Builds (`SettingsFolder.swift`; betas are marked
  by `COLORBEE_BETA` in `Scripts/make-beta.sh`); `make test` keeps them in memory. Unknown sliders and filter steps
  are skipped instead of losing the whole adjustment or filter, and sliders added from now on go under `added`, beside
  the list beta 7 reads. Filters hold the vignette (applied after all the colors, in exports and in the shader) and
  keep the rest of an Adjust Photo step with Sharpness instead of dropping it. Adjust Photo's Light, Color and Detail
  sections fold, remembered app-wide. Fixtures from before the change: `TestImages/Photo Editing/`.
- Stage 1b (2026-10-27): a Whites slider (saved under `added`; a brightness-weighted white point), set by Auto when the
  brightest parts fall short of white. The white-balance eyedropper beside Warmth (`Editor.whiteBalancePick`,
  `PhotoEdit.neutralizing`) takes one click: in the panel it reads the active layer before Adjust Photo; for an Adjust
  Photo layer, the layers below (`Canvas.patchAsShown`). Auto's slider list is one shared list
  (`PhotoAdjustments.autoSliders`).
- Stage 2 (2026-10-27): Adjustments ▸ Adjust Photo: Same as Last, Copy Photo Settings, Paste Photo Settings and Paste
  Photo Settings as Adjustment Layer, plus Copy and Paste in the panel (`PhotoSettingsStore`: the last settings kept
  in the settings folder, the copied ones in memory; never the Mac clipboard).
- Stage 3 (2026-10-27): Dehaze (an even veil of light gray taken off or laid on, per pixel, in the color table and
  in filters) and Texture (detail against a 3 px blur; one more blurred copy in `Renderer`). Both saved under `added`.
- Stage 4 (2026-10-27): the Color Mixer (`ColorMixer.swift`: hue, saturation and luminance for eight ranges, and
  Black & White with its mix), saved as `mixer` beside the sliders, in filters, scaled by Intensity. Adjust Photo
  layers with one use a 65-point color table (`ColorLookup.fineSize`), built on all cores.
- Stage 5 (2026-10-27): Color Grading (`ColorGrading.swift`: Shadows, Midtones, Highlights and Global wheels with
  Luminance, Blending and Balance), saved as `grading`, in filters (strength scaled, hue kept); the `ColorWheel`
  control.
- Stage 6 (2026-10-27): Point Color (`PointColors.swift`: up to eight picked colors, each with hue, saturation,
  luminance and Range), saved as `pointColors`; one pick mode for both eyedroppers (`Editor.picturePick`).
- Stage 7 (2026-10-28): Edit ▸ Modify Selection ▸ Expand…, Contract… and Smooth… (`SelectionMask+Modify.swift`), sharing
  Feather's sheet (`Editor.selectionChange`, `SelectionModification`). Hard edges use a distance map (about 0.2 s at
  any radius on 8000 × 8000); soft edges take the most or least over a round area built from rectangles (vImage),
  seconds at 100 px on a huge soft selection, in the background. OK waits for the result rather than blocking.
- Stage 8 (2026-10-28): Edit ▸ Paste in Place (⌥⇧⌘V). Copy writes where the pixels came from as a private
  clipboard type (`ClipboardImage.placeType`, "x,y"); copying anywhere else clears it. `Editor.paste(_:inPlaceAt:)`.
- Stage 9 (2026-10-28): Edit ▸ Color Range… and Luminance Range… (`ColorRange.swift`, `LuminanceRange.swift`), as
  effect bars that make a selection (`EffectKind.choosesSelection`), worked out in the background and tinted like
  Feather. Luminance Range's two-handle slider is `RangeSlider.swift`. Bar labels no longer wrap when a bar is short
  of room (a squeezed label wrapped letter by letter and made the bar 140 pt tall).
- Stage 10 (2026-10-28): Edit ▸ Graduated Selection (`GraduatedSelection.swift`), a third `choosesSelection` bar: drag
  a line, drag its ends, Shift snaps to 45°; guides across the canvas at both ends.
- Stage 11 (2026-10-28): .cube looks. `CubeFile.swift` reads them; `ColorLook.swift` holds the table (stored as
  binary) and blends between its points (tetrahedral). A look is `Effect.look`, a step of a filter, so it gets
  Intensity, adjustment layers and .colorbeefilter export from the filter code. Import Filter… takes .cube files.
- Stage 12 (2026-10-28): History Snapshots (`HistorySnapshot.swift`, `History+Snapshots.swift`). A snapshot
  compresses every layer to its own scratch file at once; going to one is a layer step whose `LayerStackState` now
  carries the canvas size, so it can bring back a different size. `History.removeAll` clears snapshots. The soak
  test takes and goes to snapshots.
- Stage 13 (2026-10-28): Sharpness's Radius, Detail and Masking; Noise Reduction's Detail, Color and Color Detail
  (`PhotoDetail.swift`: the settings, `DetailAmounts`, and `PhotoAdjustments.detail`, mirrored in
  `adjust_photo_fragment`). Sharpness at its own radius gets a fourth GPU blur slot. Option-drag on Masking sets
  `PhotoEdit.showsSharpeningMask`, never saved or applied.
- Stage 14 (2026-10-28): Adjust Photo's Effects section, Vignette (moved from Detail) and Grain, with the vignette's
  Midpoint, Roundness and Feather and the grain's Size and Roughness (`PhotoEffects.swift`: `PhotoEffects`,
  `Vignette.Shape`, `Grain`; mirrored in `adjust_photo_fragment`). Grain uses a 32-bit hash so the GPU matches.
- Stage 15 (2026-10-28): Adjust Photo's histogram with clipping warnings (`PhotoHistogram` in `ToneViews.swift`,
  `Editor.refreshPhotoHistogram`, `composite_fragment`) and the parametric Tone Curve (`ToneCurve.swift`, a monotone
  curve through four region points; `ToneCurveGraph`, `SplitSlider`). `Canvas.thumbnail` now includes Adjust Photo
  layers' color.
- Stage 16 (2026-10-28): Adjust Photo's hand: `PicturePickPurpose.toneCurve` and `.colorMixer`, which stay on and
  take drags (`Editor.beginPictureDrag` and on; `CanvasView`'s `.pictureAdjust` drag). `ToneCurve.region(for:)` and
  `ColorMixer.range(for:)` say what's under the pointer.
- Stage 17 (2026-10-28): Perspective Correction's corners from Vision (`RectangleFinder.swift`, which also checks
  each side follows an edge) with Reset; Crop…'s guides (`CropOverlay.swift`) switched with O.
- Stage 18a (2026-10-28): Image ▸ Trim (`Trim.swift` finds the border; `ImageActions.crop(to:named:)` crops).
- Stage 18b (2026-10-28): Canvas Properties' anchor (`CanvasAnchor.swift`, `ImageActions.resizeCanvas(to:anchor:)`,
  `AnchorGrid` in `CanvasPropertiesSheet.swift`).
- Stage 19 (2026-10-28): Export's Color and Limit file size (`ExportColor.swift`, `ImageCodec.converted`,
  `ImageCodec.encode(…limit:)`, `SaveSnapshot.encoded(…color:limit:)`), and each Export As preset's Color.
- Stage 20 (2026-10-28): the status bar's color readout (`ColorReadout`, `Editor.pointerColor`) and the Eyedropper's
  Sample Size; `Canvas.patchAsShown` now pads by each adjustment's `reach` and places the patch
  (`Effects.Placement`), so readings match an export.
- Stage 21 (2026-10-28): Auto-Redact's Faces row (`FaceFinder.swift`; `RedactionPattern.facesID`), read with the text
  on every page and listed after it.
- Test coverage for stages 1a to 21 (2026-10-31; Leah chose the riskiest behaviors over a number). Screen against
  export: `Renderer.renderedPixels` draws a scene off screen through the real shaders (`encode(_:into:)`, split out of
  `render`), and `ScreenMatchesExportTests` compares every Adjust Photo control, and a layer at half opacity, Multiply,
  masked, "Only the layer below" and in a group, with `Canvas.flattened()`. Colors agree within 4 levels (about 0.3 on
  average); controls that look at neighbors within 24 (Sharpness and Definition about 1.1 on average), since Metal and
  vImage blur a little differently. Turning the screen's vignette off on purpose failed all seven cases that use one. RAW Develop on
  `Test Camera.dng` (`RawDevelopTests`). Panel drags (`PanelDragTests`): the Curves graph's point editing moved into
  `CurveDrag`; `SplitSlider` and `ColorWheel` gained small static helpers; `ScrubView` is fed mouse events. Coverage
  (`make coverage`): core 95.6% → 95.8% (the photo files' remaining misses are menu `title` switches); app 24.4% →
  29.0%; RawDeveloper 9% → 86%, CurveDrag 97%, Renderer (never run by a test before) 76%. Still untested: the SwiftUI
  panel layouts themselves (AdjustPhotoPanel, PhotoControls, HistoryPanels), which Leah checks by hand.
- Stage 22 (2026-10-28): Select All Layers (⌥⌘A), Option-click an eye to isolate a layer (`Editor.toggleIsolation`),
  and Stamp Visible (`LayerActions.stampVisible`, `LayerActions.setVisibility`).
- Stage 23 (2026-10-28): Lock Transparent Pixels (`Layer.locksTransparency`), kept for every tool in one place,
  `Edit.keepLockedTransparency`, from history's before-images: at commit and before each frame
  (`Canvas.keepLockedTransparency`, called by the renderer). `Canvas.erasedFill` paints Color 2 for the Eraser, Cut
  and Delete.
- Stage 24 (2026-10-28): Layer ▸ Align and Distribute (`LayerAlign.swift`: boxes from `PixelBuffer.visibleBounds`,
  each move one layer step that swaps in a moved buffer).
- Stages 25 and 26 (2026-10-30): layer groups. A group is a row in the flat `Canvas.layers` holding no pixels
  (`Layer.isGroup`); its layers sit just below it and name it (`groupID`). `Canvas+Groups.swift` answers the shared
  questions (`isShown`, `isLocked`, `locksTransparency`, `tree(of:)`, `span`), and every layer command ends with
  `keepGroupsTogether()`. `Canvas.composite` and the renderer's `drawNodes` draw Pass Through groups straight onto
  what's below (faded from a copy of the backdrop below 100%) and other groups on their own, one texture per depth.
  Projects keep groups in `Manifest.groups`, which beta 7 skips. Commands in `LayerActions+Groups.swift`; the panel
  indents, folds (`Editor.foldedGroups`) and drops with `LayerDrop`.
- Redaction and History Snapshots (2026-11-01; Leah, from the monkey gaps review, `Review/monkey-gaps.md`): a
  redaction deletes the snapshots of every page it changes (`History.deleteAllSnapshots`,
  `Editor.deleteSnapshotsAfterRedacting`), after asking ("Delete 2 History Snapshots?", `Editor.snapshotQuestion`).
  The Redact Brush and Solid Fill ask in `redactEveryLayer` (a locked layer still refuses at once, without asking),
  Batch Redact at Apply (Cancel leaves the bar open), Auto-Redact at Apply, from its review sheet. Not a step, so undo
  doesn't bring them back. The monkey answers Delete Snapshots and Redact and checks none are left.
- Stage 32 (2026-10-31): the overnight monkey test, `Tests/ColorbeeTests/Monkey`. It drives the real `Editor` inside
  the hosted test app, on small pictures: `MonkeyGenerator` picks steps (`MonkeyStep`, data, so they replay exactly),
  `MonkeyRules` checks the document after each and saving at the end, and `UndoTracker` checks that every undo and redo
  gives back the exact picture recorded for that point in history and that no picture change bypasses history.
  Failures are grouped by rule and step kind and shrunk by removing steps one at a time. Since 2026-11-01 it also
  adds, deletes, moves and switches pages, runs Batch Redact previews (applied or cancelled) and Auto-Redact (waiting
  for its background reading), saves and reopens mid-way and carries on in the copy, and makes Adjust Photo layers
  directly (never through Apply, which remembers "last used"). After a page change, undo is checked only for working.
  Since 2026-11-01 evening (the gaps review's top five, `Docs/Review/monkey-gaps.md`): after a real redaction, no
  words of a redacted text layer survive in a layer or mask name or the saved project (R1); Forget History leaves
  nothing to undo, redo or go back to (R1b); a page left and shown again, or saved and reopened, is as it was (R2); a
  floating piece comes back exactly with undo and redo (R3); every other episode's history has a 256 KB budget, so it
  spills (R6, through the task-local `HistoryBudget.forTests`); autosaves are encoded in the background while editing
  goes on (R5); and it uses the Retouch tools, waiting for their background work (C1). `aShortRunBreaksNoRules` runs
  four short episodes in every `make test`. Nothing that saves preferences, uses the clipboard or runs in the background
  is included.
  Since 2026-11-09 (the audit's top three): after a redaction every layer that had anything under it must really be
  covered, on every page it reached (`MonkeyRules.checkCovered`, from `Editor.lastRedaction`), and a layer it missed no
  longer escapes the words check; one episode in sixteen is 260 to 420 px each way, so edits cross a 256 px undo tile;
  and shapes and text are sometimes left open for the next step to meet, which must not lose them
  (`MonkeyRules.checkLanded`). The report says how often Auto-Redact found something to cover (about 3 in 110).
  Since 2026-11-10 (Leah: Adjust Photo first): Adjust Photo steps use whole random settings (`MonkeyPhoto`: up to six
  sliders anywhere in their range, and sometimes the Color Mixer, Color Grading, Point Color, Tone Curve, detail, effects
  and a filter or look), the dialog's Apply and Cancel run on random selections (nothing becomes "last used":
  `LastPhotoSettings.frozenForTests`, checked at the end), and each new setting is drawn through the real renderer and
  compared with the export on `ScreenMatchesExportTests`' photo-like picture (`MonkeyRules.checkShowsAsExported`; limits
  measured on 300 random settings). Its first 5 minutes found a real mismatch: the screen blurred differently from the
  export (a Gaussian, faded at the canvas edge, against three box blurs with the edge repeated), and strong Point Color
  or tone settings magnified it into spots (up to 130 levels). Fixed the same day: `Renderer.blur` repeats the canvas
  edge (`edge_extend_fragment`) and runs three `MPSImageBox` passes of `Effects.boxWidth`; the coverage textures are
  gone. 300 random settings then differed at worst by an average of 0.56 (was 2), and the monkey's limits were halved.
  Since 2026-11-10 (monkey gaps R4 and C2; Leah: PNG and PDF only, and race the dialogs): `.export` writes a PNG
  (read back and compared with the picture exactly, profile included: `MonkeyRules.checkPNG`) or a PDF (every page, read
  back in sRGB and compared with its page over white: `checkPDF`). `.effectDialog` opens one of 18 effects (every one with
  a bar but Adjust Photo, the subject picker and the range selections) with random settings, Crop…'s box and Perspective
  Correction's corners, and closes it one of seven ways: Apply or Cancel after the preview, or at once, or Undo, another
  page or an autosave while the preview is still being worked out. Cancel must give back the picture as it was when the
  bar opened. Its first 5 minutes found a real crash, fixed the same day: Straighten on a picture with a layer mask
  (`StraightenPlan` turned `canvas.layers` but `replaceEveryLayer` asks for every layer and mask); it now plans `allLayers`.
  Leah's run that afternoon (1 h 36 min, 172,213 steps) stopped at 20 findings, all the monkey's own: thumbnails leave
  out color noise reduction by design, which needs no slider moved (18 of them); a page left by an effect's bar was
  remembered before the bar placed a floating piece; and an Undo inside a step left redo the tracker didn't know. Fixed,
  and failures at the end are now grouped by rule alone, so one cause can't fill the 20 places.
  The full 8 hours that night (18,544 pictures, 1,112,601 steps, no crash) found only two, both Adjust Photo a little
  past the screen-against-export limits at extreme settings: the screen reads colors from a table of points, so steep
  settings magnify its rounding. Steep settings (one level of input moving an output by 4 or more,
  `MonkeyRules.steepness`) now get wider limits; both replay clean.
  Hardened for the App Store 2026-11-21 ([Review/monkey-hardening.md](Review/monkey-hardening.md); Leah: all four
  store checks, damaged files in a temp folder, raw input now, a Release run). **Raw input** (`MonkeyInput.swift`):
  `.input` plays mouse, pen and key events through a windowless `CanvasView` (`MonkeyCanvas`), in odd orders too: a
  lost release, a drag with no press, the right button mid-drag, tool keys, Esc, Space, ⌘Z and Before/After mid-drag,
  pen pressure from 0.001 to 1, double-clicks, typing into an open box. Keys carry real key codes (the canvas reads keys
  through the layout); refusals don't beep (`onRefused`, and a `QuietResponder` ends the chain); never Ctrl-click,
  whose menu would wait. The canvas view sits in a window that's never shown, as a real one always has one. While
  Before/After shows, mouse events must change nothing (keys and menu commands are Leah's question, below). **New steps** for the old list's open gaps:
  Solid Fill (a redaction), Auto Contrast, Remove Red-Eye, the three subject commands, Feather/Expand/Contract/Smooth,
  the three range selections, Ellipse Select and Shift/Option drags, selection handles, Copy/Copy Merged/Cut and Paste
  in Place (kept in `MonkeyStep.copied`, never the clipboard), Align/Distribute/toggles on several layers, rename,
  Pass Through, isolation, snapshot rename, random tool options at their ends (`MonkeyOptions`: tolerances, gradient
  modes, line width, retouch settings, fonts, curved text), zoom and Canvas Properties anchors; every shape and paint
  style; points on the canvas edges; empty, emoji, accented, right-to-left and two-line words. **New rules**: the
  document is marked edited exactly when history changes (`checkMarked`, R9); going to a History Snapshot gives back its
  picture (R7); locked layers and locked transparent pixels don't change (`checkLocks`, R10; three cases left out until
  Leah decides: a floating piece placed on a layer locked while it floated, Merge Down onto locked transparent pixels,
  and editing the words of a text layer whose transparent pixels are locked); nothing points at a layer that's gone
  (`checkReferences`, R12). **Store checks** between episodes (`MonkeyTests.afterEpisode`): editors let go
  once their episode ends (`MonkeyLeaks`: in Debug about one episode in ten leaves its editor held by the test run's own
  suspended work, traced with `leaks --trace`, and none in Release, so it fails only when most episodes do and the report
  gives the count); no preference, settings-folder file, internet socket or leftover open
  file (`MonkeyHygiene`; another copy of Colorbee running is named as a possible cause); one file per episode, made in
  code (15 kinds: 16-bit, gray, CMYK, Adobe RGB, no profile, turned JPEG, two-page TIFF and PDF, animated GIF, HEIC,
  BMP, a project), whole or damaged six ways (empty, cut short, bytes changed, header changed, wrong type, a size bomb),
  opened through `ImageDocument.read`: a damaged one opens sound or is refused, a whole one opens right and saves as a
  project with the same look and colors (`MonkeyFiles`). At each episode's end the picture is saved through
  `NSDocument.writeSafely` over an older file and opened through `ImageDocument`, then a save into a read-only folder
  must fail and leave the file whole. Once per run, `MonkeyLimits`: 200 layers, groups 12 deep, a 3000 × 3000 picture
  (8000 × 8000 in `make monkey-release`, a Release build in its own folder with testability on). Each new rule has a
  planted-bug test. Five 5-minute runs and a 2-minute Release run (1,064 pictures, 63,571 steps) found, besides the
  monkey's own mistakes (fixed) and the three lock questions: a drag already under way when Before/After comes on still
  finishes, so a canvas-edge drag resizes the picture while Before/After shows (seed 6031). Not fixed: Leah's call.
- Stages 29 and 30 (2026-10-31): text layers. `Layer.text` (`TextLayer`: a `TextSpec` laid out upright, plus quarter
  turns and a mirror from Rotate and Flip) holds the words; the layer's pixels are always that text drawn. Any pixel
  change (`Edit.willModify`) makes it plain pixels first and history puts the text back on undo (`HistoryEntry.texts`),
  so every redaction path wins without knowing about text. Geometry changes call `Canvas.fitText` (crop and canvas size
  move it, a uniform resize scales it, anything else makes it pixels). Commands in `LayerActions+Text.swift`; the
  app refuses painting in `refusedBecauseLocked`, and the renderer hides an edited layer's pixels (`replacedLayer`).
- Stages 27, 28a and 28b (2026-10-30): layer masks and clipped pixel layers. A mask is a `Layer` of its own on its
  layer (`Layer.mask`), black ink on white paper (`Compositing.reveal`, shader `mask_reveal`), so every tool paints
  on it through `Canvas.paintLayer` while `Canvas.editsMask`; `Canvas.allLayers` and `layer(withID:)` include masks
  for geometry, history and saving. Projects keep masks in `Manifest.masks`, which beta 7 skips. Every adjustment
  shader fades by the mask (texture 10); a masked layer is drawn on its own first. A pixel layer set to "Only the
  layer below" blends atop its layer (`Compositing.blendAtop`, `maskParams.y`). Commands in `LayerActions+Masks.swift`.

**Document and files**
- NSDocument app: autosave and restore, versions, Open Recent.
- Opens PNG, JPEG, HEIC, TIFF, GIF, BMP and WebP. Saves all of them except WebP (open-only by decision).
- Export… (format and quality), Export As ▸ presets that show exact pixel sizes.
- Color profiles are kept; new documents use Display P3.

**Canvas**
- Metal display with zero-copy layer textures, zoom 12.5–3200%, pan, pinch.
- Pixel grid at 400% and above (⌘'), checkerboard for transparency.
- Rendering pauses while the window is hidden.

**Layers** (stage 6a)
- Info panel (View ▸ Info ⌥⌘I, 2026-10-24): read-only file, image and photo details; says Location: Removed when the original had one. Passed Leah's test 2026-10-24.
- Sidebar shortcut (2026-10-27): ⇧S or View ▸ Sidebar (⌃⌘S) hides or shows the whole right sidebar, like the toolbar's Sidebar button. Every button's tooltip shows its key, and tool keys work as soon as a window opens. Passed Leah's tests 2026-10-27.
- Several layers (FR-8.6, 2026-10-27): Shift- and ⌘-click choose several; Merge Down becomes Merge Layers; Delete, Duplicate, Hide, Lock, opacity, blend mode and dragging work on all chosen; a right-click menu on layers. Passed Leah's test 2026-10-27.
- Right sidebar with the Layers panel (⌘L or the toolbar's Layers button, which shows the count): blend mode, opacity, eye, padlock, thumbnails, drag to reorder, double-click to rename, add/duplicate/delete/merge down.
- Layer menu: New ⇧⌘N, Duplicate ⌘J, Delete ⌘⌫, Merge Down ⇧⌘E, Merge Visible ⌥⇧⌘E, Flatten, Hide/Show, Lock/Unlock, Layer Properties…. Edit ▸ Copy Merged ⇧⌘C.
- 17 blend modes (W3C math in `BlendMode.swift`, mirrored in `Shaders.metal`); layers composite off screen in half floats. Exports use the same math.
- Locked layers refuse pixel changes (beep, 'not allowed' pointer). All layer changes are undo steps (whole-stack snapshots, buffers swapped not copied).
- Adjustment layers (stage 6b): Brightness/Contrast, Hue/Saturation, Desaturate, Invert, Gaussian Blur, Sharpen; edited in the Adjustments panel; Merge Adjustment (was Apply Adjustment). Display: point adjustments in the blend shader, Blur/Sharpen via MPS mid-pass with edge renormalization.
- Undo on Active Layer ⌥⌘Z (`History.undoOnLayer`), Revert Layer (pixel copies kept at each explicit save).
- `.colorproj` (`ProjectFile`): JSON manifest + LZ4 exact pixels + ICC. Layered images save as projects; Save As offers only .colorproj for them; Export makes flat copies.

**Integration** (stage 7a)
- Canvas Properties ⌥⌘E (size, transparent background) and edge handles on the canvas; Paste into New Image ⇧⌘V; big pastes offer to enlarge the canvas.
- Sidebar panels: History ⌘Y (steps with thumbnails, click to jump) and Clipboard History ⌥⌘V (last 10, persistent, click to paste).
- Drag and drop images onto the canvas or the window; File ▸ Share…, Set as Desktop Picture, Page Setup, Print ⌘P; View ▸ Rulers ⌘R, Status Bar.

**Integration** (stage 7b)
- Palettes (palette bar menu: switch, save, rename, delete, import/export `.colorpalette`, reset); text styles (text tool's Styles menu).
- Settings window ⌘, : editable Export As presets (screenshot folder watching was built, then removed at Leah's request).
- Finder: Services ▸ Open in Colorbee. Auto-Redact numbers on the canvas.

**Shortcuts** (stage 7c)
- Settings ▸ Shortcuts: every menu command and canvas key, grouped, searchable; click to record; Esc cancels, Delete clears; reset one or all; `.colorbeekeys` import/export.
- `ShortcutBook` (core) holds the rules; `ShortcutStore` (app) reads the menu bar, applies changes to it live, routes canvas keys, and reads System Settings shortcuts (`SystemShortcuts`).

**Interface** (mockup look, stage 5c)
- Window toolbar in Liquid Glass capsules: selection tools + Transparent Selection; Pencil, Fill, Text, Eraser, Eyedropper, Magnifier, Gradient, Measure; Brushes ▾ and Shapes ▾ galleries; Size (5 presets + px field); Outline/Fill.
- Palette bar: color wells (ring = which one swatch clicks set; double-click to pick), 28 classic swatches, 12 custom slots (double-click empty to pick, Control-click to remove, kept between launches), Alpha, Edit Colors…, Paint Classic menu (palettes come in stage 7), then the tool's own settings.
- Status bar: pointer, selection, measurement, canvas size, Pixel Grid and Symmetry switches, log-scale zoom slider, − % +.

**Tools** (key)
- Pencil P · Brush B (all 9: Round, Calligraphy 1 and 2, Airbrush, Oil, Crayon, Marker, Natural Pencil, Watercolor; pressure from a Force Touch trackpad or pen, with a Pressure switch) · Eraser E (square outline pointer; right-drag = Color Eraser) · Fill G (tolerance) · Eyedropper I (Option = all layers)
- Shapes U: all 23 FR-5.1 shapes plus Arrow (gallery menu). Editable until placed: move, handles, rotate handle (box shapes, Shift snaps 15°), outline and fill None, Solid, Crayon, Marker, Oil, Watercolor or Natural Pencil (textured previews draw in the background). Polygon: click corners, close on the first one or double-click. Curve: line, then two bends.
- Gradient: linear, radial, reflected, diamond, conical; right-drag reverses; fades to transparent cleanly.
- Measure R: distance, ΔX/ΔY, angle in the status bar.
- Text T: in-place editing; font, size, B/I/U/S, alignment, opaque or transparent background.
- Rectangle M · Ellipse · Lasso L · Magic Wand W (tolerance, contiguous).
- Symmetry (status bar or Image ▸ Symmetry): mirrors pencil, brush and eraser.
- Keys: X swaps colors, D resets to black/white, [ ] change size, Space-drag pans, arrows nudge, ⌘-arrows resize the outline, Return/Esc place, Delete clears.

**Selections**
- Shift adds, Option subtracts, Shift+Option intersects. Select All, Deselect, Invert.
- Floating selection: move, Option-duplicate, Shift-smear, 8 resize handles (Shift keeps proportions; Smooth or Sharp), transparent-selection mode.
- Copy and Cut work on the selection. Paste floats. Crop to Selection.

**Image and adjustments**
- Image ▸ Rotate (90° CW, 90° CCW, 180°) and Flip (horizontal, vertical): the selection around its center, or the whole image.
- Image ▸ Resize and Skew… (⌘E): by percent or pixels with aspect lock, Smooth or Sharp, skew ±89°; the selection or the whole image.
- Adjustments: Invert ⌘I, Brightness/Contrast, Hue/Saturation, Desaturate ⇧⌘U. Effects ▸ Sharpen. All apply to the selection or the whole layer.

**Effects and redaction**
- Gaussian Blur and Pixelate with live preview (each separate region on its own; edges stay opaque).
- Batch Redact ▸ Blur / Pixelate / Solid Fill.
- Auto-Redact: on-device Vision. Patterns for email, phone, card (checksum), API keys and tokens, IP, URL, plus custom ones (saved). Review sheet. Cyrillic look-alikes folded to Latin.
- Before/After: As Opened or Last Saved, split or side by side.

**History**
- Unlimited undo with tile deltas and a byte budget; older steps compressed to disk on all cores.
- Restores the selection with the pixels; geometry changes swap whole buffers; rotations and flips undo by turning back.
- Layers only history holds (merged, flattened, deleted) count against the budget and are written to disk, then read back into the same buffer objects (`PixelBuffer.discardContents`, `generation`).

**Hardening** (stage 8)
- Whole-image work on all cores (`ParallelRows`): compositing, adjustment layers, point effects, pixelate, spill compression; vImage for rotate and flip; word-skipping scanline fill.
- Save and Export encode a `SaveSnapshot` in the background (`ImageDocument.canAsynchronouslyWrite`).
- `make perf`: Release-only time limits at 1080p (NFR-6) and 8000 × 8000, and the soak test (AC-27; `COLORBEE_SOAK_MINUTES=30` for NFR-7).
- `-ColorbeeSaveCheck YES [-BenchmarkCanvas N]`: background launch that saves a PNG and reports time, the longest main-thread pause and memory.
- VoiceOver labels for the canvas, color wells, swatch grid and icon buttons.
- App tests (2026-10-11): `Tests/ColorbeeTests`, 71 Swift Testing tests of the `Editor` (strokes and Shift, undo steps, locked and adjustment layers, Step Badges, placing pending shapes, text and badges, FR-3.2 selection drags, Redact Brush, Retouch, repeatability, random actions undone). They run inside Colorbee, which starts hidden for them (`TestHost`: no Dock icon, windows or focus). `make test` runs them after the core tests (about 35 s in all); GitHub runs them on every push. `make coverage` reports line coverage: app 7.3%, `Editor.swift` 33.8%, core 96.5% (2026-10-11; the app was 0% before).
- Coverage pass 2 (2026-10-20): 32 more app tests for the least-covered Editor code: Auto-Redact through the Editor (every layer and page, one undo, refusing on a change or a locked layer, items kept visible), Crop/Straighten/Perspective drags, pages, tool sizes, Canvas Properties, Resize and Skew, Revert Layer, Undo on Active Layer, Auto Contrast and Adjust Photo's Auto, paste, Before/After, every effect's bar applied and undone, shape handles, rotation, polygons, curves and text box editing. `make coverage`: core 96.6%, app 16.9% (was 10.9% today, 7.3% on 2026-10-11), `Editor.swift` 74.9% (was 47.5%). The rest of the app is mostly SwiftUI views and AppKit glue, checked by hand; Remove Red-Eye's eye finding and the subject commands stay hand-tested (Leah's choice).
- Core coverage pass (2026-10-11): 29 more tests for the least-covered files. BlendMode, PaintStyle and SelectionHandle are at 100%, ImageCodec 97.9% (left: two errors macOS never returns). RedEye's eye-circle math moved into `RedEye.eye(outline:pupil:imageHeight:)` and Subjects' mask conversion (`SubjectScan.bytes`) became internal, so both are tested on made-up input. What's left in RedEye (64%) and Subjects (75%) is the Vision calls themselves, which run only in the app by Leah's choice (slow, and Apple's models can change); Remove Red-Eye's automatic eye finding and Select Subject are checked by hand.
- `make beta` (`Scripts/make-beta.sh`): Developer ID signing, hardened runtime, notarization, stapling, zip with `Docs/Beta/Start Here.txt`. Version 0.9.0.

## Not built yet (by stage)

**Feature-complete (Leah, 2026-10-19).** No more new features; the ideas once kept for later (AI fill, searchable PDF text, Split Page in Half) are dropped. From here on: fixes, polish and betas.

**Next up (Leah, 2026-10-11)**
- Lightroom-style photo editing (FR-9.7, planned 2026-10-27; an exception to feature-complete): ten items, built in parts, with new controls inside Adjust Photo so saved filters include them. Details to settle with Leah when each part starts. Background: `Docs/Feature-Gap-Analysis.md`. After it: the approved layer follow-ups (see FRD §23, 2026-10-27).
- Curved text (FR-6.4, stage 35; Leah, 2026-11-21; another exception to feature-complete): after stage 34 and review round 13.
- Make Colorbee the default for (FR-14.3, stage 36; Leah, 2026-11-21). Then the Mac App Store, stage 37, last of all (`Docs/Development-Plan.md`).
- Help: done 2026-10-19 (phases 1–6). Keep it current: see "Keeping it current" in `Docs/HELP-PLAN.md`.

**8 Hardening**
- (Done again 2026-10-10, see AC-27.) The 30-minute soak (NFR-7) and a fresh `make perf`, **only when Leah says the Mac is free**: on 2026-10-03 the 30-minute soak drove the Mac into heavy swap and its test process set off a macOS kernel panic. Freeing history's layer memory now uses `madvise` (as the system allocator does) instead of remapping it; the heavy runs re-check that.
- Beta 0.9.0 (1) built, notarized and stapled on 2026-10-03 (`build/Beta/Colorbee-0.9.0-1.zip`, 1.8 MB); Gatekeeper accepts it as "Notarized Developer ID". Leah's `colorbee-notary` keychain profile is set up. Bump `CURRENT_PROJECT_VERSION` in project.yml for each new beta.
- Beta 0.9.0 (2) built, notarized and stapled on 2026-10-05 (`build/Beta/Colorbee-0.9.0-2.zip`, 2.7 MB): pages and PDFs, RAW photos, review round 4, Appearance, scrubbing. "Start Here.txt" updated.
- Beta 0.9.0 (3) tagged `v0.9.0-beta.3` on 2026-10-14 (Leah): stage 13, the help book (phases 1–4), the GPU audit speed-ups, code review round 5, Match Tone for soft brushes. The first release with the hardened workflow (key for `codesign` only, deleted before publishing, `gh release create`).
- Beta 0.9.0 (4) tagged `v0.9.0-beta.4` on 2026-10-15 (Leah): the menu reorder with its own Redact menu, the toolbar and palette bar polish, 4 custom colors, the canvas shadow.
- Beta 0.9.0 (5) tagged `v0.9.0-beta.5` on 2026-10-19 (Leah): the finished help book (? buttons, accuracy review fixes, new pictures), the help book registered at launch, Paste into New Image with no window open, iPhone import removed.
- Beta 0.9.0 (6) tagged `v0.9.0-beta.6` on 2026-10-22 (Leah): damaged-file hardening (Levels from a file kept in range), code review round 6 (Match Tone lands before the next edit, measures what's shown, reads only the edge; fresh View checkmarks), Match Tone's smooth blend (only what was copied, no haze on an empty layer), the 2026-10-20 soak and coverage pass 2. Recut the same day (not yet downloaded) to add the Help menu quick links and registering the help book before opening a page.
- Beta 0.9.0 (7) tagged `v0.9.0-beta.7` on 2026-10-23 (Leah): code review round 7 (Match Tone fast and lean on huge strokes; every save, autosave too, waits for a pending tone). Recut the same day (Leah) with the app icon on a white tile with a faint gray fade, replacing the gray tile (the heart is unchanged).
- Beta 0.9.0 (8) tagged `v0.9.0-beta.8` on 2026-11-26 (Leah): everything since beta 7 (240 commits): the photo plan (Adjust Photo, filters, known-good pictures), layer groups and masks, adjustment layers, subject selection and Refine Edge, curved text, stages 34–36 and review rounds 11–13, and the monkey's fixes through 2026-11-26.
- Beta 0.9.0 (9) tagged `v0.9.0-beta.9` on 2026-12-04 (Leah): the first sandboxed beta (stage 37a): settings move into the sandbox on first launch, projects keep a bookmark back to their picture's file, and `make sandbox-check`. Leah's everyday copy for the week of use before 37b (Q37.3).
- Leah's everyday Colorbee is the notarized beta in Applications (2026-10-23); build.command builds are for testing fixes. A "Not Opened: Apple could not verify… is free of malware" box on Open With came from old quarantine flags Preview had put on her pictures (`0082;Preview`), not from Colorbee: every app got it. Clearing the flags fixes it only until Preview opens the picture again (it re-adds the flag); right-click ▸ Open in Colorbee (our Services item) opens flagged pictures fine, so that's Leah's way in.
- GitHub Actions (`.github/workflows/build-release.yml`): every push builds and runs the tests on a macOS 26 runner. A tag `vX.Y.Z-beta.N` also signs, notarizes and publishes the zip as a pre-release (version X.Y.Z, build N). Needs five repo secrets: `APPLE_CERT_P12`, `APPLE_CERT_P12_PASSWORD`, `APPLE_API_KEY_ID`, `APPLE_API_ISSUER_ID`, `APPLE_API_KEY_P8` (all set 2026-10-05). On GitHub's runner the tests run one at a time; side by side they stalled. First release: v0.9.0-beta.2, published 2026-10-05, checked as "Notarized Developer ID". Next beta: push the tag `v0.9.0-beta.3`.
- Polish done 2026-10-03: effect previews in the background (`EffectPreview`), Copy in the background (`ClipboardImage`). Tested by hand 2026-10-03.

**L15, from review round 4: done 2026-10-10.** Switching pages compressed the old page and expanded the new one a
layer at a time on one core. Layers are now stored in pieces of about 4 MB (`LayerPixels`) that compress and expand
on all cores: at 4000 × 4000 with three layers, leaving a page went from 0.24 s to 0.035 s and showing one from
0.17 s to 0.021 s (`PerformanceTests`, `make perf`). Still on the main thread, as Leah chose (2026-10-10: just wait,
much shorter). The first switch away from a page after many edits also writes old undo steps to disk (about 0.06 s
at 4000 × 4000).

**12 RAW photos (FR-11.8)** — done; tested by hand 2026-10-05. Built: `RawDeveloper` (macOS's RAW engine, CIRAWFilter), the Develop
window (`DevelopWindow`), `DocumentController` (sends RAW files to it), `CameraDetails` (core, kept in .colorproj),
and Include camera details in Export…. Test file: `TestImages/Stage 12/Test Camera.dng`, a synthetic DNG with
made-up camera details, serial number, owner and GPS location (made by a small script, not a real photo).

**11 Import from iPhone or iPad (FR-11.7): removed 2026-10-19 (Leah).** It worked only with no window open; with a
document open, SwiftUI's views never passed macOS's Continuity Camera request on. The File menu item and the app
code (`ContinuityImport`, `Editor.importPages` and the `validRequestor` hooks) are deleted; the core's
`PDFPages.scannedPage` and `PageStack.insert(_:at:named:)` stay, with their tests. The trial notes are in git history
and `Docs/Proposals/Import from iPhone.md`.

**10 Pages and PDF documents (FR-11.6)** — done; tested by hand 2026-10-04. Decisions in §23.
- 10a built 2026-10-04: pages in core (`Page`, `PageStack`, project format 2, `PDFPages`), the page sidebar (`PageSidebar`), the Page menu, and PDFs, multi-page TIFFs and animated GIFs opening with every page. The frame bar is gone.
- 10b built 2026-10-04: File ▸ Export as PDF… (`PDFWriter`, hand-written so it has no metadata), Auto-Redact on every page (`AutoRedactSession.pages`), and the PDF resolution setting (now in Settings ▸ General).

**9 Photo editing and presentation (FR-9.5)** — done; tested by hand 2026-10-03.
- 9a tone adjustments and effects (`Levels`, `Curves`, `Histogram`, `ColorLookup`, `Effects+Texture`); 9b Adjust Photo, Auto and filters (`PhotoAdjustments`, `PhotoAuto`, `PhotoFilter`, `FilterStore`, `adjust_photo_fragment`); 9c Drop Shadow, Border, Spotlight (`Decorations`); 9d Straighten, Perspective Correction, Crop… (`Warp`, `CropBox`, `CropOptions`, canvas-tool drags in `CanvasView`); 9e Remove Background, Lift Subject, Select Subject (`Subjects`, Vision instance masks).
- Practice images: `TestImages/Stage 9 Practice Photo.png`, `Stage 9 Practice Cutout.png` (Vision finds the circle and the star).
- The original stage 9 plan, now built:
- Adjustments: Levels (with Auto), Auto Contrast, Curves, Sepia, Posterize.
- Adjust Photo panel: 15 iPhone-style sliders (White Balance and Vibrance live here), Auto, and filters (9 built in, custom ones saved, shared as .colorbeefilter, intensity).
- Effects: Add Noise, Motion Blur, Emboss, Vignette, Drop Shadow, Border, Spotlight (shadow and border follow the object's shape).
- Image ▸ Straighten… (any angle, or draw along the horizon; Crop to Fit), Perspective Correction…, Crop… with aspect and pixel-size presets.
- Subject (on-device Vision): Remove Background, Select Subject.
- The photo adjustments, Adjust Photo and filters also come as adjustment layers. Clean Up is out of scope.

## AC-27: done (2026-10-04)

Five 30-minute 8000×8000 soaks. The fifth ran 108 rounds with no crash and exact undo and redo; 13 of about
6,500 steps went a little over a second (whole-image Flatten, Sharpen, Blur; worst 1.7 s). Leah accepted that
(§23). Fixed along the way: redo after spilled crops, flips and rotations giving layers new buffers, slow undo
(parallel fingerprints), Flatten compositing, and replaced layers written out in the background on one core.
**Re-run 2026-10-10** (after stage 13; Mac free): the 30-minute soak ran 105 rounds with no crash and exact undo and redo; 13 steps went a little over a second (Sharpen, Flatten; worst 1.34 s), the same as accepted. The 10 performance tests all passed.
**Re-run 2026-10-20** (feature-complete, after the GPU-audit speed fixes and layer pieces; Mac free): 127 rounds in 30 minutes with no crash and exact undo and redo; no step over a second (worst 0.87 s, a whole-image Flatten), down from 13 steps over a second (worst 1.34 s) on 2026-10-10. All 10 performance tests passed.
Logs in `build/soak-results*.txt` (not committed).

**Done 2026-10-04 (agreed with Leah): all 7 steps passed Leah's hand test on 2026-10-04.**
1. **API key.** Open `~/Downloads/colorbee tests/E1 Screenshot.png`, Effects ▸ Auto-Redact…: the list has the `sk test _FAKE…` key, and its orange box covers the whole key. Solid Fill, Apply: all of it is black.
2. **Batch Redact preview.** Open E1 Screenshot.png, Layer ▸ New Layer, marquee around the email, Effects ▸ Batch Redact ▸ Blur…: the email blurs as you drag the Radius slider. Apply: it stays as previewed. Cancel instead: everything comes back.
3. **Batch Redact on a locked layer.** Lock Background, marquee the email, Batch Redact ▸ Pixelate…: a message names "Background" and the bar doesn't open.
4. **Clipboard cleared too.** Open E1 Screenshot.png in Preview, ⌘A, ⌘C. In Colorbee, ⇧⌘V, Auto-Redact, Solid Fill, Apply, then choose Remove. Press ⌘V in TextEdit or Colorbee: nothing is pasted. Repeat, but copy some text in TextEdit before choosing Remove: that text is still on the clipboard.
5. **Undo history cleared.** Duplicate E1 Screenshot.png in Finder and open the copy. Auto-Redact, Solid Fill, Apply, ⌘S. Choose "Remove Earlier Versions and Undo History". Edit ▸ Undo is greyed out, the History panel (⌘Y) shows only "Opened", and View ▸ Before/After with As Opened shows the redacted image.

6. **Warning on close.** Duplicate E1 Screenshot.png and open the copy. Auto-Redact, Solid Fill, Apply, then press ⌘W (no ⌘S). Expect the earlier-versions message before the window closes; either button closes it. Reopen the file: the redaction is there.
7. **Warning on quit.** Open two duplicated copies of E1 Screenshot.png, Auto-Redact each (Solid Fill, Apply), then ⌘Q. Expect the message on each window in turn; after the second answer, Colorbee quits. Reopen both: the redactions are there.

## Not yet checked by hand

### Test: The Dock menu

Use a `make run` build. The picture is a screenshot you take in step 3.

1. Quit any Colorbee that's open, then `make run`.
2. Click on a Finder window, so Colorbee isn't in front.
3. Press ⌃⇧⌘4 and drag over part of the screen.
4. Control-click Colorbee's icon in the Dock.
   Expected: New Image and Paste into New Image, both available.
5. Choose Paste into New Image.
   Expected: Colorbee comes to the front with a new window holding the screenshot, at its own size.
6. Click on a Finder window again, then Control-click Colorbee's Dock icon and choose New Image.
   Expected: Colorbee comes to the front with a new blank 1920 × 1080 image.
7. In Finder, click a file's name once more to rename it, select the name and press ⌘C, then press Esc.
8. Control-click Colorbee's Dock icon.
   Expected: Paste into New Image is greyed out; New Image is still available.
9. Help > Menus, and scroll to the bottom.
   Expected: a Dock section lists the two commands.

### Test: Undo on Active Layer and a deleted mask (passed 2026-12-15)

Use a `make run` build and `TestImages/Auto-Redact Practice.png`.

1. Open the picture in Colorbee.
2. Layer > Layer Mask > Add Mask.
3. Draw a thick black brush stroke across the picture.
   Expected: the stroke hides part of the picture.
4. Image > Canvas Properties…, make the width 200 pixels wider, then OK.
5. Layer > Layer Mask > Delete Mask.
   Expected: the whole picture shows again.
6. Open the Edit menu.
   Expected: Undo on Active Layer is dimmed.
7. Close the menu and press ⌘Z.
   Expected: the mask is back, and the stroke hides part of the picture again.
8. Press ⌘Z three more times.
   Expected: the picture goes back to its old width, then the stroke goes, then the mask goes. Colorbee doesn't quit.
9. Layer > Layer Mask > Add Mask, draw a black stroke, then Layer > Layer Mask > Delete Mask.
10. Edit > Undo on Active Layer.
    Expected: it's available here (no size change since), and the mask comes back with the stroke.

### Test: Undo on Active Layer and blurred text

Use a `make run` build and a new blank picture.

1. File > New.
2. Choose the Text tool and turn Editable on in the tool bar.
3. Click in the picture and type Hello.
4. Choose the Rectangle Select tool.
   Expected: in the Layers panel, the Hello layer says "Text · Normal · 100%".
5. Click the Hello layer in the Layers panel.
6. In the Layers panel, set its blend mode to Hard Light.
7. Edit > Select All.
8. Redact > Blur…, then Apply.
   Expected: Hello is blurred, and its row no longer says "Text".
9. Edit > Undo on Active Layer.
   Expected: Hello is sharp again.
10. Press ⌘Z.
    Expected: Hello is blurred again.
11. Press ⌘Z.
    Expected: Hello is sharp, and its row says "Text · Normal · 100%". (Before the fix it stayed blurred.)

### Test: The rename to Colorbee Paint

Use a `make run` build, `TestImages/Auto-Redact Practice.png` and `TestImages/Stage 6b Practice.colorproj`.

1. Look at the menu bar.
   Expected: the app's menu is called "Colorbee Paint".
2. Click the Colorbee Paint menu.
   Expected: About Colorbee Paint, Hide Colorbee Paint and Quit Colorbee Paint.
3. Colorbee Paint > About Colorbee Paint.
   Expected: the window says Colorbee Paint.
4. Hover over the app's icon in the Dock.
   Expected: "Colorbee Paint".
5. Colorbee Paint > Settings… > General.
   Expected: the window is called "Colorbee Paint Settings", and the section says "Make Colorbee Paint the default for".
6. Help > Colorbee Paint Help.
   Expected: Help is called Colorbee Paint Help, and its pages say Colorbee Paint.
7. In Help, search "Not Opened".
   Expected: the Troubleshooting section comes up.
8. In Finder, click `Stage 6b Practice.colorproj` once, then File > Get Info.
   Expected: Kind says "Colorbee Paint Project".
9. Right-click `Auto-Redact Practice.png` in Finder > Quick Actions (or Services) > Open in Colorbee Paint.
   Expected: it opens in Colorbee Paint. (Beta 9's "Open in Colorbee" may show too, until the beta is gone.)

### Test: Stage 37a: the sandboxed beta 9

Install beta 9 over beta 8 the usual way. Use `TestImages/Auto-Redact Practice.png` (copy it to your Desktop first) and any PDF.

1. Open Colorbee.
   Expected: it opens normally; no question about other apps' data.
2. Edit ▸ Clipboard History (⌥⌘V).
   Expected: your clipboard history from beta 8 is there.
3. Click the color well, then look at your custom colors.
   Expected: your saved colors are there.
4. Colorbee ▸ Settings…, then look at Shortcuts and your Auto-Redact patterns.
   Expected: anything you changed in beta 8 is still changed.
5. Pick the Brush.
   Expected: the size and settings you used last in beta 8.
6. Double-click the Desktop copy of `Auto-Redact Practice.png` in Finder.
   Expected: it opens in Colorbee.
7. Draw a stroke, then File ▸ Save (⌘S).
   Expected: no error; Finder shows the file just changed.
8. File ▸ Save As…, and save it to Documents.
   Expected: it saves, and the window's title changes.
9. File ▸ Export… (⌥⌘S), as a JPEG, to the Desktop.
   Expected: the JPEG is on the Desktop.
10. Redact ▸ Auto-Redact…
   Expected: it finds text to cover, as it did in beta 8.
11. Cancel, then Layer ▸ New Layer (⇧⌘N).
   Expected: two layers in the Layers panel.
12. Quit Colorbee (⌘Q), and open it again.
   Expected: the window comes back with both layers.
13. Layer ▸ Delete Layer.
   Expected: one layer again.
14. File ▸ Save (⌘S).
   Expected: no Save panel; the Documents copy's date in Finder changes.
15. File ▸ Share…, and pick Notes or Mail.
   Expected: the picture goes in.
16. File ▸ Print… (⌘P).
   Expected: the print panel opens with the picture. Cancel.
17. File ▸ Set as Desktop Picture.
   Expected: your desktop changes. Change it back in System Settings.
18. Drag a picture from Finder onto Colorbee's Dock icon.
   Expected: it opens.
19. Right-click a picture in Finder ▸ Open in Colorbee (it may be under Services or Quick Actions).
   Expected: it opens.
20. File ▸ Open…, and pick a PDF.
   Expected: it opens, one page per page.
21. Help ▸ Colorbee Help, then search "Not Opened".
   Expected: the new Troubleshooting section comes up.
22. Colorbee ▸ Settings… ▸ General.
   Expected: the "Make Colorbee the default for" checkboxes show what you set in beta 8.

Then use beta 9 for everyday work for a week. Tell me anything that asks for permission, can't find a file, or can't save.


**Page switching speed, L15 (2026-10-10): passed Leah's hand test on 2026-10-10.** `TestImages/Stage 9 Practice Photo.png` resized to 400% (6400 × 4000), three layers, three pages: switching feels instant, a stroke survives switching and undoes, the project saves and reopens exactly, and the older `Cant Copy.colorproj` opens as before.

**Adjustment layers: Merge Adjustment and Copy (2026-10-09/10): passed Leah's hand test on 2026-10-10.** Leah's `Cant Copy.colorproj` (four layers, Adjust Photo on top).
1. Adjustments panel ▸ **Merge** (was Apply) on Adjust Photo: the look is unchanged, the layers below become one, ⌘Z brings them back ("Undo Merge Adjustment").
2. ⌘A ⌘C with Adjust Photo active, paste into another app: the whole visible picture, not a transparent one. On Subject: just Subject.
3. A locked visible layer below greys out Merge. Merge Down is greyed out on an adjustment layer (menu, Layers panel ↓, ⇧⌘E) and works as before on a pixel layer.

### Test: A renamed layer's mask under a redaction (passed 2026-12-03)

_2026-11-25: from the clean 8-hour monkey (FRD §23, 2026-11-25). A layer mask is quietly named after its layer. After the layer was renamed, a redaction left the mask's old name, words and all, in the saved project. Mask names aren't shown anywhere, so this test checks the saved file with Terminal._

1. File ▸ New.
2. Click Text in the toolbar.
3. Click the canvas and type `pumpkin`.
4. Click the canvas outside the text box.
   Expected: the Layers panel shows a layer named "pumpkin".
5. Layer ▸ Layer Mask ▸ Add Mask.
6. Double-click the "pumpkin" layer in the Layers panel, type `Layer 6`, and press Return.
7. Edit ▸ Select All.
8. Redact ▸ Solid Fill with Color 1.
   Expected: the canvas fills with Color 1, and the layer is still named "Layer 6".
9. File ▸ Save As. Name it `Mask Test`, choose Colorbee project (.colorproj), and save it to the Desktop.
10. In Terminal, run `grep -c pumpkin ~/Desktop/"Mask Test.colorproj"`
    Expected: `0`.
11. Move `Mask Test.colorproj` to the Trash.

### Test: A damaged photo (passed 2026-12-03)

_2026-11-24: Apple's HEIC decoder loops forever on some damaged photos, which froze Colorbee (FRD §23, 2026-11-24). Colorbee now gives up after 10 seconds. The photo is zipped so Finder doesn't try to show it._

1. In Finder, go to the Colorbee folder ▸ TestImages ▸ Hardening, and double-click `Damaged Photo.zip`.
   Expected: `Damaged Photo.heic` appears beside it. Its icon may stay blank.
2. In Colorbee, File ▸ Open `TestImages/Hardening/Damaged Photo.heic`.
   Expected: the spinning cursor for about 10 seconds, then a message: "Colorbee stopped trying to read this picture after 10 seconds. It may be damaged." and "If your Mac stays busy, quitting Colorbee stops it."
3. Click OK.
   Expected: no picture opens, and Colorbee works as usual.
4. File ▸ Open `TestImages/Stage 9 Practice Photo.png`.
   Expected: it opens straight away.
5. Quit Colorbee.
   Expected: it quits normally.
6. Move `Damaged Photo.heic` (not the zip) to the Trash.

### Test: Shift-dragging a flat shape (passed 2026-12-03)

_2026-11-24: a crash from the overnight monkey (FRD §23, 2026-11-24). A box with no width or height has no proportions to keep, so Shift-dragging its handle now just stretches it. Getting a box exactly 0 px wide by hand can take a few tries; an automated test covers every handle._

1. File ▸ Open `TestImages/Stage 9 Practice Photo.png`.
2. Click Shapes in the toolbar, and choose Rectangle.
3. Drag straight down about 100 px, without moving sideways at all. A mouse slid along a ruler or book edge helps.
   Expected: the box's handles sit in one straight up-and-down column. If they're side by side, press Esc and try again.
4. Hold Shift and drag the bottom-right handle to the right and down.
   Expected: Colorbee keeps running, and the box stretches to follow the pointer.
5. Press Return.
   Expected: the rectangle is placed.
6. Edit ▸ Undo.
   Expected: the rectangle goes.

### Test: Fixes from the overnight monkey of 2026-11-23 (passed 2026-12-03)

_2026-11-24: two fixes from the overnight monkey (FRD §23, 2026-11-24). The crash needed split-second timing, so it seldom happened by hand; an automated test covers it, and steps 9–13 just check Luminance Range and Flip still work together._

**An outline as thick as the shape**
1. File ▸ Open `TestImages/Stage 9 Practice Photo.png`.
2. Click Shapes in the toolbar, and choose Rectangle from its gallery.
3. In the toolbar, set Outline to Solid, Fill to None, and Size to 50.
4. Hold Shift and drag a small square, about 30 px across (watch the status bar).
5. Press Return.
   Expected: a solid square in Color 1, the size you dragged. Before, nothing was left.
6. Choose Ellipse. Hold Shift and drag a small circle, about 30 px across. Press Return.
   Expected: a solid circle in Color 1, the size you dragged.
7. Choose Rectangle. Drag a long thin box, about 200 px wide and 20 px tall. Press Return.
   Expected: a solid bar in Color 1 that stays inside the box you dragged. Before, it spilled past the box.
8. Edit ▸ Undo three times.
   Expected: the three shapes go, newest first.

**Luminance Range, then a flip**
9. Close the picture without saving, and open `TestImages/Stage 5a Practice.png`.
10. Edit ▸ Luminance Range….
    Expected: the dark parts are tinted.
11. Press Esc, then straight away Image ▸ Flip ▸ Horizontal.
    Expected: the picture flips, and Colorbee keeps running.
12. Edit ▸ Luminance Range…, then press Return.
    Expected: the dark parts of the flipped picture are selected.
13. Edit ▸ Undo.
    Expected: the picture flips back.

### Test: Fixes from the overnight monkey of 2026-11-22 (passed 2026-12-03)

_2026-11-23: three fixes and one decision from the overnight monkey (FRD §23, 2026-11-23). A fourth fix, a press while a drag's mouse-up was lost, can't be done by hand; an automated test covers it. Use `TestImages/Stage 9 Practice Photo.png`._

**A small callout with a thick outline**
1. File ▸ Open `Stage 9 Practice Photo.png`.
2. Click Shapes in the toolbar, and choose Oval Callout from its gallery.
3. In the toolbar, set Outline to Solid, Fill to None, and Size to 50.
4. Watch the pointer position in the status bar. Press at about 100, 100 px and drag to about 160, 140 px, then let go.
5. Press Return.
   Expected: a thick blob in Color 1 stays on the picture. Before, nothing was left.
6. Edit ▸ Undo.
   Expected: the blob goes away.
7. Repeat steps 2–6 with Rounded Rectangle Callout.
   Expected: the same.

**A drag doesn't carry over to another page**
8. Page ▸ New Page.
9. Edit ▸ Undo.
   Expected: one page again.
10. View ▸ Zoom Out until there's gray around the whole picture.
11. Press and hold on the small square handle at the picture's bottom-right corner. Drag outward a little and keep holding.
12. Still holding, press ⇧⌘Z.
    Expected: the new page comes back and is shown. The outline goes away.
13. Drag a little more, then let go.
    Expected: the shown page stays the same size as before.
14. Click page 1 in the page sidebar.
    Expected: it's the same size as before too.

**Align on a layer with transparent pixels locked**
15. Close the picture without saving, and open `Stage 9 Practice Photo.png` again.
16. Layer ▸ New Layer.
17. Click Shapes, choose Rectangle, set Fill to Solid, and drag a small box near the left edge. Press Return.
18. Layer ▸ Lock Transparent Pixels.
19. Layer ▸ Select All Layers.
20. Layer ▸ Align ▸ Right.
    Expected: the box moves to the right edge, whole and the same shape.
21. Edit ▸ Undo.
    Expected: the box goes back to the left.

### Test: Before/After ends a drag (passed 2026-12-03)

_2026-11-22: Leah's answer to the monkey's finding (seed 6031). Turning on Before/After partway through a drag stops the drag. Use `TestImages/Stage 9 Practice Photo.png`._

1. File ▸ Open `Stage 9 Practice Photo.png`.
2. View ▸ Zoom Out until there's gray around the whole picture.
3. Press and hold on the small square handle at the picture's bottom-right corner. Drag outward a little and keep holding.
   Expected: an outline follows, and the status bar shows the size → the new size.
4. Still holding, press ⌥⌘B.
   Expected: Before/After opens. The outline goes away, and the status bar shows one size again.
5. Drag a little more, then let go.
   Expected: the picture stays the same size. The Edit menu's first item is just "Undo".
6. Press ⌥⌘B.
   Expected: Before/After closes.
7. Click the Pencil in the toolbar. Press and drag a short line, and keep holding.
8. Still holding, press ⌥⌘B. Drag further, then let go.
   Expected: the line you drew before ⌥⌘B stays. Nothing more is drawn after it.
9. Press ⌥⌘B, then Edit ▸ Undo.
   Expected: the line goes away in one step.

### Test: Opening and saving after the warning fix (passed 2026-12-03)

_2026-11-21: nine old Swift warnings in `ImageDocument.swift` (since 2026-10-04 and 10-24) are gone. Nothing should look or behave differently._

1. File ▸ Open `TestImages/Stage 9 Practice Photo.png`.
   Expected: it opens; the window title says its name.
2. File ▸ Open `TestImages/Stage 10/Three Page Test.pdf`.
   Expected: three pages, opened as an untitled copy.
3. File ▸ Open `TestImages/Stage 6b Practice.colorproj`.
   Expected: it opens with its layers.
4. File ▸ Open `TestImages/Animated Three Colors.gif`.
   Expected: three pages (red, green, blue), as an untitled copy.
5. In the PNG's window, File ▸ Save As…, save to the Desktop as "Warning Test".
   Expected: the title changes to "Warning Test", and View ▸ Info (⌥⌘I) shows the new name.

### Test: Stage 36: Make Colorbee the default for

_2026-11-21: passed Leah's hand test. Preview flagged the picture in step 4, and step 6 still opened it in Colorbee: with Colorbee the default (no Open With redirect), the flag doesn't block it._

Use `Downloads/Quarantine Test/5 No flag (control).jpeg` and any PDF.

1. Colorbee ▸ Settings… (⌘,), then General.
   Expected: "Make Colorbee the default for" with eight checkboxes in two columns: JPEG, PNG, HEIC and HEIF, TIFF, GIF, BMP, WebP, PDF. All but PDF are checked.
2. Uncheck JPEG, then choose to keep Colorbee in macOS's question.
   Expected: no error; JPEG stays checked.
3. Uncheck JPEG again, and this time choose Preview.
   Expected: JPEG is unchecked.
4. In Finder, double-click `5 No flag (control).jpeg`.
   Expected: it opens in Preview.
5. Back in Settings, check JPEG and choose Colorbee.
   Expected: JPEG is checked.
6. Double-click the picture again.
   Expected: it opens in Colorbee. (If macOS says "Not Opened", that's Preview's flag from step 4, not this feature; tell me, it's useful.)
7. Click Check All and choose Colorbee.
   Expected: PDF is checked and Check All greys out.
8. Double-click a PDF in Finder.
   Expected: it opens in Colorbee.

### Test: Stage 35: Curved text

_2026-11-21: passed Leah's hand test on 2026-11-21._

Use a new picture (File ▸ New, OK). Nothing needs saving except in D.

**A. The Curve slider**
1. Press T.
   Expected: a Curve slider at 0, after Background, in the Text options.
2. Click in the middle of the picture and type "Hello rainbow friends".
3. Drag the Curve slider all the way right.
   Expected: the words bend up at both ends like a smile; the number reads 100; a faint straight copy shows where you type.
4. Drag it to −50.
   Expected: a gentler frown, ends down.
5. Drag it to the middle (0).
   Expected: straight words, no faint copy.
6. Set it to −50 again, then click outside the text.
   Expected: the curved words are placed.
7. Press ⌘Z.
   Expected: the words go.

**B. Several lines, lines and a band**
1. Right-click a yellow swatch in the palette (Color 2 is yellow).
2. Press T, click, type "Line one", press Return, type "Line two".
3. Drag Curve all the way left (−100).
   Expected: both lines bend around the same centre, like rainbow bands.
4. Click Underline, then Strikethrough.
   Expected: both lines follow the curve.
5. Set Background to Opaque.
   Expected: a curved yellow band behind the words, not a rectangle.
6. Click outside the text.
   Expected: placed as shown.

**C. A text layer keeps its curve**
1. View ▸ Sidebar.
2. Press T and tick Editable.
3. Set Background to Transparent and Curve to 80.
4. Click, type "Smile", then click outside it.
   Expected: a new text layer named "Smile" in the Layers panel.
5. Double-click the curved word.
   Expected: the box opens and Curve reads 80.
6. Drag Curve to −80, then click outside.
   Expected: now a frown.
7. Press ⌘Z.
   Expected: the smile comes back.

**D. It survives saving**
1. Press ⌘S and save as a Colorbee project on the Desktop, named "Curve Test".
2. Close the window, then File ▸ Open Recent ▸ Curve Test.colorproj.
   Expected: the smile looks the same.
3. Press T and double-click the word.
   Expected: Curve reads 80.

**E. New windows remember it**
1. With the Text tool and Curve at 80, choose File ▸ New, OK.
2. Press T.
   Expected: Curve reads 80.

Afterwards, drag Curve Test.colorproj to the Trash.

### Test: Review round 13: stage 34 fixes

_2026-11-21: passed Leah's hand test on 2026-11-21._

Use Finder copies (select the picture, File ▸ Duplicate), so the test pictures aren't changed.

**A. A faded layer keeps it a project** (a copy of `TestImages/Stage 9 Practice Photo.png`)
1. Open the copy.
2. View ▸ Sidebar, then set the layer's Opacity to 50% in the Layers panel.
   Expected: the title loses ".png" (it's a project now).
3. Press ⌘S.
   Expected: a Save panel offering a Colorbee project. Click Cancel.
4. Set the Opacity back to 100%.
   Expected: the title shows ".png" again.

**B. Going back to the file survives a quit** (the same copy)
1. Layer ▸ New Layer.
2. Press B and paint a stroke.
3. Wait 30 seconds.
4. Press ⌘Z twice.
   Expected: the title shows ".png"; one layer.
5. Quit Colorbee (⌘Q) and open it again.
   Expected: the copy's window comes back with one layer and no stroke.
6. In Finder, select the copy and press Space.
   Expected: Quick Look shows the photo.

**C. A redaction is remembered across a quit** (a copy of `TestImages/Auto-Redact Practice.png`)
1. Open the copy, press B, paint a small dot in a corner, press ⌘S.
2. Layer ▸ New Layer.
3. Choose the Redact Brush and paint over a line of words.
4. Quit Colorbee (⌘Q) and open it again.
5. Layer ▸ Flatten.
   Expected: the title shows ".png".
6. Press ⌘S.
   Expected: "Earlier versions of this file still show what you redacted." Click Keep Earlier Versions.

**D. Batch Redact refuses a piece off the picture** (`TestImages/Auto-Redact Practice.png`)
1. Open the picture.
2. View ▸ Zoom Out twice.
3. With Rectangle Select, drag a small box on the picture.
4. Press ⌘C, then ⌘V.
5. Drag the pasted piece into the gray area until no part touches the picture.
6. Redact ▸ Blur…
   Expected: a beep; nothing is blurred.

**E. Text in a hidden group** (`TestImages/Several Layers/Align Practice.colorproj`)
1. Open the project.
2. Layer ▸ Group Layers.
3. In the Layers panel, click the layer inside the group, then click the group's eye to hide it.
4. Press T, turn on Editable, click the picture.
   Expected: "This layer is hidden. Show it to change it."; no text box.
5. Open the Layer menu.
   Expected: Revert Layer is greyed out.

**F. Adjust Photo** (`TestImages/Stage 9 Practice Photo.png`)
1. Open the picture, then Adjustments ▸ Adjust Photo…
2. In Tone Curve, click the hand button.
3. Press on the picture and drag up. Keep holding.
4. Press Esc, then let go.
5. Drag Exposure and let go.
6. Open the Edit menu.
   Expected: "Undo Exposure".
7. Press Esc.
   Expected: "Discard your Adjust Photo changes?"
8. Press Esc again.
   Expected: the question closes; the panel stays open with your changes.
9. Press Esc, then Return.
   Expected: the question closes; the panel stays open.
10. Click Cancel in the top bar.
    Expected: it closes without asking.

**G. Colors after a mask**
1. File ▸ New. Click red for Color 1.
2. Layer ▸ Layer Mask ▸ Add Mask.
   Expected: Color 1 turns gray.
3. In the Layers panel, click the layer's own thumbnail (left of the mask).
4. Press ] once.
5. File ▸ New.
   Expected: the new window's Color 1 is red.

### Test: Stage 34: Usability review fixes

_2026-11-20: passed Leah's hand test on 2026-11-21._

**34a. Adjust Photo** (`TestImages/Stage 9 Practice Photo.png`)
1. Open `Stage 9 Practice Photo.png`.
2. Adjustments ▸ Adjust Photo…
3. Press Esc. Expected: the panel closes with no question.
4. Adjustments ▸ Adjust Photo…
5. Drag Exposure right and let go.
6. Drag Contrast right and let go.
7. Open the Edit menu. Expected: "Undo Contrast".
8. Press ⌘Z. Expected: Contrast goes back to 0; Exposure stays.
9. Press ⌘Z. Expected: Exposure goes back to 0.
10. Press ⇧⌘Z. Expected: Exposure comes back.
11. Press Esc. Expected: "Discard your Adjust Photo changes?"
12. Click Keep Editing. Expected: Exposure is still there.
13. Click Apply. Expected: one "Adjust Photo" step in History.
14. Adjustments ▸ Adjust Photo…, click Auto, then click Cancel. Expected: it closes with no question.

**34b. Selections and layers** (`TestImages/Auto-Redact Practice.png`)
1. Open `Auto-Redact Practice.png`.
2. Press ⌘A, ⌘C, then ⌘V. Expected: a pasted copy with handles.
3. Drag the pasted copy a little, then press Esc. Expected: the paste is gone; Edit ▸ Redo is greyed out.
4. Press M and drag a box around one line of text.
5. Drag inside the box to move the text, then press → once.
6. Press Esc. Expected: the text is back where it was, still outlined.
7. Press ⌘D.
8. Press T, turn on Editable in the palette bar, click the picture, type "hi", press Esc. Expected: a "hi" layer above
   the picture; the picture's layer stays highlighted.
9. Press B and paint across "hi". Expected: the stroke goes under the words, on the picture.
10. Click the picture layer's eye to hide it, then paint. Expected: "not allowed" pointer, "This layer is hidden.
    Show it to change it.", nothing painted.
11. Open the Effects menu. Expected: Gaussian Blur… is greyed out.
12. Click the eye again to show the layer.
13. Open the Redact menu with nothing selected. Expected: Blur…, Pixelate… and Solid Fill with Color 1 are greyed out.
14. Open the Edit menu. Expected: "Graduated Selection…" ends in "…".

**34c. Files and windows** (a copy of `TestImages/Trim Practice.png`, so the test picture isn't changed)
1. In Finder, select `Trim Practice.png`, choose File ▸ Duplicate, and open the copy in Colorbee.
2. Layer ▸ New Layer, then press ⌘Z.
3. Press B and paint a short line.
4. Press ⌘S. Expected: no Save panel; the copy's date in Finder changes.
5. Click the red swatch for Color 1.
6. Press E and choose 20 in Size.
7. Press T and type 36 in the text size box.
8. File ▸ New. Expected: Color 1 is red, the tool is Rectangle Select.
9. Press E. Expected: Size 20.
10. Press T. Expected: text size 36.
11. Quit Colorbee (⌘Q), open it again, then File ▸ New. Expected: still red, 20 and 36.

### Test: Straighten a picture with a layer mask (passed 2026-11-10)

Found by the monkey, 2026-11-10: Straighten crashed Colorbee on any picture with a layer mask, as soon as its preview
appeared. It turned every layer but not the masks, then needed each mask's turned copy. Masks now turn with their layers.
Use `TestImages/Stage 9 Practice Photo.png`.

1. Open `Stage 9 Practice Photo.png`.
2. Layer > Layer Mask > Add Mask.
3. In the Layers panel, click the mask's thumbnail. Press D, then B, and paint a thick stroke across the photo.
   Expected: the photo disappears where you paint.
4. Image > Straighten…, and drag the angle to about 10°.
   Expected: no crash. The photo and the painted-out stroke turn together.
5. Click Apply.
   Expected: the stroke still hides the same part of the photo.
6. Edit > Undo.
   Expected: the photo is level again, with the stroke where you painted it.

### Test: Look over the known-good Adjust Photo pictures (passed 2026-11-10)

Leah, 2026-11-10. `PhotoKnownGoodTests` exports 40 Adjust Photo cases (each slider, the Color Mixer, Black & White,
Color Grading, Point Color, the Tone Curve, detail and effects settings, a look, three built-in filters, Auto on three
photos, and everything at once) on small copies of the `TestImages/Photo Editing` practice photos, and compares each with
its picture in `TestImages/Known Good`. Any later change to what a control does fails `make test` until the pictures are
made again on purpose with `make known-good`. They were made from today's code, so they're only as right as it is.

1. In Terminal, in the Colorbee folder, run: `open "build/Known Good Review/index.html"`
   (if it's not there, run `make known-good` first).
2. Go down the page. Each row is the photo before, then after.
   Expected: each after looks like what its control is meant to do (Exposure 50 brighter, Warmth -60 cooler, Black and
   White gray, and so on), with nothing broken: no stray colors, stripes or blotches.
3. Tell Claude the name of any that looks wrong.

### Test: Strong Adjust Photo settings look the same exported (passed 2026-11-10)

Found by the monkey, 2026-11-10. The screen blurred for Texture, Sharpness, Definition, Noise Reduction and the Blur
adjustment layer with a true Gaussian, the export with three box blurs, and faded the blur out at the picture's edge
where the export repeats the edge pixels. Strong Point Color or tone settings magnified the difference into spots that
showed on screen but not in the export. The screen now blurs exactly as the export does. Checked off screen; please
check the window by eye. Use `TestImages/Stage 9 Practice Photo.png`.

1. Open `Stage 9 Practice Photo.png`.
2. Layer > New Adjustment Layer > Adjust Photo.
3. In the Adjustments panel, set Contrast to 80, and under Detail set Definition to 100 and Texture to 60.
4. Under Point Color, click the eyedropper, then a strongly colored spot in the photo. Set its Saturation to -70 and its
   Luminance to 80.
5. View > Actual Size.
6. File > Export…, PNG, and save it to the Desktop.
7. Open the exported PNG in Colorbee, and put the two windows side by side, both at Actual Size.
   Expected: they look the same, with no spots or patches that differ.
8. In the photo's window, press ⌘- twice, then ⌘= four times.
   Expected: at every zoom the photo's edges look like the rest of it, with no dark or light rim.

### Test: Blur in a narrow selection (passed 2026-11-10)

Found by the overnight monkey, 2026-11-10. A blur inside a selection treated the unselected pixels as see-through and
lost precision in 8 bits, so a narrow selection over one color came out speckled (up to 15 levels at 2 pixels wide).
Unselected pixels are now filled from the selection's own edge before blurring. No test picture needed.

1. File > New.
2. In the palette bar, click the dark purple swatch (the 8th in the top row).
3. Press G and click the picture.
   Expected: the whole picture is dark purple.
4. Rest the pointer on the picture and note the color numbers in the status bar.
5. Press ⌘= until the pixels look like big squares.
6. Press M and drag a strip about 2 pixels wide and 20 tall.
7. Effects > Gaussian Blur…, then Apply.
8. Rest the pointer on several pixels in the strip.
   Expected: the same numbers as in step 4 on every one, and no speckles.

### Test: Pixel commands with new text still open (passed 2026-11-09)

Found by the monkey, 2026-11-09. A menu command that changes pixels checked for a text layer before an open box became
one, so it went through and turned the new words into plain pixels. Use `TestImages/Help/Sample Screenshot.png`.

1. Open `Sample Screenshot.png`.
2. Edit > Select All.
3. Edit > Copy.
4. Edit > Deselect.
5. Press T. In the bar at the top, turn on Editable.
6. Click the picture and type Hello. Don't click anywhere else.
7. Adjustments > Invert Colors.
   Expected: a message says "This is a text layer." The colors don't change. Hello is placed, and the Layers panel has
   a new layer named Hello.
8. Edit > Undo.
   Expected: Hello goes away.
9. Click the picture and type Hello.
10. Edit > Paste in Place.
    Expected: the same message, Hello is placed, and no pasted piece appears.

### Test: Review round 12, tier 1 fixes (AH 1, AG 1, AG 2) (passed 2026-11-02)

From [Review/findings-AH.md](Review/findings-AH.md) and [findings-AG.md](Review/findings-AG.md). Redo of a redaction now
asks about snapshots; untangling works on square pictures; Object mode's cache can't mix up pages.

1. Open `TestImages/Help/Sample Screenshot.png`. Choose the Redact Brush and paint over the email address.
   Expected: it's covered at once.
2. Edit > Undo. Expected: the email shows again.
3. Edit > New Snapshot…, click Take Snapshot.
4. Edit > Redo.
   Expected: "Delete 1 History Snapshot?" appears and the email is still showing.
5. Choose Cancel. Expected: the email still shows, and View > History still lists Snapshot 1.
6. Edit > Redo again, choose Delete Snapshots and Redact.
   Expected: the email is covered and View > History lists no snapshot.
7. Repeat steps 2 to 4, then close the question with Cancel. Click the last step in the History panel.
   Expected: the same question; Cancel changes nothing.
8. Square picture: open your untangling picture (`test.jpeg` or `nin.png`). Image > Canvas Properties…, make the
   height the same as the width (keep the width), anchor in the middle, OK.
9. Edit > Select Subject, click the catgirl's vest.
   Expected: just the catgirl, as on the original picture (not the catgirl and the doll together).
   Object mode (finding 2) has nothing to try by hand: it only mattered after deleting a page and adding another.

### Test: Review round 12, session AF: History thumbnails with a floating piece (passed 2026-11-02)

From [Review/findings-AF.md](Review/findings-AF.md). Findings 1 and 2: with a piece floating, a History thumbnail no
longer copies the whole layer (it placed the piece on the main thread for every step), and it leaves out the piece's
Color 2 pixels while Transparent Selection is on, as the screen and export do. Finding 3 (tests could touch the real
Clipboard History folder) is covered by an app test; nothing to try by hand.

1. Open `TestImages/Stage 9 Practice Photo.png`.
2. Image > Resize and Skew…, choose Percentage, type 500 in Horizontal (Maintain aspect ratio on), click OK.
3. Edit > Select All.
4. Press the Right Arrow key 10 times.
   Expected: each press moves the picture at once, with no pause or jerking.
5. Close without saving. Open `TestImages/Help/Sample Screenshot.png`, Edit > Select All, Edit > Copy.
6. Open `TestImages/Stage 9 Practice Photo.png`. Press D, then click the Transparent Selection button in the toolbar.
7. Edit > Paste, then View > History.
   Expected: the Paste step's thumbnail shows the photo through the screenshot's white areas, as the canvas does.

### Test: Review round 11, tier 1 (passed 2026-11-02)

Mostly reorganized code, so these check that everyday things still work, plus the two fixes. Use
`TestImages/Several Layers/Opacity Test.colorproj`.

1. File > Open `Opacity Test.colorproj`.
   Expected: it looks as it always has.
2. Page > New Page, then Page > Delete Page.
3. Effects > Drop Shadow…, then Apply.
4. Edit > Undo.
   Expected: the shadow goes away. There's still one page.
5. Copy any picture in another app, then Edit > Paste.
6. View > History (if it isn't showing).
   Expected: the newest History picture shows the pasted piece.
7. Press Return to place it, then Edit > Undo.
   Expected: the pasted piece goes away.
8. In the Layers panel, hide a layer and change one's opacity, then Edit > Undo twice.
   Expected: both come back.
9. Pick the Text tool. In the bar at the top, Styles > Save Current Style…, any name. Quit Colorbee and open it again.
   Expected: the style is still in the Styles menu.
10. Layer > New Layer. Paint a big patch on it with the Brush, then Layer > New Layer again.
11. Turn on "Only the layer below" in the Layers panel.
12. Copy any picture in another app, then Edit > Paste, and drag the piece so it half covers the patch.
    Expected: the piece shows only over the patch, before you press Return.
13. Press Return.
    Expected: nothing changes.

### Test: Photo test coverage: screen drawing, Curves and color wheels (passed 2026-11-02)

Only tests were added, but three pieces of code were reorganized so tests could reach them. These steps check that
nothing changed. Use `TestImages/Photo Editing/Old Adjust Photo.colorproj`.

1. File > Open `Old Adjust Photo.colorproj`.
   Expected: it looks the same as `Old Adjust Photo (as shown before stage 1a).png` in the same folder.
2. Edit > Before/After, then Edit > Before/After again.
   Expected: the split view shows, then goes away, as before.
3. Layer > New Adjustment Layer > Curves.
4. Click the middle of the graph and drag up.
   Expected: a new point follows the mouse and the picture brightens.
5. Drag that point off the side of the graph.
   Expected: the point is removed.
6. Click to add a point again, then double-click it.
   Expected: the point is removed.
7. Delete the Curves layer, then select the top Adjust Photo layer.
8. In the Adjustments panel, open Tone Curve and drag the left triangle under the graph to the right.
   Expected: it stops just before the middle triangle.
9. Open Color Grading and drag on the wheel. Then Option-drag.
   Expected: the dot follows the mouse; with Option it moves a quarter as far.
10. Drag sideways across a slider's name, such as Exposure.
    Expected: the slider moves as if you dragged it.

### Test: Tall photos aren't cut off (passed 2026-11-02)

Leah's bug (2026-11-02): Lift Subject on her portrait lost the top of her head and the bottom of her dress, in
straight lines. Untangling had taken a closer look's cut-off piece as a separate subject. Use the portrait she sent
(not in the repo) and her `Downloads/test.jpeg`. Run `make run` first; quit any Colorbee that's open.

1. Open the portrait. Choose Layer > Lift Subject to New Layer. Click the face.
   Expected: the new layer has the whole person, from the top of the head to the bottom of the dress.
2. Press ⌘Z. Press W, choose **Object**, and click the dress.
   Expected: the selection goes all the way round the person, with no straight cuts.
3. Open `test.jpeg`. Choose Edit > Select Subject and click the catgirl's vest.
   Expected: just the catgirl is selected, without the doll, as before.

### Test: Refine Edge (passed 2026-11-02)

Step 4 of `Docs/Proposals/Magic Wand on Game Screenshots.md` (2026-11-02). Use Leah's `Pictures/Final Fantasy/nin.png`
and the portrait she sent for the before-and-after (neither is in the repo). Run `make run` first.

1. Open `nin.png`. Choose Layer > Lift Subject to New Layer. Click the genie lamp.
   Expected: "Looking closer…" for a moment, then a new Subject layer.
2. In the Layers panel, hide the Background layer.
   Expected: the lamp's stem narrows at its waist, and the base's edge is crisp, with no strip of grey ground.
3. Open the portrait. Choose Image > Remove Background. Click the person.
   Expected: the hair's ends follow the hair, rather than being cut off square by the left shoulder, and the arm's
   edge is clean.

### Test: Subject outlines, Shift-click and the wand's Object mode (passed 2026-11-02)

Steps 1 to 3 of `Docs/Proposals/Magic Wand on Game Screenshots.md` (2026-11-01). Use Leah's `Downloads/test.jpeg`
and `Pictures/Final Fantasy/nin.png` (not in the repo: personal screenshots). Run `make run` first.

1. Open `test.jpeg`. Choose Edit > Select Subject.
   Expected: orange outlines around what Colorbee found.
2. Rest the pointer on the catgirl.
   Expected: she and the right doll both get a light orange tint (Vision sees them as one subject).
3. Click the catgirl's vest.
   Expected: "Looking closer…" for a moment, then just the catgirl is selected, without the doll.
4. Press ⌘D. Choose Edit > Select Subject. Shift-click the left doll.
   Expected: it turns blue. The bar stays open.
5. Shift-click the right doll.
   Expected: after a moment, the right doll gets its own outline and turns blue.
6. Shift-click the left doll again.
   Expected: it's no longer blue.
7. Press Return.
   Expected: only the right doll is selected.
8. Choose Layer > Lift Subject to New Layer. Press Return.
   Expected: everything outlined is lifted onto one new layer. ⌘Z.
9. Open `nin.png`. Press W. In the palette bar, click **Object**.
   Expected: Tolerance and Contiguous grey out.
10. Click the genie lamp.
    Expected: "Looking closer… Esc stops" for a moment, then the whole lamp is selected.
11. Shift-click the lalafell.
    Expected: she's added to the selection.
12. Option-click the lamp.
    Expected: the lamp leaves the selection; she stays.
13. Click **Color**, then click the sky.
    Expected: the wand selects by color, as before.

### Test: Redaction deletes History Snapshots (passed 2026-11-02)

Use `TestImages/Help/Sample Screenshot.png`.

1. Open the picture in Colorbee.
2. Edit > New Snapshot…, then click Take Snapshot.
3. Choose the Redact Brush and paint over the email address.
   Expected: "Delete 1 History Snapshot?" appears, with Delete Snapshots and Redact, and Cancel. Nothing is covered yet.
4. Click Cancel.
   Expected: nothing is covered, and the History panel still shows Snapshot 1.
5. Paint over the email address again, then click Delete Snapshots and Redact.
   Expected: the email is covered, and Snapshot 1 is gone from the History panel.
6. Edit > Undo.
   Expected: the email shows again, and no snapshot comes back.
7. Edit > New Snapshot…, then click Take Snapshot.
8. Drag a rectangle selection over the phone number.
9. Redact > Pixelate…, then click Apply.
   Expected: "Delete 1 History Snapshot?" appears.
10. Click Cancel.
    Expected: the Pixelate bar is still open, and the snapshot is still in the History panel.
11. Click Apply, then Delete Snapshots and Redact.
    Expected: the phone number is pixelated, and the snapshot is gone.
12. Page > Duplicate Page.
13. Edit > New Snapshot…, then click Take Snapshot. Do the same on page 1.
14. Redact > Auto-Redact…, then click Apply.
    Expected: "Delete 2 History Snapshots?" appears over the review.
15. Click Delete Snapshots and Redact.
    Expected: both pages are redacted, and neither page shows a snapshot in the History panel.
16. With no snapshots, paint with the Redact Brush once more.
    Expected: no question; it's covered at once.

### Test: The monkey's thumbnail and export fixes (passed 2026-11-02)

Close each picture with **Don't Save**. ⌘L shows the Layers panel.

1. Open `TestImages/Magic Wand Practice.png`.
   - Press M. Drag a box over most of the picture.
   - Image > Crop to Selection.
   - Layer > Layer Mask > Add Mask.
   - Edit > Undo on Active Layer.
   - Press ⌘Z. Press ⌘Z again.
   - Expected: no crash. The picture is back to full size.
2. Open `TestImages/Stage 9 Practice Photo.png`.
   - Layer > New Adjustment Layer > Invert.
   - In the Layers panel, set its blend mode to Difference.
   - Open the History panel.
   - Expected: the newest thumbnail looks like the picture.
3. Layer > New Layer. Press B. Paint a big stroke.
   - Check "Only the layer below".
   - Click the eye on Background to hide it.
   - File > Export. Save a PNG anywhere.
   - Expected: the PNG is empty, like the screen. Delete it after.
4. Open `TestImages/Several Layers/Opacity Test.colorproj`.
   - Layer > New Adjustment Layer > Invert.
   - Drag the Invert layer to the bottom of the list.
   - Click the eye on Background to hide it.
   - Click Yellow. Layer > New Adjustment Layer > Desaturate.
   - Layer > Merge Adjustment.
   - Expected: no crash. The picture looks the same.

### Test: Stage 33: Review round 10 fixes

**Passed Leah's hand test on 2026-10-31.**

Close each picture with **Don't Save** unless a step says otherwise. ⌘L shows the Layers panel.

**A. Crashes and lost work**
1. Open `TestImages/Several Layers/Opacity Test.colorproj`.
   - Click Background. Shift-click Yellow.
   - Press ⌘G, then ⇧⌘E.
   - Expected: one layer, same picture, no crash.
2. Open `TestImages/Stage 9 Practice Photo.png`.
   - Image > Canvas Properties. Set Width to 17000.
   - Expected: it says "Sizes run from 1 to 16,384 px." OK is greyed out. Click Cancel.
3. File > Save As. Save a copy anywhere.
   - In the copy: press T, click the picture, type `Hello`. Don't click away.
   - Press ⌘W. Open the copy again.
   - Expected: "Hello" is there. Delete the copy after.

**B. Redaction** (`TestImages/Stage 9 Practice Photo.png`)
4. Press T. Check Editable. Set size 72. Type `4111 2222`. Click away.
   - Layer > Lock Transparent Pixels.
   - Press K. Paint over the number.
   - Expected: a solid block, digits unreadable. Layer name is "Text".
   - Press ⌘Z twice.
5. Layer > Duplicate Layer.
   - Click the eye on the original "4111 2222" layer to hide it.
   - Press K. Paint over the copy's number.
   - Expected: the copy is renamed "Text". No layer name shows "4111".
6. Press T. Type `Name`, Return, `SSN 123`. Click away.
   - Press M. Drag a box over the whole picture except the SSN line.
   - Image > Crop to Selection.
   - Image > Canvas Properties. Make Height bigger. OK.
   - Expected: the SSN line doesn't come back.
7. Open `TestImages/Auto-Redact Practice.png` in Preview. Edit > Select All, Edit > Copy.
   - In Colorbee: File > Paste into New Image.
   - Quit Colorbee (⌘Q). Open it again.
   - Press K. Paint over the email address.
   - Expected: Colorbee offers to remove the original from Clipboard History.

**C. Layers** (`TestImages/Magic Wand Practice.png`)
8. Layer > New Adjustment Layer > Invert.
   - Press T. Check Editable. Click and type a word.
   - Expected: you see the word while typing. Click away.
9. Layer > New Layer. Press B. Paint a blob on the left.
   - Layer > Layer Mask > Add Mask. Paint black over the blob's left half.
   - Click the layer's own picture (left of the mask).
   - Layer > Align > Right.
   - Expected: the blob moves right and its left half is still hidden.
10. Click the Invert layer's icon.
    - Layer > Layer Mask > Add Mask. Click the Invert icon again.
    - Layer > Layer Mask > Invert Mask.
    - Expected: it works, no beep.
11. Check "Only the layer below" for the Invert layer.
    - Click Invert. ⌘-click the layer above it. Press ⌘G.
    - Expected: Invert stays outside the group, right above its layer.

### Test: Stage 32: Overnight monkey test (passed 2026-11-02)

No hand testing: it runs on its own while you sleep. Leave Colorbee closed, so nothing else competes.

1. At bedtime, run `make monkey` in Terminal. It keeps the Mac awake for 8 hours, then stops by itself.
   (For a shorter try: `MINUTES=30 make monkey`.)
2. In the morning, the last line Terminal shows is where the report is (in `build/Monkey`). Open it.
   - It says how many small pictures and steps it ran, and either "No rule was broken" or each problem as numbered
     steps.
3. Tell me it's there. I'll read it, turn each problem into a test, and ask you before fixing anything.

### Test: Stage 31: Stroke smoothing

**Passed Leah's hand test on 2026-10-31.** The 36-point reach at 100% felt right as it is.

A new image (⌘N). It works best on the trackpad or with a mouse, slowly. Choose **Don't Save** when you close it.

1. Press B for the Brush. In the palette bar, set **Smoothing** to 0%. Write your name.
   - It draws as it always has.
2. Set Smoothing to 50% and write your name again, slowly.
   - The line trails the pointer a little and comes out steadier. When you let go, it finishes where the pointer is.
3. Set Smoothing to 100% and draw a few loops.
   - Very smooth, with the line trailing well behind. Small wiggles of the pointer don't move it at all.
4. Still at 100%, hold Shift and drag across.
   - A straight line, as before.
5. Press P for the Pencil and draw a squiggle.
   - No smoothing: it follows the pointer exactly.
6. Press K for the Redact Brush and paint across some lines; then press E for the Eraser and erase a stroke.
   - Both are smoothed the same way, using the same Smoothing value.
7. Quit Colorbee and open it again. Choose the Brush.
   - Smoothing is still where you left it.
8. Tell me how 50% and 100% feel: too much trailing, too little, or about right.

### Test: Stages 29 and 30: Text layers

**Passed Leah's hand test on 2026-10-31.**

Use `TestImages/Help/Sample Screenshot.png`. Choose **Don't Save** when you close it. Press ⌘L if the Layers panel
isn't showing.

**A. Making a text layer**
1. Press T for the Text tool. In the palette bar, check **Editable** (at the right end).
2. Click above the "Account" heading and type `Hello Bee`. Click somewhere else on the picture to place it.
   - A new layer named "Hello Bee" appears above Background, with a small "Aa" badge on its picture and "Text ·
     Normal · 100%" under its name.
3. Click once more on an empty part of the picture, type `Second`, and click away.
   - "Second" gets a layer of its own.

**B. Editing it**
4. With the Text tool still chosen, double-click right on the words "Hello Bee".
   - The box opens with "Hello Bee" in it, and the palette bar shows its font and size.
5. Change it to `Hello there`, click **B** (Bold) and pick a different font. Click away.
   - The words change, the layer's name becomes "Hello there", and there's no second copy underneath.
6. Press ⌘Z.
   - It's back to "Hello Bee" in its first font.
7. In the Layers panel, double-click the "Hello Bee" layer's small picture.
   - The box opens again. Press Esc without changing anything. Nothing changes, and History has no new step.

**C. When it becomes pixels**
8. Press B for the Brush and paint across "Hello Bee".
   - Nothing is painted. A message says to choose Layer ▸ Rasterize Text first.
9. Choose Layer ▸ Rasterize Text. Paint across it again.
   - Now the paint goes on, and the "Aa" badge is gone. Press ⌘Z twice: it's a text layer again.
10. Choose the Redact Brush (K) and paint over "Hello Bee".
    - It's redacted. The layer is now plain pixels, and its name has become "Text". Press ⌘Z: the words and the
      name come back.
11. Choose Image ▸ Resize and Skew… (⌘E) and set 200%. Zoom in on the text.
    - The text is sharp, not blurry. Press ⌘Z.
12. Choose Image ▸ Rotate ▸ 90° Clockwise, then double-click the text with the Text tool.
    - A message says turned text can't be edited. Choose Image ▸ Rotate ▸ 90° Counter-Clockwise: now a double-click
      opens it. Press Esc.

**D. Saving**
13. Choose File ▸ Save As… and save a copy as a project wherever you like. Close it and open that copy.
    - Double-click the text with the Text tool: it still opens for editing. Press Esc.
14. Choose File ▸ Export… as PNG and look at the file.
    - The text is in the picture.
15. Uncheck **Editable**, type a word and click away.
    - It goes into the active layer as pixels, as before, with no new layer.

### Test: Only the layer below, saved

**Passed Leah's hand test on 2026-10-31.**

A fix found while building stage 29: a layer set to **Only the layer below** lost that setting when its project was
saved. Use `TestImages/Several Layers/Opacity Test.colorproj`, and choose **Don't Save** when you close it.

1. Click Blue, then choose Layer ▸ New Layer (⇧⌘N). Paint wide strokes across the whole canvas.
2. Check **Only the layer below** near the top of the Layers panel. The paint shows only on the blue block.
3. Choose File ▸ Save As…, save a copy as a project, close it, and open that copy.
   - The paint still shows only on the blue block, and the box is still checked.

### Test: Moving the window from the toolbar's empty space

**Passed Leah's hand test on 2026-10-31.**

Leah, 2026-10-31. Any picture, or a new one (⌘N).

1. Press T for the Text tool. The toolbar's Size and Outline/Fill spots are empty.
2. Drag from that empty space, just right of the drawing tools.
   - The window moves.
3. Double-click the same spot.
   - The window zooms (or does whatever your Mac's title-bar double-click is set to). Double-click again to put it back.
4. Press U for Shapes. Click Outline and Fill.
   - Their menus open as before; the window doesn't move.

### Test: Shape fill color

**Passed Leah's hand test on 2026-10-31.**

Leah, 2026-10-31: a shape with only one part draws it in Color 1. Use any picture, such as
`TestImages/Stage 5a Practice.png`, and choose **Don't Save** when you close it.

1. Press U for Shapes and choose the Rectangle. Set **Outline** to None and **Fill** to Solid.
2. Click a pink swatch, so Color 1 is pink.
   - The Fill swatch in the toolbar turns pink.
3. Drag out a square.
   - It's solid pink.
4. Right-drag another square.
   - It's filled with Color 2.
5. Set **Outline** to Solid and drag a square.
   - A pink outline, filled with Color 2, as before. The Fill swatch shows Color 2 again.

### Test: Stages 27, 28a and 28b: Layer masks

**Passed Leah's hand test on 2026-10-31.**

Choose **Don't Save** when you close a test picture. Press ⌘L if the Layers panel isn't showing.

A mask is a black-and-white picture attached to a layer: where the mask is black, the layer is hidden; where it's
white, the layer shows.

**A. A mask on a layer** (`TestImages/Several Layers/Opacity Test.colorproj`)
1. Click the Blue row. Choose Layer ▸ Layer Mask ▸ Add Mask.
   - A white square appears on Blue's row, next to Blue's picture, with an outline. The outline means you're painting
     on the mask.
   - The swatches in the palette bar turn to grays. To see the change, click the Red row (colors come back), then
     click Blue's white square (grays again).
2. Press D, then X. Color 1 is now black.
3. Press B for the Brush and paint across the blue block.
   - Where you painted, Blue is hidden and the stripes show through.
4. Press X (Color 1 is now white) and paint over the same spot.
   - Blue comes back.
5. Press X again (black) and paint one stroke across the blue block. Choose Edit ▸ Undo on Active Layer (⌥⌘Z).
   - The stroke goes, and Blue shows there again.
6. Paint one more black stroke across the blue block, and leave it there for the next steps.
7. Shift-click Blue's mask square.
   - A red ✕ appears on it, and all of Blue shows. Shift-click it again: the stroke hides Blue again.
8. Option-click the mask square.
   - The canvas shows only the mask: white, with your black stroke. Option-click it again to go back.
9. Click Blue's own picture (just left of the mask square).
   - The outline moves to Blue's picture, and the swatches are in color again.
   - Paint a stroke across the part of the blue block that still shows: it paints Blue's pixels. Press ⌘Z.
10. Choose Layer ▸ Layer Mask ▸ Apply Mask.
    - The picture looks the same, but the mask square is gone: the hidden part of Blue is erased for real.
    - Press ⌘Z: the mask is back.
11. Choose File ▸ Save As…, save a copy as a project wherever you like, close it, and open that copy.
    - Blue still has its mask, with your stroke.
12. Choose File ▸ Export… as PNG and look at the file: it matches the screen.

**B. A picture with one layer** (`TestImages/Photo Editing/Dull Photo.png`)
13. Choose Layer ▸ Layer Mask ▸ Add Mask Hiding All.
    - The whole photo disappears, and the checkerboard shows.
14. Press D (Color 1 is white). Press B and paint across the middle.
    - The photo comes back where you painted.
15. Press ⌘S.
    - A Save panel opens to save a project (.colorproj), not the PNG: a mask can only be kept in a project. Click
      Cancel.

**C. A mask on an adjustment layer** (`TestImages/Photo Editing/Color Chart.png`)
16. Press M and drag a box around the top row of colors.
17. Choose Layer ▸ New Adjustment Layer ▸ Desaturate.
    - The whole picture turns gray.
18. Choose Layer ▸ Layer Mask ▸ Add Mask, then press ⌘D to deselect.
    - Only the top row is gray now; everything else is back in color. (Add Mask uses the selection when there is
      one.)
19. Choose Layer ▸ Layer Mask ▸ Invert Mask.
    - It flips: the top row is in color, and everything else is gray. Press ⌘Z.
20. Choose Layer ▸ Merge Adjustment.
    - The picture looks the same, but the Desaturate row is gone: its look is now part of the pixels. Press ⌘Z.

**D. Masks on groups, and "Only the layer below"** (`Opacity Test.colorproj` again, freshly opened)
21. Click Red, ⌘-click Green, and press ⌘G.
    - Group 1 appears with Red and Green inside it, and Group 1's row is chosen.
22. Choose Layer ▸ Layer Mask ▸ Add Mask. Press D, then X (Color 1 is black). Press B and paint across both the red
    and green squares.
    - Both squares are hidden where you painted.
23. Click the Blue row, then choose Layer ▸ New Layer (⇧⌘N).
    - A new layer appears just above Blue.
24. Click a bright swatch, such as orange, and paint wide strokes all over the canvas, well outside the blue block.
25. Check **Only the layer below** near the top of the Layers panel.
    - The paint now shows only on top of the blue block. Everywhere else, it's gone.
26. Drag Blue's row up above Yellow's.
    - The new layer moves with Blue, and still shows only on the blue block.
27. Choose File ▸ Save As…, save a copy as a project, close it, and open that copy.
    - Everything looks the same. Export a PNG: it matches the screen.

### Test: Stages 25 and 26: Layer groups

**Passed Leah's hand test on 2026-10-30.**

Use `TestImages/Several Layers/Opacity Test.colorproj` (layers Background, Red, Green, Blue, Yellow). When you close
it, choose **Don't Save**. Press ⌘L if the Layers panel isn't showing.

**A. Making and showing groups**
1. Click Red, then ⌘-click Green. Choose Layer ▸ Group Layers (⌘G).
   - A "Group 1" row appears with a folder icon, and Red and Green are indented under it. The picture doesn't change.
2. Click the arrow on Group 1's row: Red and Green fold away. Click it again: they're back.
3. Click Group 1's eye: Red and Green both disappear from the picture, and their rows dim. Click it again.
4. With Group 1 active, set Opacity to 50%: Red and Green fade together. Set it back to 100%.
5. Choose File ▸ Save As… and save a copy as a project wherever you like, close it, and open that copy.
   - The group, its layers and their settings are all as they were.
6. Choose File ▸ Export… as PNG and look at the file: it matches the screen.

**B. Adjustments inside a group**
7. Click Green, then choose Layer ▸ New Adjustment Layer ▸ Hue/Saturation and drag Hue a long way.
   - It sits inside Group 1. With the group's blend mode at **Pass Through** (the top of the blend menu with Group 1
     active), it changes every colored layer below it, in the group or not (the black and white stripes have no hue
     to change).
8. Click Group 1 and choose **Normal** in the blend menu.
   - Now it changes only the layers below it inside the group (Red and Green); anything below the group keeps its
     colors.

**C. Moving layers in and out**
9. Drag Blue's row down onto Group 1's row: Blue goes inside the group, at its top, indented.
10. Drag Blue's row up above Group 1's row: Blue is out of the group again, no longer indented.
11. Click Yellow, then ⌘-click Blue. Right-click one of them and choose Group Chosen Layers: "Group 2" holds them.
12. Drag Group 2's row down onto Group 1's row: Group 2 sits inside Group 1, indented twice. ⌘Z.

**D. Working with a group**
13. Click Group 1, then Layer ▸ Merge Group (⇧⌘E): one layer named "Group 1" that looks the same. ⌘Z.
14. Click Group 1, then Layer ▸ Duplicate Layer (⌘J): "Group 1 copy" with copies of everything inside. ⌘Z.
15. Click Group 1's padlock and choose Lock All. Click Red and try to paint on it with the Pencil: nothing happens.
    Unlock the group.
16. Click Group 1, choose Layer ▸ Align ▸ Left: Red and Green move together, keeping their places. ⌘Z.
17. Click Group 1, then Layer ▸ Ungroup (⇧⌘G): Red and Green stay where they are, no longer indented. ⌘Z.
18. Option-click Red's eye: only Red shows (its group stays on). Option-click it again.

**E. Your everyday beta 7** (optional; don't save there)
19. Open the copy saved in step 5 in your everyday beta 7: every layer is there, just not grouped.

### Test: Review round 9 fixes

**All 16 steps passed Leah's hand test on 2026-10-29** (step 3 after a second fix to Reset Range). Results in
[Review/RESULTS.md](Review/RESULTS.md), round 9. Grouped by picture. When you close a test picture, choose
**Don't Save**, so the test images stay as they are. Show the panels you need from the View menu: Layers (⌘L),
Adjustments, History (⌘Y).

**A. `TestImages/Photo Editing/Color Chart.png`**

1. **Snapshot after a crop.** Press ⌘Y to show the History panel. Choose Edit ▸ New Snapshot…, then click Take
   Snapshot: "Snapshot 1" appears under Snapshots in the History panel. Press M (Rectangle Select) and drag a box over
   the top-left quarter of the picture. Choose Image ▸ Crop to Selection. Click "Snapshot 1" in the History panel: the
   whole chart comes back.
   - Open the Edit menu: **Undo on Active Layer is greyed out.**
   - Press ⌘Z: the cropped picture comes back, at the cropped size. Press ⌘Z again: the whole chart.
2. **Snapshots wait for an effect.** Choose Effects ▸ Gaussian Blur…. While its bar is open, **the camera button next
   to "Snapshots" and the "Snapshot 1" row are greyed out.** Click Cancel: they work again.
3. **Point Color's Range.** Choose Adjustments ▸ Adjust Photo…. In Point Color, click its eyedropper, then the Red
   patch. Drag Hue to about +50. Drag the Range slider to about 80: while you hold it, everything but the reds turns
   gray (the Range view); let go and it's in color again. Control-click the Range slider and choose Reset Range.
   - **The slider jumps back to the middle (50), and the picture stays in full color.** Click Apply: it stays in
     color. Press ⌘Z.
4. **White balance through a curve.** Choose Adjustments ▸ Adjust Photo…. In Filters, click Vivid Cool: the gray
   patches turn slightly blue. In Tone Curve, set Darks to −100 and Lights to +100. Click the eyedropper beside Warmth,
   then click the Gray 128 patch.
   - **Gray 128 comes out gray**, not orange. Click Cancel.
5. **Readout over a paste.** Hover over the Red patch and note the hex in the status bar. Press M and drag a small box
   inside the Red patch. Press ⌘C, then ⌘V. Drag inside the pasted square to move it onto the Blue patch. Don't click
   anywhere else.
   - Hover over the pasted square: **the status bar shows the red hex**, not the blue.
   - With the pointer still on it, press ⌃⌘C, then paste into TextEdit: the red hex.
   - Open the Edit menu with the mouse: **Copy Color as Hex is greyed out** (the pointer has left the picture).
   - Close the picture with Don't Save.

**B. `TestImages/Stage 9 Practice Cutout.png`** (an orange circle, a blue star with a soft glowing edge and a green
square, on see-through)

6. **Moving onto a locked layer.** Choose Layer ▸ Lock Transparent Pixels. Press M and drag a box just around the
   green square. Drag inside the box to move the square up and to the left, so it half covers the star's lower-right
   point.
   - **Green shows only where it's over the star**; the half over the see-through area doesn't show.
   - Where the square used to be is now a white square: on a locked layer, moving leaves Color 2 behind inside the
     shape, as the Eraser does. That's expected.
   - Press ⌘D to place it: **nothing changes on screen.** Press ⌘Z.
7. **A soft edge put back.** Right-click the red swatch in the palette bar, to make Color 2 red. Press M and drag a
   box around the star's top point, glow included. Press → once, then ← once, then ⌘D. Zoom in on the glow.
   - **The glow looks as it did, with no red tint.**
8. **A shadow on a locked layer.** Close with Don't Save, open the picture again, and choose Layer ▸ Lock Transparent
   Pixels. Choose Effects ▸ Drop Shadow…, drag Across all the way right (200), and click Apply.
   - The canvas grows wider on the right, and **no shadow appears anywhere**: the see-through area, old and new, stays
     see-through. Close with Don't Save.

**C. `TestImages/Several Layers/Opacity Test.colorproj`** (layers Background, Red, Green, Blue, Yellow; Red is at
57% opacity)

9. **Isolating after an undo.** In the Layers panel, Option-click Red's eye: only Red shows. Press ⌘Z: everything
   shows. Click Green's eye to hide Green. Option-click Red's eye again.
   - **Only Red shows** (not every layer).
   - Press ⌘Z until everything shows again.
10. **Clipped eyedropper.** Click the Red layer. Choose Layer ▸ New Adjustment Layer ▸ Adjust Photo. In the Layers
    panel, turn on "Only the layer below". In the Adjustments panel's Point Color, click the eyedropper, then click a
    red part of the picture.
    - **The new dot is a strong red**, the Red layer's own color, not a paler mixed red. Close with Don't Save.

**D. `TestImages/Photo Editing/Dull Photo.png`**

11. **Esc during a hand drag.** Choose Layer ▸ New Adjustment Layer ▸ Adjust Photo. In the Adjustments panel's Tone
    Curve, click the small hand at the top-left corner of the curve. Press on the picture and drag up so it brightens.
    While still holding the button, press Esc, then let go.
    - **The History panel shows a new step**, and the window's close button shows a dot (unsaved changes).
12. **A wheel's double-click.** On the same layer, in Color Grading's Shadows tab, drag the wheel's point toward blue
    and let go. Double-click the wheel near its orange edge: the point goes back to the middle. Press ⌘Z.
    - **The point goes back to blue**, not to the orange edge. The History panel shows one step for the double-click.
    - Close with Don't Save.

**E. `TestImages/Photo Editing/Texture Practice.png`**

13. **Same as Last.** Choose Adjustments ▸ Adjust Photo…. Set Sharpness, Texture and Noise Reduction to 50 and click
    Apply. Press ⌘Z. Choose Adjustments ▸ Adjust Photo: Same as Last.
    - **The window doesn't freeze**, and a moment later the change appears as one "Adjust Photo" step.
    - Press ⌘Z.
14. **Export size limit.** Choose File ▸ Export…, Format JPEG, turn on "Limit file size to", type 150 with KB, press
    Tab, and save it as "Limit A". Choose File ▸ Export… again, click in the number box, change it to 600, and **click
    Save straight away**, without pressing Return or Tab. Save as "Limit B".
    - In Finder, **"Limit B" is bigger than 150 KB** (and no more than 600 KB). Delete both files afterwards.
15. **Big blur, smooth drawing.** Choose Layer ▸ New Adjustment Layer ▸ Gaussian Blur and set its Radius to 100. In
    the Layers panel, click the picture's own layer. Press P (Pencil) and draw on the picture.
    - **No lag** while drawing; the status bar's color catches up when you let go.
16. **Detail blurs while resizing.** In the Layers panel, click the Gaussian Blur layer and press ⌘⌫ to delete it. Choose Layer ▸ New Adjustment Layer ▸ Adjust Photo
    and set Texture −100, Noise Reduction 100 and Sharpness 30. Open Sharpness's finer settings with its arrow and set
    Radius to 2.5. Slowly drag the window's corner to resize it.
    - **The picture stays smooth, with no flicker.** Close with Don't Save.

### Test: Stage 24: Align and Distribute

**Passed Leah's hand test on 2026-10-29.**

Test file: `TestImages/Several Layers/Align Practice.colorproj` (three colored badges, each on its own layer). Run
`make run` first.
1. Click Badge 1, then Shift-click Badge 3, so all three badges are chosen. Choose Layer ▸ Align ▸ **Left**: their
   left edges line up. ⌘Z.
2. With the three still chosen, choose Align ▸ **Distribute Vertically**: the gaps between them, top to bottom, are
   equal. ⌘Z.
3. Click just Badge 2, then Align ▸ **Centers** and then **Middle**: it sits in the middle of the canvas. ⌘Z twice.
4. With just Badge 3 chosen, draw a small selection near the right edge, then Align ▸ **Left**: a message says it
   would push part of Badge 3 off the canvas, and nothing moves.
5. Lock Badge 1 and choose all three: the Align items are greyed out.

### Test: Stage 23: Lock transparent pixels

**Passed Leah's hand test on 2026-10-29.**

Test file: `TestImages/Stage 9 Practice Cutout.png`. Run `make run` first.
1. Open the cutout and choose Layer ▸ **Lift Subject to New Layer**, then click the circle and star: a Subject layer
   with just them. Click the Subject layer, then click its **padlock** and choose **Lock Transparent Pixels**: the
   padlock shows a lock in a square.
2. Pick a big red Brush and paint slowly across the subject and the empty space around it: the circle and star turn
   red, and the empty area stays empty the whole time, not only when you let go.
3. Use the **Fill** bucket and the **Gradient** inside the shapes, and outside them: only the shapes change.
4. Use the **Eraser** across a shape: it paints Color 2 inside the shape, and leaves no hole.
5. Choose Image ▸ Flip ▸ **Horizontal**: the layer flips as usual and is still locked. ⌘Z.
6. Save (it's a project, since it has two layers), close and reopen: the padlock still shows it's locked.

### Test: Stage 22: Select All Layers, isolate a layer, Stamp Visible

**Passed Leah's hand test on 2026-10-29.**

Test file: `TestImages/Several Layers/Opacity Test.colorproj`. Run `make run` first.
1. Choose Layer ▸ **Select All Layers** (⌥⌘A): every layer in the Layers panel is tinted as chosen.
2. Hold **Option** and click Green's eye: only Green shows. Option-click it again: everything that was showing is
   back.
3. Option-click Green's eye, then click another layer's eye to show it, then Option-click Green's eye again:
   everything shows.
4. Choose Layer ▸ **Stamp Visible**: a new layer named "Stamp" appears above the active one. Option-click its eye:
   with only the stamp showing, the picture looks the same. ⌘Z twice.

### Test: Stage 21: Auto-redact faces (passed 2026-10-28)

Test files: `TestImages/Auto-Redact Faces.png` (three made-up faces and an email) and
`TestImages/Stage 10/Three Page Test.pdf`. Run `make run` first.
1. Open the faces picture and choose Redact ▸ **Auto-Redact…**. The email and **Face 1**, **Face 2** and **Face 3**
   are listed, each boxed on the canvas, the boxes covering hair and chin. A note says faces can be missed.
2. Untick **Face 2**, choose **Pixelate**, and Apply: the email and the other two faces are pixelated, and the middle
   face isn't. ⌘Z: all back in one step.
3. Open the PDF and choose Auto-Redact: no faces are listed, and its text matches are as before.
4. If you have a photo of your own with people in it, try it too (it stays on your Mac): each face should be found.

### Test: Stage 20: Color readout and Eyedropper sample size (passed 2026-10-28)

Test files: `TestImages/Photo Editing/Color Chart.png` (its colors are listed in `Color Chart.txt`),
`TestImages/Help/Sample Screenshot.png` and `TestImages/Photo Editing/Old Adjust Photo.colorproj`. Run `make run`
first.
1. Open the chart and move over a patch: the status bar (the strip along the bottom) shows a swatch, "sRGB" and its
   numbers, and the hex.
   To copy a hex: click the little **eyedropper** at the start of that readout, then click a color in the picture:
   "Copied #…" shows at the bottom of the canvas. Paste in Notes to check. Or point at a color and press **⌃⌘C**.
2. Point at the gray around the picture: the readout shows a dash.
3. Open the screenshot, choose the **Eyedropper**, and set **Sample Size** 5 × 5. Point at the soft edge of a
   letter: the readout shows an in-between color; click, and Color 1 is that color. At **1 px**, one exact pixel.
4. Open `Old Adjust Photo.colorproj` and point at a corner, where the vignette darkens it. Hide the Adjust Photo
   layers: the readout changes, so it was reading what you see.

### Test: Stage 19: Export: color space and Limit file size (passed 2026-10-28)

Test file: `TestImages/Stage 9 Practice Photo.png`. Run `make run` first.
1. Choose File ▸ **Export…**, JPEG, and **Color: sRGB**. Open the file in Preview, then Tools ▸ Show Inspector:
   the profile is sRGB.
2. Export again with **Keep Document's**: Display P3, as before.
3. Turn on **Limit file size to** 200 KB: the Quality slider greys out, and "Fitting the file into 200 KB…" shows
   briefly. Finder shows the file as 200 KB or less.
4. Choose PNG: the size limit is greyed out.
5. Back on JPEG, limit 5 KB: a message says it can't be that small, with the smallest it can be, and nothing is
   saved.
6. In Colorbee ▸ Settings ▸ Export Presets, set **Slack**'s color to sRGB, then File ▸ Export As ▸ Slack: the PNG's
   profile is sRGB. Set it back to Keep.

### Test: Stage 18b: Canvas Size anchor (passed 2026-10-28)

Test file: `TestImages/Help/Sample Screenshot.png` (1200 × 760). Run `make run` first.
1. Choose Image ▸ **Canvas Properties…**: the Anchor squares show the middle one chosen. Make it 1400 × 960 and press
   OK: an even 100 px border on every side, filled with Color 2. ⌘Z.
2. Open it again, click the **top-middle** square, and make it 1200 × 960: all 200 px of new space is below the
   picture. ⌘Z.
3. Again, with the middle square, make it 1000 × 560: 100 px is cut from every side. ⌘Z: the whole picture is back.
4. Open Canvas Properties once more: the anchor is back on the middle square.
5. Draw a selection, then make the canvas bigger with the middle square: the selection moves with the picture.

### Test: Stage 18a: Trim (passed 2026-10-28)

Test files: `TestImages/Trim Practice.png`, `TestImages/Trim Practice Solid.png` and
`TestImages/Stage 9 Practice Cutout.png`. Run `make run` first.
1. Open `Trim Practice.png` and choose Image ▸ **Trim**. The see-through border is gone, tight around the orange
   box, the soft blue circle (its blurry edge kept whole) and the thin line. The status bar shows 491 × 331.
2. Open `Trim Practice Solid.png` and choose **Trim**: the white border is gone (561 × 411), though it isn't
   perfectly even white.
3. Open the cutout, choose Image ▸ **Remove Background**, click the subject, then choose **Trim**: the edges are
   tight around what's left. ⌘Z brings the full size back in one step.
4. Choose **Trim** again on the trimmed picture: a beep, since there's no border left.

### Test: Stage 17: Photo geometry (passed 2026-10-28)

Test files: `TestImages/Stage 9 Practice Perspective.png` and `TestImages/Photo Editing/Dull Photo.png`. Run
`make run` first.
1. Open the perspective photo and choose Image ▸ **Perspective Correction…**. "Finding corners…" shows briefly, then
   the corners sit on the whiteboard's corners (the bottom-left one may need a nudge). Nudge one, then press
   **Reset**: it goes back. Press Return: the whiteboard is a straight-sided rectangle and its grid lines are
   straight. ⌘Z.
2. Open `Dull Photo.png` and choose Perspective Correction…: after a moment the corners are just inside the edges,
   as before (there's no rectangle to find). Esc.
3. Choose Image ▸ **Crop…** and drag a corner of the box: thirds show while you drag. Let go and press **O**: the
   name "Grid" shows at the bottom and a grid shows for a moment. Keep pressing O: Diagonal, Triangle, Golden Ratio,
   Golden Spiral, then Thirds again. Drag the box: the guides you chose show while you drag. Esc.

### Test: Stage 16: Drag on the picture to adjust (passed 2026-10-28)

Test file: `TestImages/Stage 9 Practice Photo.png`. Run `make run` first.
1. Open the photo and choose Adjustments ▸ **Adjust Photo…**. In **Tone Curve**, click the **hand** in the graph's
   top-left corner: it turns blue, and the pointer shows up-and-down arrows over the picture.
2. Drag up on a dark part of the hills: the Shadows or Darks slider rises, and the curve lifts there. Drag down on
   the bright sky: Highlights or Lights falls.
3. Hold **Space** and drag: the picture pans instead.
4. In **Color Mixer**, click **Saturation**, then the hand beside the tabs. Drag down on the sky: Blue (and maybe
   Aqua) saturation drops. Drag on a gray part: a beep, and nothing changes.
5. Press **Esc**: the hand turns off. Apply, then ⌘Z: it all comes off in one step.

### Test: Stage 15: Tone curve and clipping warnings (passed 2026-10-28)

Test files: `TestImages/Stage 9 Practice Photo.png` and `TestImages/Photo Editing/Color Chart.png`. Run `make run`
first.
1. Open the practice photo and choose Adjustments ▸ **Adjust Photo…**. A histogram is at the top. Set Exposure +80:
   the histogram moves right.
2. Click the small triangle at the histogram's **right** corner: the moon and bright sky turn red where they've
   blown out. Lower Exposure: the red shrinks. Click the triangle again: the red goes.
3. Click the **left** triangle and set Exposure −100: the darkest parts turn blue. Turn it off again.
4. Press Cancel. Open `Color Chart.png`, choose Adjust Photo, and open the new **Tone Curve** section under Light.
   Set **Darks** −40: the gray ramp's lower middle darkens, the ends stay black and white, and the curve dips.
5. Drag the middle triangle under the graph to the right: the dip moves right with it.
6. Turn on the highlight warning, then press Apply: the result has no red in it. ⌘Z.

### Test: Stage 14: Vignette and Grain (passed 2026-10-28)

Test files: `TestImages/Photo Editing/Dull Photo.png` and `TestImages/Photo Editing/Old Adjust Photo.colorproj`. Run
`make run` first.
1. Open `Old Adjust Photo.colorproj`: its vignette looks just as before.
2. Open `Dull Photo.png` and choose Adjustments ▸ **Adjust Photo…**. Vignette is now in a new **Effects** section,
   with **Grain** under it. Set Vignette to −50, then click the arrow beside Vignette.
3. **Roundness** +100: the darkening becomes a circle. −100: closer to a rectangle. **Feather** 0: a hard edge.
   **Midpoint**: the darkening moves in or out.
4. Set **Grain** to 50 and zoom to 100%: film-like grain. Click the arrow beside Grain and drag **Size** up: coarser.
   **Roughness** up: more uneven.
5. Press Apply, export as PNG, and open the export at 100% next to Colorbee at 100%: the same grain. Then ⌘Z.
6. Set Vignette and Grain again, then use the filter menu's **Save as Filter…**, named "Film". Open another picture,
   choose **Film**, and set its intensity to 50%: half the vignette and grain, the same shape, and grain the same
   size. One of your older filters shows no vignette or grain.
7. Choose Film again and **As Adjustment Layer**: the screen shows the same vignette and grain. Delete the Film
   filter when you're done.

### Test: Stage 13: Sharpening and Noise Reduction in detail (passed 2026-10-28)

Test files: `TestImages/Photo Editing/Old Adjust Photo.colorproj`, `TestImages/Photo Editing/Hazy.png` (it has
grain) and a real photo of yours taken in low light, if you have one. Run `make run` first.
1. Open `Old Adjust Photo.colorproj`: it looks just as before, sharpening and noise reduction included.
2. Open `Hazy.png`, choose Adjustments ▸ **Adjust Photo…**, and zoom to 200%. In Detail, click the **arrow** beside
   Noise Reduction: Detail, Color and Color Detail appear. Set Noise Reduction to 60: the grain smooths. Drag its
   Detail to 100: more grain comes back; to 0: smoother still.
3. On your low-light photo, set **Color** to 60: colored speckles fade, and the brightness grain stays.
4. Back on `Hazy.png`, click the arrow beside **Sharpness** and set Sharpness to 60. Drag **Radius** from 0.5 to
   3 px: the sharpening grows coarser.
5. Hold **Option** and drag **Masking**: the picture turns black and white, white where it would sharpen. Let go: the
   photo is back. Set Masking to 80: the smooth sky stays smooth, and edges are still sharpened.
6. Press Apply, then Export as PNG, and open the export: it looks like the screen did. Then ⌘Z.
7. Choose **As Adjustment Layer** with these settings instead: the screen shows the same sharpening and smoothing,
   and Option-dragging Masking in the Adjustments panel shows the mask there too.

### Test: Stage 12: History Snapshots (passed 2026-10-28)

Test files: `TestImages/Photo Editing/Dull Photo.png` and `TestImages/Auto-Redact Practice.png`. Run `make run` first.
1. Open `Dull Photo.png` and choose **Edit ▸ New Snapshot…**. It suggests "Snapshot 1"; type **Start** and click
   Take Snapshot. The History panel opens with **Start** under a "Snapshots" heading.
2. Paint a stroke, choose Adjust Photo ▸ **Noir** ▸ Apply, then draw a selection and choose Image ▸ **Crop to
   Selection**. Click **Start**: the whole photo is back as it began, full size. The newest step is "Go to Snapshot".
3. ⌘Z: you're back at the cropped Noir version.
4. Click **Start**, paint a stroke, then click **Start** again: the stroke is gone. It still works.
5. Control-click **Start** and choose **Rename…**: rename it. Then Control-click it and choose **Delete**: it's gone.
6. Click the panel's **camera** button 11 times, pressing Return each time: the 11th time, a message says the page
   has 10 snapshots, the most it can keep, and to delete one first.
7. In Finder, duplicate `Auto-Redact Practice.png` and open the copy. Make any small change and ⌘S, so the file has
   an earlier version. Take a snapshot. Choose Auto-Redact, Solid Fill, Apply, then ⌘S, and when asked, choose
   **Remove Earlier Versions and Undo History**. The snapshot is gone from the History panel. Delete the copy when
   you're done.

### Test: Stage 11: .cube looks (passed 2026-10-28)

Test files: `TestImages/Photo Editing/Dull Photo.png` and the three looks in `TestImages/Photo Editing/Looks`. Run
`make run` first.
1. Open `Dull Photo.png` and choose Adjustments ▸ **Adjust Photo…**. Click the **…** button by the filters and
   choose **Import Filter…**, then pick `Looks/Warm.cube`. A **Warm** filter appears in the strip, already chosen,
   and the photo warms up.
2. Drag the filter's intensity to 50%: half as warm.
3. Import `Looks/Identity.cube`: an **Identity** filter appears (named from the file, since it has no title inside),
   and the photo looks just as it did before any filter.
4. Choose **Warm** again, then **As Adjustment Layer**. Save as a project, close it, and reopen it: still warm.
5. Import `Looks/Curve 1D.cube`: a message says one-dimensional .cube files aren't supported, and nothing is added.
6. In Finder, make a copy of any text file and rename it to end in `.cube`. Import it: a message says it isn't a
   .cube look Colorbee can read, and nothing is added.
7. With **Warm** chosen, use the **…** menu's **Export Filter…**, then delete Warm from the strip and import the
   exported file: Warm is back and works the same.
8. Delete the Warm and Identity filters when you're done, so they don't clutter your filter strip.

### Test: Stage 10: Graduated selection (passed 2026-10-28)

Test file: `TestImages/Stage 9 Practice Photo.png`. Run `make run` first.
1. Choose Edit ▸ **Graduated Selection**. The bar says "Drag from where it's fully selected to where it fades out",
   and Apply is greyed out.
2. Drag from the top of the sky down to the hills. A line appears with a handle at each end and a white guide across
   the picture at each end; the red tint is clear at the top and grows toward the hills. Press Return.
3. Choose Adjustments ▸ Adjust Photo… and set Exposure −40: the top of the sky darkens most, fading smoothly to no
   change at the hills. Apply, then ⌘Z.
4. Choose **Graduated Selection** again and drag a line. Drag its bottom handle further down: the fade stretches.
   Drag somewhere away from the handles: a new line starts there.
5. Hold Shift while dragging: the line snaps to straight down, straight across or 45°. Esc cancels.

### Test: Stage 9: Color Range and Luminance Range (passed 2026-10-28)

Test files: `TestImages/Stage 9 Practice Photo.png`, `TestImages/Photo Editing/Color Chart.png`. Run `make run` first.
1. Open the practice photo and choose Edit ▸ **Color Range…**. A bar opens with Fuzziness 25%, Replace, Sample All
   Layers and "Click a color in the picture." Apply is greyed out.
2. Click the sky: everything but the sky gets a red tint. Raise Fuzziness: more of the blue joins in (the tint pulls
   back); lower it: less. Press Return: the sky is selected, with ants around it.
3. Choose Adjustments ▸ Adjust Photo… and set Saturation +40: only the sky changes, fading softly into the hills.
   Apply, then ⌘Z: the photo is as it was.
4. Choose **Color Range…** again, click the sky, then Shift-click the moon: the moon loses its tint too. Esc: nothing
   changes.
5. Draw a box selection over the hills. Choose **Color Range…**, click **Add** in the bar, then click the sky: the
   sky and the box are both untinted. Press Return: both are selected.
6. Open `Color Chart.png` and choose Edit ▸ **Luminance Range…**: it opens at Shadows (0–30), with **Shadows** blue.
   The dark parts are untinted: the dark end of the gray ramp (fading in past the ants), Gray 0, Gray 64 and Skin dark,
   and also Red, Blue, Purple and Magenta, which are darker than they look. Click **Highlights**: it turns blue, and the
   light end of the ramp and the light swatches are untinted instead. Drag the two handles and Smoothness: the untinted part follows, and once the range isn't
   70–100 none of the three is blue. Press Return.
7. Open `TestImages/Stage 9 Practice Cutout.png`, choose **Color Range…** and click the empty checkerboard: a beep.

### Test: Stage 8: Paste in Place (passed 2026-10-28)

Test file: `TestImages/Help/Sample Screenshot.png`. Run `make run` first for a fresh Release copy.
1. Marquee a button near the bottom right, then press ⌘C.
2. Scroll or zoom so the top-left of the image shows, then choose Edit ▸ **Paste in Place** (⌥⇧⌘V): the copy lands
   exactly over the original (drag it aside to check, then ⌘Z).
3. Press ⌘V instead: it lands at the top-left of the view, as before. ⌘Z.
4. Press ⌘N for a new image, then ⌥⇧⌘V: the button lands at the same place in the new image (if the new image is
   smaller and it wouldn't land on it, it pastes as ⌘V does).
5. Open any picture in Preview, select part of it and copy it. Back in Colorbee, press ⌥⇧⌘V: it pastes as ⌘V would,
   with no beep.
6. Click a picture in Clipboard History: it pastes as before (Clipboard History doesn't remember places).

### Test: Stage 7: Expand, Contract and Smooth (passed 2026-10-28)

Test file: `TestImages/Magic Wand Practice.png`. Run `make run` first for a fresh Release copy.
1. Press W and click the red circle. Choose Edit ▸ Modify Selection ▸ **Expand…**: an "Expand Selection" sheet opens
   at 2 px, with a red tint over what isn't selected. Drag to 10 px: the tint pulls back evenly all round the circle.
   Click OK: the marching ants sit 10 px outside the circle.
2. Choose **Contract…** and type 20: the selection shrinks evenly inside the circle. Click OK.
3. Choose **Contract…** again and type 100: "Nothing would be left selected" shows and OK is greyed out. Click
   Cancel: the selection is as it was.
4. Click the black star with the wand, then choose **Smooth…** and set 6 px: the star's sharp points round off. OK.
5. Click the white background near the title (Tolerance 0, Contiguous on): the title's letters are holes in the
   selection. Choose **Smooth…** at 3 px: the holes where the letters are fill in. Cancel.
6. Click the red circle, then Edit ▸ **Feather…** 10 px, OK. Then **Expand…** 5 px, OK, and press Delete: the
   circle is cut out with a soft, fading edge, a little bigger than the circle. ⌘Z.
7. Press ⌘A, then **Contract…** 10 px: the whole canvas stays selected; the ants stay at the canvas's edges. OK.

### Test: Faster Color Grading, Color Mixer and Point Color (passed 2026-10-28)

Leah found that dragging a Color Grading wheel lagged badly (2026-10-28). Each drag step redoes the whole picture in
the background, and every core was counting the same shared references up and down for every pixel. With Color
Grading, Point Color or the Color Mixer, that made each step 15 to 50 times slower than the plain sliders. The math
now runs about as fast as the sliders, and every one of the 16.7 million colors comes out exactly as before.

Use `make run`, then open `TestImages/Photo Editing/Texture Practice.png` and make it big: Image ▸ Resize and Skew… to
375% (6000 pixels wide).

1. Open Adjust Photo and open **Color Grading**. Drag the Shadows wheel's point around in circles: the picture keeps
   up with the wheel, with no long pauses.
2. Switch to Highlights and do the same, then drag Balance and Blending back and forth: no lag.
3. In **Color Mixer** ▸ Hue, drag Green back and forth: it keeps up too. Turn on Black & White and drag Blue: it keeps up.
4. In **Point Color**, pick a green from the grass and drag its Hue: it keeps up.
5. Press Return to apply, then ⌘Z: it's all undone in one step.
6. Choose Layer ▸ New Adjustment Layer ▸ Adjust Photo, then set Color Mixer ▸ Hue Green +60 and drag the Shadows
   wheel: the canvas follows the drag smoothly.

### Test: Stage 6: Point Color (passed 2026-10-28)

Test files: `TestImages/Photo Editing/Color Chart.png`. Run `make run` first for a fresh Release copy.
1. Open `Color Chart.png` and choose Adjust Photo. In **Point Color** (under the Color Mixer), click its eyedropper,
   then click the **Orange** patch: a swatch appears, with Hue, Saturation, Luminance and Range sliders.
2. Drag **Hue** to +50: the Orange patch leans toward yellow; Red, Yellow and the skin patches don't change.
3. Press and hold the **Range** slider's knob: everything Orange doesn't touch turns gray. Still holding, drag it to
   100: the Yellow patch now shows in color too. Let go: the colors come back, and Yellow has shifted a little. Set
   Range back to 50 (Control-click it).
4. Click the eyedropper again, then the **Skin medium** patch, and drag its Saturation to −80: that patch dulls, and
   Orange keeps its change. Click the first swatch: its sliders show again.
5. With the skin swatch chosen, click the minus button: it's removed. Apply, then ⌘Z.
6. Choose Layer ▸ New Adjustment Layer ▸ Adjust Photo. In the Adjustments panel's Point Color, click the eyedropper,
   then the **Blue** patch, and drag Hue to +60: only the Blue patch shifts. ⌘Z undoes the shift, and ⌘Z again the
   picked color.

### Test: Stage 5: Color Grading (passed 2026-10-28)

Test files: `TestImages/Photo Editing/Color Chart.png`, `TestImages/Stage 9 Practice Photo.png`. Run `make run` first for a fresh Release copy.
1. Open `Color Chart.png` and choose Adjust Photo. Under the Color Mixer there's **Color Grading**. On the **Shadows**
   tab, drag the point on the wheel about halfway out toward aqua (the left). On the **Highlights** tab, drag it
   halfway out toward orange (the right, a little up). The gray ramp's dark end turns teal and its light end orange.
   The small dot on the wheel shows where the other wheel is.
2. Drag **Balance** to the right: more of the ramp turns orange.
3. Double-click the wheel: its point goes back to the middle. Click Reset.
4. Drag a point while holding **Option**: it moves slowly, for fine changes. Cancel.
5. Open `TestImages/Stage 9 Practice Photo.png`, Adjust Photo, set teal shadows and orange highlights as in step 1,
   then ⋯ ▸ Save as Filter… named "Teal and Orange". Set its Intensity to 50%: the same colors, half as strong. Cancel.
6. Open Adjust Photo again, turn on **Black & White** (in the Color Mixer), then set the Shadows wheel toward blue and
   the Highlights wheel toward yellow: a split-toned black and white. Apply, then ⌘Z.

### Test: Stage 4: Color Mixer and Black & White (passed 2026-10-28)

Test files: `TestImages/Photo Editing/Color Chart.png` (its colors are listed in `Color Chart.txt`), `TestImages/Stage 9 Practice Photo.png`. Run `make run` first for a fresh Release copy.
1. Open `Color Chart.png` and choose Adjust Photo. Under Color there's a **Color Mixer** section. Choose its
   **Saturation** tab and drag **Blue** to −100: only the Blue patch turns gray; Aqua, Purple, the skin patches and
   the grays stay as they are.
2. Click Reset. Choose the **Hue** tab and drag **Green** to +100: the Green patch leans toward aqua, and nothing
   else moves.
3. Click Reset. Turn on **Black & White**: the chart turns gray, like the Mono filter, and the tabs give way to eight
   sliders. Drag **Red** to +60: the Red patch becomes a lighter gray (Orange and Magenta a little); Blue, Green and
   the gray patches don't change. Cancel.
4. Open `TestImages/Stage 9 Practice Photo.png`, Adjust Photo, Color Mixer ▸ **Luminance**, Blue −40: the sky
   darkens; the hills and the moon don't. Apply, then ⌘Z.
5. Open Adjust Photo again, set Luminance Blue −40 again, then ⋯ ▸ Save as Filter… named "Blue Sky". Set its
   Intensity to 50%: the sky darkens half as much. Cancel.
6. On `Color Chart.png`, Adjust Photo, Hue tab, Green +100, then **As Adjustment Layer**. File ▸ Export… as a PNG and
   open it in Preview: the patches look the same as in Colorbee.

### Test: Stage 3: Texture and Dehaze (passed 2026-10-28)

Test files: `TestImages/Photo Editing/Hazy.png`, `TestImages/Photo Editing/Texture Practice.png`. Run `make run` first for a fresh Release copy.
1. Open `Hazy.png` and choose Adjust Photo. Drag **Dehaze** (in Light, after Brilliance) to +50: the haze lifts, the
   hills turn green again and the sky deepens. Drag it on to +100 and look at the sky at 100%: a smooth gradient with
   fine grain, no stripes. Apply, then ⌘Z.
   (Remade 2026-10-28: the first `Hazy.png` had no grain, so its sky held only a few shades and Dehaze stretched them
   into stripes. Real photos have grain that hides those steps; the new picture does too. Leah confirmed real photos
   don't stripe.)
2. Open Adjust Photo again and drag Dehaze to −50: the picture gets hazier. Cancel.
3. Open Adjust Photo again, Dehaze +50, then ⋯ ▸ Save as Filter… named "Clear". Open `Texture Practice.png` and
   choose Clear: it gets clearer and more contrasty too (filters keep Dehaze). Cancel.
4. On `Texture Practice.png`, zoom to 200% on the hills. Adjust Photo, **Texture** (in Detail, after Definition)
   +60: the grass grain gets crisper, with no glow along the hills' edges. Try −60: it smooths.
5. Set Texture back to 0 and Definition to +60: now a wider glow runs along the hills' edges. That's the difference
   between them. Cancel.
6. Open Adjust Photo, Texture +60, then **As Adjustment Layer**. Choose the Background layer and paint a few Brush
   strokes across the hills: drawing stays smooth, and the strokes get the crisper look too.
7. File ▸ Export… as a PNG and open it in Preview. Zoom both to 100%: the grass looks the same.

### Test: Stage 2: Same as Last, and copy and paste settings (passed 2026-10-28)

Test files: `TestImages/Stage 9 Practice Photo.png`, `TestImages/Photo Editing/Color Cast.png`. Run `make run` first for a fresh Release copy.
1. Open `TestImages/Stage 9 Practice Photo.png` and choose Adjustments ▸ Adjust Photo…. Choose **Vivid**, set
   Exposure +20, and Apply.
2. Open `Color Cast.png` and choose **Adjustments ▸ Adjust Photo: Same as Last**: it gets Vivid and Exposure +20 at
   once, as one step ("Adjust Photo" in the History panel). ⌘Z.
3. Back on the practice photo, open Adjust Photo, choose **Noir**, and click **Copy Settings** (the two-page icon beside Auto). Cancel.
4. On `Color Cast.png`, choose **Adjustments ▸ Paste Photo Settings**: Adjust Photo opens with Noir chosen, and the
   picture shows it in black and white before you apply. Press Return, then ⌘Z.
5. Choose **Adjustments ▸ Paste Photo Settings as Adjustment Layer**: a "Noir" layer appears. Hide it: the picture
   underneath is unchanged. Show it again.
6. With that layer chosen, set Exposure −30 in the Adjustments panel, then choose **Adjustments ▸ Copy Photo
   Settings**. Open the practice photo, choose Layer ▸ New Adjustment Layer ▸ Adjust Photo, and click **Paste Settings** (the clipboard
   icon) in the Adjustments panel: the new layer gets Noir and Exposure −30. ⌘Z undoes just that.
7. Quit Colorbee and open it again. Open any picture and choose Adjust Photo: Same as Last: Noir is applied (the last
   settings used were the pasted layer's, in step 5).
8. In Preview, copy a picture (⌘C). In Colorbee, open Adjust Photo on any picture, click Copy Settings, Cancel, then press ⌘V:
   the picture from Preview pastes, so copying settings didn't replace it.

### Test: Stage 1b: Whites and the white-balance eyedropper (passed 2026-10-28)

Test files: in `TestImages/Photo Editing/`, `Color Cast.png`, `Dull Photo.png` and `Bright Photo.png`; also
`TestImages/Stage 9 Practice Cutout.png`. Run `make run` first for a fresh Release copy.
1. Open `Color Cast.png` and choose Adjustments ▸ Adjust Photo…. A **Whites** slider sits just above Black
   Point, and a small **eyedropper** button sits beside Warmth's number.
2. Click the eyedropper (it turns blue), then click the gray card at the top left. The card turns gray and the
   blue cast goes; Warmth is about +74 and Tint about −12, and the eyedropper is off again. Apply, then ⌘Z: it's all
   undone in one step.
3. Open Adjust Photo again, choose Vivid Warm, then use the eyedropper on the gray card: the card still comes out
   gray (Warmth about +96). Cancel.
4. Open Adjust Photo again and click the eyedropper, then press **Esc**: the eyedropper turns off and Adjust Photo
   stays open. Press Esc again: Adjust Photo closes.
5. Open Adjust Photo again and drag Whites to +60: the moon and the bright sky get brighter, and the dark hills
   barely change. Drag it to −60: the brights dim. Cancel.
6. Open `Dull Photo.png`, Adjust Photo ▸ Auto: Whites moves up and shows "Set by Auto". Cancel. Open
   `Bright Photo.png` (it has a pure white cloud), Adjust Photo ▸ Auto: Whites stays at 0. Cancel.
7. Open `TestImages/Stage 9 Practice Cutout.png` and choose Image ▸ Remove Background. Open Adjust Photo, click the
   eyedropper, then click an empty (checkered) area: a beep, and the eyedropper stays on. Press Esc, then Cancel.
8. On `Color Cast.png`, choose Layer ▸ New Adjustment Layer ▸ Adjust Photo. In the Adjustments panel, click the
   eyedropper, then the gray card: the card turns gray. ⌘Z undoes it in one step; ⇧⌘Z brings it back. Save as a
   project, close and reopen: still gray, and Warmth and Tint show the same numbers.

### Test: Stage 1a: Adjust Photo groundwork (passed 2026-10-27)

Test files: in `TestImages/Photo Editing/`, `Old Adjust Photo.colorproj`, `Old Adjust Photo (as shown before stage 1a).png`
and `Old Filter.colorbeefilter` (all saved by the code before stage 1a); also `TestImages/Stage 9 Practice Photo.png`
and `TestImages/Help/Sample Screenshot.png`. Run `make run` first for a fresh Release copy (a test build: it keeps its
filters in Application Support ▸ Colorbee Test Builds, starting from a copy of yours).
1. Open `TestImages/Stage 9 Practice Photo.png` and choose Adjustments ▸ Adjust Photo…. The filter strip has
   **all of your own saved filters** (such as My Filter 2), each looking as it does in beta 7. Cancel.
2. Open `Old Adjust Photo.colorproj`, and open `Old Adjust Photo (as shown before stage 1a).png` in Preview beside
   it: they look the same. Click each Adjust Photo layer and check its numbers in the Adjustments panel:
   - **Every Slider:** Exposure +10, Brilliance +15, Highlights −20, Shadows +25, Contrast +12, Brightness +8, Black
     Point +6, Saturation +18, Vibrance +22, Warmth +14, Tint −6, Sharpness 30, Definition 20, Noise Reduction 15,
     Vignette −25.
   - **Vivid Warm 60%:** Vivid Warm chosen, Intensity 60%, with Exposure −5, Contrast +10, Warmth −8.
   - **Layer Below Only:** Saturation −40, Brightness +10, Sharpness 25.
3. In the filter menu (the ⋯ beside Filters), choose Import… and pick `Old Filter.colorbeefilter`: an "Old Filter"
   chip appears. On the practice photo, Adjust Photo ▸ Old Filter: warmer and more colorful, as in beta 7. Cancel.
4. On the practice photo, Adjust Photo: Vignette +60 (the edges darken) and Saturation +30. Choose ⋯ ▸ Save as
   Filter… and name it "Dark Edges". Vignette and Saturation go back to 0, Dark Edges is chosen, and the picture
   doesn't change. Cancel.
5. Open `TestImages/Help/Sample Screenshot.png`, Adjust Photo, choose Dark Edges: the corners darken. Intensity
   50%: half as dark. Back to 100%, then As Adjustment Layer: the corners still darken. File ▸ Export… as a PNG and
   open it in Preview: its corners match the screen.
6. In Adjust Photo, click the **Light**, **Color** and **Detail** headings: each folds away and opens again. Leave
   Detail folded, quit Colorbee, reopen it and open Adjust Photo: Detail is still folded. It's folded in the
   Adjustments panel for an Adjust Photo layer too.
7. In the old project, hide **Vivid Warm 60%** and **Layer Below Only** (their eyes). Choose ⋯ ▸ Save Filter from
   Layers… and name it "Every Slider Filter": it's saved (beta 7 would say there are no color or tone layers). On the
   practice photo it changes the colors and lightens the corners a little, with no sharpening.
8. Quit, then open your everyday beta 7: your filters are just as they were, and Dark Edges, Old Filter and Every
   Slider Filter aren't there (test builds keep their own).

### Test: Sidebar shortcut (passed 2026-10-27)

Test image: `TestImages/Stage 9 Practice Photo.png` (any picture works). Run `make run` first for a fresh Release copy.
1. Open the test image. If the sidebar on the right is closed, press **⇧S**: it opens.
2. Show **History** and **Info** too (⌘Y, ⌥⌘I), so three panels are showing.
3. Press **⇧S**: the whole sidebar hides and the canvas gets wider. Press **⇧S** again: it comes back with the same three panels.
4. Open the **View** menu: **Sidebar** is just above Layers, shows **⌃⌘S**, and has a checkmark. Choose it: the sidebar hides, and the checkmark is gone next time you open the menu. Press **⌃⌘S**: it's back.
5. Press plain **S**: Clone Stamp is chosen, and the sidebar doesn't move.
6. Choose the Text tool, click the canvas and type a capital **S**: it types the letter, and the sidebar stays.
7. Open **Adjust Photo**. Press **⇧S**: the sidebar stays (its sliders live there). View ▸ Sidebar is greyed out. Cancel Adjust Photo.
8. **Colorbee ▸ Settings ▸ Shortcuts**: **Sidebar** appears under Tools and Canvas Keys as ⇧S, and under View as ⌃⌘S.

### Test: Right-click chooses the layer (passed 2026-10-27)

No test image needed; a new image with three added layers.
1. Click Background, then right-click Layer 2: it turns blue as the menu opens. Delete Layer removes Layer 2.
2. Choose Layers 1 and 3 (⌘-click), right-click Layer 3: both stay chosen and the menu says Merge Layers, Duplicate Layers and so on.
3. Right-click a layer that isn't chosen: only it is chosen, and the menu says "Layer". Control-click works the same. Plain clicks, dragging, the eye and the padlock work as before.

### Test: Adding from the layer menu (passed 2026-10-27)

Test image: `TestImages/Several Layers/Opacity Test.colorproj`. Run `make run` first for a fresh Release copy.
1. Right-click **Green**. The menu starts with **New Layer** and **New Adjustment Layer ▸**, then a line, then Merge Down and the rest.
2. Choose **New Layer**: "Layer 1" appears just above Green and is active.
3. Right-click **Red** and point at **New Adjustment Layer ▸**: the same kinds as Layer ▸ New Adjustment Layer, with icons. Choose **Invert**: it appears just above Red, the Adjustments panel shows it, and the red block and everything under it turn inverted.
4. ⌘Z twice: both are gone. Close without saving.

### Test: Review T fixes (passed 2026-10-27)

Run `make run` first for a fresh Release copy. Save other work before step 1, in case the fix didn't take.
1. **The crash.** Open `TestImages/Help/Sample Screenshot.png`. Double-click the layer's name in the Layers panel, type `Test` and press Return. Choose **Effects ▸ Gaussian Blur…** and press **B**. Nothing happens (or a beep) and the blur bar stays open; Colorbee doesn't quit.
2. **Duplicate pairs.** Open `TestImages/Several Layers/Opacity Test.colorproj`. Click **Red**, choose **Layer ▸ New Adjustment Layer ▸ Invert** and turn on **Only the layer below**: the red block turns cyan. ⌘-click **Red** so both are chosen, then **Layer ▸ Duplicate Layers**. The block stays cyan, and the panel shows Red, Invert, **Red copy**, **Invert copy** (with its arrow).
3. **History keeps one layer.** Click **Blue**, then ⌘-click **Yellow**. Open **View ▸ History** and click an earlier step. Only the active layer is highlighted; the Layer menu says "Delete Layer", not "Delete Layers".
4. **Esc mid-look.** Open `TestImages/Stage 9 Practice Photo.png`, choose **Edit ▸ Select Subject**, click an empty corner, and press **Esc** while "Looking closer…" shows. The bar and the capsule both go away at once, and Select Subject works again straight away.
5. **Set by Auto.** On the same photo, open **Adjust Photo**, click **Auto**, then rest the pointer on a slider's name that has the wand: the tooltip says **Set by Auto**. Cancel.
6. **Drag pointer.** Choose the **Eraser** (E), press on the picture and, holding the button, drag onto the Layers panel and back onto the picture. Only the eraser square shows, with no arrow, until you let go.
7. **Quick Shift-click (finding 8).** In `Opacity Test.colorproj`, click **Red**, then Shift-click **Yellow** while lifting Shift as quickly as you can. Try a few times. Tell me if it ever chooses only Yellow.

### Test: Pointer over the sidebar (passed 2026-10-27)

Test image: `TestImages/Several Layers/Opacity Test.colorproj` (any image works).
1. Open it and show the Layers panel (⌘L). Choose the **Eraser** (E).
2. Move the pointer over the picture: the eraser's square outline follows it, and the status bar shows the pixel position.
3. Move the pointer onto the **Layers panel**: it becomes the normal arrow, the outline goes away (nothing slides under the panel), and the status bar's position clears.
4. Move back onto the picture: the eraser outline is back.
5. Try the same with the **Brush** (B) and with the page sidebar of `TestImages/Stage 10/Three Page Test.pdf`.
6. Click and drag in the Layers panel (choose a layer, drag the opacity slider): it works as before.

### Test: Several layers (passed 2026-10-27)

Test image: `TestImages/Several Layers/Opacity Test.colorproj`: black-and-white stripes, with Red, Green, Blue and Yellow blocks on their own layers, each overlapping the next. Anything not fully opaque shows the stripes through it. Run `make run` first for a fresh Release copy.
1. Open the project. The Layers panel shows Yellow, Blue, Green, Red and Background, with Yellow active.
2. Click **Red**, then **⌘-click Blue**. Red and Blue are chosen, Blue solid (active), Green between them not chosen.
3. Drag **Opacity** to **50%**. Red and Blue both fade and show the stripes; Green and Yellow stay solid. Each chosen row reads "Normal · 50%". ⌘Z once: both back to 100%.
4. With Red and Blue still chosen, set the blend mode to **Multiply**: both change, the others don't. ⌘Z.
5. **Shift-click Yellow** (Red to Yellow are chosen). Drag Opacity to **25%**: all four blocks fade together. ⌘Z.
6. Lock **Green** (its padlock), then choose Red, Green and Blue and drag Opacity to 50%: Red and Blue fade, Green stays solid. Merge Layers and Delete Layers are greyed out. Unlock Green.
7. Choose **Red** and **Blue** again and choose **Layer ▸ Merge Layers** (⇧⌘E). One layer named **Blue** sits where Blue was, and Green stays below it. Red now sits above Green too, so where they overlap, red covers that corner of green: that's expected, since the merged layer takes the top chosen layer's place. ⌘Z brings back Red and Blue.
8. Set Red alone to 50% opacity. Then choose Red and Yellow and merge: the merged layer is 100% and Normal, and the picture looks the same as before (Red still half see-through).
9. With two layers chosen, **drag one of them** to the top of the list: the other comes along, just below it.
10. **Right-click** a chosen layer: **Rename…** is greyed out, since several are chosen. Choose **Duplicate Layers**: a copy of each appears above it, and the copies are the chosen ones. Then **Delete Layers** from the right-click menu: the copies go.
11. Close without saving.

### Test: Tooltip delay (passed 2026-10-27)

No test image needed. Quit Colorbee, then run `make run` for a fresh Release copy (the delay is read at launch).
1. Rest the pointer on the **Pencil** in the toolbar: its tooltip shows after about half a second.
2. Rest it on the **Sidebar** button, a sidebar panel button and a palette color: same quick delay.
3. Open a menu and rest on an item, such as **View ▸ Sidebar**: same.
4. Rest the pointer on a button in another app, such as Finder's toolbar: that one still takes its usual time.

### Test: Easier sliders (passed 2026-10-27)

Test image: `TestImages/Stage 9 Practice Photo.png`. Run `make run` first for a fresh Release copy.
1. Choose **Adjustments ▸ Adjust Photo…**. The slider knobs are a little bigger than before.
2. Point at the word **Definition**: the pointer shows left-right arrows. Press there and drag right. The Definition slider follows, as if you'd dragged its knob, and the photo updates live.
3. Click once on the word **Exposure** without dragging: nothing changes.
4. Drag sideways on the **number box** of a slider: that works too.
5. Press **Apply**, then ⌘Z: the whole Adjust Photo change comes back off in one step.
6. Add an adjustment layer (**Layer ▸ New Adjustment Layer ▸ Hue/Saturation**). In the Adjustments panel, drag sideways on the **Saturation** name line: the slider follows. ⌘Z once undoes that drag.
7. Hover the wand mark next to a slider that **Auto** moved (press Auto in Adjust Photo first): check whether "Set by Auto" still shows. If not, tell me.

### Test: Subjects always wait for a click (passed 2026-10-28)

Test image: Leah's `Downloads/toughcat.png` (not in the repo: it's a personal photo). Run `make run` first for a fresh Release copy.
1. Open the photo and choose **Layer ▸ Lift Subject to New Layer**. Nothing is lifted yet: the bar says "Click the subject you want, even a small one, or press Return for the one Colorbee found."
2. Click the **orange cat**. "Looking closer…" shows for a second, then a new **Subject** layer appears with just the orange cat. Hide the bottom layer to check, then show it again.
3. Choose **Lift Subject to New Layer** again and press **Return**: a Subject layer with the black and white cats together (Vision sees them as one).
4. Choose **Edit ▸ Select Subject**, then press **Esc**: the bar goes away and nothing changed.

### Test: Lifting one subject after another (passed 2026-10-28)

Test image: Leah's `Downloads/test.jpeg` (not in the repo: it's a personal screenshot). Run `make run` first for a fresh Release copy.
1. Open the picture and choose **Layer ▸ Lift Subject to New Layer**. Click the **bat in the upper right**. The Layers panel opens (close it first with the toolbar's Layers button to see this), a new **Subject** layer appears just above the picture's layer, and the picture's layer is still the highlighted (active) one.
2. Choose **Lift Subject to New Layer** again and click the **catgirl**. A second **Subject** layer appears with her on it. Hide the bottom layer to check.
3. ⌘Z twice: both Subject layers go, one per ⌘Z, and the picture is as it was.

### Test: Small subjects (passed 2026-10-27)

Test image: Leah's `Pictures/Final Fantasy/new/ffxiv_09022024_205711_085.png` (not in the repo: it's a personal screenshot). Run `make run` first for a fresh Release copy.
1. Open the picture and choose **Layer ▸ Lift Subject to New Layer**. The bar asks you to click one, and now says "even a small one".
2. Click **Evelyn's yellow raincoat**. "Looking closer…" shows for a second, then a new **Subject** layer appears with just Evelyn, without her shadow. Hide the bottom layer to check. ⌘Z.
3. Choose **Edit ▸ Select Subject** and click her **head**: the marching ants go around her.
4. Choose Select Subject again and click the **stone floor** well away from anyone: "Looking closer…", then a beep, and the bar stays. Press **Esc**.
5. Choose Lift Subject again and press **Return**: the three big things are lifted as before, without Evelyn. ⌘Z.
6. Open `TestImages/Auto-Redact Practice.png` (a screenshot) and choose Select Subject. If no subject is found, the bar now says to click one. **Apply** is greyed out and Return does nothing. Press **Cancel**: nothing changed.

### Test: Save starts in the picture's folder (passed 2026-10-27)

Test images: `TestImages/Stage 9 Practice Photo.png` and `TestImages/Stage 10/Three Page Test.pdf`. Run `make run` first for a fresh Release copy. Press **Cancel** in every panel below, so nothing gets saved into TestImages.
1. ⌘N for a new image, ⌘S, and save it to the **Desktop**, so the last folder used is somewhere else. Close it.
2. Open `Stage 9 Practice Photo.png`. Add a layer (⇧⌘N), then ⌘S. The Save panel is in **TestImages**, named **Stage 9 Practice Photo**, as a Colorbee project. Cancel.
3. **File ▸ Export…**: also in **TestImages**. Cancel. Try an **Export As** preset and **Export as PDF**: both in TestImages. Cancel each.
4. Open `Three Page Test.pdf` and press ⌘S: the panel is in **Stage 10**. Cancel.
5. ⌘N for a new image and ⌘S: the panel is on the **Desktop** (the last folder used), as before. Cancel.
6. Back on the Stage 9 photo, Save As (⇧⌘S) to the Desktop. Then **File ▸ Export…**: it now starts on the **Desktop**, where the project is. Cancel. You can delete the Desktop test files afterwards.

### Test: Tool keys right after opening (passed 2026-10-27)

Test image: `TestImages/Stage 9 Practice Photo.png`. Run `make run` first for a fresh Release copy. Don't click the image during steps 1–4.
1. Open the test image. Right away, press **⇧S**: the sidebar hides. Press it again: it's back.
2. Press **P**: the Pencil is chosen. Press **B**: the Brush.
3. ⌘N for a new image, and press **⇧S** and **P** in it straight away: both work.
4. Click the **Layers** button in the toolbar, then a panel button at the top of the sidebar (History, say). Press **P**, then **⇧S**: both still work.
5. Double-click the size box in the toolbar and type a number: the digits go in the box, and nothing else changes. Press Return.
6. Choose the Text tool, click the image and type **"Pass"** with a capital P: the letters are typed, and neither the tool nor the sidebar changes.

### Test: Buttons show their keys (passed 2026-10-27)

Test image: `TestImages/Stage 9 Practice Photo.png` (any picture works). Run `make run` first for a fresh Release copy. Hover over each thing for a second until its tooltip shows.
1. The **Sidebar** button at the far right of the toolbar: **Sidebar (⇧S)**.
2. Click the **Retouch** button (the wand with rays), then hover **Clone Stamp** in its menu: **Clone Stamp (S): Option-click where to copy from**.
3. Choose the Pencil and hover the **size box**: **Size of the Pencil. [ and ] change it.**
4. Hover a few tools for a spot check: Pencil **(P)**, Fill **(G)**, Magic Wand **(W)**, Step Badge **(N)**. Gradient and Ellipse Select have no key, so they show just their names.
5. **Colorbee ▸ Settings ▸ Shortcuts**: change **Larger Size** to **=**. Hover the size box again: **[ and = change it.** Then click the ↺ next to Larger Size to put it back to **]**.

### Test: Info panel (passed 2026-10-24)

Test image: `TestImages/Info Panel/Photo With Location.jpg` (made-up iPhone details and a made-up location). Run `make run` first for a fresh Release copy.
1. Open the test photo. Choose **View ▸ Info** (⌥⌘I). The sidebar shows **Info** with File, Image and Photo sections: JPEG image, 86 KB, 1600 × 1000 px, Display P3, Apple iPhone 17 Pro, 1/120 s, ƒ/1.8, Oct 5, 2026, and **Location: Removed**.
2. Try to type in a value: nothing changes. Drag across a value and press ⌘C: it copies.
3. Click the ⓘ button at the top of the sidebar: Info hides. If it was the only panel showing, the sidebar closes.
4. Show Info again and add a layer (⇧⌘N): Layers says 2, and Kind says "Not saved yet" (a layered image becomes a new project).
5. ⌘N for a new image: no Photo section. Save it as a PNG: Kind becomes PNG image and a Size appears.
6. Open `TestImages/Stage 10/Three Page Test.pdf`: Page says "1 of 3" and Resolution 200 DPI. Click page 2 in the page sidebar: "2 of 3".
7. Quit and reopen Colorbee: a window that had Info showing still shows it.

### Test: Darker toolbar capsules (passed 2026-10-15)

1. Quit Colorbee and open it again (the Release copy), with any image.
2. Each toolbar group (selection tools, drawing tools, Size, Outline/Fill, Layers and Sidebar) sits in a capsule a shade darker than the window, and the icons stand out more.
3. Press **E**, **U** and **M**: Size and Outline/Fill appear and disappear with their capsules, and no empty capsule is left behind.
4. Switch to dark mode (Settings ▸ Appearance or the Mac's): the capsules are a shade lighter than the dark window.
5. Make the window narrow: groups that don't fit go into the » menu at the right.

### Test: Review S fixes: big Match Tone strokes (passed 2026-10-23)

Code review round 7 (`Docs/Review/RESULTS.md`). Rebuild with the script (option 2), then quit and reopen Colorbee. Use a copy of `TestImages/Stage 9 Practice Photo.png` (Option-drag it to the Desktop, so the original isn't changed).

1. **No freeze:** open the copy. Image ▸ Resize and Skew…, 500%, OK (8000 × 5000). View ▸ Zoom to Fit. Retouch ▸ Clone Stamp, Size 300, Match Tone on. Option-click the photo, then paint one long back-and-forth stroke covering most of it. As soon as you let go, click to paint a dab: Colorbee answers within a second or so (before, up to about 25 seconds of spinning wheel).
2. **The tone is saved on close:** press ⌘S. Paint another big stroke from a bright spot over a darker part, and as soon as you let go press ⌘W. Reopen the copy: the stroke is blended in, not bright.
3. Delete the copy from the Desktop.

### Test: Help menu quick links (passed 2026-10-22)

Every help page in the Help menu (Leah, 2026-10-22). Rebuild with the script (option 2), then **quit and reopen Colorbee**. _First try: the links gave "content unavailable". Help Viewer was reading an old screenshot copy's help book (deleted), and Colorbee's registration at launch didn't always stick; it now registers its help book again right before opening any page._

1. Open the Help menu: Search, Colorbee Help (⌘?), then a "Guides" heading with 8 guides and a "Reference" heading with 7 pages.
2. Hover over a few: each shows its one-line description.
3. Choose **Fix Up a Photo**, then **Keyboard Shortcuts**, then **Troubleshooting**: each opens Help at the top of that page.
4. The Help menu's Search field still finds help topics (try "redact").

### Test: Match Tone blends smoothly (passed 2026-10-22)

From Leah's video (2026-10-22): after a long Clone Stamp stroke with Match Tone, a lavender shape with hard edges appeared. Two causes, both fixed: Match Tone reshaded pixels the Clone Stamp hadn't copied (where its source was off the image), and it spread its correction inward in rings that met in hard lines; it now blends like a stretched membrane, as healing brushes do. The tip and help now say Match Tone is for patching like with like. Rebuild with the script (option 2) first. Use `TestImages/Stage 9 Practice Photo.png` (restored to the original).

1. Retouch ▸ Clone Stamp, size 300, Match Tone on. Option-click the moon, then paint the same long stroke as in your video, from the top left down and to the right, past where the copy runs out.
2. Wait a second after letting go: no lavender shape with hard edges. Where the copy is different from its surroundings you may see a soft glow; that's Match Tone blending, and it fades smoothly.
3. Option-click plain sky, and paint over a part of the hills' top edge: the patch blends in smoothly.
4. Hover over Match Tone in the palette bar: the tip says it's for patching like with like. Turn it off and copy the moon: a plain copy.
5. **No haze on an empty layer** (Leah's screenshot, 2026-10-22): Layer ▸ New Layer. Clone Stamp, size 30, Hardness 50%, Sample All Layers and Match Tone on. Option-click the moon and scribble a copy of it into the sky elsewhere: no light outline around where you painted, just as on the photo layer itself.

### Test: Hardening and review R fixes (passed 2026-10-22)

Damaged-file hardening and code review round 6 (`Docs/Review/RESULTS.md`). Rebuild with the script (option 2) first.

1. **Broken filter file:** Adjustments ▸ Adjust Photo…, then the ⋯ menu in its Filters ▸ Import Filter… and choose `TestImages/Hardening/Broken Levels.colorbeefilter`. Pick the "Broken Levels" filter and drag Intensity down to 50%. Colorbee keeps working (before, it crashed). Cancel, then delete the filter from the same ⋯ menu.
2. **Match Tone and the next edit** (`TestImages/Stage 9 Practice Photo.png`): Retouch ▸ Clone Stamp, size 300, Match Tone on. Option-click the sky, paint one long zigzag over a darker part, and as soon as you let go choose Effects ▸ Gaussian Blur…; wait 3 seconds and Cancel. The stroke keeps its blended tone. Then paint another zigzag, and as soon as you let go scribble across it with the Pencil and press ⌘Z: no square blocks.
3. **Match Tone on an empty layer** (same photo): Layer ▸ New Layer. Clone Stamp, size 60, Sample All Layers and Match Tone on. Option-click a plain area, then click once elsewhere: the copy blends in, not a dark disc.
4. **Checkmarks:** with View ▸ Rulers checked, choose Effects ▸ Gaussian Blur…, press ⌘R, open the View menu: Rulers isn't checked. Cancel.
5. **No pause:** Clone Stamp, size 300, Match Tone on, one diagonal stroke corner to corner; as you let go the app doesn't hitch.

### Test: Help review fixes (passed 2026-10-19)

The help accuracy review (help phase 6, `Docs/Review/RESULTS.md`): one app fix and many help corrections. Rebuild with the script (option 2) first.

1. **Paste into New Image with no window open:** close every Colorbee window (Colorbee keeps running). Copy `TestImages/Help/Sample Screenshot.png` (open it in Preview, ⌘A, ⌘C), then click Colorbee in the Dock and press ⇧⌘V. A new window opens with the screenshot. With something other than an image on the clipboard, File ▸ Paste into New Image is greyed out.
2. **Read the whole help book once** (Help ▸ Colorbee Help), as a tester would. Note anything unclear or wrong.
3. Look at the pictures on Work with layers (Layers panel), Redact a screenshot (Before/After: the email, phone and key show on the left of the divider and are covered on the right) and Settings (Export Presets, with its ?).

### Test: Help ? buttons (passed 2026-10-17)

Small round ? buttons that open the right part of Colorbee Help (help phase 5). _2026-10-17: Leah's first try opened only Auto-Redact and Export Presets (sections that existed before); the rest said "selected content is unavailable", from macOS's cached older copy of the book. Colorbee now registers its own help book at launch (`NSHelpManager.registerBooks`)._ Rebuild with the script (option 2) first. Use `TestImages/Help/Sample Screenshot.png`, and `TestImages/Stage 12/Test Camera.dng` for step 6. Each ? should open Help at the named heading (scrolled to it), not a list of search results.

1. **Auto-Redact:** open the screenshot, Redact ▸ Auto-Redact…. Click the ? at the bottom left: "What Auto-Redact checks".
2. **Resize and Skew:** Image ▸ Resize and Skew… (⌘E), click ?: "Resize and Skew", under Crop and size it in Annotate an image. Read it: does it match the sheet?
3. **Canvas Properties:** Image ▸ Canvas Properties… (⌥⌘E), click ?: "Canvas Properties", just below.
4. **Settings:** Colorbee ▸ Settings… ▸ Shortcuts, click the ? at the bottom right: "Shortcuts" on the Settings page. Then the Export Presets tab's ?: "Export Presets".
5. **Retouch:** press J, choose Remove, click the ? at the end of the palette bar: "Retouch: remove things and touch up spots". Now choose Clone Stamp and click ? again: the new "Using the Clone Stamp" section. Read it: does it make the Clone Stamp clearer?
6. **Develop:** File ▸ Open `Test Camera.dng`. Click the ? at the bottom left of the Develop window: "RAW photos".

### Test: Toolbar and palette bar polish (passed 2026-10-15)

Use a new image (File ▸ New), and any image with your own colors.

1. **Toolbar with Rectangle Select:** no Size controls and no Outline/Fill at the right, and nothing greyed out.
2. Press **E** (Eraser): the Size controls appear. Press **U** (Shapes): Size and Outline/Fill both appear. Press **M**: both go away, leaving blank space. The tool icons never move while this happens.
3. **Custom colors:** 4 boxes in 2 rows of 2 after the swatches, with fainter dashed outlines when empty. If you had custom colors before, the last 4 are there.
4. Double-click Color 1, pick 5 different colors one after another: the 5th replaces the oldest.
5. **Swap arrow:** a small grey curved arrow, top right of the color wells: it points left at one end, curves over the top, and points down at the other, like your drawing. Click it: Color 1 and Color 2 swap. It never shows a blue box.
6. **Canvas shadow:** a soft shadow around the white canvas, a little stronger along the bottom. Try View ▸ Zoom In and Zoom Out, and dark mode: it stays soft and follows the canvas.

### Test: Menu order and the new Redact menu (passed 2026-10-15)

Use any image, such as `~/Downloads/colorbee tests/E1 Screenshot.png`.

1. The menu bar reads Colorbee, File, Edit, View, Image, Layer, Page, Adjustments, Effects, Redact, Window, Help.
2. **Redact:** Auto-Redact… at the top; below a "Batch Redact" heading, Blur…, Pixelate… and Solid Fill with Color 1. With nothing selected, Solid Fill is greyed out (Blur… and Pixelate… still work, on the whole image). Draw a selection over the email and Solid Fill hides it.
3. **Effects** no longer has any redaction items.
4. **Image:** Flip is right under Rotate. Lift Subject to New Layer is gone from here and is in **Layer**, under Delete Layer.
5. **File:** New, Paste into New Image, Open…, Open Recent, then Import from iPhone or iPad on its own.
6. **View:** Pixel Grid, Rulers, Before/After together; then Layers, Adjustments, History, Clipboard History, Page Sidebar, Status Bar. ⌘R puts a checkmark by Rulers; choose Status Bar and its checkmark goes away with the bar.
7. Settings ▸ Shortcuts lists Auto-Redact and the three Batch Redact commands under Redact, with any shortcuts you'd set still there.

### Test: RAW Develop sliders are fast
_2026-10-11: passed Leah's hand test on 2026-10-11._ GPU audit recommendation 1: the Develop window's previews reuse one `CIRAWFilter` instead of re-reading the file on every change. On Leah's 45 MP CR3 a preview went from about 390 ms to 33–47 ms, byte-identical to a fresh decode (checked with a scratch tool). The final develop still makes its own filter. Rebuild with the script (option 2) first. Use Leah's own 45 MP CR3 (or any large RAW photo).
1. File ▸ Open the CR3. The Develop window opens; the first preview takes about as long as before.
2. Drag Exposure back and forth. The preview keeps up with the slider instead of lagging.
3. Try Temperature, Shadows and Noise Reduction: all quick.
4. Click Open. The photo opens looking like the last preview.

### Test: Saving keeps the last Step Badge
_2026-10-11: passed Leah's hand test on 2026-10-11._ Found by the new Editor tests: the badge you clicked last is still being placed (you can drag it) until your next click, and Save, Export, Share, Print and Copy left it out of what they wrote, though it showed on screen. They now place it first, as they already did for shapes and text. Autosave still leaves it movable. Rebuild with the script (option 2) first. Use `TestImages/Help/Sample Screenshot.png`.
1. Open the screenshot, pick Step Badge (N) and click three places: 1, 2, 3. Don't click anything else.
2. File ▸ Export… (⌥⌘S) as a PNG on the Desktop, then open that PNG: all three badges are there, including 3.
3. Back in Colorbee, badge 3 can no longer be dragged (it's placed), and ⌘Z removes only badge 3. The next click makes a new 3.
4. Click to make badge 4, then Edit ▸ Copy (⌘C) with nothing selected and Edit ▸ Paste into New Image (⇧⌘V): the new image has badge 4.

### Test: Review O, batch B: soft edges near transparency
_2026-10-13: passed Leah's hand test on 2026-10-13 (check 5 rewritten first: the first version kept the pupil far from the soft edge, so it was fully fixed, as it should be)._ See `Docs/Review/RESULTS.md`, round 5, session O findings 3, 9 and 11. Rebuild with the script (option 2) first.
1. **Clone Stamp on an empty layer** (`TestImages/Stage 13/Remove Sky.png`): Layer ▸ New Layer. Retouch (J) ▸ Clone Stamp, Sample All Layers on, size about 80, Hardness 0. Option-click the sky and paint elsewhere on the sky: it blends in with no dark ring.
2. **Fill in a soft selection** (File ▸ New): Layer ▸ New Layer. Draw a selection box, Edit ▸ Feather… 30 px, OK. White Color 1, Fill tool, click inside: nothing visible changes (no gray frame).
3. **Blur brush** (File ▸ New): Layer ▸ New Layer, paint a thick bright yellow line with the Brush. Retouch ▸ Blur, Strength 100%, size about 60, brush along its edge a few times: the edge gets softer and stays yellow, not brown.
4. **Smudge from the edge** (`TestImages/Stage 13/Remove Sky.png`): Retouch ▸ Smudge, size about 150, Strength 100%. Press right on the left edge of the picture and drag into the sky: the sky's colors smear along; no dark, see-through smear.
5. **Red-Eye with a soft selection** (`TestImages/Stage 13/Red Eye Practice.png`): draw a selection box over the red eye whose left edge cuts down through the middle of the red pupil. Edit ▸ Feather… 30 px, OK, then Adjustments ▸ Remove Red-Eye. Zoomed in, the pupil fades gradually from fixed (inside) to red (outside), with no sharp line. With Feather 0 instead, there's a hard line at the box's edge.

### Test: Review O and P, batch C
_2026-10-13: passed Leah's hand test on 2026-10-14. Check 4 first found Match Tone doing nothing with a soft brush (since stage 13); fixed 2026-10-14, then checks 4 and 5 passed (Leah's screen recording)._ See `Docs/Review/RESULTS.md`, round 5. The release workflow change is checked when Beta 3 is published. Rebuild with the script (option 2) first.
1. **Sidebar and New Layer** (`TestImages/Help/Sample Screenshot.png`): open the sidebar, switch off every lit panel button at its top (it closes), then Layer ▸ New Layer (⇧⌘N): the sidebar opens showing the Layers panel.
2. **Sidebar during Adjust Photo** (`TestImages/Stage 9 Practice Photo.png`): Adjustments ▸ Adjust Photo…, then switch off every lit panel button at the top of the sidebar: the sliders stay. Cancel.
3. **Feather slider** (same photo, Image ▸ Resize and Skew… to 300% first): Select All, Edit ▸ Feather…, drag the slider quickly back and forth: the slider moves smoothly and the red tint catches up. OK keeps the radius shown.
4. **Match Tone on a long stroke** (same photo): Retouch ▸ Clone Stamp, tick **Match Tone**, size 300, Hardness 50%. Option-click the sky high up (darker), then paint one long stroke across the lower sky: there's no pause when you let go, and a moment later the stroke blends into the sky around it (no darker band). ⌘Z undoes stroke and tone together. Compare with Match Tone unticked: a darker band.
5. **Quick dabs with Match Tone**: size 30, Match Tone ticked. Option-click the sky, then click several spots on the moon quickly: each dab takes on the moon's color at once (texture from the sky, tone from the moon), instead of leaving a sky-colored dot.
6. **Open Recent in the help**: Help ▸ Colorbee Help ▸ Menus ▸ File: Open Recent is listed after Open….

### Test: Review O and P, batch A
_2026-10-13: passed Leah's hand test on 2026-10-13._ See `Docs/Review/RESULTS.md`, round 5. Rebuild with the script (option 2) first.

**A. Layers keep their "Only the layer below" adjustments** (`TestImages/Stage 9 Practice Photo.png`)
1. Layer ▸ New Layer, paint a big blob, then Layer ▸ New Adjustment Layer ▸ Invert and turn on **Only the layer below**.
2. Click the blob layer, then Layer ▸ New Layer: the blob stays inverted, and the new layer is at the top.
3. ⌘Z. Click the blob layer, Layer ▸ Merge Down: the picture looks exactly the same (blob inverted, photo normal).
4. ⌘Z. Click the blob layer, Layer ▸ Delete Layer: the blob and its Invert are both gone; the photo is normal. ⌘Z brings both back.

**B. Sample All Layers under an adjustment** (`TestImages/Stage 13/Remove Sky.png`)
1. Layer ▸ New Layer, then Layer ▸ New Adjustment Layer ▸ Invert. Click the empty Layer 1.
2. Retouch (J) ▸ Clone Stamp, **Sample All Layers** on. Option-click the sky and paint elsewhere: the copied sky looks inverted like the rest.

**C. Remove's limits** (`TestImages/Stage 13/Remove Sand.png`)
1. Retouch ▸ Remove, paint over something and let go, then press ⌘Z while "Filling…" shows: it stops, with "The image changed while filling. Try again."
2. (Only if you like) On a very large photo, a huge Remove area says it's too big instead of filling.

**D. The Redact Brush shows its red trail on an adjustment layer** (`TestImages/Help/Sample Screenshot.png`)
1. Layer ▸ New Adjustment Layer ▸ Hue/Saturation (it becomes the active layer).
2. Redact Brush (K): paint slowly over the email. The red see-through trail follows the pointer, and the email is redacted when you let go.

**E. Batch Redact ▸ Solid Fill on an adjustment layer** (same file, Hue/Saturation still active)
1. Draw a selection box over the phone number. Effects ▸ Batch Redact ▸ Solid Fill with Color 1 is available, and it hides the number.

**F. The Feather sheet** (`TestImages/Stage 9 Practice Photo.png`)
1. Draw a selection box, then Edit ▸ Feather…. While it's open, the Image, Layer and Edit commands are greyed out (try ⇧⌘X: nothing happens).
2. Click in the number box, type 60 and press Return: Delete then fades the hole's edge over about 60 px.

### Test: Review N fixes: redaction, clipping, Copy Text
_2026-10-11: passed Leah's hand test on 2026-10-13._ Code review round 5, session N (`Docs/Review/findings-N.md`, `RESULTS.md`). Rebuild with the script (option 2) first.

**A. Blur and Pixelate redact a soft selection completely** (`TestImages/Help/Sample Screenshot.png`)
1. Pick Rectangle Select and set **Feather** to 20 px in the palette bar.
2. Draw a selection box snugly around the made-up email address.
3. Effects ▸ Batch Redact ▸ Pixelate…, then Apply. Zoom to 400%: every letter is hidden, edges included.
4. ⌘Z, then try Effects ▸ Batch Redact ▸ Blur…: the same, nothing readable.

**B. "Only the layer below" survives saving and copying** (`TestImages/Stage 9 Practice Photo.png`)
1. Layer ▸ New Layer, and paint a big blob with the Brush.
2. Layer ▸ New Adjustment Layer ▸ Invert, then turn on **Only the layer below**: only the blob is inverted.
3. ⌘C with nothing selected, then ⌘⇧V: the new image shows only the blob inverted.
4. Back in the first window, ⌘S (it saves as a project), close it, and reopen it: still only the blob inverted, and the switch is on.
5. With the Eyedropper, Option-click the inverted blob: Color 1 becomes the inverted color you see.

**C. Copy Text and redaction** (`TestImages/Help/Sample Screenshot.png`)
1. Edit ▸ Copy Text (⌥⌘C) and wait for "Copied … words".
2. Effects ▸ Auto-Redact…, keep everything ticked, Solid Fill, Apply. Colorbee asks: "Remove the unredacted text from the clipboard?" Click Remove.
3. Paste into TextEdit (⌘V): nothing pastes.
4. Undo the redaction (⌘Z). Copy Text again, and while "Reading text…" shows at the top, quickly draw a line with the Pencil: "The image changed while reading, so nothing was copied" appears.

### Test: Straighten stays responsive
_2026-10-11: passed Leah's hand test on 2026-10-11; she prefers the crisper rotation._ GPU audit recommendation 3, both parts (Leah's choice). A: the slider's preview is turned in the background (`StraightenPlan`: plan on the main thread, render off it, commit on it) and swapped in when ready; moves made meanwhile are merged; Apply finishes the newest angle right away; Cancel, Undo or any other command drops a turn in progress. B: rotation uses vImage (`Warp.rotated`): 450 → 205 ms at 45 MP; quarter and half turns land exactly (new test); with Crop to fit the edge pixels are repeated. Drop Shadow and Border are unchanged. 4 new app tests (`StraightenPreviewTests`). Rebuild with the script (option 2) first. Use Leah's CR3 (Downloads/7762545337.cr3), developed and opened, ideally with a second layer (Layer ▸ Duplicate Layer).
1. Image ▸ Straighten…, then drag the angle slider back and forth quickly. The slider and the window keep moving smoothly; the photo catches up a moment later instead of the whole app freezing.
2. Let go at about 3°. The preview settles on 3°.
3. Move the slider, and press Apply straight away, before the preview catches up. The result is turned by the angle the slider shows.
4. ⌘Z: the photo is back as it was, in one step. ⌘⇧Z turns it again.
5. Open Straighten again, move the slider, and press Cancel (or Esc) at once. Nothing changes, and there's nothing new to undo.
6. Draw a line along something that should be level: the angle and preview follow, as before.

### Test: Adjust Photo, Sharpen and Skew are faster
_2026-10-11: passed Leah's hand test on 2026-10-11._ GPU audit recommendations 2 and 4. Adjust Photo remembers each color's result on images of 2 MP and up (`ColorMemory`: a 64 MB table shared by all cores with atomic writes, freed after each run). The serial loops in blur (copy-in, coverage, alpha), Effects' copy-back, Sharpen and Skew now run on all cores. Results are byte-identical: 22 outputs (blur, Sharpen, Adjust Photo all and color-only, at 0.06 and 2.2 MP, with and without a soft selection, with see-through pixels; Skew both ways, smooth and sharp) hashed the same with the old and new code. Synthetic 45 MP timings, taken while a game was running: Sharpen 349 → 168 ms, Skew both ways 1,089 → 170 ms, Adjust Photo color only 580 → 230 ms, all sliders 1,006 → 769 ms; blur unchanged (its time is vImage's). Rebuild with the script (option 2) first. Use Leah's CR3 (Downloads/7762545337.cr3) and `TestImages/Stage 9 Practice Photo.png`.
1. Open the CR3 and click Open in the Develop window.
2. Adjustments ▸ Adjust Photo…: drag Exposure and Warmth. The preview follows faster than before (it used to take about a second per change).
3. Turn up Sharpness and Definition too, then Apply. The photo looks the same as the preview. ⌘Z undoes it in one step.
4. Effects ▸ Sharpen… on the photo: quicker than before, and it looks the same as it always has.
5. Image ▸ Resize and Skew… (⌘E) with 20° horizontal and 20° vertical skew: it finishes in a moment.

### Test: Help, phase 4: the reference
_2026-10-11: passed Leah's hand test on 2026-10-11._ Seven reference pages: Tools, Menus, Keyboard shortcuts, Panels, Settings, Privacy and Troubleshooting. Menus and Keyboard shortcuts are generated from the app by `make help` (`HelpDump.swift` writes the menus as JSON with `-ColorbeeDumpMenus`, no window; `Scripts/help-pages.py` writes the pages). Also: tooltips added for Batch Redact ▸ Blur… and Pixelate…, Export As and Import from iPhone or iPad; the brush hint no longer says "Shift has no effect". The Settings ▸ Shortcuts picture is still current. Rebuild with the script (option 2) first.
1. Help ▸ Colorbee Help: the contents page has a Reference list with seven pages.
2. Open any menu, pick three commands, and find each on the **Menus** page with the same name and shortcut.
3. In Settings ▸ Shortcuts, compare five shortcuts with the **Keyboard shortcuts** page.
4. In the Help menu's search box, type "magic wand", then "layer", then "export". Each finds a sensible page.
5. Read **Troubleshooting** and **Privacy**: anything that sounds wrong or unclear, tell Claude.

### Test: Shift straightens the brushes and Eraser
_2026-10-10: passed Leah's hand test on 2026-10-11._ Holding Shift while dragging keeps the stroke on one line, across or up and down from where it started, as the Pencil always did. Rebuild with the script (option 2) first. Use `TestImages/Help/Sample Screenshot.png`.
1. Brushes ▸ Marker, yellow Color 1. Hold Shift and drag along the "Email" row, wobbling the mouse up and down: the highlight stays perfectly level.
2. Hold Shift and drag mostly downward: the stroke goes straight down instead.
3. Without Shift, the stroke follows the mouse as before.
4. Repeat step 1 with the Round brush and with the Eraser (E): both stay level.
5. ⌘Z undoes each stroke in one step.

### Test: Help guides, phase 3
_2026-10-10: passed Leah's hand test on 2026-10-11._ Six new guides: Annotate an image, Work with layers, Fix up a photo, Pages and PDFs, Pixel art, and Save, export and share. Getting started gains the Retouch, Redact Brush and Step Badge tools and their keys (J, S, K, N); Redact a screenshot gains the Redact Brush. Written from the FRD and checked against the code (menu names, labels, keys). Notes: the iPhone import section describes only importing with no document open, since importing into an open document is pinned; Shift now straightens the brushes and Eraser too (Leah, 2026-10-10), so the highlighter tip uses it.
1. **Screenshots: taken by Claude on 2026-10-10** (window, toolbar, layers), with Leah's OK for screen access. The scene window is now 1440 points wide so the whole toolbar shows. Open the three pictures in `Help/Colorbee.help/Contents/Resources/en.lproj/images/` and check they look right.
2. Rebuild with the script (option 2). Help ▸ Colorbee Help: the contents page lists eight guides.
3. Follow each new guide with Colorbee open beside it, one at a time, using `TestImages/Help/Sample Screenshot.png` (Annotate, Pages), `TestImages/Stage 9 Practice Photo.png` (Fix up a photo, Layers), `TestImages/Stage 13/Red Eye Practice.png` (red-eye), `TestImages/Stage 12/Test Camera.dng` (RAW) and a new 32 × 32 image (Pixel art). Every step should work, and every menu name and key should match.
4. In the Help menu's search field type "clone", "PDF" and "pixel": each finds the right guide.
5. Dark mode (Settings ▸ General ▸ Dark): every page reads well.

**Help, phase 2 (2026-10-09): all 5 steps passed Leah's hand test on 2026-10-09.** Rebuild and run with the script first, then follow each guide exactly as
written on a clean launch, using `TestImages/Help/Sample Screenshot.png` (made-up details). Every step should work and
every menu name and key should match; note anything unclear.
1. Help ▸ Colorbee Help: the contents page lists **Getting started** and **Redact a screenshot**.
2. **Getting started:** read it with Colorbee open beside it. Check the toolbar, palette bar, key table, undo, sidebar and Settings descriptions against the app. Try the Magic Wand Option-click tip.
3. **Redact a screenshot:** open the sample in Preview, ⌘A ⌘C, then follow the guide from step 2 (File ▸ Paste into New Image) through Auto-Redact, Batch Redact, Before/After and the Clipboard History offer.
4. In the Help menu's search field type "redact": Redact a screenshot is listed. Type "keys": Getting started is listed.
5. Switch Colorbee to Dark (Settings ▸ General): both pages and their pictures read well.

### Test: Help, phase 1
_2026-10-09: screenshots taken by Leah (step 5); steps 1–4 passed Leah's hand test on 2026-10-11._ Plan: `Docs/HELP-PLAN.md`. Rebuild and run with the script first.
1. Help ▸ Colorbee Help: Apple's help viewer opens on a "Colorbee Help" page saying the guide is coming soon.
2. Press ⌘? from anywhere in Colorbee: the same page opens.
3. Click the Help menu and type "colorbee" in its search field: "Colorbee Help" is listed under Help Topics.
4. Turn on dark mode (Colorbee ▸ Settings ▸ General ▸ Dark, or your Mac's): the help page is readable, light text on dark.
5. **Screenshots (when the Mac is free, about five minutes).** In Terminal, in the Colorbee folder, run `make help-shots`. For each of the 9 scenes, Colorbee opens set up for it: take the picture as Terminal says (⌃⇧4, then Space, then Option-click the window; or ⌃⇧4 and drag a box for the toolbar and palette bar), then press Return. The script takes the picture from the clipboard. At the end, `Help/Colorbee.help/Contents/Resources/en.lproj/images/` has window.png, toolbar.png and the others, in light mode, with only made-up content.

**Toolbar: Brushes and Shapes with the drawing tools (2026-10-05): passed Leah's hand test on 2026-10-05.** Any image.
1. The toolbar's second group reads Pencil, Brushes, Shapes, Fill, Text, Eraser, Eyedropper, Magnifier, Gradient, Measure, and the Size box sits in its own group next to it.
2. Click Brushes and Shapes: their galleries open as before, and choosing one picks that tool.

**Palette bar tidy-up (2026-10-05): passed Leah's hand test on 2026-10-05.** Any image.
1. The palette bar has no Edit Colors… button and no palette menu: after the Alpha percentage comes a divider and the tool's own settings.
2. Double-click Color 1: the Mac color picker opens, and choosing a color changes Color 1. The same for Color 2.
3. Double-click an empty custom-color slot: the picker opens for that slot.

**Review round 4, batch C (2026-10-05): all 4 steps passed Leah's hand test on 2026-10-05.** Files: `TestImages/Stage 10/Three Page Test.pdf`,
`TestImages/Stage 6b Practice.colorproj`, `TestImages/Stage 12/Test Camera.dng`, `TestImages/Stage 5a Practice.png`,
and one of your own large RAW files (the Nikon NEF in Downloads).
1. **Drops open like File ▸ Open (L8).** Open Stage 5a Practice.png. From Finder, drag Three Page Test.pdf onto the **image itself**: a new window opens with 3 pages (nothing is pasted). Drag Stage 6b Practice.colorproj onto the window: it opens. Drag Test Camera.dng onto the image: the Develop window appears. Drag any PNG onto the image: it's still pasted as a floating selection; onto the gray area: it opens as a new image.
2. **Services (L8).** In Finder, right-click Three Page Test.pdf ▸ Services: "Open in Colorbee" is listed (macOS may need it switched on once in System Settings ▸ Keyboard ▸ Keyboard Shortcuts ▸ Services).
3. **Develop's Cancel (L9).** Open your large RAW file, press Open, and while "Developing…" shows press Esc (or click Cancel): the window closes and no photo opens.
4. **Reorder a long document (L13).** Make a PDF of 20 or more pages (as in batch B's step 5). Drag the thumbnail of page 15 up to the top of the sidebar and hold it there: the list scrolls up. Let go near the top: it becomes page 1 (or wherever you let go).

**Review round 4, batch B (2026-10-05): all 5 steps passed Leah's hand test on 2026-10-05 (4 and 5 after a second fix).** Use `TestImages/Stage 10/Three Page Test.pdf`.
1. **As Opened for pages not yet shown (K4).** Open the PDF and stay on page 1. Effects ▸ Auto-Redact…, Solid Fill, Apply (don't click any row). Click thumbnail 3, then View ▸ Before/After with As Opened: the left side shows the email and phone, the right side the black boxes.
2. **Revert Layer after a save (L12).** Open the PDF and ⌘S it as "Revert Test". Auto-Redact, Solid Fill, Apply. Click thumbnail 2, then Layer ▸ Revert Layer: page 2's email and phone come back as saved.
3. **Undo Delete Page keeps As Opened (L10).** Open the PDF, go to page 2, draw a line. Page ▸ Delete Page, then ⌘Z. View ▸ Before/After, As Opened: the left side has no line.
4. **One page keeps its size (K6; fixed again 2026-10-05: the one-page save path didn't record it).** Open the PDF, delete pages 2 and 3, Layer ▸ New Layer (so it saves as a project), ⌘S as "One Page", close and reopen it. File ▸ Export as PDF…: in Preview, Tools ▸ Show Inspector, the page is 8.5 × 11 in.
5. **Memory with many pages (K3, L4, L5, L7; fixed again 2026-10-05: each visited page kept a second compressed copy).** Make a long PDF: open Three Page Test.pdf in Preview, drag its thumbnails in a few more times until it has about 30 pages, File ▸ Export as PDF. In Colorbee's Settings ▸ General choose 300 DPI, open it, and watch Colorbee in Activity Monitor's Memory tab: opening doesn't spike to gigabytes; clicking through every page grows memory only a little per page; deleting pages (drawing something after each delete) lets memory go back down. Set 200 DPI again afterwards.

**Review round 4, batch A (2026-10-05): all 6 steps passed Leah's hand test on 2026-10-05.** Files: `E1 Screenshot.png` from `~/Downloads/colorbee tests/`,
`TestImages/Stage 10/Three Page Test.pdf`, `TestImages/Stage 12/Test Camera.dng`.
1. **Unplaced shapes are saved (K1).** Open E1 Screenshot.png. Shapes tool, Rectangle, Fill Solid, Color 1 black. Drag a box over the email and don't press Return. File ▸ Export…, PNG, save; open it in Preview: the box is there. Do it again and press ⌘C instead, then in Preview File ▸ New from Clipboard: the box is there.
2. **Unplaced text is saved.** Text tool, click on the image, type SECRET and don't click away. ⌘S (save a copy somewhere): reopen it, SECRET is in it.
3. **Commands wait behind sheets (L2).** Open Three Page Test.pdf, Effects ▸ Auto-Redact…: in the File menu, Save, Export…, Export as PDF… and Share… are greyed out. Cancel: they're back. The same with an effect bar open (Effects ▸ Gaussian Blur…).
4. **History panel stays on the page (L1).** In the PDF, Pencil: draw a red line, then a blue one, on page 1. Page ▸ New Page, then click thumbnail 1. ⌘Y, click "Opened": both lines go, and there are still 4 pages.
5. **Autosave keeps everything (L3, L11).** File ▸ New, Image ▸ Canvas Properties… with a transparent background, draw something. ⌘S, choose JPEG, then Cancel. Wait about 30 seconds, quit and reopen Colorbee: the window comes back with the checkerboard still showing (not white). Then open Test Camera.dng, press Return, quit and reopen: the "Test Camera" window comes back, and File ▸ Export… still offers Include camera details.
6. **Copies are offered for removal (K11).** Open E1 Screenshot.png, ⌘C with nothing selected. Effects ▸ Auto-Redact…, Solid Fill, Apply: Colorbee offers to remove the unredacted image from Clipboard History. Choose Remove: it's gone from the Clipboard History panel (⌥⌘V), and ⌘V in another app pastes nothing.

**Scrubbing number fields (2026-10-05): all steps passed Leah's hand test on 2026-10-05 except 3, fixed again, to test.** Any image, for example `TestImages/Stage 5a Practice.png`.
1. **Size.** Choose the Brush. Hover over the size box in the toolbar (the "px" field): the pointer is an up-down arrow. Press and drag **down**: the number climbs, about 1 for every 3 points; drag up: it falls. It stops at 50 and at 1, and turns around straight away.
2. **Shift.** Drag down holding Shift: it moves 5 times as fast.
3. **Still typeable (fixed again 2026-10-05: the toolbar's Size box now gets the click itself).** Click the size box without dragging: the cursor goes in, and you can type a number and press Return.
4. **Eraser.** Choose the Eraser and drag the size down: it goes to 100.
5. **Alpha.** Drag up on the "100%" box in the palette bar: Alpha goes down, and the slider follows; drag down to bring it back up.
6. **Tolerances.** With Fill, Magic Wand and the Eraser (Color Eraser), drag on the tolerance percentage: it changes 1% at a time, 5% with Shift.
7. **Font size (fixed 2026-10-05).** With the Text tool, click on the image and type a few words. Drag on the font size box: the size changes (6 to 500) and the text updates as you drag. Then keep typing: the words go into the text box. Click the font size box without dragging: you can type a size and press Return.

**Export… panel clicks (fixed 2026-10-05): passed with the stage 12 tests on 2026-10-05.** Its Format menu and the controls below it showed but
only the keyboard reached them. Use `TestImages/Stage 12/Test Camera.dng` (open it, press Return in Develop).
1. File ▸ Export…: click the Format menu with the mouse and choose JPEG. A Quality slider appears; drag it with the mouse.
2. Click Format, choose TIFF: Compression appears; click it and choose None.
3. Click Format, choose PNG: Quality and Compression go away, and **Include camera details** shows; click the box (or its label) to check it, and again to uncheck it.
4. Choose BMP: the camera details box goes away. Back to PNG, check the box, Save. In Preview's Inspector (ⓘ, EXIF) the PNG shows Test Camera and ISO 400.

**Remembered file formats (2026-10-05): all 5 steps passed Leah's hand test on 2026-10-05.** Any images will do, for example `TestImages/Stage 5a Practice.png`.
1. **Save remembers.** File ▸ New, then ⌘S: choose JPEG in File Format and save it as "Format Test" on the Desktop. File ▸ New again, ⌘S: the panel starts on JPEG. Cancel.
2. **A file keeps its own format.** Open Stage 5a Practice.png, File ▸ Save As…: the panel starts on PNG. Cancel.
3. **Layers still save as a project.** File ▸ New, Layer ▸ New Layer, ⌘S: Colorbee Project. Cancel. File ▸ New (no layers), ⌘S: still JPEG.
4. **Export… remembers separately.** In any image, File ▸ Export…: choose JPEG, Quality 70, export. Export… again: JPEG at 70. Choose TIFF with Compression None, export; Export… again: TIFF, None. A new image's ⌘S still starts on JPEG.
5. **After a relaunch.** Quit and reopen Colorbee: ⌘S on a new image starts on JPEG, and Export… on TIFF, None.

**Stage 12 RAW photos (2026-10-05): all 11 steps passed Leah's hand test on 2026-10-05.** Use `TestImages/Stage 12/Test Camera.dng`, then some of
your own RAW files (CR3, ARW, NEF or RAF) and an iPhone photo (JPEG or HEIC).
1. **Develop window.** File ▸ Open the DNG. A "Develop — Test Camera.dng" window shows the photo (a sky, a white sun, four colored squares) and, along the bottom, "Test Camera · Test Lens 50mm F2.8 · ISO 400 · 1/125 s · f/2.8 · 50 mm · 600 × 400". Temperature reads 6502 K. Noise Reduction, Sharpness and Lens Correction are greyed out for this file, labels included, with "Greyed-out controls aren't available for this photo." under them, and dragging those sliders does nothing (fixed 2026-10-05: the labels looked usable).
2. **Highlights.** Drag Exposure to +1: everything brightens. Drag Highlights to −100: the white sun turns gray again and the sky darkens, as bright detail comes back.
3. **Reset.** Click Reset to Camera: every control goes back, and the button greys out.
4. **Color.** Drag Temperature down to about 3500 K: the photo turns bluer. Tint to +100: it turns pinker. Reset to Camera.
5. **Open.** Set Exposure to +0.5, press Return. A new window "Test Camera", Edited, shows the developed photo (Rectangle Select chosen). ⌘S asks where to save; the DNG is never changed.
6. **Cancel.** Open the DNG again and press Esc (or Cancel, or the close button): nothing opens.
7. **Camera details on export.** In the developed photo, File ▸ Export…, PNG: there's an "Include camera details" switch, off. Turn it on and save. Open the PNG in Preview, Tools ▸ Show Inspector, then the ⓘ tab's EXIF (and TIFF) sections: Test Camera, the lens, ISO 400, f/2.8 and 1/125 s, and no GPS section. Export again with the switch off: no EXIF or TIFF camera details. Choose BMP in Export…: the switch disappears.
8. **Other ways in.** Drag the DNG onto Colorbee's Dock icon, and onto the gray area of a Colorbee window: the Develop window each time. File ▸ Open Recent lists the DNG.
9. **Your own RAW files.** Open a CR3, ARW, NEF or RAF: the Develop window shows your camera and lens, and Noise Reduction and Sharpness work (Lens Correction too, if macOS knows the lens). Open takes a few seconds for a big file. Then try Curves or Adjust Photo on it.
10. **Phone photos.** Open an iPhone JPEG or HEIC (no Develop window), then File ▸ Export…: "Include camera details" is offered.
11. **Kept in projects.** Add a layer to the developed photo, ⌘S as a .colorproj, close and reopen it: File ▸ Export… still offers "Include camera details".

**Appearance setting (2026-10-04): all 7 steps passed Leah's hand test on 2026-10-05.** Use `TestImages/Stage 10/Three Page Test.pdf` or any image.
1. **The General tab.** Colorbee ▸ Settings… (⌘,): the tabs are General, Shortcuts and Export Presets, and it opens on General. Appearance shows System | Light | Dark with System chosen, and "Open PDFs at" is below it.
2. **Dark at once.** With a document open, choose Dark. The document window (toolbar, palette bar, page sidebar, status bar and the gray around the image) and the Settings window turn dark straight away. The image itself doesn't change.
3. **Light at once.** Choose Light: everything turns light straight away, even if your Mac is in Dark mode.
4. **Sheets.** With Dark chosen, open Effects ▸ Auto-Redact…: the sheet is dark too. Cancel.
5. **Remembered, no flash.** With Dark chosen, quit and relaunch Colorbee: the first window opens dark, with no flash of light first.
6. **System follows macOS live.** Choose System. In System Settings ▸ Appearance, switch your Mac between Light and Dark: Colorbee follows each time, without a relaunch.
7. **Last tab remembered.** Click Shortcuts, close Settings, reopen it: it's still on Shortcuts.

**Stage 10b PDF output and Auto-Redact on every page (2026-10-04): all steps (1–9, 9a), and the Rectangle Select starting tool, passed Leah's hand test on 2026-10-04.** Use
`TestImages/Stage 10/Three Page Test.pdf` (each page has a made-up email and phone number), and
`E1 Screenshot.png` from `~/Downloads/colorbee tests/`. Color 1 should be black.
1. **Reads every page.** Open Three Page Test.pdf, Effects ▸ Auto-Redact…. It says "Reading page 1 of 3…" with a progress bar, then lists 6 items under "Page 1 · 2 items", "Page 2 · 2 items" and "Page 3 · 2 items": an Email and a Phone on each.
2. **Click to see.** Click the alex.morgan@example.org row (not its checkbox): the row is highlighted, and the canvas behind the sheet shows page 2 with that email outlined.
3. **Apply to every page.** Uncheck page 3's Phone. Solid Fill, Apply to 5 Items. The sheet closes. Pages 1 and 2 have their email and phone blacked out; page 3 has its email blacked out and its phone still showing. The thumbnails show it too.
4. **Undo is all or nothing (changed 2026-10-04).** On page 2, Edit ▸ Undo reads "Undo Auto-Redact"; ⌘Z takes the redaction off pages 1, 2 and 3 at once (check the thumbnails). ⇧⌘Z puts it back on all three. Then draw a line on page 1 and press ⌘Z twice: the first removes the line, the second removes the redaction from every page. Press ⇧⌘Z twice to get both back. Finally, go to page 2 and press ⌘Z: with page 1's line in the way, only page 2's redaction comes off.
5. **Selection is ignored; clearer summary (changed 2026-10-04).** Open the PDF again (a fresh copy). On page 1, draw a selection box around the email only, then Auto-Redact…: it still says "Read 3 pages. Found 6 items on 3 pages." and lists all 6, and the selection box is still there afterwards. Cancel, then redact pages 2 and 3 only (uncheck page 1's two items, Apply), and run Auto-Redact again: "Read 3 pages. Found 2 items, all on page 1."
6. **Locked layer stops everything.** Fresh copy of the PDF. Go to page 2, lock its layer in the Layers panel (⌘L), go back to page 1, Auto-Redact…, Apply. A message says page 2's layer is locked; nothing is redacted on any page.
7. **Export as PDF.** Redact the PDF (step 3), then File ▸ Export as PDF… and save it. Open it in Preview: 3 letter-size pages in order, redactions black. Text can't be selected. In Preview, Tools ▸ Show Inspector: no title, author, creator or producer.
8. **Images become a PDF.** Open E1 Screenshot.png, Page ▸ New Page, then File ▸ Export as PDF…. In Preview, page 1 is the screenshot and page 2 is blank (Color 2).
9a. **Remove Earlier Versions clears every page (fixed 2026-10-04).** Open Three Page Test.pdf and ⌘S it as "Forget Test" on the Desktop. Delete page 3 (Page ▸ Delete Page). Effects ▸ Auto-Redact…, Solid Fill, Apply, then ⌘S and choose **Remove Earlier Versions and Undo History**. Now Edit ▸ Undo is greyed out on page 1 and on page 2, and the deleted page can't be brought back. On page 2, View ▸ Before/After with As Opened shows the redacted page, not the original.
9. **Resolution setting.** Colorbee ▸ Settings ▸ PDFs, choose 300 DPI, then open Three Page Test.pdf again: the status bar says 2550 × 3300 px. Set it back to 200 DPI afterwards.

**Stage 10a pages (2026-10-04): all 11 steps passed Leah's hand test on 2026-10-04.** Test files: `TestImages/Stage 10/Three Page Test.pdf`
(made up names, emails and phone numbers, one person per page), `TestImages/Round 3/Two Pages.tiff`, and
`catslap.gif` from `~/Downloads/colorbee tests/`.
1. **Open a PDF.** Open Three Page Test.pdf. Expect a window titled "Three Page Test", Edited, with a Pages sidebar on the left showing 3 thumbnails, page 1 outlined in blue. The status bar says 1700 × 2200 px (letter size at 200 DPI).
2. **Change pages.** Click thumbnail 2: the canvas shows "page 2 of 3". Press ⌥⌘↓: page 3. Press ⌥⌘↑ twice: page 1. Page ▸ Previous Page is greyed out on page 1.
3. **Each page keeps its own undo.** On page 1, draw a red line. Go to page 2, draw a blue line. ⌘Z: only the blue line goes. Go back to page 1: the red line is still there; ⌘Z removes it.
4. **Zoom is per page.** On page 1, zoom to 200%. Go to page 2: it fits the window. Back to page 1: 200% again.
5. **New, Duplicate, Delete.** On page 2, Page ▸ New Page: a blank page 3 appears, filled with Color 2, and the old page 3 becomes 4. ⌘Z: it's gone. Page ▸ Duplicate Page: a copy appears just after. Page ▸ Delete Page: it's removed. The + / copy / trash buttons at the bottom of the sidebar do the same.
6. **Reorder.** Drag thumbnail 3 to the top: it becomes page 1. Page ▸ Move Page Down moves the shown page one place later. ⌘Z undoes a move, as long as you haven't drawn on the page since.
7. **Save and reopen.** Draw something on page 2, ⌘S. It asks where to save a .colorproj. Close and reopen it: 3 pages, your drawing on page 2, and the page you were on is shown.
8. **Hide the sidebar.** View ▸ Page Sidebar (⌥⌘2) hides it; again shows it. Quit and relaunch with the window open: it stays as you left it.
9. **Pages in any image.** Open any PNG (Stage 5a Practice.png), Page ▸ New Page. The sidebar appears with 2 pages, and ⌘S asks where to save a project (the PNG is left as it was).
10. **TIFF and GIF.** Open Two Pages.tiff: 2 pages in the sidebar, "Page 1" and "Page 2". Open catslap.gif: every frame is a page. Neither original file changes.
11. **Right-click a thumbnail (fixed 2026-10-04; passed Leah's hand test the same day).** On page 1, right-click thumbnail 3: the blue outline moves to 3 and the canvas shows "page 3 of 3" before you choose anything. Duplicate Page: a 4th page appears, a copy of page 3. Right-click thumbnail 2, Delete Page: "page 2 of 3" is gone. Right-click a thumbnail and press Esc: you stay on that page and nothing else changes. Control-click works the same.

**Round 3 fixes (reviews H, I and J, 2026-10-04): all 33 steps, and 11a, passed Leah's hand test on 2026-10-04.** Details in `Docs/Review/RESULTS.md`.
Test images: the review ones in `~/Downloads/colorbee tests/` (E1 Screenshot.png, E3 Mixed Text Sizes.png,
E5 Tall Scroll.png, E5 Transparent Background.png, catslap.gif), plus three new ones in `TestImages/Round 3/`
(Sideways Photo.jpg, Deep 16-bit.png, Two Pages.tiff).

*Privacy and redaction*: steps 1–6 passed Leah's hand test on 2026-10-04.
1. **Earlier versions warning.** Duplicate E1 Screenshot.png in Finder and open the copy. Effects ▸ Auto-Redact…, Solid Fill, Apply, then ⌘S. Expect a message that earlier versions still show what you redacted, with Keep and Remove buttons. Choose Remove, then File ▸ Revert To: no unredacted version is offered.
2. **Clipboard History offer.** Open E1 Screenshot.png in Preview, ⌘A, ⌘C. In Colorbee, ⇧⌘V. Auto-Redact with Solid Fill, Apply. Expect "Remove the unredacted image from Clipboard History?" with Remove highlighted. Choose Remove: the screenshot is gone from the Clipboard History panel (⌥⌘V).
3. **Remove one item.** In the Clipboard History panel, right-click (or Control-click) a thumbnail ▸ Remove. Only that one goes.
4. **Batch Redact on every layer.** Open E1 Screenshot.png. Layer ▸ New Layer (it's empty and active). Marquee around the email, then Effects ▸ Batch Redact ▸ Solid Fill with Color 1. Expect the email covered. Undo, then try Batch Redact ▸ Pixelate…: the bar says "Redacts every layer in the selection", and Apply pixelates the email.
5. **Locked layer.** Same image, lock the Background layer, then Batch Redact ▸ Solid Fill. Expect a message naming "Background" and nothing changed.
6. **Visible layers note.** With two layers, open Auto-Redact: the sheet says only visible layers were checked.

*Drawing*: steps 7–16 passed Leah's hand test on 2026-10-04 (step 17 too).
7. **Wand with a floating paste.** File ▸ New. Copy E1 Screenshot.png (from Preview) and ⌘V. Press W. Click the white area away from the paste. Expect the white selected with the outline going around the paste. Press Delete: the paste stays.
8. **Tool keys after a paste.** ⌘V any image, then press P, then W, then B: each switches the tool, with no beep.
9. **Symmetry overlap.** File ▸ New, Canvas Properties 20 × 20, zoom to 3200%, Pixel Grid on. Symmetry: Vertical, round brush size 9, black. Click just left of the center line. Expect one solid black blob, the same on both sides.
10. **Symmetry eraser.** Fill the 20 × 20 canvas black. Eraser size 4, Symmetry: Vertical. Click in the middle of column 5. Expect the two erased squares to mirror each other exactly (3 black columns at each edge).
33a. **Discard hidden layers? (new).** Open Stage 6b Practice.colorproj, hide one layer, then Image ▸ Flatten: a question names 1 hidden layer, with Flatten and Cancel. Cancel changes nothing; Flatten keeps only the visible layers. With nothing hidden, Flatten asks nothing.
11a. **Color Eraser switch (new).** Eraser, turn on **Color Eraser** in the palette bar. Type black text and place it, Color 1 black, Color 2 white, tolerance 30%. A plain (left) drag over the text replaces the black and its gray edges with white, and leaves other colors alone. Turn the switch off: a plain drag erases everything again; a right-drag still color-erases.
11. **Color Eraser tolerance.** Choose the Eraser: the palette bar shows "Color Eraser tolerance". Type black text and place it, set the tolerance to 30%, right-drag over the text with Color 1 black and Color 2 white: the gray edges go too.
12. **Sample All Layers.** Open E1 Screenshot.png, Layer ▸ New Layer. Fill tool, turn on Sample All Layers, click inside a box in the screenshot: only that box's shape fills, on the new layer. Same idea with the Magic Wand's Sample All Layers.
13. **Eyedropper as shown.** On a white image, Layer ▸ New Adjustment Layer ▸ Invert. Eyedropper, Option-click: Color 1 becomes black.
14. **Shift marquee.** At 3200%, Rectangle Select with Shift from the corner of a pixel: the status bar always shows N × N.
15. **Huge handle drag.** Open any image, zoom to 12.5%, select 200 × 200 and drag it so it floats. Drag a corner handle to the far screen corner, release, press Return: no long freeze.
16. **[ and ] with Shapes.** Shapes tool, press ] three times: the Size shown goes up by 3.

*Documents*
17. **Revert To Saved.** Open a copy of Stage 5a Practice.png, draw a red line, ⌘S, draw a blue line. File ▸ Revert To Saved: the blue line disappears from the screen. Draw a green line, close (it asks to save), choose Save, reopen: red and green, no blue.
18. **Animated GIF.** Open catslap.gif. Expect an untitled copy ("catslap — Edited") with a bar: "This GIF has N frames · Showing frame 1 · Choose Frame…". Choose Frame…, click frame 5: it shows frame 5. Draw something, then Choose Frame… again and pick another: it asks before discarding. The original file is untouched.
19. **Two-page TIFF.** Open TestImages/Round 3/Two Pages.tiff: the bar says pages, and Choose Page… shows two.
20. **16-bit image.** Open TestImages/Round 3/Deep 16-bit.png: it opens as an untitled copy, so saving asks where.
21. **Sideways photo.** Open TestImages/Round 3/Sideways Photo.jpg: the word "UP" reads upright, and the arrow points up.
22. **Paste into New Image is kept safe.** ⇧⌘V a screenshot, then ⌘W: it asks whether to save.
23. **⌘⌫ while typing.** Layer ▸ New Layer, Text tool, type "hello world", press ⌘⌫: the text is deleted, the layer stays.
24. **Menus behind dialogs.** Select an area, Image ▸ Resize and Skew…; with it open, the Edit menu's Deselect is greyed out.
25. **Panels.** ⌘L to show Layers, ⌘Y to show History, then ⌘L again: History stays open.
26. **⌘Z on a shape.** New document, draw a rectangle without placing it: Edit ▸ Undo reads "Undo Shape", and ⌘Z removes it.
27. **Relaunch.** Open Stage 5a Practice.png, add a layer (it becomes a project), zoom to 200%, open History. Quit and relaunch: same title, zoom and panels.
28. **A damaged file.** Make a copy of any text file and rename it "broken.png". File ▸ Open it: a plain message, not an error code. Drag it onto the gray area: the same message.

*Shortcuts (Settings ▸ Shortcuts)*
29. Click Undo's ⌘Z, press ⌘I: the message says ⌘Z is Undo's standard shortcut and that Invert Colors will lose ⌘I.
30. Click Pencil's P, press Space: refused ("kept by the canvas").
31. Click Undo's ⌘Z, press Delete: it asks before clearing.
32. Change Pencil to Q, then hover over the Pencil in the toolbar: the tooltip says (Q). Reset All afterwards.

*Speed (AC-27)*
33. **Flatten.** Open Stage 6b Practice.colorproj (or any image with several layers), Image ▸ Flatten, then ⌘Z: both are quick, and the undo brings every layer back exactly.

Earlier: the cloud review fixes (rounds 1 and 2, `Docs/Review/RESULTS.md`), the greyed-out
pixel commands, the shape colour swatches and layer dragging were tested by hand by Leah on 2026-10-04.

Leah tested everything through stage 5a by hand on 2026-10-01, and the 2026-10-02 fixes the same day: Shift-pencil axis lock, eraser outline and sizes, zoom menu and ⌘-scroll, docked effect bar, slider tick marks, cancelling a half-drawn selection, and mid-drag edge cases. 
Stage 5b tested by hand on 2026-10-02, including trackpad pressure. Stage 6a tested by hand on 2026-10-03. Stage 6b tested by hand on 2026-10-03. Stage 7a tested by hand on 2026-10-03. Stage 7b tested by hand on 2026-10-03, including the Auto-Redact box fix. Stage 7c tested by hand on 2026-10-03. Stage 8 tested by hand on 2026-10-03. Stage 9 tested by hand on 2026-10-03 (fixes: saved filters applied twice, Spotlight without a selection, clipboard screenshots, zoom after geometry tools). Stage 5c tested by hand on 2026-10-03 with `TestImages/Stage 5c Practice.png`, plus text box fixes (handles, opaque background width, italic overhang, selection highlight).

## Practical notes for the next session

- Use `make run` (Release) for anything Leah tries; Debug pixel loops are about 50× slower.
- `make bench` brings windows to the front. Ask Leah first.
- Computer-use can't drive Colorbee while another app is frontmost (menus are disabled, canvas clicks are ignored). Don't take over the screen; ask Leah instead.
- A Colorbee launched from Xcode (DerivedData) shares the bundle ID with ours, so the computer-use tool may attach to that copy. Never kill Leah's copy.
- Launch test copies with `-ApplePersistenceIgnoreState YES` so they don't restore old windows.
- To check layout without taking over the screen: `open -g -n -W -a "$PWD/build/Build/Products/Release/Colorbee.app" --args -ApplePersistenceIgnoreState YES -ColorbeeSnapshot /path/out.png` (options: `-ColorbeeSnapshotDark YES`, `-ColorbeeSnapshotTool shape`, `-ColorbeeSnapshotEdited YES`). It can't draw Liquid Glass or the Metal canvas, so ask Leah for screenshots of those. Screen capture of other windows needs Screen Recording permission; don't ask for it.
- Commit only after `make test` and the Release build both succeed. Run `make perf` after touching pixel loops, history or effects.
- `make beta` uses Leah's signing key and notary profile: ask her before running it (macOS may ask for her keychain password).
- Xcode 26 needs the Metal Toolchain component (already installed on this Mac).
- Trackpad pressure arrives only in `pressureChange` events (drag events always say 1.0), and only when System Settings ▸ Trackpad ▸ Force Click and haptic feedback is on. Leah turned it on 2026-10-02. Each brush stroke logs its pressure range: `/usr/bin/log show --last 10m --predicate 'subsystem == "com.leah.Colorbee"' | grep pressure` (plain `log` is a zsh builtin).
