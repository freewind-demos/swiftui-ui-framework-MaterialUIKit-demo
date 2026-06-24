# MaterialUIKitShowcase

SwiftUI demo app for `MaterialUIKit`.

## Entry

- `project.yml`
- `Sources/App/MaterialUIKitShowcaseApp.swift`
- `Sources/App/AppShell/AppShell.swift`

## Structure

- `Sources/Domain/Models`
- `Sources/Domain/Store`
- `Sources/Domain/Handlers`
- `Sources/Features/Home`
- `Sources/Features/Controls`
- `Sources/Features/Launchpad`

## Build

```sh
xcodegen generate
export DEVELOPER_DIR=/Applications/Xcode.app/Contents/Developer
./swift-compile-build.fish
```

## Current Env Blocker

This machine currently reports missing iOS platform components for `xcodebuild`, so generic iOS build validation stops before source compilation:

```text
xcodebuild: error: Unable to find a destination matching the provided destination specifier:
{ generic:1, platform:iOS Simulator }
```
