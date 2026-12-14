# Windows version of download-assets.sh. Right-click > Run with PowerShell, BEFORE cancelling GetNetSet.
Set-Location $PSScriptRoot
New-Item -ItemType Directory -Force -Path assets/images/portal, assets/forms | Out-Null
$files = @(
  @("https://c101702317.preview.getnetset.com/files/IMG_2882v1-1920x1080-1.jpg", "assets/images/hero.jpg"),
  @("https://c101702317.preview.getnetset.com/files/IMG_2871-1920x1080-1.jpg", "assets/images/card-appointment.jpg"),
  @("https://c101702317.preview.getnetset.com/files/IMG_0678.1920x1080.jpg", "assets/images/card-services.jpg"),
  @("https://c101702317.preview.getnetset.com/files/IMG_3449-1920x1080-1.jpg", "assets/images/card-about.jpg"),
  @("https://preview.getnetset.com/wp-content/uploads/aicpa-gns-120.gif", "assets/images/aicpa-member.gif"),
  @("https://preview.getnetset.com/wp-content/uploads/natp-gns-120.gif", "assets/images/natp-member.gif"),
  @("https://thetrinergygroup.com/wp-content/uploads/portal1-welcome-email-20260710022407.jpg", "assets/images/portal/portal1-welcome-email.jpg"),
  @("https://thetrinergygroup.com/wp-content/uploads/portal1-activation-1-20260710022417.jpg", "assets/images/portal/portal1-activation-1.jpg"),
  @("https://thetrinergygroup.com/wp-content/uploads/portal1-activation-2-20260710022416.jpg", "assets/images/portal/portal1-activation-2.jpg"),
  @("https://thetrinergygroup.com/wp-content/uploads/portal1-folder-0-20260710022415.jpg", "assets/images/portal/portal1-folder-0.jpg"),
  @("https://thetrinergygroup.com/wp-content/uploads/portal1-folder-1-20260710022414.jpg", "assets/images/portal/portal1-folder-1.jpg"),
  @("https://thetrinergygroup.com/wp-content/uploads/portal1-uploads-1-20260710022408.jpg", "assets/images/portal/portal1-uploads-1.jpg"),
  @("https://thetrinergygroup.com/wp-content/uploads/portal1-folder-2-20260710022413.jpg", "assets/images/portal/portal1-folder-2.jpg"),
  @("https://thetrinergygroup.com/wp-content/uploads/portal1-folder-3-20260710022411.jpg", "assets/images/portal/portal1-folder-3.jpg"),
  @("https://thetrinergygroup.com/wp-content/uploads/portal1-folder-4-20260710022412.jpg", "assets/images/portal/portal1-folder-4.jpg"),
  @("https://thetrinergygroup.com/wp-content/uploads/portal1-logout-mobile-20260710022410.jpg", "assets/images/portal/portal1-logout-mobile.jpg"),
  @("https://thetrinergygroup.com/wp-content/uploads/portal1-login-screen-20260710022409.jpg", "assets/images/portal/portal1-login-screen.jpg"),
  @("https://c101702317.preview.getnetset.com/files/Client-Business-Expense-Form.pdf", "assets/forms/Client-Business-Expense-Form.pdf"),
  @("https://c101702317.preview.getnetset.com/files/home-office-deduction-2-fillable-1.pdf", "assets/forms/home-office-deduction-2-fillable-1.pdf"),
  @("https://c101702317.preview.getnetset.com/files/Business-Expense-Form-New-Fillable_MOD-26991-2.pdf", "assets/forms/Business-Expense-Form-New-Fillable_MOD-26991-2.pdf"),
  @("https://c101702317.preview.getnetset.com/files/RENTAL-PROPERTY-EXPENSE-FORM-NEW-4-5-2022Fillable.pdf", "assets/forms/RENTAL-PROPERTY-EXPENSE-FORM-NEW-4-5-2022Fillable.pdf"),
  @("https://c101702317.preview.getnetset.com/files/Taxpayer-Checklist-1.pdf", "assets/forms/Taxpayer-Checklist-1.pdf"),
  @("https://c101702317.preview.getnetset.com/files/TAXPAYER-QUESTIONNAIRE.pdf", "assets/forms/TAXPAYER-QUESTIONNAIRE.pdf"),
  @("https://c101702317.preview.getnetset.com/files/Truck-Drivers-Expense-Form-Fillable.pdf", "assets/forms/Truck-Drivers-Expense-Form-Fillable.pdf")
)
foreach ($f in $files) {
  try { Invoke-WebRequest -Uri $f[0] -OutFile $f[1] -UserAgent "Mozilla/5.0"; Write-Host "OK    $($f[1])" }
  catch { Write-Host "FAIL  $($f[1])  ($($f[0]))" }
}
Write-Host "Done. Any FAIL lines: save that file manually from the old site."
Read-Host "Press Enter to close"
