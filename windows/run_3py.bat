@echo off

REM windowsdan chiqish
cd ../ 

cd /d %~dp0

echo Parent folder ichidagi barcha papkalar:

cd ..
for /d %%F in ("%~dp0..\*") do (
    if exist "%%~fF\app\main.py" (
        echo.
        echo %%~nxF "Folder RUN by python:"
        C:\Users\Behzod\AppData\Local\Programs\Python\Python313\python.exe %%~nxF\app\main.py )
)

REM windowsga qaytish
cd windows 