REPO_PAGES="/home/hilbram-sysadmin/test"

# Salin index.html terbaru ke folder repo GitHub Pages (jika berbeda folder)
cp /home/nia-devops/wsoj-mini-project/index.html "$REPO_PAGES/index.html"

cd "$REPO_PAGES" || exit 1
git add index.html
if ! git diff --cached --quiet; then
  git commit -m "auto-update $(date '+%Y-%m-%d %H:%M')"
  # Jika Anda sudah pakai hook post-commit yang menjalankan git push, baris di bawah tidak wajib:
  git push origin main
fi
