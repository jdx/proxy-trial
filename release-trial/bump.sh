#!/bin/sh
set -eu
IFS=. read -r a b c < release-trial/version.txt
v="$a.$b.$((c + 1))"
echo "$v" > release-trial/version.txt
{ echo "release $v"; cat release-trial/changelog.txt; } > c.tmp && mv c.tmp release-trial/changelog.txt
echo "$v" > "$COMMUNIQUE_VERSION_FILE"
echo "Trial release $v" > "$COMMUNIQUE_NOTES_FILE"
# Stands in for a problem that only shows up in the release.
if [ -e release-trial/broken ]; then touch release-trial/fail; fi
