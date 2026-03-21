@echo off
setlocal enabledelayedexpansion

REM ==============================================================================
REM Orchestrated Agentic Development (OAD) Initialization Script for Windows
REM ==============================================================================

set TEMPLATE_REPO=https://github.com/OrchestratedAgenticDevelopment/oad-template.git

set PROJECT_NAME=%1
set AGENT_CHOICE=%2

if "%PROJECT_NAME%"=="" (
    echo Usage: init-oad.bat ^<PROJECT_NAME^> ^<AGENT_CHOICE^>
    echo AGENT_CHOICE: 1=Cline, 2=Continue, 3=Antigravity, 4=Codex, 5=All
    exit /b 1
)

if "%AGENT_CHOICE%"=="" (
    echo Usage: init-oad.bat ^<PROJECT_NAME^> ^<AGENT_CHOICE^>
    echo AGENT_CHOICE: 1=Cline, 2=Continue, 3=Antigravity, 4=Codex, 5=All
    exit /b 1
)

if exist "%PROJECT_NAME%" (
    echo Error: Directory "%PROJECT_NAME%" already exists.
    exit /b 1
)

REM 1. Clone template repo
echo Cloning oad-template into %PROJECT_NAME%...
git clone --depth 1 %TEMPLATE_REPO% %PROJECT_NAME% > nul 2>&1

cd %PROJECT_NAME% || exit /b 1
rd /s /q .git > nul 2>&1

REM 2. Optimize .agents/ directory
echo Configuring agents (Choice: %AGENT_CHOICE%)...
if "%AGENT_CHOICE%"=="1" (
    rd /s /q .agents\continue > nul 2>&1
    rd /s /q .agents\antigravity > nul 2>&1
    rd /s /q .agents\codex > nul 2>&1
) else if "%AGENT_CHOICE%"=="2" (
    rd /s /q .agents\cline > nul 2>&1
    rd /s /q .agents\antigravity > nul 2>&1
    rd /s /q .agents\codex > nul 2>&1
) else if "%AGENT_CHOICE%"=="3" (
    rd /s /q .agents\cline > nul 2>&1
    rd /s /q .agents\continue > nul 2>&1
    rd /s /q .agents\codex > nul 2>&1
) else if "%AGENT_CHOICE%"=="4" (
    rd /s /q .agents\cline > nul 2>&1
    rd /s /q .agents\continue > nul 2>&1
    rd /s /q .agents\antigravity > nul 2>&1
) else if "%AGENT_CHOICE%"=="5" (
    REM Keep all
) else (
    echo Warning: Invalid agent choice %AGENT_CHOICE%. Keeping all.
)

REM 3. Replace project name in README.md (Simple Powershell replace)
if exist "README.md" (
    powershell -Command "(gc README.md) -replace '\[PROJECT_NAME\]', '%PROJECT_NAME%' | Out-File -encoding utf8 README.md"
)

REM 4. Initialize new Git repository
echo Initializing Git repository...
git init > nul 2>&1
git checkout -b main > nul 2>&1
git add .
git commit -m "chore: initial OAD project setup" > nul 2>&1
git checkout -b develop > nul 2>&1

echo Setup completed for '%PROJECT_NAME%'.
endlocal
