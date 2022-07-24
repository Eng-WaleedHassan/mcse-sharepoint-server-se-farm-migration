# SharePoint MinRole & SPMT Migration SOP

1. Verify SQL Always On AG sync health and take full SQL + Veeam Farm backup.
2. Run `Audit-SharePointFarmAndContentDBs.ps1` to identify URLs > 400 chars and invalid characters.
3. Execute incremental SPMT sync 48 hours before cutover, lock source site read-only Friday 02:00, and run final delta.
