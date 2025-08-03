@echo off

setlocal enableextensions
setlocal EnableDelayedExpansion

setlocal

set PATH=%PATH%

echo Installing...

copy /y *.dll C:\windows\syswow64
reg add HKEY_CURRENT_USER\Software\Wine /v DllOverrides /f >NUL 2>&1
for %%p in (*.dll) do (
reg add HKEY_CURRENT_USER\Software\Wine\DllOverrides /v "%%~np" /t REG_SZ /d native,builtin /f >NUL 2>&1
C:\windows\syswow64\regsvr32.exe /s "%%~np" >NUL 2>&1
)

endlocal
