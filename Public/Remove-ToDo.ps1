# ühe elemendi eemaldamine, ehk kustutamine

function  Remove-ToDo {
 <#
 .SYNOPSIS
eemaldab ToDo kirje.
.DESCRIPTION
Otsib ToDo kirja ID alusel, eemaldab selle andmefailist ja tagastab eemaldatud kirje
.PARAMETER Id
Eemaldatava ToDo kire ID
.EXAMPLE
Remove-ToDo -ID 1234
 #>   

 param(
    [Parameter(Mandatory)]
    [int]$Id
 )

 $todos = @(Read-ToDoData) #kõik kirjed on todos, kuna seal on where - siis iga  kord kontrollitakse, kui vastab tõele, siis $_ üks sellest 

 $todoToRemove = $todos | Where-Object { $_.Id -eq $Id} | Select-Object -First 1

 if(-not $todoToRemove) {
    Write-Warning "ToDo kirjet id-ga $Id ei leitud."
    return #lõpetatakse siin konkreetne tegevus ära
 }

 $updatedTodos = @($todos | Where-Object {$_.Id -ne $Id})    #massiiv
 Write-ToDoData -Data $updatedTodos

 return $todoToRemove #tagastatakse see kirje, mis eemaldati


}


