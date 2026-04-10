@{
        RootModule                              = "ToDoModule.psm1"
        ModuleVersion                           = "1.0.0"
        GUID                                    = "0f8e79ba-b656-4861-92e4-d50b7130c140"     #[GUID]::NewGuid() Powershellis käsk
        Author                                  = "LiisaP"
        Companyname                             = "Raplamaa Rakenduslik Kolledž"
        Copyright                               = "(c) Liisa. Kõik õigused kaitstud"
        Description                             = "Lihtne Todo haldamine PS"
        PowerShellVersion                       ="5.1"

    FunctionsToExport = @(
        'Add-ToDo',
        'Get-ToDo',
        'Show-ToDo',
        'Complete-ToDo',
        'Update-ToDo',
        'Remove-ToDo'

    )

    CmdletsToExport   = @()
    VariablesToExport = "*"
    AliasesToExport   = @()

}

#selle käsu vaata Classroomist ja proovi teha ise