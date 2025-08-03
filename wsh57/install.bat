@echo off

setlocal enableextensions
setlocal EnableDelayedExpansion

setlocal

set PATH=%PATH%

echo Installing...

xcopy scripten\* C:\windows\syswow64 /E /I /H /Y >NUL 2>&1
reg add HKEY_CURRENT_USER\Software\Wine /v DllOverrides /f >NUL 2>&1
for %%p in (jscript scrrun  vbscript cscript.exe wscript.exe) do (
reg add HKEY_CURRENT_USER\Software\Wine\DllOverrides /v "%%p" /t REG_SZ /d native,builtin /f >NUL 2>&1
)
for %%p in (jscript scrrun  vbscript cscript.exe wscript.exe) do (
reg add HKEY_CURRENT_USER\Software\Wine\DllOverrides /v "%%p" /t REG_SZ /d native,builtin /f >NUL 2>&1
)
for %%p in (dispex.dll jscript.dll scrobj.dll scrrun.dll vbscript.dll wshcon.dll wshext.dll) do (
C:\windows\syswow64\regsvr32 /s "%%p" >NUL 2>&1
)

endlocal
