function Show-ToDo{
<#   
    .SYNOPSIS
    Näitab listi
    .DESCRIPTION
    Näitab tegevusei
    .PARAMETER Title
    Ülesande pealkiri
    .PARAMETER Today
    Täna on vaja teha tegevused
    .PARAMETER Completed
    Tegevused tehtud
    .PARAMETER Pending
    Tegevused ootelistis
    .EXAMPLE
    Näide... 
    .EXAMPLE
    Näide...
    .NOTES
    
    #>
    param(
        [switch]$Today,
        [switch]$Completed,
        [switch]$Pending
    )

$todos = Get-ToDo -Today:$Today -Completed:$Completed -Pending:$Pending

$todos | Select-Object Id, Title, @{
    Name =  "DueDate" 
    Expression = {([datetime]$_.DueDate).ToString("dd.MM.yyyy")} # kuupäevade vormindamine

}, IsCompleted, @{
    Name = "CreatedAt"
    Expression = {([datetime]$_.CreatedAt).ToString("dd.MM.yyyy HH:mm:ss")} 
} | Format-Table -AutoSize #võib ära kaotada infot, aga oleneb olukorrast

}