param(
  [Parameter(Mandatory=$true)][string]$To,
  [Parameter(Mandatory=$true)][string]$Subject,
  [Parameter(Mandatory=$true)][string]$BodyFile
)

$ErrorActionPreference = 'Stop'
[Console]::OutputEncoding = [System.Text.Encoding]::UTF8

$user = $env:OPENCLAW_GMAIL_USER
$pass = $env:OPENCLAW_GMAIL_APP_PASSWORD

# Fallback: read from User environment variables (setx writes here; not inherited by already-running processes)
if ([string]::IsNullOrWhiteSpace($user)) {
  $user = [Environment]::GetEnvironmentVariable('OPENCLAW_GMAIL_USER', 'User')
}
if ([string]::IsNullOrWhiteSpace($pass)) {
  $pass = [Environment]::GetEnvironmentVariable('OPENCLAW_GMAIL_APP_PASSWORD', 'User')
}

if ([string]::IsNullOrWhiteSpace($user)) { throw 'Missing OPENCLAW_GMAIL_USER (env var)' }
if ([string]::IsNullOrWhiteSpace($pass)) { throw 'Missing OPENCLAW_GMAIL_APP_PASSWORD (env var)' }

# Gmail app passwords are often displayed with spaces; remove them if present
$passClean = ($pass -replace '\s+','')

if (!(Test-Path -LiteralPath $BodyFile)) { throw "BodyFile not found: $BodyFile" }
$body = Get-Content -LiteralPath $BodyFile -Raw

$secure = ConvertTo-SecureString $passClean -AsPlainText -Force
$cred = New-Object System.Management.Automation.PSCredential ($user, $secure)

Send-MailMessage -From $user -To $To -Subject $Subject -Body $body -SmtpServer 'smtp.gmail.com' -Port 587 -UseSsl -Credential $cred
