function Add-ToDo{
    <#   
    .SYNOPSIS
    Lisab uue ToDo kirje.
    .DESCRIPTION
    Loob uue ülesande. Kui kuupäeva ei anta, kasutatakse tänast kuupäeva
    .PARAMETER Title
    Ülesande pealkiri
    .PARAMETER DueDate
    Tähtaeg kujul PP.KK.AAAA
    .EXAMPLE
    Add-ToDo -Title "Poest leiba" -DueDate "20.03.2026"
    .EXAMPLE
    Add-ToDo -Title "Helista abikaasale"
    #>

param(
        [Parameter(Mandatory)]
        [ValidateNotNullOrEmpty()]
        [string]$Title,

        [string]$DueDate
    )
    
$parsedDate = Convert-toDoDate -DueDate $DueDate
if(-not $parsedDate) { return }

$todos = @(Read-ToDoData)  #Loe Sisu masiivi

$existingIds = $todos.Id
do {
    $newId= Get-Random -Minimum 1000 -Maximum 9999
} while ($existingIds -contains $newId)

    $newToDo =  [PSCustomObject]@{

        Id             = $newId
        Title          = $Title
        DueDate        = $parsedDate
        IsCompleted    = $false
        CreatedAt      = Get-Date
    }

    $todos += $newToDo # Lisa uus kirja massiivi

    Write-ToDoData -Data $todos # Kirjuta kodu massiiv faili 

    $newToDo #näita uut kirjet
}