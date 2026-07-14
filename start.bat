@echo off
chcp 65001 >nul
echo ========================================
echo    free-code Starting...
echo ========================================
echo.

set ANTHROPIC_MODEL=nvidia/nemotron-3-super-120b-a12b:free
set ANTHROPIC_CUSTOM_MODEL_OPTION=nvidia/nemotron-3-super-120b-a12b:free
set ANTHROPIC_BASE_URL=https://openrouter.ai/api
REM 下面这行取消注释并填入你的OpenRouter密钥，或设置系统环境变量ANTHROPIC_API_KEY
REM set ANTHROPIC_API_KEY=sk-or-v1-你的密钥
set CLAUDE_CODE_DISABLE_EXPERIMENTAL_BETAS=true

call "%~dp0fix-config.cmd"

"%~dp0cli.exe" %*
