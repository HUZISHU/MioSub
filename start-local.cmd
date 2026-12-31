@echo off
setlocal
cd /d "%~dp0"
where llama-server.exe >nul 2>nul || (echo Install llama.cpp here first. & pause & exit /b 1)
set "MODEL=Index-Translate-2B.Q4_K_M.gguf"
if not exist "%MODEL%" (
 curl.exe -fL --retry 3 -o "%MODEL%.part" "https://huggingface.co/IndexTeam/Index-Translate-2B-GGUF/resolve/main/Index-Translate-2B.Q4_K_M.gguf" || (pause & exit /b 1)
 move /y "%MODEL%.part" "%MODEL%" || exit /b 1
)
powershell.exe -NoProfile -Command "if ((Get-FileHash -Algorithm SHA256 -LiteralPath $env:MODEL).Hash -ne '044b313d29342bd3b2c77cbb64023ca0d209bd9b3247763f9d162767ef2d746a') {exit 1}" || (echo Bad model checksum. & pause & exit /b 1)
llama-server.exe -m "%MODEL%" -ngl 99 -c 4096 --host 127.0.0.1 --port 8000 --alias Index-Translate-2B
pause
