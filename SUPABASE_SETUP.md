# Brad's LaserPro - Supabase Integration

## Setup Instructions

### 1. Database Setup

1. Go to your Supabase project dashboard: https://xnafyvueygynefjarfil.supabase.co
2. Navigate to **Database** → **SQL Editor**
3. Click **New Query**
4. Copy and paste the contents of `setup-database.sql` into the editor
5. Click **Run** to create the table and policies

### 2. Verify Setup

After running the SQL script, verify the table was created:
1. Go to **Database** → **Tables**
2. You should see a table named `quote_requests` with columns: `id`, `name`, `email`, `description`, `created_at`

### 3. Test the Form

1. Open `index.html` in a web browser
2. Click the "Get a quote" button
3. Fill out the form with test data
4. Submit the form
5. You should see a success message and the modal will close after 2 seconds

### 4. View Submissions

To view form submissions:
1. Go to **Database** → **Table Editor**
2. Select the `quote_requests` table
3. You'll see all submitted quote requests

## Security Notes

- **Row Level Security (RLS)** is enabled on the table
- Public users can only INSERT (submit forms)
- Only authenticated Supabase users can READ the data
- The anon key in `config.js` is safe to expose publicly because RLS protects your data
- The `.env` file contains your credentials and is gitignored

## Files Created

- `.env` - Environment variables (gitignored)
- `.gitignore` - Prevents committing sensitive files
- `config.js` - Supabase configuration
- `supabase-client.js` - Supabase client and form submission logic
- `setup-database.sql` - Database table creation script
- `index.html` - Updated with form integration

## Troubleshooting

If form submissions fail:
1. Check browser console for errors (F12 → Console)
2. Verify the Supabase credentials in `config.js` are correct
3. Verify the database table was created successfully
4. Check that RLS policies are in place
