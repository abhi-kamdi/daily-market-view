# Daily Market View — setup

The public website is hosted on GitHub Pages. Supabase provides secure admin sign-in and the database. Do not put a Supabase service-role key in this website.

## 1. Create the free database
1. Open https://supabase.com/ and sign in / create an account.
2. Create a new project named `daily-market-view`.
3. Save the database password privately. Wait until the project is ready.
4. Open **Project Settings → API** (or **Data API / API Keys** in the current dashboard) and copy the Project URL and the **anon/public** or **publishable** key.

## 2. Create the database tables
1. Open **SQL Editor → New query** in your Supabase project.
2. Paste all contents of `supabase-setup.sql` and run it.
3. Open **Authentication → Users → Add user**. Create your own admin email and password. Disable public sign-ups in Authentication settings.
4. Copy the new user's UUID. In SQL Editor run:
   `insert into public.admin_users (user_id) values ('YOUR-USER-UUID');`

## 3. Connect the website
1. Open `index.html` in this GitHub repository and edit the two constants near the bottom:
   - `SUPABASE_URL` → your Project URL
   - `SUPABASE_ANON_KEY` → your anon/public or publishable key
2. Save/commit the file. The public/anon key is designed for browser use; database access is restricted by the SQL row-level security policies. Never use the service-role key.
3. Open https://abhi-kamdi.github.io/festival-effect-v2/ and choose **Admin Login**.

## Daily publishing
Sign in, fill the date, index, direction, levels and analysis, then choose **Publish view**. Published views are public. You can edit or delete them while signed in. Share opens the device share sheet or WhatsApp.

## Important
- This is a market-journal publishing tool, not a trading signal generator.
- Do not publish personal account details, broker credentials or sensitive information.
- If the site still shows the setup message, check that the two Supabase values were saved correctly and that the GitHub Pages deployment completed.
