@echo off
REM Compile and run without PowerShell policy issues. Needs JDK 17+.
cd /d "%~dp0"
if not exist target\classes mkdir target\classes
dir /s /b src\main\java\*.java > target\sources.txt
javac --release 17 -encoding UTF-8 -d target\classes @target\sources.txt
if errorlevel 1 exit /b 1
xcopy /e /y /q src\main\resources\* target\classes\ >nul
java -cp target\classes com.cluborganizer.app.Main
