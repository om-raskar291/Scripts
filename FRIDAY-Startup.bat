@echo off
set "FRIDAY=C:\Users\om020\FRIDAY"
set "TESTING=C:\Users\om020\Desktop\TestingScript"

wt.exe ^
    new-tab --title "Jupyter Notebook" -d "F:\Python_Files2026" cmd.exe /k "jupyter notebook --notebook-dir=F:\Python_Files2026 --ip=192.168.1.33 --port=8888 --no-browser" ^
  ; new-tab --title "Network Speed" -d "%TESTING%" powershell.exe -NoExit -ExecutionPolicy Bypass -File "%TESTING%\network_speed_script_ps.ps1" ^
  ; new-tab --title "Connectivity" -d "%TESTING%" powershell.exe -NoExit -ExecutionPolicy Bypass -File "%TESTING%\connectivity_script_ps.ps1" ^
  ; new-tab --title "HTTP Server" -d "%TESTING%" cmd.exe /k "python.exe -m http.server 8000 --directory C:\Users\om020\Desktop\TestingScript" ^
  ; new-tab --title "Streamlit" -d "%FRIDAY%" powershell.exe -NoExit -Command "& '%FRIDAY%\.venv\Scripts\python.exe' -m streamlit run '%FRIDAY%\streamlit_app.py' --server.address 192.168.1.33 --server.port 8501" ^
  ; new-tab --title "FRIDAY AI" -d "%FRIDAY%" powershell.exe -NoExit -ExecutionPolicy Bypass -Command ". '%FRIDAY%\.venv\Scripts\Activate.ps1'\; ollama --version\; ollama list\; ollama ps" ^
  ; new-tab --title "Network Info" -d "%USERPROFILE%" cmd.exe /k "ipconfig & netsh wlan show profile name="Rahul-5G" key=clear"