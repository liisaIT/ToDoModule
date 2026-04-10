#meil on võimalik muuta - ülesande pealkirja ja kuupäeva

function Update-ToDo {
<#
 .SYNOPSIS
Muuda olemasolevat ToDo kirjet.

.DESCRIPTION
Muuta pealkirja ja/või tähtaega.

.PARAMETER Id
Muudetava ToDo kirje ID

.PARAMETER Title
Uus pealkiri

.PARAMETER DueDate
Uus tähtaeg kujul pp.kk.aaaa.

.EXAMPLE
Update-ToDo -Id 1234 -Title "Uus pealkiri"

.EXAMPLE
Update-ToDo -Id 1234 -DueDate "25.03.2026"

.EXAMPLE
Update-ToDo -Id 1234 -Title "Uus pealkiri" -DueDate "25.03.2026"

 #>   
param(
    
    [Parameter(Mandatory)]
    [int]$Id,

    [string]$Title,

    [string]$DueDate
)

$todos = @(Read-ToDoData)
$found = $false

foreach ($todo in $todos){
    if($todo.Id -eq $Id){
        if($Title) {
            $todo.Title = $Title
             }
            if($DueDate) {
                $parsedDate = Convert-toDoDate -DueDate $DueDate
                if(-not $parsedDate) {return}

                $todo.DueDate = $parsedDate
        }
        $found = $true
        break
    }
}
if(-not $found) {
    Write-Warning "ToDo kirjet ID-ga $Id ei leitud."
    return
}
Write-ToDoData -Data $todos
return $todo
}

