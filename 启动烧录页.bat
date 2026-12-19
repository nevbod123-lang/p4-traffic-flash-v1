@echo off
chcp 65001 >nul
cd /d "%~dp0"
echo.
echo  正在启动本地烧录页...
echo  浏览器请打开: http://localhost:8080
echo  用完后关闭本窗口即可。
echo.
start "" "http://localhost:8080"
python -m http.server 8080
if errorlevel 1 (
  echo.
  echo 未找到 python，请安装 Python 后重试，或手动运行:
  echo   python -m http.server 8080
  pause
)
