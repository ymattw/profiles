#!/bin/bash

set -o errexit
set -o nounset

readonly SELF_DIR=$(cd $(dirname $0) && pwd)

mkdir -p ~/.gemini/antigravity-cli ~/.gemini/config
cp $SELF_DIR/settings.json ~/.gemini/antigravity-cli/
cp $SELF_DIR/GEMINI.md ~/.gemini/config/
