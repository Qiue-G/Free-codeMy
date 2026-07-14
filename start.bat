@echo off
chcp 65001 >nul
echo ========================================
echo    free-code Starting...
echo ========================================
echo.

set ANTHROPIC_MODEL=nvidia/nemotron-3-super-120b-a12b:free
set ANTHROPIC_CUSTOM_MODEL_OPTION=nvidia/nemotron-3-super-120b-a12b:free
set ANTHROPIC_BASE_URL=https://openrouter.ai/api
set ANTHROPIC_API_KEY=YOUR_OPENROUTER_API_KEY_HERE
set CLAUDE_CODE_DISABLE_EXPERIMENTAL_BETAS=true

call "%~dp0fix-config.cmd"

"%~dp0cli.exe" %*
