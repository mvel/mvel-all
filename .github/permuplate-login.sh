#!/usr/bin/env bash
# mvel takes the Permuplate plugin from GitHub Packages, which wants a login even for public packages.
# overunity adds a login for the server "github" only; the pom of mvel calls the server "github-permuplate".
# Only the names of the variables are written; Maven reads their values when it runs.
set -euo pipefail

SETTINGS="${1:-$HOME/.m2/settings.xml}"
grep -q '<id>github-permuplate</id>' "$SETTINGS" && exit 0

sed -i 's|</servers>|<server><id>github-permuplate</id><username>${env.GITHUB_ACTOR}</username><password>${env.GITHUB_TOKEN}</password></server></servers>|' "$SETTINGS"
grep -q '<id>github-permuplate</id>' "$SETTINGS" || { echo "::error::no <servers> in $SETTINGS"; exit 1; }
