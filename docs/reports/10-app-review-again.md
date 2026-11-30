# 10 — App Review asks again about two entitlements (release 1.0.0)

2026-11-30 · macOS 27.2.1 (26B131) · Xcode 27.2 (27B52). App Review looked at the App Store edition's 1.0.0 (141), which answered its first review (report 09), on 2026-11-25. It asked again what two entitlements are for: submission `20f64cbb-45d2-4c25-a567-a4a96cdc4000`, reviewed on a 15-inch MacBook Air (M3, 2024). This report covers what Apple said, read in App Store Connect; why another explanation would not do; what changed in build 148; the reply; and the resubmission of build 148 on 2026-11-30. Plan 2.14 records it.

## What App Review said

Under Guideline 2.4.5(i), with the version **Rejected** and Oriel Pro still **Ready for Review**:

> Thank you for your resubmission, but we need additional information before we can continue our review. […] In order to continue reviewing the app, we still require additional information. The app uses one or more entitlements which do not appear to have matching functionality within the app. Please reply to this message in App Store Connect and describe how and where the app uses the following entitlements. You will not need to upload a new binary to provide this information.
>
> Apps should have only the minimum set of entitlements necessary for the app to function properly. If there are entitlements that are not needed, please remove them and submit an updated binary.
>
> • com.apple.security.assets.movies.read-write
> • com.apple.security.assets.pictures.read-write

The message has no attachment.

## Why the answer is a build, not another reply

- **Our reply already said how and where.** On 2026-11-13 the reply gave both entitlements' use and the steps that show it (report 09). App Review read it and still could not match them to anything the app did in front of the reviewer.
  - The reviewer may never have saved a capture: by default a capture goes to the clipboard and Quick Access, and nothing is written until Save.
  - A recording needs Screen Recording, granted in System Settings, then Quit & Reopen.
  - We cannot tell which happened, and explaining again would mean another wait: this review came 12 days after the resubmission.
- **Neither entitlement is needed.** Both gave only the *default* folders, Pictures/Oriel and Movies/Oriel, used until the user chose a folder. A folder the user chooses already worked, through `files.user-selected.read-write` and a security-scoped bookmark.
- **It is what App Review has asked for.** The first review asked to "save user files to a location selected by or available to users, using standard Save dialogs", and this one for "the minimum set of entitlements".

## What changed in build 148

**The App Store edition has no `assets.pictures.read-write` and no `assets.movies.read-write`** (both entitlements files). It saves the user's files only to folders the user chooses:

- **Captures.** The first time a capture is saved (⌘S while selecting, Save in Quick Access, a pin or the history, or "After a capture: Save to Folder"), Oriel asks where with the standard open panel, starting in Pictures. **New Folder** can make one for Oriel there.
  - The folder is kept as a bookmark, so later saves ask nothing, and Settings → Capture → Files changes it.
  - Until a folder is chosen, Settings says **Not chosen yet**, and that Oriel asks at the first save.
  - If the question is cancelled, nothing is saved; the capture is still on the clipboard and in the history, unless those are turned off.
- **Recordings.** The first Record Area, Record Window or Record Screen asks the same way before anything is selected, starting in Movies, and Settings → Recording changes the folder.
  - Settings shows **Not chosen yet** until then.
  - The App Store edition no longer offers **Use Default Folder**: it has no default.
  - A recording never starts without a folder.
- **`SaveFolderPanel`** (SharedUI) shows the panel. It starts in the user's own Pictures or Movies folder, found from the account's home folder, because in the sandbox `FileManager` names the container's links instead.
- **The Developer ID edition is unchanged**: Desktop for captures, `~/Library/Application Support/Oriel/Recordings` for recordings, or the folders chosen in Settings.

## Tests

