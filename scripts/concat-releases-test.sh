#!/bin/sh
set -eu
helper=${1:?usage: sh scripts/concat-releases-test.sh /absolute/path/to/compiled-helper}
docs=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)
tmp=$(mktemp -d /tmp/meh-concat.XXXXXX)
trap 'rm -rf "$tmp"' EXIT HUP INT TERM
mkdir -p "$tmp/docs with spaces/changelog" "$tmp/explicit releases" "$tmp/foreign"
printf 'history' > "$tmp/docs with spaces/changelog/historical.md"
printf 'first' > "$tmp/docs with spaces/changelog/v0.2.0.md"
printf 'second' > "$tmp/docs with spaces/changelog/v0.10.0.md"
printf 'ignored' > "$tmp/docs with spaces/changelog/not-a-release.md"
printf 'explicit' > "$tmp/explicit releases/v1.0.0.md"
printf 'history\n\nfirst\n\nsecond' > "$tmp/expected"
(cd "$tmp/foreign" && MEH_DOCS_ROOT="$tmp/docs with spaces" "$helper" "$tmp/env result")
cmp "$tmp/expected" "$tmp/env result"
(cd "$tmp/docs with spaces" && env -u MEH_DOCS_ROOT "$helper" "$tmp/default result")
cmp "$tmp/expected" "$tmp/default result"
(cd "$tmp/foreign" && MEH_DOCS_ROOT="$tmp/missing" "$helper" "$tmp/explicit result" "$tmp/explicit releases")
cmp "$tmp/explicit releases/v1.0.0.md" "$tmp/explicit result"
if (cd "$tmp/foreign" && MEH_DOCS_ROOT="$tmp/missing" "$helper" "$tmp/missing result") >"$tmp/error" 2>&1; then exit 1; fi
grep -F "unable to read release directory $tmp/missing/changelog:" "$tmp/error"
[ ! -e "$tmp/missing result" ]
(cd "$docs" && env -u MEH_DOCS_ROOT "$helper" "$tmp/all releases")
echo 'release helper: ok'
