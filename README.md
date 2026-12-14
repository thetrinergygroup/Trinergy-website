# The Trinergy Group — website

Plain HTML/CSS site, rebuilt from the old GetNetSet WordPress site so it can live on GitHub and Netlify. No build step: Netlify serves these files as they are.

## 1. Before you cancel GetNetSet: copy your photos and forms

The photos, PDF forms and portal screenshots are still stored on GetNetSet's servers. Copy them into this folder **while the old site is still live**:

- **Mac:** open Terminal in this folder and run `bash download-assets.sh`
- **Windows:** right-click `download-assets.ps1` → *Run with PowerShell*

Every line should say `OK`. Until this is done, the site still works, but it shows plain rose-colored blocks where the photos go and the form links don't work.

## 2. Things you need to fill in

| What | Where | Why |
|---|---|---|
| PayPal link | `make-a-payment/index.html`: replace `PAYPAL_LINK` | The old PayPal form was part of GetNetSet. In PayPal, create a payment link (PayPal Business → *Pay Links & Buttons*), or use your paypal.me link, and paste it there. |
| State refund links | `assets/js/main.js`, `STATE_REFUND_LINKS` | Only Georgia is filled in. For other states, the site asks the visitor to check with that state or contact you. Add more states as `"State": "https://..."`. |
| Privacy policy | `privacy-policy/index.html` | This is a new, plain-language policy (the old one was GetNetSet's template). Please review it. |

## 3. Put it on GitHub

1. Create a new repository at github.com (for example `trinergy-website`).
2. Upload everything in this folder: drag the files onto *Add file → Upload files*, or use GitHub Desktop.

## 4. Deploy on Netlify

1. In Netlify, go to *Add new site → Import an existing project → GitHub* and pick the repository.
2. Leave **Build command** empty and set **Publish directory** to `.`. `netlify.toml` already sets this.
3. Deploy. You'll get a temporary `*.netlify.app` address you can check first.
4. **Forms:** go to *Site configuration → Forms* and turn on form detection if it isn't on already, then redeploy. The Contact, Request Appointment, Share Testimonial and Newsletter forms then appear in Netlify under **Forms**. Under *Forms → Form notifications*, add an email notification to info@thetrinergygroup.com so you get each submission by email.

## 5. Point your domain at Netlify

Do this only after the Netlify site looks right:
*Domain management → Add a domain* → `thetrinergygroup.com`, then follow Netlify's DNS instructions at your domain registrar. **Don't change your email (MX) records**, or email at info@thetrinergygroup.com could stop working.

## What changed from the old site

- Every page keeps its old address (`/profile/`, `/services/`, `/our-team/`, `/contact/`…), so existing links and Google results still work. Old addresses that no longer exist are redirected in `netlify.toml`.
- **Client Library, Newsletter archive, calculators, tax rates and similar pages** were licensed GetNetSet content that can't be moved. They have been replaced by a **Resources & Forms** page that links straight to the official IRS and Georgia Department of Revenue tools.
- The Where's My Refund links now go straight to IRS.gov instead of through GetNetSet's redirect.
- Contact, appointment, testimonial and newsletter forms now run on Netlify Forms. The free plan includes 100 submissions a month.

## Editing later

Each page is a folder with an `index.html` inside. Open it in any text editor, change the words and save. Commit to GitHub, and Netlify republishes automatically. The colors are at the top of `assets/css/style.css`: rose `#d4a7a2` and gray `#767676`, the same as the old site.

