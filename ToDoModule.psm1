#Lae privaatsed funktsioonid
Get-ChildItem -Path (Join-Path $PSScriptRoot "Private\*.ps1") | ForEach-Object {
    . $_.FullName
}

#Lae avalikud funktsioonid
Get-ChildItem -Path (Join-Path $PSScriptRoot "Public\*.ps1") | ForEach-Object {
    . $_.FullName
}

Export-ModuleMember -Function @(
        'Add-ToDo',
        'Get-ToDo',
        'Show-ToDo',
        'Complete-ToDo',
        'Update-ToDo',
        'Remove-ToDo'

)