@echo off
REM Quick setup script for Creator Multiverse Spring Boot project

echo.
echo ========================================
echo Creator Multiverse - Quick Start
echo ========================================
echo.

echo Checking for Java installation...
java -version >nul 2>&1
if errorlevel 1 (
    echo ERROR: Java is not installed or not in PATH
    echo Please install Java 17+ from https://www.oracle.com/java/technologies/downloads/
    echo Then add it to your PATH environment variable
    pause
    exit /b 1
)

echo Java is installed!
echo.

echo Downloading Maven if not present...
if not exist "%USERPROFILE%\.m2\repository" (
    echo This may take a few minutes on first run...
)

echo.
echo ========================================
echo Building project...
echo ========================================
echo.

REM Try using built-in Maven download (requires internet)
REM This downloads Maven and runs it
cd /d "f:\Projects\JamStack\svc-story-java"

REM If mvn is not available, download it
where mvn >nul 2>&1
if errorlevel 1 (
    echo Maven not found. Installing via wrapper...
    REM Download Maven wrapper
    powershell -Command "New-Item -Path '.' -Name '.mvn\wrapper' -ItemType Directory -Force | Out-Null"
    REM For now, let's just use java directly
    echo Please install Maven from https://maven.apache.org/download.cgi
    echo Or run: choco install maven (if you have Chocolatey)
    pause
    exit /b 1
)

echo Building with Maven...
mvn clean spring-boot:run

pause
