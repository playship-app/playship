#!/usr/bin/env bash
set -euo pipefail

# Interactive macOS window screenshot helper for PlayShip public README.
# Captures crisp Retina PNGs of the PlayShip window without background clutter.

OUT_DIR="$(cd "$(dirname "$0")/.." && pwd)/assets/screenshots"
mkdir -p "$OUT_DIR"

capture_one() {
  local filename="$1"
  local label="$2"
  echo ""
  echo "============================================================"
  echo "[$filename] 请先在 PlayShip 窗口切换到：$label"
  echo "准备好后按回车，然后鼠标点击一下 PlayShip 窗口即可自动截图..."
  echo "============================================================"
  read -r
  screencapture -i -W -o "$OUT_DIR/$filename"
  if [ -f "$OUT_DIR/$filename" ]; then
    echo "✅ 已保存: $OUT_DIR/$filename"
  else
    echo "⚠️  跳过或取消: $filename"
  fi
}

echo "PlayShip README 截图助手（macOS）"
echo "输出目录: $OUT_DIR"

capture_one "overview.png" "应用概览页（App Overview）"
capture_one "preflight.png" "发版前体检 / 权限基线页（Review & Release）"
capture_one "pricing.png" "170 国家/地区 PPP 定价页（Pricing & PPP）"
capture_one "store-assets.png" "多语种商店素材对比页（Store Assets）"

echo ""
echo "🎉 截图完成！当前目录文件："
ls -lh "$OUT_DIR"
