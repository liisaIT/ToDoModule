function Get-ToDo{
    param(
        [switch]$Today,
        [switch]$Completed,
        [switch]$Pending,
        [switch]$DueAndPending,
        [string]$FromDate,
        [string]$ToDate,
        [string]$Search
        
    )

    $todos = @(Read-ToDoData) #kõik sees

    if($Today){ #ainult tänase päeva 
        $currentDate = (Get.Date).date
        $todos = $todos | Where-Object { ([datetime]$_.DueDate).Date -eq $currentDate }

    }
    if($Completed)
    {
        $todos = $todos | Where-Object { $_.IsCompleted -eq $true}
    }

     if($Pending)
    {
        $todos = $todos | Where-Object { $_.IsCompleted -eq $false}
    }

    if ($DueAndPending)
    {
        $todos = $todos | Where-Object {
            $_.DueDate -and $_.IsCompleted -eq $false
        }
    }

    if ($FromDate -and $ToDate)
    {
        $startDate = Convert-ToDoDate $FromDate
        $endDate = Convert-ToDoDate $ToDate

        $todos = $todos | Where-Object {
        $_.DueDate -ge $startDate -and $_.DueDate -le $endDate
        }
    }

    if ($Search)
    {
        $todos = $todos | Where-Object {
        $_.Title -like "*$Search*"
        }
    }

    return $todos

}