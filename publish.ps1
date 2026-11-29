function Publish-WithRetry {
    $maxRetries = 100
    $delaySeconds = 3
    $attempt = 0

    while ($attempt -le $maxRetries) {
        Write-Host "`nAttempt $attempt of $maxRetries : cargo publish --registry crates-io --all-features"
        cargo publish --registry crates-io --all-features -vv
        if ($LASTEXITCODE -eq 0) {
            Write-Host "✅ Publish succeeded!"
            return
        }
        Write-Host "❌ Failed, will retry after $delaySeconds seconds..."
        Start-Sleep -Seconds $delaySeconds
        $attempt++
    }
    Write-Host "❌ Reached max retry count, aborting."
}

Publish-WithRetry
