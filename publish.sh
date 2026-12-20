#!/bin/bash
# shinylive で書き出し，gh-pages へ force push する(リポジトリの最上位で実行)
# check/ は書き出しに含めない
set -euo pipefail
work=$(mktemp -d)
rsync -a --exclude check --exclude .git --exclude _site --exclude publish.sh --exclude README.md --exclude local --exclude CLAUDE.md --exclude WORKLOG.md --exclude make_history.R --exclude .gitignore ./ "$work/src/"
Rscript -e "shinylive::export('$work/src', '$work/site')"
touch "$work/site/.nojekyll"
cd "$work/site"
git init -q && git checkout -q -b gh-pages && git add -A
git commit -q -m "書き出し $(date '+%Y-%m-%d %H:%M')"
git push -q -f https://github.com/kosugitti/m1mds.git gh-pages
rm -rf "$work"
echo "公開しました: https://kosugitti.github.io/m1mds/"
