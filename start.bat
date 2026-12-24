@echo off
setlocal
cd /d "%~dp0"
where python >nul 2>nul
if errorlevel 1 (
  echo Python 3 is required. You can also open index.html directly for the basic demo.
  pause
  exit /b 1
)
python -c "import http.server,threading,webbrowser; threading.Timer(0.8,lambda: webbrowser.open('http://127.0.0.1:5173/preview.html')).start(); http.server.test(HandlerClass=http.server.SimpleHTTPRequestHandler,port=5173,bind='127.0.0.1')"
