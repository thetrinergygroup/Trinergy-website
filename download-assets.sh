#!/bin/bash
# Copies your photos, PDF forms and portal screenshots off the old GetNetSet site
# into this folder. Run it ONCE, from inside this folder, BEFORE you cancel GetNetSet:
#   bash download-assets.sh
cd "$(dirname "$0")"
F="https://c101702317.preview.getnetset.com/files"
U="https://thetrinergygroup.com/wp-content/uploads"
P="https://preview.getnetset.com/wp-content/uploads"

get() {  # get URL DEST
  if curl -fsSL -A "Mozilla/5.0" "$1" -o "$2"; then echo "OK    $2"; else echo "FAIL  $2  ($1)"; rm -f "$2"; fi
}
mkdir -p assets/images/portal assets/forms

# Photos
get "$F/IMG_2882v1-1920x1080-1.jpg"   assets/images/hero.jpg
get "$F/IMG_2871-1920x1080-1.jpg"     assets/images/card-appointment.jpg
get "$F/IMG_0678.1920x1080.jpg"       assets/images/card-services.jpg
get "$F/IMG_3449-1920x1080-1.jpg"     assets/images/card-about.jpg
get "$P/aicpa-gns-120.gif"            assets/images/aicpa-member.gif
get "$P/natp-gns-120.gif"             assets/images/natp-member.gif

# Client forms (PDF)
for f in Client-Business-Expense-Form.pdf home-office-deduction-2-fillable-1.pdf \
         Business-Expense-Form-New-Fillable_MOD-26991-2.pdf RENTAL-PROPERTY-EXPENSE-FORM-NEW-4-5-2022Fillable.pdf \
         Taxpayer-Checklist-1.pdf TAXPAYER-QUESTIONNAIRE.pdf Truck-Drivers-Expense-Form-Fillable.pdf; do
  get "$F/$f" "assets/forms/$f"
done

# Portal guide screenshots
get "$U/portal1-welcome-email-20260710022407.jpg" assets/images/portal/portal1-welcome-email.jpg
get "$U/portal1-activation-1-20260710022417.jpg"  assets/images/portal/portal1-activation-1.jpg
get "$U/portal1-activation-2-20260710022416.jpg"  assets/images/portal/portal1-activation-2.jpg
get "$U/portal1-folder-0-20260710022415.jpg"      assets/images/portal/portal1-folder-0.jpg
get "$U/portal1-folder-1-20260710022414.jpg"      assets/images/portal/portal1-folder-1.jpg
get "$U/portal1-uploads-1-20260710022408.jpg"     assets/images/portal/portal1-uploads-1.jpg
get "$U/portal1-folder-2-20260710022413.jpg"      assets/images/portal/portal1-folder-2.jpg
get "$U/portal1-folder-3-20260710022411.jpg"      assets/images/portal/portal1-folder-3.jpg
get "$U/portal1-folder-4-20260710022412.jpg"      assets/images/portal/portal1-folder-4.jpg
get "$U/portal1-logout-mobile-20260710022410.jpg" assets/images/portal/portal1-logout-mobile.jpg
get "$U/portal1-login-screen-20260710022409.jpg"  assets/images/portal/portal1-login-screen.jpg
echo "Done. Any FAIL lines: save that file manually from the old site into the path shown."
