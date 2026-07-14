@echo off
chcp 65001 >nul
echo ========================================
echo    free-code 启动中...
echo ========================================
echo.

REM 设置环境变量
set ANTHROPIC_MODEL=nvidia/nemotron-3-super-120b-a12b:free
set ANTHROPIC_CUSTOM_MODEL_OPTION=nvidia/nemotron-3-super-120b-a12b:free
set ANTHROPIC_BASE_URL=https://openrouter.ai/api
REM 下面这行取消注释并填入你的OpenRouter密钥，或设置系统环境变量ANTHROPIC_API_KEY
REM set ANTHROPIC_API_KEY=sk-or-v1-你的密钥
set CLAUDE_CODE_DISABLE_EXPERIMENTAL_BETAS=true

REM 跳过新手引导（写入配置文件）
if not exist "%USERPROFILE%\.claude.json" (
  echo {"hasCompletedOnboarding":true,"theme":"default"} > "%USERPROFILE%\.claude.json"
)

REM 启动程序
"%~dp0cli.exe" %*
