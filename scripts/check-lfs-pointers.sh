#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="${1:-assets}"

if [[ ! -d "$ROOT_DIR" ]]; then
  echo "Directory not found: $ROOT_DIR"
  exit 1
fi

pointer_count=0

while IFS= read -r -d '' file; do
  if head -n 1 "$file" | grep -q '^version https://git-lfs.github.com/spec/v1$'; then
    ((pointer_count+=1))
    echo "LFS pointer detected: $file"
  fi
done < <(find "$ROOT_DIR" -type f -print0)

if [[ "$pointer_count" -gt 0 ]]; then
  echo
  echo "Found $pointer_count Git LFS pointer file(s)."
  echo "Deployments that serve these files directly will show broken images."
  exit 2
fi

echo "No Git LFS pointers detected under $ROOT_DIR."
