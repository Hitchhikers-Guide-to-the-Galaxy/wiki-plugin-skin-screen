#!/bin/sh
# deploy.sh <site-folder> — install the screen engine into a wiki site's assets,
# stamped with the commit it was built from.
#
# The engine holds a screen's actions unless the page's CODE line names this
# repo at the stamped commit. A tree with uncommitted changes to the engine is
# stamped "<commit>-dirty", which no CODE line can match.
set -eu
here=$(cd "$(dirname "$0")/.." && pwd)
site=${1:?usage: deploy.sh <site-folder>}
[ -d "$site/pages" ] || { echo "not a wiki site folder: $site" >&2; exit 1; }

commit=$(git -C "$here" rev-parse HEAD)
if [ -n "$(git -C "$here" status --porcelain -- client)" ]; then commit="$commit-dirty"; fi

mkdir -p "$site/assets/screen"
sed "s/__COMMIT__/$commit/" "$here/client/skin.html" > "$site/assets/screen/index.html"

repo=$(sed -n "s/.*repo: '\([^']*\)'.*/\1/p" "$here/client/skin.html" | head -1)
echo "installed $site/assets/screen/index.html"
case $commit in
  *-dirty) echo "stamped $commit: uncommitted changes, so actions will be held" ;;
  *)       echo "CODE $repo@$(printf %s "$commit" | cut -c1-12)" ;;
esac
