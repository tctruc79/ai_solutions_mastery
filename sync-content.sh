#!/bin/bash
# Dong bo wiki/ (xep theo tuan tu 2026-12-08: 1-WK1-... 4-WK4-..., 5-tong-hop, 6-lam-lai-tu-dau,
# people; trang thuc hanh PUBLISH cong khai - xem CLAUDE.md quyet dinh 2026-08-14) tu course
# root vao content/ cua Quartz. Ban Anh content-en/ phai theo DUNG cau truc thu muc nay.
# Chay lai script nay + `git add -A && git commit && git push` moi khi wiki duoc cap nhat
# va muon publish ban moi.
set -euo pipefail

SRC="/Volumes/DATA/.CloudStorage/Data/OneDrive-Personal/MARYAM MIRADI/AI Solutions Mastery/wiki"
DEST="$(cd "$(dirname "$0")" && pwd)/content"

rm -rf "$DEST"
mkdir -p "$DEST"

for d in "$SRC"/[0-9]-* "$SRC"/people; do
  [ -d "$d" ] && cp -R "$d" "$DEST/$(basename "$d")"
done

# overview.md la trang hub -> lam index.md, giu alias "overview" de wikilink [[overview]] cu van resolve
cp "$SRC/overview.md" "$DEST/index.md"
python3 - "$DEST/index.md" << 'EOF'
import sys, re
path = sys.argv[1]
text = open(path, encoding="utf-8").read()
if "aliases:" not in text:
    marker = "aliases: ['overview']\n"
    text = re.sub(r"(^---\n)", lambda m: m.group(1) + marker, text, count=1)
open(path, "w", encoding="utf-8").write(text)
EOF

echo "Synced. Files in content/:"
find "$DEST" -name "*.md" | wc -l
