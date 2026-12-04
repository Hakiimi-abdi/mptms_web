# Run from mptms_web, with mptms_mobile next to it.
$src = "..\mptms_mobile\lib"
$dst = "lib"
$files = @(
  "core\theme\app_theme.dart",
  "core\utils\phone.dart",
  "core\utils\house_id.dart",
  "core\constants\property_options.dart",
  "core\constants\office_hours.dart",
  "core\constants\case_options.dart",
  "features\models\property.dart",
  "features\models\payment.dart",
  "features\models\case_report.dart"
)
foreach ($f in $files) {
  $text = (Get-Content "$src\$f" -Raw) -replace 'package:mptms_mobile/', 'package:mptms_web/'
  New-Item -ItemType Directory -Force -Path (Split-Path "$dst\$f") | Out-Null
  Set-Content -Path "$dst\$f" -Value $text -Encoding utf8
}
Write-Host "Shared files copied."
