# Loont: notes for crewmates

Loont is a native iOS app (Swift 6, iOS 17.0 target). Read `README.md` first
for the layout, the launch arguments and the push rules.

## Quick check
Run `Tools/quick-check` before pushing: Python tools compile and the app builds for the simulator.
Then push once through the gate.

## Build and test

Use Xcode 27 and a simulator. The commands below use `iPhone 18 Pro`, the
simulator this project's gate and this Mac have; check with
`xcrun simctl list devices available` if it is missing.

```sh
# Unit tests (LoontTests)
xcodebuild -project Loont.xcodeproj -scheme Loont \
  -destination 'platform=iOS Simulator,name=iPhone 18 Pro' \
  -only-testing:LoontTests test

# UI journeys (LoontUITests), all of them
xcodebuild -project Loont.xcodeproj -scheme Loont \
  -destination 'platform=iOS Simulator,name=iPhone 18 Pro' \
  -only-testing:LoontUITests test -resultBundlePath <folder>/ui.xcresult

# One UI journey
xcodebuild -project Loont.xcodeproj -scheme Loont \
  -destination 'platform=iOS Simulator,name=iPhone 18 Pro' \
  -only-testing:LoontUITests/LoontUITests/testSetupTwoQuestionsThenIn test
```

The UI tests use `-UITestFixtures`, so they need no network, no price storage
and no account. Use `-resultBundlePath` outside the working copy (the evidence
folder), then export the screenshots the journeys attached:

```sh
xcrun xcresulttool export attachments --path <folder>/ui.xcresult \
  --output-path <folder>/ui-shots
```

The UI tests also start the app with `OS_ACTIVITY_MODE=disable`, so the app writes no log during a journey: otherwise a busy xcodebuild stops reading the app's console and the app hangs mid-query (issue #10).
Read a failed journey from its failure screenshot, screen recording and spindump.

Setting `TEST_RUNNER_LOONT_SCREENSHOT_DIR` did not write files in the
simulator run checked on 6 Nov 2026, so use the export above.

The decision engine's golden cases run in `loont-backend` with `swift test`.

## When UI tests are evidence

- A change that alters any screen, navigation, flow or wording a user sees
  needs the UI journeys run, with the exported screenshots of the screens it
  touches as evidence. Unit tests alone do not show that.
- A change to the model, the price file reader, the decision glue or the
  catalogue without a visible change needs `LoontTests` only.
- Run the whole `LoontUITests` target when a change touches a shared screen
  or component; run the single journey when it touches one flow.
- Keep the screenshots and the result bundle in the evidence folder, never in
  the working copy or a commit.
<!-- baseline:start v2 - kept current by baseline -->
## Working rules
- Find or create the issue first. Name the branch `<type>/<short-topic>`.
- Run the quick check, then push once through the gate: no-mistakes axi run --intent-file <file> --skip pr,document,ci,test,intent,review,push, then git push origin <branch>.
- Secrets live in Infisical. Never commit one or put one on a command line.
- No code file over 1,000 lines.
- Keep the README and documents current in the same pull request.
- Read VISION.md before judging what is worth building, once it exists.
- Write and fix tests by the test rules in `~/.baseline/rules/test-rules.md`.
<!-- baseline:end -->
