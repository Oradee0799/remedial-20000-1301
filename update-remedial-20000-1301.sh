#!/bin/bash
# อัปเดต "ภารกิจพิชิตข้อสอบ 20000-1301" ขึ้น GitHub Pages
# ใช้: bash update-remedial-20000-1301.sh [ที่อยู่ไฟล์ index.html]
#      ถ้าไม่ระบุ จะใช้ ~/Downloads/index.html
set -e

REPO="Oradee0799/remedial-20000-1301"          # บัญชี/ชื่อ repo บน GitHub
DIR="$HOME/github/remedial-20000-1301"         # โฟลเดอร์ในเครื่องที่เก็บ repo
SRC="${1:-$HOME/Downloads/index.html}"         # ไฟล์หน้าเว็บที่ดาวน์โหลดมา

if [ ! -f "$SRC" ]; then
  echo "ไม่พบไฟล์ $SRC"
  echo "ดาวน์โหลด index.html มาไว้ในโฟลเดอร์ Downloads หรือพิมพ์ที่อยู่ไฟล์ต่อท้ายคำสั่ง"
  exit 1
fi
if ! grep -q "ภารกิจพิชิตข้อสอบ" "$SRC"; then
  echo "ไฟล์ $SRC ไม่ใช่หน้าภารกิจพิชิตข้อสอบ ยกเลิกเพื่อไม่ให้อัปโหลดผิดไฟล์"
  exit 1
fi

# ครั้งแรก: ดึง repo ลงเครื่อง / ครั้งต่อไป: ดึงของล่าสุดก่อน
if [ ! -d "$DIR/.git" ]; then
  mkdir -p "$(dirname "$DIR")"
  git clone "https://github.com/$REPO.git" "$DIR"
fi
cd "$DIR"
git pull --rebase

cp "$SRC" index.html
touch .nojekyll                                  # ให้ GitHub Pages ส่งไฟล์ตามที่เป็น
git add index.html .nojekyll

if git diff --cached --quiet; then
  echo "ไฟล์เหมือนบน GitHub อยู่แล้ว ไม่มีอะไรต้องอัปเดต"
  exit 0
fi

git commit -m "อัปเดตภารกิจพิชิตข้อสอบ 20000-1301 ($(date '+%Y-%m-%d %H:%M'))"
git push

echo ""
echo "อัปเดตเรียบร้อย รอ 1–2 นาที แล้วเปิด:"
echo "https://oradee0799.github.io/remedial-20000-1301/"
