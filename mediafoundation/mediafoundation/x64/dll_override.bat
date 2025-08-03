@echo off
for /f "tokens=*" %%a in (replace_dll.txt) do (
reg add HKEY_CURRENT_USER\Software\Wine /v DllOverrides /f
reg add HKEY_CURRENT_USER\Software\Wine\DllOverrides /v %%~na /t REG_SZ /d native,builtin /f
)

