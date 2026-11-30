# Setting up Money Check

Money Check runs on three free services:

| Service | What it does |
| --- | --- |
| **Supabase** | Stores your entries and plan, and handles your sign-in |
| **Cloudflare Pages** | Puts the site on a web address you can open on your phone |
| **GitHub** | Keeps the code, and sets up the database when a change is merged |

Create these accounts yourself. Nobody else should type your passwords or keys for you. Where a step says "send to Claude", the value is not secret.

## Step 1: Supabase (database and sign-in)

1. Go to **supabase.com** and sign in. Click **New project**, name it `money-check`, and pick the region closest to you.
   It asks for a **database password**. Click **Generate a password** and **save it in your password manager**. You need it in Step 4.
2. When the project is ready, open **Project Settings → API Keys** (or **Connect** at the top). Copy:
   - the **Project URL**, which looks like `https://abcdefghijkl.supabase.co`
   - the **publishable key** (called "anon public" on older screens). Don't use the **secret** or **service_role** key.

   Both of these are safe to share. Send them to Claude, or paste them into `config.js` yourself.
3. Create your login: **Authentication → Users → Add user → Create new user**. Enter your email and a password, and tick **Auto Confirm User**.
4. Stop strangers from signing up: **Authentication → Sign In / Providers**, turn off **Allow new users to sign up**, and save.
5. Make a key that lets GitHub set up the database: click your profile picture → **Account preferences → Access Tokens → Generate new token**. Name it `money-check`, and copy it. Keep it secret.

## Step 2: Cloudflare Pages (the web address)

1. Go to **dash.cloudflare.com**. Open **Workers & Pages → Create → Pages → Connect to Git** and choose the **money-check** repository.
2. Settings:
   - Production branch: `main`
   - Framework preset: **None**
   - Build command: *(leave empty)*
   - Build output directory: `/`
3. Click **Save and Deploy**. You get an address like `https://money-check-xyz.pages.dev`. That's your site.
4. Back in Supabase, open **Authentication → URL Configuration** and set **Site URL** to that address, and add it under **Redirect URLs** too. This makes "Forgot your password?" emails link back to the site.

## Step 3: Give GitHub the keys

On github.com, open the **money-check** repository → **Settings → Secrets and variables → Actions → New repository secret**, and add:

| Name | Value |
| --- | --- |
| `SUPABASE_ACCESS_TOKEN` | the token from Step 1.5 |
| `SUPABASE_DB_PASSWORD` | the database password from Step 1.1 |

## Step 4: Turn it on

Once `config.js` has your Project URL and publishable key and is on `main`, open the repository's **Actions** tab → **Update database** → **Run workflow**. When it finishes with a green tick, the tables exist.

## Step 5: Put it on your phone

Open your address from Step 2.3 and sign in with the login from Step 1.3.

- **iPhone (Safari):** Share → **Add to Home Screen**.
- **Android (Chrome):** menu → **Install app** (or **Add to Home screen**).

It opens full screen with its own icon.

## Moving data over

Data you entered in another copy of Money Check (for example the one inside Claude) stays there. In that copy tap **Download backup**, then in this site tap **Restore backup** under **Your plan → Your data**.
