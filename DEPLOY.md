# Deploying the web apps

Each app builds to a static site (`output: "export"` → `out/`) and goes to its own Cloudflare Pages project, on a subdomain of sudarshantechlabs.com (the same Cloudflare account as BarStripeLab).

| App | Pages project | Domain |
|---|---|---|
| DreamWeaveWebApp | dreamweave | dreamweave.sudarshantechlabs.com |
| FitQuickWebApp | fitquick | fitquick.sudarshantechlabs.com |
| FocusPulseWebApp | focuspulse | focuspulse.sudarshantechlabs.com |
| GratitudeGlowWebApp | gratitudeglow | gratitudeglow.sudarshantechlabs.com |
| HabitForgeWebApp | habitforge | habitforge.sudarshantechlabs.com |
| HydraTrackWebApp | hydratrack | hydratrack.sudarshantechlabs.com |
| LifeChronicleWebApp | lifechronicle | lifechronicle.sudarshantechlabs.com |
| ManifestMojoWebApp | manifestmojo | manifestmojo.sudarshantechlabs.com |
| Method369WebApp | method369 | method369.sudarshantechlabs.com |
| MoodFlowWebApp | moodflow | moodflow.sudarshantechlabs.com |
| MyFamilyTrackerWebApp | myfamilytracker | myfamilytracker.sudarshantechlabs.com |
| PocketDeskiesAndroidWebApp | pocketdeskies | pocketdeskies.sudarshantechlabs.com |
| RemindToDeleteAppsWebApp | remindtodeleteapps | remindtodeleteapps.sudarshantechlabs.com |
| RemindToDeleteMediaWebApp | remindtodeletemedia | remindtodeletemedia.sudarshantechlabs.com |
| SleepSyncWebApp | sleepsync | sleepsync.sudarshantechlabs.com |
| SoFarYetSoCloseWebApp | sofaryetsoclose | sofaryetsoclose.sudarshantechlabs.com |
| SpendWiseWebApp | spendwise | spendwise.sudarshantechlabs.com |
| WaterExperimentWebApp | waterexperiment | waterexperiment.sudarshantechlabs.com |

## Steps

1. Vet wrangler with the supply-chain check, then `npx wrangler login` once.
2. `./deploy-pages.sh` (all apps) or `./deploy-pages.sh HydraTrackWebApp` (one app). The first deploy creates the Pages project.
3. In Cloudflare: Pages → project → Custom domains → add `<project>.sudarshantechlabs.com`. Cloudflare creates the DNS record because the zone is on the same account.

## Per-app notes

- **SoFarYetSoCloseWebApp:** uses Firebase Auth. Add the new domain to Firebase Console → Authentication → Settings → Authorized domains, or Google sign-in fails.
- **AI apps** (DreamWeave, LifeChronicle, ManifestMojo, MoodFlow, SleepSync, PocketDeskies): the browser calls Gemini/Anthropic directly with the user's own key. No server secrets are needed.
- Everything else stores data only in the browser (IndexedDB/localStorage).
