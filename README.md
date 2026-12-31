# Gather — Personal Recipe Book

A small, online personal cookbook. Recipes are stored in your own Supabase project. The app is static HTML/CSS/JS and can be hosted free with GitHub Pages.

## What works in this starter
- Email/password sign-in through Supabase Auth
- Cloud recipe create, read, update and delete
- Favorites, search, categories and sorting
- TikTok source URL saved with each recipe
- A lightweight local text organizer for pasted captions/transcripts
- Responsive layout for desktop and phones

## Honest TikTok / AI limitation
A TikTok URL alone does not reliably expose the video's spoken words, on-screen text, or full recipe to a third-party website. This starter does **not** scrape or download TikTok videos. Paste the caption, transcript, or recipe text into the import box and click **Organize pasted text**; check the result before saving. This is deterministic text organization, not a call to a paid AI model. No paid AI API is configured.

## 1. Create a free Supabase project
1. Create an account at https://supabase.com/ and create a project on the Free plan.
2. In Project Settings → API, copy the **Project URL** and the **publishable/anon public key**. Never use the `service_role` / secret key in this browser app.
3. Open `config.js` and replace `YOUR_SUPABASE_PROJECT_URL` and `YOUR_SUPABASE_ANON_KEY` with those values.
4. In Supabase → SQL Editor, create a query, paste all of `schema.sql`, and run it. This creates the recipes table and row-level security policies so each signed-in account can only access its own recipes.
5. In Supabase → Authentication → Providers → Email, keep Email enabled. For a personal project, you can turn off email confirmation in Authentication settings to avoid needing an email delivery provider. Use a strong password.

Supabase Free currently includes a 500 MB database and 50,000 monthly active users, but free projects pause after one week of inactivity. Check current limits before relying on it long-term: https://supabase.com/pricing

## 2. Publish free with GitHub Pages
1. Create a GitHub account if you do not already have one.
2. Create a **public** repository, e.g. `gather-recipe-book`.
3. Upload `index.html`, `styles.css`, `app.js`, and `config.js` to the repository root. You may include `schema.sql` and this README too.
4. In the repository, open Settings → Pages. Under Build and deployment, choose **Deploy from a branch**, select `main` and `/ (root)`, then Save.
5. Wait for GitHub Pages to publish. Your site URL will look like `https://YOUR-USERNAME.github.io/gather-recipe-book/`.

GitHub Pages on GitHub Free requires a public repository, so the source code and `config.js` will be publicly viewable. The Supabase public/anon key is designed for browser apps; security depends on the row-level security policies in `schema.sql`. Do not put passwords, secret keys, or private service-role keys in the repository. Since the app's source is public, anyone can inspect it; only your authenticated Supabase account should be able to read or change your recipes because of the RLS policies.

## 3. Run locally
Open `index.html` in a browser after setting up Supabase. If browser restrictions interfere, use a local static server such as VS Code Live Server.

## Notes
- Supabase Free projects may pause after a week of inactivity; you may need to resume the project from the Supabase dashboard.
- Keep a separate backup of important recipes. The free plan does not include automatic database backups.
- Recipe pictures: choose an image from your phone or computer, or paste an image URL. Uploaded images are resized/compressed and stored in the existing `image_url` text field, so no new table or Storage bucket is required. To keep database use modest, each compressed image is limited to about 420 KB. You can replace or remove the picture when editing a recipe.
- There is no subscription or paid API built into this app. External provider free-tier terms can change.
