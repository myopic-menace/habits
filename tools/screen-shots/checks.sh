#!/usr/bin/env bash
# The checks that must pass before a release: every screen, widget and dialog measured (Checks.java, one
# Looks class per size, side by side), and the numbers, reminders, saved data and ways back tried (Rules.java). Same machinery and needs as shots.sh, no phone.
#
#   tools/screen-shots/checks.sh [test class, or Class#method; all of them if left out]
#
# PICS=folder also saves a picture of everything the looks check opens.
set -euo pipefail
RUN=${1:-Looks*,Rules} exec "$(dirname "$0")/shots.sh" --checks
