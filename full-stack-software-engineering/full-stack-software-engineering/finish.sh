#!/usr/bin/env bash
# Run once from inside the project folder: bash finish.sh
set -euo pipefail
cd "$(dirname "$0")"

USER_NAME=$(gh api user --jq .login)

if [ "$USER_NAME" != "josue" ] && [ -f cohort/josue.ts ]; then
  sed "s#github.com/josue\"#github.com/$USER_NAME\"#" cohort/josue.ts > "cohort/$USER_NAME.ts"
  rm cohort/josue.ts
fi

npx tsx "cohort/$USER_NAME.ts"

git init -b main
git add README.md
git commit -m "Initial commit"
gh repo create full-stack-software-engineering --public --source=. --push

git switch -c week-0
git add cohort
git commit -m "Add my cohort member profile"
git push -u origin week-0
gh pr create --base main --head week-0 --title "Week 0: Josue" --body "Adds my CohortMember profile and introduce function."
