#!/bin/bash
# Vercel Ignored Build Step script for Saturday.
# Configured under Project Settings > Build and Deployment > Ignored Build Step.
#
# Exit 0 = skip build (proceed without deploying)
# Exit 1 = proceed with build
#
# This script skips builds when only documentation files have changed.

set -e

# Compare against the last successful deployment of this branch, so that a push
# with several commits can't hide a code change behind a docs-only commit.
# Vercel leaves the variable empty when the branch has no successful deployment.
base="$VERCEL_GIT_PREVIOUS_SHA"
if [ -z "$base" ]; then
  echo "No previous deployment to compare with. Proceeding with build."
  exit 1
fi

# If only .md files or anything under docs/ differs, skip the build. If the
# commit is missing from Vercel's shallow clone, git fails and the build runs.
if git diff --quiet "$base" HEAD -- ':!*.md' ':!docs/*'; then
  echo "Only docs changed. Skipping build."
  exit 0
fi

echo "Code changes detected. Proceeding with build."
exit 1
