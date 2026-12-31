#!/usr/bin/env bash
# Usage: run.sh <name> <command...>
# All output goes to a private log. The public log gets only the name and pass/fail.
name=$1; shift
mkdir -p "$RUNNER_TEMP/logs"
if env -u GITHUB_ENV -u GITHUB_PATH -u GITHUB_OUTPUT -u GITHUB_STATE -u GITHUB_STEP_SUMMARY \
    "$@" </dev/null >"$RUNNER_TEMP/logs/$name.log" 2>&1; then
  echo "$name: pass"
else
  echo "$name: FAIL"
  exit 1
fi
