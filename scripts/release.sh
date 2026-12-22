#!/bin/sh
set -eu

usage() {
  echo "Usage: vpr release [--skip-screenshots]"
}

if [ "$#" -gt 1 ]; then
  usage >&2
  exit 2
fi

case "${1-}" in
  "") pnpm run examples ;;
  --skip-screenshots) ;;
  -h|--help) usage; exit 0 ;;
  *) usage >&2; exit 2 ;;
esac

pnpm test
bumpp --no-push --all -x "pnpm run sync-readme"
git push --follow-tags

tag=$(git describe --tags --abbrev=0)
previous=$(git describe --tags --abbrev=0 HEAD~1 2>/dev/null || git rev-list --max-parents=0 HEAD)
notes=$(git log --pretty='- %s  %h' "$previous..HEAD~1")
gh release create "$tag" --generate-notes --notes "$notes"
