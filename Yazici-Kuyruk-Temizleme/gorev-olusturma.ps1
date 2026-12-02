$action = New-ScheduledTaskAction -Execute "cmd.exe" -Argument "/c net stop spooler & del /f /q C:\Windows\System32\spool\PRINTERS\*.* & net start spooler"
$principal = New-ScheduledTaskPrincipal -UserId "NT AUTHORITY\SYSTEM" -LogonType ServiceAccount -RunLevel Highest
Register-ScheduledTask -TaskName "SpoolerTemizle" -Action $action -Principal $principal -Force | Out-Null

$scheduler = New-Object -ComObject "Schedule.Service"
$scheduler.Connect()
$task = $scheduler.GetFolder("\").GetTask("SpoolerTemizle")
$sddl = $task.GetSecurityDescriptor(0xF)
$task.SetSecurityDescriptor($sddl + "(A;;GRGX;;;AU)", 0)