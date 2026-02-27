$timestamp = (Get-Date).ToUniversalTime().ToString("yyyy-MM-ddTHH:mm:ssZ")
Remove-Item "g:\Data Json\*.ndjson" -ErrorAction SilentlyContinue

$pakLaws = Get-Content "g:\Data Json\Pakistanlaws.json" -Raw | ConvertFrom-Json
$pakLaws | ForEach-Object { 
  $_ | Add-Member -NotePropertyName "@timestamp" -NotePropertyValue $timestamp -PassThru | ConvertTo-Json -Compress -Depth 10 
} | Out-File "g:\Data Json\Pakistanlaws.ndjson" -Encoding utf8

$usaLaws = Get-Content "g:\Data Json\Usalaws.json" -Raw | ConvertFrom-Json
$usaLaws | ForEach-Object { 
  $_ | Add-Member -NotePropertyName "@timestamp" -NotePropertyValue $timestamp -PassThru | ConvertTo-Json -Compress -Depth 10 
} | Out-File "g:\Data Json\Usalaws.ndjson" -Encoding utf8

$companyFiles = Get-ChildItem "g:\Data Json\*.json" | Where-Object { $_.Name -notin @("Pakistanlaws.json", "Usalaws.json", "company.json") }
$companiesNdjson = foreach ($file in $companyFiles) {
    $company = Get-Content $file.FullName -Raw | ConvertFrom-Json
    if ($null -ne $company) {
        $company | Add-Member -NotePropertyName "@timestamp" -NotePropertyValue $timestamp -PassThru | ConvertTo-Json -Compress -Depth 10
    }
}
$companiesNdjson | Out-File "g:\Data Json\companies.ndjson" -Encoding utf8

Write-Host "NDJSON conversion complete!"
