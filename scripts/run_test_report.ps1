$ErrorActionPreference = 'Stop'
[Console]::OutputEncoding = [System.Text.Encoding]::UTF8

function CtoF([double]$c){ [Math]::Round(($c*9/5)+32,1) }

# Austin, TX (approx)
$a = Invoke-RestMethod 'https://api.open-meteo.com/v1/forecast?latitude=30.2672&longitude=-97.7431&daily=temperature_2m_max,temperature_2m_min,precipitation_probability_max,windspeed_10m_max&current_weather=true&timezone=America%2FChicago'

# 78617 (Del Valle, TX approx)
$d = Invoke-RestMethod 'https://api.open-meteo.com/v1/forecast?latitude=30.2163&longitude=-97.6430&daily=temperature_2m_max,temperature_2m_min,precipitation_probability_max,windspeed_10m_max&current_weather=true&timezone=America%2FChicago'

$today = $a.daily.time[0]
$tom   = $a.daily.time[1]

$lines = @()
$lines += 'TEST Austin + 78617 Daily Report'
$lines += ('Generated: ' + (Get-Date -Format 'yyyy-MM-dd HH:mm') + ' CST')
$lines += ''
$lines += 'WEATHER'
$lines += ('Austin: current ' + $a.current_weather.temperature + ' C (' + (CtoF $a.current_weather.temperature) + ' F), wind ' + $a.current_weather.windspeed + ' km/h')
$lines += ('  Today (' + $today + '): high ' + $a.daily.temperature_2m_max[0] + ' C (' + (CtoF $a.daily.temperature_2m_max[0]) + ' F) / low ' + $a.daily.temperature_2m_min[0] + ' C (' + (CtoF $a.daily.temperature_2m_min[0]) + ' F), precip max ' + $a.daily.precipitation_probability_max[0] + '%, wind max ' + $a.daily.windspeed_10m_max[0] + ' km/h')
$lines += ('  Tomorrow (' + $tom + '): high ' + $a.daily.temperature_2m_max[1] + ' C (' + (CtoF $a.daily.temperature_2m_max[1]) + ' F) / low ' + $a.daily.temperature_2m_min[1] + ' C (' + (CtoF $a.daily.temperature_2m_min[1]) + ' F), precip max ' + $a.daily.precipitation_probability_max[1] + '%, wind max ' + $a.daily.windspeed_10m_max[1] + ' km/h')
$lines += ''
$lines += ('78617 (Del Valle): current ' + $d.current_weather.temperature + ' C (' + (CtoF $d.current_weather.temperature) + ' F), wind ' + $d.current_weather.windspeed + ' km/h')
$lines += ('  Today (' + $today + '): high ' + $d.daily.temperature_2m_max[0] + ' C (' + (CtoF $d.daily.temperature_2m_max[0]) + ' F) / low ' + $d.daily.temperature_2m_min[0] + ' C (' + (CtoF $d.daily.temperature_2m_min[0]) + ' F), precip max ' + $d.daily.precipitation_probability_max[0] + '%, wind max ' + $d.daily.windspeed_10m_max[0] + ' km/h')
$lines += ('  Tomorrow (' + $tom + '): high ' + $d.daily.temperature_2m_max[1] + ' C (' + (CtoF $d.daily.temperature_2m_max[1]) + ' F) / low ' + $d.daily.temperature_2m_min[1] + ' C (' + (CtoF $d.daily.temperature_2m_min[1]) + ' F), precip max ' + $d.daily.precipitation_probability_max[1] + '%, wind max ' + $d.daily.windspeed_10m_max[1] + ' km/h')
$lines += ''
$lines += 'TRAFFIC (Austin + 78617)'
$lines += 'Automated traffic lookup is intentionally simple (no paid traffic APIs). Quick links:'
$lines += '- DriveTexas (TxDOT): https://drivetexas.org/'
$lines += '- Google Maps traffic: https://www.google.com/maps/@30.2672,-97.7431,11z/data=!5m1!1e1'
$lines += ''
$lines += 'Sources: Open-Meteo (no API key)'

$bodyPath = Join-Path $PSScriptRoot '..\tmp\daily-report-test.txt'
New-Item -ItemType Directory -Force -Path (Split-Path $bodyPath) | Out-Null
$lines -join "`n" | Set-Content -Encoding UTF8 -Path $bodyPath

& (Join-Path $PSScriptRoot 'send_gmail.ps1') -To 'hein.texas@gmail.com' -Subject 'TEST Austin+78617 Daily Report' -BodyFile $bodyPath

Write-Output ('OK: emailed report. BodyFile=' + $bodyPath)
