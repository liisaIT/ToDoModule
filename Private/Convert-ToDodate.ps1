function Convert-ToDoDate {

    param(
        [string]$DueDate
    )

    #kui kuupäeva ei lisata

    if(-not $DueDate) {
        
        return (Get-Date).Date

    } else {
        #Proovime kuupäeva teisendada

        try{
            return [datetime]::ParseExact($DueDate, "dd.MM.yyyy", $null)

        } catch {
            Write-Error "Vale kuupäeva formaat. Kasuta kujul pp.kk.aaaa"
            return
        }
    }   

}