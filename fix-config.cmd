@echo off
copy /Y "%~dp0config-template.json" "%USERPROFILE%\.claude.json" >nul 2>&1
echo Config ready.
