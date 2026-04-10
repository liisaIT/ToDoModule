function Read-ToDoData{   #failist lugemine
    $path = Get-ToDoPath

    if(-not (Test-Path $path)) {

        return @()
    }

    $data = Get-Content $path -Raw | ConvertFrom-Json

   if ($null -eq $data) {
    return @()

   }

   return @($data)
}