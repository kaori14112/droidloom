#!/bin/bash
# Merge Droidloom's newest release (or the tag given as $1) into the emulab branch. Local only: never pushes.
set -euo pipefail
cd "$(git rev-parse --show-toplevel)"
[ -z "$(git status --porcelain)" ] || { echo "Commit or put aside your changes first."; exit 1; }
[ "$(git branch --show-current)" = emulab ] || { echo "Switch to the emulab branch first."; exit 1; }
git fetch --quiet --tags upstream
tag=${1:-$(git tag --merged upstream/main --sort=-v:refname 'v*' | head -1)}
git rev-parse --verify --quiet "$tag^{commit}" >/dev/null || { echo "No such release: $tag"; exit 1; }
if git merge-base --is-ancestor "$tag" HEAD; then echo "Already up to date with $tag."; exit 0; fi
echo "Merging $tag: $(git rev-list --count HEAD.."$tag") new commits"
if ! git merge --no-ff -m "Merge Droidloom $tag" "$tag"; then
  echo; echo "These files need a decision:"; git diff --name-only --diff-filter=U
  echo "Fix them and run 'git commit', or go back with 'git merge --abort'."; exit 1
fi
echo "Merged. Build and test it before pushing."