- `CaptureCoordinatorTests.theAppStoreEditionSavesOnlyToAFolderTheUserChose`: in the sandbox, captures have no folder without the bookmark's; outside it, the chosen path or the Desktop.
- `RecordingOptionsTests.theAppStoreEditionRecordsOnlyIntoAFolderTheUserChose`: in the sandbox, no folder without a bookmark that opens, and a bare path or a broken bookmark opens nothing.
- `RecordingErrorTests`: the new `noOutputFolder` error explains itself.
- `SharedUITests.theFolderPanelStartsInTheUsersOwnFolder`: the panel starts in `~/Pictures`.
- `AppStoreEditionTests.itSavesOnlyWhereTheUserChooses`, inside the sandbox:
  - neither entitlement is in the running build;
  - user-selected files and app-scoped bookmarks are;
  - recordings have no folder until one is chosen;
  - the panel's Movies folder is the user's, not the container's.
- The gate: `make lint test universal-check appstore-check` passed with 1,889 tests (two of them new) and no failures. There were no compiler warnings, both Release builds passed, and the App Store edition passed its checks.

## The reply to App Review

Posted under the 2026-11-25 message on 2026-11-30 at 14:12, after choosing build 148:

> Hello,
>
> Thank you for the review. Build 148 removes both entitlements, com.apple.security.assets.pictures.read-write and com.apple.security.assets.movies.read-write, so Oriel now has only the entitlements its features need.
>
> Oriel saves screenshots and screen recordings only to folders the user chooses with the standard Open panel:
> • The first time a screenshot is saved (choose Capture Area from the menu-bar menu, drag over an area and press Command-S, or click Save in the thumbnail), Oriel asks where to save it, starting in Pictures. Later screenshots go to that folder.
> • The first recording (Record Area, Record Window or Record Screen) asks the same way before anything is selected, starting in Movies.
> • Oriel keeps the chosen folders as security-scoped bookmarks (com.apple.security.files.user-selected.read-write and com.apple.security.files.bookmarks.app-scope). Settings → Capture and Settings → Recording show them and let the user choose others. Screenshots and recordings are never saved for the user in the app's container, which holds only Oriel's own data, such as the capture history.
>
> Best regards,
> Khanh Hoang

The review notes on the version page get the same paragraph (`docs/APP_STORE_CONNECT.md` step 10), in place of the one about the two entitlements.

## The resubmission

On 2026-11-30, following `docs/APP_STORE_CONNECT.md` → "When App Review rejects or asks":

1. **The Developer ID edition first.**
   - The release script built 1.0.0 (148) from the docs commit, with the tag moved there. It was notarized, stapled and checked.
   - `v1.0.0` and `main` were pushed. The tag's message has the disk image's checksum and the notarization IDs.
2. **Archive and upload.**
   - `make appstore-archive` from the same commit, after clearing the intermediate build products but not `dist/`.
   - The archive is 1.0.0 (148), has both slices, and its signed entitlements have no `assets.*`. `scripts/verify-appstore.sh` passed.
   - A copy is in `~/Library/Developer/Xcode/Archives/2026-11-30/`.
   - `make appstore-upload` signed it for the App Store and uploaded it: "Upload succeeded" at 14:07. This was the target's first upload.
3. **TestFlight:** 1.0.0 (148) was **Ready to Submit** within three minutes.
4. **The version page:**
   - Under **Build**, 1.0.0 (141) was deleted and 1.0.0 (148) added.
   - The review notes became `docs/APP_STORE_CONNECT.md` step 10's text, with the paragraph on saving files in place of the one on the two entitlements: 1,425 characters, 2,575 left.
   - Before the change, the notes were exactly the guide's previous text (1,184 characters), so nothing added by hand was lost.
   - **Save** turned the version to **Prepare for Submission**.
5. **The reply** above, posted at 14:12 with **Reply to App Review**.
6. **Update Review**, then **Resubmit to App Review**, at 14:13. The submission, the version 1.0 with 1.0.0 (148) and Oriel Pro are **Waiting for Review**.

## What remains

1. **App Review's decision.** It comes by email and in App Store Connect. The previous review came 12 days after the resubmission.
2. **If approved:** release is manual, so the version waits in **Pending Developer Release**; click **Release This Version** (`docs/APP_STORE_CONNECT.md` step 14).
3. **If rejected or asked again:** follow `docs/APP_STORE_CONNECT.md` → "When App Review rejects or asks", and record the round in a new report.
4. **QA item 51** on the App Store edition, when convenient: the folder questions at the first save and the first recording.
