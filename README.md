# Money Check

A personal finance site you can install on your phone.

- **Log money in and out** by typing or talking ("spent 42 at Shell", "got paid 500").
- **Upload bank statements** (CSV, OFX/QFX, or PDF with selectable text). Each charge is sorted into a category, and anything already logged is skipped.
- **See if you're on target**: how much you can still spend this month, per day, and whether you're spending faster than planned.
- **Log a paycheck** and a popup shows the split: bills first, then your savings % to your goals in order, then what's yours to spend. When every goal is reached, the savings share becomes spending money.
- **Goal calendar** with due dates and estimated finish months.
- **Charts and diagnosis**: spending by category against budgets, money in vs spent for 6 months, repeat charges, small purchases, top stores.

Setup is in [SETUP.md](SETUP.md).

## Files

| File | What it is |
| --- | --- |
| `index.html` | The whole app |
| `config.js` | Your Supabase address and publishable key |
| `manifest.webmanifest`, `icons/` | Name and icon when added to a phone's home screen |
| `supabase/migrations/` | The database tables, created by `.github/workflows/deploy.yml` |
