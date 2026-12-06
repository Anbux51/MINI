# Campus Lost & Found

A responsive Flask app for campus lost and found reports, claims, staff moderation, and handover receipts.

## Requirements

- Python 3.10+
- MySQL 8 (or compatible MySQL server)

## Setup

1. Create and activate a virtual environment:

   ```powershell
   py -m venv .venv
   .\.venv\Scripts\Activate.ps1
   ```

2. Install the dependencies:

   ```powershell
   pip install -r requirements.txt
   ```

3. Copy `.env.example` to `.env`. Set a long random `SECRET_KEY`, then set the MySQL connection in `DATABASE_URL`, for example:

   ```text
   mysql+pymysql://campus_user:your_password@localhost/campus_lost_found
   ```

   Create the database and tables, then add the demo records:

   ```powershell
   Get-Content schema.sql | mysql -u root -p
   Get-Content seed.sql | mysql -u root -p campus_lost_found
   ```

   `schema.sql` creates the database. `seed.sql` adds one demo admin and 15 sample reports. The demo login is `admin@campus.local` / `ChangeMe123!`; change it after first login by registering a new admin and updating/removing the demo user through your database.

4. Start the development server:

   ```powershell
   py run.py
   ```

   Open http://127.0.0.1:5000. Set SMTP values in `.env` to enable email notifications; in-app notifications work without SMTP.

## Tests

Tests use an in-memory SQLite database and do not need MySQL:

```powershell
python -m unittest discover -s tests -v
```

## Deploy to Vercel

This Flask app has a Vercel entry point in `api/index.py`. To deploy it:

1. Push the project to a Git repository and import that repository in Vercel.
2. In the Vercel project settings, add these environment variables for Production (and Preview if needed):
   - `SECRET_KEY`: a long, random value.
   - `DATABASE_URL`: the connection URL for a hosted MySQL database that allows connections from Vercel. Keep the database password private.
   - `MAIL_SERVER`, `MAIL_PORT`, `MAIL_USE_TLS`, `MAIL_USERNAME`, `MAIL_PASSWORD`, and `MAIL_DEFAULT_SENDER` if you want email notifications.
3. Deploy the project. Vercel detects the Python dependencies from `requirements.txt` and serves the Flask app as a Function.

The local MySQL server in `.env.example` is only an example for local development. Vercel cannot connect to your computer's `127.0.0.1`; use a hosted database and configure its URL in Vercel. Also, Vercel's function filesystem is temporary. Uploaded report photos currently save to `app/static/uploads`, so photo uploads need persistent object storage before using them in a live deployment; otherwise saved files can disappear between function runs. Vercel recommends serving static assets from `public/`.

## Notes

- New reports require administrator review before becoming public. Review photos and descriptions before approval.
- Public pages never show reporter email addresses. Claims and their identifying details are visible only in the signed-in claimant's activity and staff console.
- Uploads are limited to 2 MB, checked for image type, and stored under `app/static/uploads`.
- Change `SECRET_KEY`, protect SMTP credentials, and use a production WSGI server and HTTPS for deployment.
