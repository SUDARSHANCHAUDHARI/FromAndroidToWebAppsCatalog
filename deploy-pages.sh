#!/usr/bin/env bash
# Build and deploy the web apps to Cloudflare Pages, one Pages project per app.
# Usage: ./deploy-pages.sh                 # all apps
#        ./deploy-pages.sh HydraTrackWebApp  # one app
# Needs: pnpm, and wrangler logged in to the SudarshanTechLabs Cloudflare account
#        (run `npx wrangler login` once; vet wrangler with the supply-chain check first).
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
APPS=(
  DreamWeaveWebApp FitQuickWebApp FocusPulseWebApp GratitudeGlowWebApp HabitForgeWebApp
  HydraTrackWebApp LifeChronicleWebApp ManifestMojoWebApp Method369WebApp MoodFlowWebApp
  MyFamilyTrackerWebApp PocketDeskiesAndroidWebApp RemindToDeleteAppsWebApp
  RemindToDeleteMediaWebApp SleepSyncWebApp SoFarYetSoCloseWebApp SpendWiseWebApp
  WaterExperimentWebApp
)
[ $# -gt 0 ] && APPS=("$@")

# Pages project name = subdomain: lowercase app name without "WebApp" (PocketDeskies drops "Android").
project_name() {
  local n="${1%WebApp}"; n="${n%Android}"
  echo "$n" | tr '[:upper:]' '[:lower:]'
}

failed=()
for app in "${APPS[@]}"; do
  dir="$ROOT/$app"
  if [ ! -d "$dir" ]; then echo "skip: $app not found"; failed+=("$app"); continue; fi
  name="$(project_name "$app")"
  echo "== $app -> $name.pages.dev"
  if ! (cd "$dir" && pnpm install --frozen-lockfile && pnpm build); then
    echo "build failed: $app"; failed+=("$app"); continue
  fi
  if ! (cd "$dir" && npx wrangler pages deploy out --project-name "$name" --branch main); then
    echo "deploy failed: $app"; failed+=("$app")
  fi
done

if [ ${#failed[@]} -gt 0 ]; then
  echo "FAILED: ${failed[*]}"; exit 1
fi
echo "All deployed. Add each custom domain once in Cloudflare: Pages > <project> > Custom domains > <name>.sudarshantechlabs.com"
