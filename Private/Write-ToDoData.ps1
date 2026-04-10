function Write-ToDoData{
    param(
        $Data   #andmed lisada
    )
    $path = Get-ToDoPath
    $Data | ConvertTo-Json -Depth 3 | Set-Content $path -Encoding UTF8

}