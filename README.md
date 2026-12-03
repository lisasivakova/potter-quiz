# Potter Quiz: how to install (GitHub + Supabase)

Potter Quiz is a separate app with its own database and its own link. It shares nothing with Play Time.

You need a computer for steps 1–3 (about 15 minutes). Step 4 is on her iPhone.

## 1. Create the database (Supabase)

1. Open https://supabase.com and sign in.
2. Click **New project**.
   - Name: `potter-quiz`. Set any database password; you won't need it again.
   - Region: **Central EU (Frankfurt)** or the closest one.
   - Click **Create new project** and wait about a minute.
3. In the left menu open **SQL Editor → New query**. Paste the whole contents of `setup.sql` and click **Run**. You should see "Success".
4. Open **Project Settings → API** (in some versions, **Data API** and **API Keys**). Copy two things:
   - the **Project URL**, which looks like `https://abcdefgh.supabase.co`
   - the **anon public** key

## 2. Connect the app (config.js)

1. Open `potter-quiz-app/config.js` in TextEdit.
2. Replace the first `ВСТАВЬ_СЮДА` with the Project URL, and the second with the anon public key. Keep the quotes.
3. Save.

## 3. Put it online (GitHub Pages)

1. On https://github.com, click **+ → New repository**.
   - Name: `potter-quiz`. Choose **Public**, then click **Create repository**.
2. On the new page, click **uploading an existing file**.
3. Open the `potter-quiz-app` folder and select **all the files inside it**: index.html, config.js, manifest.webmanifest and the three icons. Drag them onto the page and click **Commit changes**.
4. Go to **Settings → Pages**.
   - Under **Build and deployment** choose **Deploy from a branch**, branch **main**, folder **/ (root)**.
   - Click **Save**.
5. After a minute or two, refresh the page. It shows the link: `https://YOUR-NAME.github.io/potter-quiz/`.

## 4. Install on her iPhone

1. Open the link in **Safari**.
2. Tap **Share → Add to Home Screen → Add**.
3. Open **Potter Quiz** from the home screen.

## Good to know

- **What it does:** a new letter with 10 questions arrives every day from 1 to 31 December, Moscow time. Every right answer is a Gryffindor point. Every 30 points unlocks a pick from the Potter shop.
- **The Goblet:** at midnight as 31 December ends, she wins the Goblet of Fire. It stays on her card after that.
- **After December:** the letter and the shop disappear. Her Potter things stay in her wardrobe for good.
- **Deleting:** the database refuses deletes from the app, so nothing she earned can be erased by mistake.
- **Updating later:** upload the new `index.html` to the repository. Never replace `config.js`.
