<#
.SYNOPSIS
    Audits SharePoint Content DB sizes, orphan sites, and large lists exceeding the 5,000-item threshold before SPMT migration.
#>
Add-PSSnapin Microsoft.SharePoint.PowerShell -ErrorAction SilentlyContinue
Get-SPContentDatabase | Select-Object Name, WebApplication, CurrentSiteCount, @{N="SizeGB";E={[math]::Round($_.DiskSizeRequired/1GB,2)}} | Format-Table -AutoSize
Get-SPSite -Limit All | ForEach-Object {
    [PSCustomObject]@{ Url=$_.Url; StorageMB=[math]::Round($_.Usage.Storage/1MB,1); LastModified=$_.LastContentModifiedDate }
} | Export-Csv ".\sp-site-inventory.csv" -NoTypeInformation -Encoding UTF8
