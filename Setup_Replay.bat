@echo off
setlocal
cd /d "%~dp0"
if not exist ".venv\Scripts\python.exe" py -3.12 -m venv .venv
if not exist ".venv\Scripts\python.exe" python -m venv .venv
.venv\Scripts\python.exe -m pip install --no-index --find-links=EEG_Lab_Only\Recorder\wheels --find-links=analysis_wheels numpy==2.3.5 scipy==1.17.0 || goto failed
.venv\Scripts\python.exe -m pip check || goto failed
.venv\Scripts\python.exe -X utf8 Phase15_6\pc.py T01 timed --quick || goto failed
echo Expected Positive with 49 valid windows.
pause
exit /b 0
:failed
echo Setup failed. See HANDOFF.md
pause
exit /b 1
