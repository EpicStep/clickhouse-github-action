#!/bin/sh
# Cut a release from the conventional commits since the last vX.Y.Z tag:
#   feat -> minor, fix -> patch, "type!:" or "BREAKING CHANGE:" -> major,
#   any other type -> patch if the files the action is made of changed, else no release.
# Then move the floating major tag (v1, v2, ...) to the released commit.
# DRY_RUN=1 only prints what would be released.
set -eu

# The checked-out commit: under workflow_run, GITHUB_SHA is the branch tip, not the tested commit.
target=$(git rev-parse HEAD)
last=$(git describe --tags --abbrev=0 --match 'v[0-9]*.[0-9]*.[0-9]*' "$target" 2>/dev/null || true)
range="${last:+$last..}$target"

# Merge commits ("Merge pull request ...") carry no type, the merged commits do.
subjects=$(git log --no-merges --format=%s "$range")
if [ -z "$subjects" ]; then
  echo "No new commits since ${last:-the beginning}, nothing to release"
  exit 0
fi

if printf '%s\n' "$subjects" | grep -qE '^[a-z]+(\([^)]*\))?!:' ||
  git log --no-merges --format=%B "$range" | grep -qE '^BREAKING[ -]CHANGE:'; then
  bump=major
elif printf '%s\n' "$subjects" | grep -qE '^feat(\([^)]*\))?:'; then
  bump=minor
elif printf '%s\n' "$subjects" | grep -qE '^fix(\([^)]*\))?:'; then
  bump=patch
# What users get from `uses:`. A change here ships even under a chore/ci/docs commit.
elif [ -z "$last" ] || ! git diff --quiet "$last" "$target" -- action.yml Dockerfile start-clickhouse.sh; then
  bump=patch
else
  echo "No feat/fix commits and no changes to the action since ${last:-the beginning}, nothing to release"
  exit 0
fi

version="${last#v}"
version="${version:-0.0.0}"
major="${version%%.*}"
rest="${version#*.}"
minor="${rest%%.*}"
patch="${rest#*.}"
case "$bump" in
  major) major=$((major + 1)); minor=0; patch=0 ;;
  minor) minor=$((minor + 1)); patch=0 ;;
  patch) patch=$((patch + 1)) ;;
esac
next="v$major.$minor.$patch"
notes=$(git log --no-merges --format='- %s (%h)' "$range")

echo "Releasing $next ($bump) at $target, floating tag v$major"
printf '%s\n' "$notes"
[ "${DRY_RUN:-}" = "1" ] && exit 0

gh release create "$next" --target "$target" --title "$next" --notes "$notes"
git tag -f "v$major" "$target"
git push -f origin "refs/tags/v$major"
