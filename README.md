<div align="center">

<img src="./assets/banner.svg" alt="PlayShip Desktop Workbench" width="100%" />

<p>
  <strong>English</strong> · <a href="./README.zh-CN.md">简体中文</a>
</p>

<p>
  <a href="https://playship.kardlab.site">Website</a> ·
  <a href="#download">Download</a> ·
  <a href="#screenshots">Screenshots</a> ·
  <a href="#key-features">Features</a> ·
  <a href="#privacy--security">Privacy</a> ·
  <a href="#companion-open-source-cli">CLI Doctor</a>
</p>

<p>
  Stop fighting slow Google Play Console web tabs. Ship Android releases, run 16 KB preflight checks, sync multi-locale store assets, and calculate 170-region PPP pricing from a native macOS &amp; Windows desktop app.
</p>

</div>

> **Public Beta (`v0.8.7-beta`)**: All Pro features are unlocked for free during public beta. Want to lock in a **$29 one-time lifetime Pro license** before v1.0 launches (no payment today)? [Join the Early-Bird list](https://tally.so/r/5Xz5EZ). Looking for our 100% offline open-source CLI & GitHub Action? Check out `playship-app/playship-doctor`.

## Download

### Install via Homebrew (Recommended on macOS)

```bash
brew install --cask playship-app/tap/playship
xattr -cr /Applications/PlayShip.app
```

### Direct Installers

Grab the latest installer from the **Releases** tab on the right:

| Platform | Architecture | Format | Status |
| :--- | :---: | :---: | :---: |
| **macOS** | Apple Silicon (`arm64`) | `.dmg` | Available ([`v0.8.7-beta`](https://github.com/playship-app/playship/releases/tag/v0.8.7-beta)) |
| **macOS** | Intel (`x64`) | `.dmg` | Available ([`v0.8.7-beta`](https://github.com/playship-app/playship/releases/tag/v0.8.7-beta)) |
| **Windows** | `x64` | `.msi` / `.exe` | Coming soon |

### macOS First-Launch Note (Public Beta)

During the public beta period, macOS builds are not yet Apple-notarized. If macOS says *"PlayShip is damaged and can't be opened"* or *"cannot be verified"* after installing, run once in Terminal:

```bash
xattr -cr /Applications/PlayShip.app
```

Verify file integrity against `SHA256SUMS.txt` attached to each GitHub Release.

## Screenshots

> *Tip for maintainers: run `./scripts/capture_screenshots.sh` to populate `assets/screenshots/`.*

| App Overview & Track Status | Pre-Release Preflight & Permission Baseline |
| :---: | :---: |
| <img src="./assets/screenshots/overview.png" alt="PlayShip Overview" width="420" /> | <img src="./assets/screenshots/preflight.png" alt="PlayShip Release Preflight" width="420" /> |

| 170-Region PPP Pricing Workbench | Multi-Locale Store Assets & Diff Sync |
| :---: | :---: |
| <img src="./assets/screenshots/pricing.png" alt="PlayShip 170-Region PPP Pricing" width="420" /> | <img src="./assets/screenshots/store-assets.png" alt="PlayShip Store Assets" width="420" /> |

## Key Features

- **Pre-Release Preflight & Permission Baseline**: Pure-Rust `.aab` inspection for 16 KB ELF64 page alignment, Upload Key SHA-256 pinning, `debuggable` guard, targetSdk compliance, and Google Play restricted permission tracking with project-level declarations.
- **Multi-Track Rollout & Notifications Center**: Upload `.aab` + ProGuard mapping + native debug symbols, manage staged rollouts (`5% → 20% → 50% → 100%`), use unified track promotion, halt or resume tracks, audit release history, and inspect app-scoped alerts in the dedicated Notifications Center.
- **174-Region PPP Pricing & Promotions Workbench**: Offline Purchasing Power Parity (PPP) pricing sandbox + batch region pricing calculator with rollback snapshots, subscription & one-time promotional offers (discounts, free trials, auto scheduling), and live discounted pricing previews.
- **Multi-Locale Store Assets & Screenshot Diff**: Manage titles, descriptions, release notes, and multi-device screenshots across locales with visual diff, per-project metadata isolation, and explicit opt-in sync during release review.
- **BYOK AI Translation & Release Notes (100% Free)**: Bring your own OpenAI / Gemini / Claude / local Ollama key for multilingual store listings and release notes — zero markup, zero paywall.
- **Local MCP Server**: Connect Claude Desktop, Cursor, or other MCP clients directly to your local PlayShip workspace for AI-assisted release checks.

## Privacy & Security

- **100% Local-First, Zero PlayShip Cloud**: PlayShip talks directly from your machine to Google Play Developer APIs. Your Service Account JSON never touches any third-party server.
- **OS Keychain Storage**: Credentials are stored in macOS Keychain / Windows Credential Manager, never in plain-text config files.
- **Explicit Confirmation & Safety Locks**: Every production-mutating action (rollout, pricing write, store sync) requires explicit diff preview and confirmation.

## Companion Open-Source CLI

Need a 100% offline, zero-credential preflight check inside GitHub Actions or local Gradle hooks?

Use **`playship-doctor`** (MIT / Apache-2.0 open-source Rust CLI under `playship-app/playship-doctor`). It shares the exact same `.playship-doctor.toml` field conventions as PlayShip Desktop.

## Feedback & Roadmap

Found a bug or have a workflow request? Open an **Issue** or start a **Discussion** in this repository — early beta users directly shape the v1.0 roadmap.
