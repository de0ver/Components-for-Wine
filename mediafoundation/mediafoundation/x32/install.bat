@echo off

setlocal enableextensions
setlocal EnableDelayedExpansion

setlocal

set PATH=%PATH%

echo Installing...

copy /y *.dll C:\windows\syswow64
call dll_override.bat >NUL 2>&1
reg import mf.reg
reg import wmf.reg
C:\windows\syswow64\regsvr32 colorcnv.dll
C:\windows\syswow64\regsvr32 msmpeg2adec.dll
C:\windows\syswow64\regsvr32 msmpeg2vdec.dll

endlocal
