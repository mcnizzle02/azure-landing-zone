param($Timer)

$url = $env:TARGET_URL
if (-not $url) {
    throw "TARGET_URL app setting is not configured."
}

$stopwatch = [System.Diagnostics.Stopwatch]::StartNew()

try {
    $response = Invoke-WebRequest -Uri $url -Method Get -TimeoutSec 30 -ErrorAction Stop
    $stopwatch.Stop()
    Write-Host "UP: $url returned $($response.StatusCode) in $($stopwatch.ElapsedMilliseconds) ms"
}
catch {
    $stopwatch.Stop()

    if ($_.Exception.Response) {
        $status = [int]$_.Exception.Response.StatusCode
    }
    else {
        $status = "no response"
    }

    Write-Host "DOWN: $url failed ($status) after $($stopwatch.ElapsedMilliseconds) ms"
    throw "Website check failed for $url : $($_.Exception.Message)"
}