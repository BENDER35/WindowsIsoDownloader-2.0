@echo off
rem Lanzador Windows para WindowsIsoDownloader-2.0 (delega en el .ps1 de esta carpeta)
setlocal
powershell -ExecutionPolicy Bypass -File "%~dp0windowsisodownloader-2-0.ps1" %*
exit /b %ERRORLEVEL%
