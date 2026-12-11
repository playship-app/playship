#!/usr/bin/env bash
set -euo pipefail

# Package & upload a PlayShip Desktop release artifact to the public release repo.
# Usage:
#   ./scripts/publish_release.sh v0.8.1-beta /path/to/PlayShip_0.8.1_aarch64.dmg

TAG="${1:-}"
DMG_PATH="${2:-}"
REPO="playship-app/playship"

if [ -z "$TAG" ] || [ -z "$DMG_PATH" ]; then
  echo "Usage: $0 <tag> <path-to-dmg>"
  echo "Example: $0 v0.8.1-beta ../playship/apps/desktop/src-tauri/target/release/bundle/dmg/PlayShip_0.8.1_aarch64.dmg"
  exit 1
fi

if [ ! -f "$DMG_PATH" ]; then
  echo "Error: DMG file not found: $DMG_PATH"
  exit 1
fi

if ! command -v gh >/dev/null 2>&1; then
  echo "Error: GitHub CLI (gh) is not installed. Install with: brew install gh"
  exit 1
fi

TMP_DIR="$(mktemp -d)"
trap 'rm -rf "$TMP_DIR"' EXIT

DMG_NAME="$(basename "$DMG_PATH")"
cp "$DMG_PATH" "$TMP_DIR/$DMG_NAME"
(cd "$TMP_DIR" && shasum -a 256 "$DMG_NAME" > SHA256SUMS.txt)

echo "Generated SHA256SUMS.txt:"
cat "$TMP_DIR/SHA256SUMS.txt"

echo ""
echo "Creating GitHub Release $TAG on $REPO ..."
gh release create "$TAG" \
  "$TMP_DIR/$DMG_NAME" \
  "$TMP_DIR/SHA256SUMS.txt" \
  --repo "$REPO" \
  --title "PlayShip $TAG" \
  --prerelease \
  --notes "$(cat <<EOF
## PlayShip $TAG (macOS Apple Silicon Public Beta)

### Installation (macOS)
1. Download \`$DMG_NAME\` below and drag **PlayShip.app** into \`/Applications\`.
2. Because this public beta is not yet Apple-notarized, run once in Terminal if macOS warns about an unverified developer:
   \`\`\`bash
   xattr -cr /Applications/PlayShip.app
   \`\`\`
3. Verify checksum against \`SHA256SUMS.txt\`.

### Highlights
- Pure-Rust \`.aab\` pre-release preflight (16 KB ELF64 alignment, Upload Key SHA-256, targetSdk, debuggable guard)
- Project-level Permission Baseline & Declaration modal
- Multi-track release rollout & history
- 170-region PPP pricing sandbox & calculator
- Multi-locale store listing & screenshot diff sync
- Free BYOK AI translation & local MCP server
EOF
)"

echo "✅ Release $TAG published!"
