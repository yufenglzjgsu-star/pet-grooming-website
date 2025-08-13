@echo off
:: 尝试使用Python启动服务器
python -m http.server 8000

:: 如果Python失败，尝试使用Python3
if %ERRORLEVEL% NEQ 0 (
    echo Python failed, trying Python3...
    python3 -m http.server 8000
)

:: 如果都失败，提示用户
if %ERRORLEVEL% NEQ 0 (
    echo Both Python and Python3 failed to start the server.
    echo Please make sure Python is installed and added to your system PATH.
    pause
)