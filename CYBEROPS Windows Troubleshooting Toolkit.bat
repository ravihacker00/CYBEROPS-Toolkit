@echo off
title Windows Toolkit
color 0A

:menu
cls
echo ==========================
echo      WINDOWS TOOLKIT
echo ==========================
echo 1. Flush DNS
echo 2. System File Check
echo 3. Check Disk
echo 4. Network Reset
echo 5. Exit
echo ==========================

set /p choice=Enter your choice: 

if %choice%==1 goto dns
if %choice%==2 goto sfc
if %choice%==3 goto chkdsk
if %choice%==4 goto network
if %choice%==5 exit

:dns
ipconfig /flushdns
pause
goto menu

:sfc
sfc /scannow
pause
goto menu

:chkdsk
chkdsk C: /f
pause
goto menu

:network
netsh winsock reset
netsh int ip reset
pause
goto menu