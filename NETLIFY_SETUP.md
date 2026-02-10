# Netlify Forms Setup Guide

This guide explains how to set up the quote request form using Netlify Forms with optional Supabase integration.

## How It Works

The form uses Netlify's built-in form handling (`data-netlify="true"`). When deployed to Netlify, form submissions are automatically captured and stored in your Netlify dashboard.

## Step 1: Deploy to Netlify

1. Push your code to a Git repository (GitHub, GitLab, or Bitbucket)
2. Go to [Netlify](https://app.netlify.com/)
3. Click "Add new site" → "Import an existing project"
4. Connect your repository
5. Deploy settings:
   - Build command: (leave empty for static site)
   - Publish directory: `/` (or the root of your project)
6. Click "Deploy site"

## Step 2: Verify Form Detection

After deployment:
1. Go to your Netlify site dashboard
2. Navigate to **Forms** in the sidebar
3. You should see `quote-request` listed
4. Test the form on your live site
5. Check the Netlify Forms dashboard to see submissions

## Step 3: (Optional) Connect to Supabase

If you want to store submissions in Supabase as well:

### Option A: Use Netlify Functions (Recommended)

1. Create a Netlify Function to handle form submissions:

```javascript
// netlify/functions/form-submission.js
const { createClient } = require('@supabase/supabase-js')

exports.handler = async (event) => {
  if (event.httpMethod !== 'POST') {
    return { statusCode: 405, body: 'Method Not Allowed' }
  }

  const { payload } = JSON.parse(event.body)
  const { name, email, description } = payload.data

  const supabase = createClient(
    process.env.SUPABASE_URL,
    process.env.SUPABASE_SERVICE_KEY
  )

  const { error } = await supabase
    .from('quote_requests')
    .insert([{ name, email, description }])

  if (error) {
    console.error('Error:', error)
    return { statusCode: 500, body: 'Error saving to database' }
  }

  return { statusCode: 200, body: 'Success' }
}
```

2. Add environment variables in Netlify:
   - Go to **Site settings** → **Environment variables**
   - Add `SUPABASE_URL` and `SUPABASE_SERVICE_KEY`

3. Set up a form notification webhook:
   - Go to **Site settings** → **Forms** → **Form notifications**
   - Add notification → **Outgoing webhook**
   - URL: `https://yoursite.netlify.app/.netlify/functions/form-submission`
   - Event: Form submission

### Option B: Use Zapier/Make.com

1. Go to **Site settings** → **Forms** → **Form notifications**
2. Add notification → **Outgoing webhook**
3. Use Zapier or Make.com to create an automation:
   - Trigger: Webhook (from Netlify)
   - Action: Insert row in Supabase

## Email Notifications

To receive email notifications for form submissions:

1. Go to **Site settings** → **Forms** → **Form notifications**
2. Click "Add notification"
3. Select "Email notification"
4. Enter your email address
5. Choose which form to monitor (`quote-request`)

## Testing Locally

To test Netlify Forms locally:

1. Install Netlify CLI:
   ```bash
   npm install -g netlify-cli
   ```

2. Run the dev server:
   ```bash
   netlify dev
   ```

3. Open `http://localhost:8888` and test the form

## Spam Protection

The form includes:
- Netlify's built-in spam filtering
- Honeypot field (`bot-field`) to catch bots
- reCAPTCHA can be added by adding `data-netlify-recaptcha="true"` to the form

## Troubleshooting

### Form not detected
- Make sure `data-netlify="true"` is in the `<form>` tag
- Ensure `name="quote-request"` attribute is present
- Check that the hidden `form-name` input matches the form name

### Submissions not appearing
- Check the Netlify Forms dashboard
- Look for errors in the Netlify deploy logs
- Verify the form is being submitted (check Network tab in browser DevTools)

### Supabase integration not working
- Verify environment variables are set correctly
- Check Netlify Function logs for errors
- Ensure RLS policies allow service key access (not anon)
