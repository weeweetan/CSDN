#!/usr/bin/env bash
set -euo pipefail

cd -- "$(dirname -- "${BASH_SOURCE[0]}")"

sources=()
while IFS= read -r -d '' source; do
    sources+=("$source")
done < <(find src -type f -name '*.java' -print0)

if [[ ${#sources[@]} -eq 0 ]]; then
    printf '%s\n' 'No Java sources found in Demo/src.' >&2
    exit 1
fi

mkdir -p build/classes
javac -encoding UTF-8 -cp 'lib/*' -d build/classes "${sources[@]}"
