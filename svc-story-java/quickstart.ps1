# Creator Multiverse Quick Setup Script
# This script will download Maven and run the Spring Boot project

Write-Host "================================" -ForegroundColor Green
Write-Host "Creator Multiverse - Quick Start" -ForegroundColor Green
Write-Host "================================" -ForegroundColor Green
Write-Host ""

# Check for Java
Write-Host "Checking for Java..." -ForegroundColor Cyan
java -version 2>&1 | Write-Host
$javaCheck = $?

if (-not $javaCheck) {
    Write-Host "ERROR: Java not found!" -ForegroundColor Red
    Write-Host "Please install Java 17+ from: https://www.oracle.com/java/technologies/downloads/" -ForegroundColor Yellow
    Write-Host "Then restart your terminal." -ForegroundColor Yellow
    exit 1
}

Write-Host "Java OK!" -ForegroundColor Green
Write-Host ""

# Check for Maven
Write-Host "Checking for Maven..." -ForegroundColor Cyan
$mavenCheck = mvn -version 2>&1
if ($LASTEXITCODE -ne 0) {
    Write-Host "Maven not installed. Installing..." -ForegroundColor Yellow
    Write-Host ""
    Write-Host "Option 1: Install via Chocolatey (if installed)" -ForegroundColor Cyan
    Write-Host "  choco install maven" -ForegroundColor Gray
    Write-Host ""
    Write-Host "Option 2: Download from Apache Maven" -ForegroundColor Cyan
    Write-Host "  https://maven.apache.org/download.cgi" -ForegroundColor Gray
    Write-Host ""
    Write-Host "Option 3: Use Ubuntu/WSL" -ForegroundColor Cyan
    Write-Host "  Install Windows Subsystem for Linux and follow Linux instructions" -ForegroundColor Gray
    Write-Host ""
    Write-Host "After installing Maven, restart this terminal and try again." -ForegroundColor Yellow
    exit 1
}

Write-Host "Maven OK!" -ForegroundColor Green
Write-Host $mavenCheck
Write-Host ""

# Build and run
Write-Host "Building and running Spring Boot service..." -ForegroundColor Cyan
Write-Host ""
cd $PSScriptRoot
mvn clean spring-boot:run
