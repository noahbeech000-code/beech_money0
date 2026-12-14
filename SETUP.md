# Beech Money Tracker: Stripe setup

Folder layout (deploy this whole folder from GitHub):

- `public/index.html` is the website
- `netlify/functions/` holds the four server functions (create-checkout, portal, plans, stripe-webhook)
- `netlify.toml` tells Netlify where everything is
- `billing-setup.sql` is run once in Supabase

Secrets go ONLY in Netlify environment variables, never in the website file and never in chat:

| Name | Where to get it |
| --- | --- |
| STRIPE_SECRET_KEY | Stripe, Developers, API keys, Secret key (starts sk_test_ in test mode) |
| STRIPE_WEBHOOK_SECRET | Stripe, Developers, Webhooks, your endpoint, Signing secret (starts whsec_) |
| SUPABASE_SECRET_KEY | Supabase, Project Settings, API Keys, Secret key (starts sb_secret_) |
| SITE_URL (optional) | Your full site address, only needed if you use a custom domain |
| STRIPE_PRICE_PLUS / STRIPE_PRICE_MAX (optional) | Price IDs. Needed when you switch to live mode |

Webhook endpoint address: `https://YOUR-SITE.netlify.app/.netlify/functions/stripe-webhook`
Events to send: checkout.session.completed, customer.subscription.created, customer.subscription.updated, customer.subscription.deleted
