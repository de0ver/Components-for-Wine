@echo off

setlocal enableextensions
setlocal EnableDelayedExpansion

setlocal

set PATH=%PATH%

copy /y *.dll C:\windows\system32
call dll_override.bat >NUL 2>&1
regedit.exe mf.reg
regedit.exe wmf.reg
C:\windows\system32\regsvr32 colorcnv.dll
C:\windows\system32\regsvr32 msmpeg2adec.dll
C:\windows\system32\regsvr32 msmpeg2vdec.dll

endlocal
