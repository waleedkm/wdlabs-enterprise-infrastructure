param([Parameter(Mandatory=$true)][uri]$GatewayUrl)
# Run only against your own authorized lab gateway.
$base = $GatewayUrl.AbsoluteUri.TrimEnd('/')
1..10 | ForEach-Object { curl.exe -sS --max-time 15 "$base/" }
foreach ($path in @('/', '/hr/', '/finance/', '/admin/', '/?q=%3Cscript%3Ealert(1)%3C%2Fscript%3E', '/?id=1%27%20OR%20%271%27%3D%271')) {
    Write-Host "Testing $path"
    curl.exe -sS --max-time 15 -o NUL -w "HTTP %{http_code}\n" "$base$path"
}
