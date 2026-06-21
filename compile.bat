@echo off
setlocal enabledelayedexpansion

:: Override these env vars or edit paths below for your setup
if "%JAVAC%"=="" set "JAVAC=C:\Program Files\Eclipse Adoptium\jdk-21.0.7.6-hotspot\bin\javac.exe"
if "%TACZ_BASE%"=="" set "TACZ_BASE=C:\Users\Hart_GS\Documents\_tacz_merge"
set "BASE=%~dp0"

if exist "%BASE%compiled" rmdir /s /q "%BASE%compiled"
mkdir "%BASE%compiled"

"%JAVAC%" -proc:none -encoding UTF-8 -source 17 -target 17 -d "%BASE%compiled" -cp "%TACZ_BASE%\classpath_dir;%TACZ_BASE%\classpath_dir\tacz.jar" "%BASE%merged_src\com\taczfriendlyfix\TaczFriendlyFix.java" "%BASE%merged_src\com\taczfriendlyfix\mixin\EntityUtilMixin.java" 2>&1

echo Exit code: %ERRORLEVEL%
if %ERRORLEVEL% neq 0 pause
