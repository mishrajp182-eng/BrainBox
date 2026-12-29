BrainBox V5 — Complete Upgrade (Games + Online Accounts)

CONTENTS
- index.html: V3 games preserved, with Supabase signup/login, online player names and shared player directory.
- manifest.webmanifest, sw.js, icons: original PWA assets.
- schema.sql: Supabase database setup / policies.

IMPORTANT BEFORE UPLOAD
1. This package uses the BrainBox Supabase Project URL and browser-safe Publishable key.
2. In Supabase SQL Editor, run schema.sql. If the profiles table and user-created trigger from V4 are already installed, this is safe to run again.
3. In Supabase Authentication > URL Configuration, set Site URL to https://mishrajp182-eng.github.io and add https://mishrajp182-eng.github.io/BrainBox/** to Redirect URLs if confirmation links are used.
4. Upload the CONTENTS of the BrainBox_V5 folder to the ROOT of the existing BrainBox GitHub repository. Replace index.html and keep the manifest, sw.js and icons.
5. Do not delete the repository or change GitHub Pages settings.
6. Open the live site in a private/incognito tab and test signup/login.

CURRENT SCOPE / HONEST LIMITATION
- The three V3 games, local points, streak, daily bonus and local progress are preserved.
- Supabase provides real email/password accounts, online display names and a shared registered-player directory.
- Local game points are NOT uploaded to the leaderboard yet. Secure server-verified score submission is not included in this package; this avoids allowing users to award themselves arbitrary points from browser developer tools. The online directory currently displays the server-side total_points field (zero until verified scoring is implemented).
- Existing local V3 progress remains in the same browser localStorage key (bbv3).

SECURITY
- The sb_publishable key is designed for browser use; never add a Supabase secret or service_role key.
- Keep Row Level Security enabled. The schema allows public profile reads and lets signed-in users update only their own display_name.
