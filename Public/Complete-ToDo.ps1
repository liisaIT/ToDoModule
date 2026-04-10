# "is completed" väärtuse muutmiseks 
function Complete-ToDo {
<#   
    .SYNOPSIS
    Completed väärtuse muutmiseks
    .DESCRIPTION
    Muudetakse tegevuse staatus
    .PARAMETER Id
    Tegevuse tunnus
    .EXAMPLE
    Add-ToDo -Title "Poest leiba" -DueDate "20.03.2026"
    .EXAMPLE
    Add-ToDo -Title "Helista abikaasale"

    .NOTES
    
    #>
    param (
        [Parameter(Mandatory)]
        [int]$Id
    )

    $todos = @(Read-ToDoData)

    foreach($todo in $todos) {                          #masiiv käiakse läbi
        if($todo.Id -eq $Id) {
            $todo.IsCompleted = -not $todo.IsCompleted #Parandus, true asemele eitus; 
            Write-ToDoData -Data $todos
            return $todo
        }
} 
    Write-Warning "ToDo Kirjet ID-ga $id ei leitud"
}

