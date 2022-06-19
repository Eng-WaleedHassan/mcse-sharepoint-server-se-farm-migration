<#
.SYNOPSIS
    Registers and launches automated SharePoint Migration Tool (SPMT) tasks from CSV wave plan.
#>
param([Parameter(Mandatory)][string]$WaveCsv = ".\spmt-wave1.csv")
Import-Module Microsoft.SharePoint.MigrationTool.PowerShell
Register-SPMTMigration -Force
Add-SPMTTask -FilePath $WaveCsv
Start-SPMTMigration
