#!/usr/bin/env bash
set -euo pipefail
mapfile -t paths < <(sed '/^[[:space:]]*$/d' | sort -u)
results=()
for path in "${paths[@]}"; do
  source=${path%%,*}; destination=${path#*,}
  rsync -a -- "$source" "$destination" >&2
  results+=("$(jq -cn --arg source "$source" --arg destination "$destination" '{source:$source,destination:$destination}')")
done
printf '[%s]\n' "$(IFS=,; echo "${results[*]}")"