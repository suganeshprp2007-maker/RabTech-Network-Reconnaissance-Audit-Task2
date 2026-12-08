$ErrorActionPreference = "Stop"
$Target = "127.0.0.1"
if ($Target -ne "127.0.0.1") { throw "Restricted to loopback only." }
if (-not (Get-Command nmap -ErrorAction SilentlyContinue)) { throw "Nmap not found." }
$Out = [IO.Path]::GetFullPath((Join-Path $PSScriptRoot "..\evidence\nmap"))
New-Item -ItemType Directory -Force -Path $Out | Out-Null
nmap -n -Pn -sS -p 1-1000 --reason -oN (Join-Path $Out "01_tcp_syn_127001.nmap") $Target
nmap -n -Pn -sU --top-ports 20 --reason -oN (Join-Path $Out "02_udp_top20_127001.nmap") $Target
nmap -n -Pn -sV --version-light -p 1-1000 --reason -oN (Join-Path $Out "03_service_version_127001.nmap") $Target
nmap -n -Pn -O --osscan-limit -p 1-1000 --reason -oN (Join-Path $Out "04_os_detection_127001.nmap") $Target
Write-Host "Review genuine results in $Out"
