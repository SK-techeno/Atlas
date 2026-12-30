@echo off
setlocal
set "APP=%~dp0artifacts\win-x64\Atlas.App.exe"
if exist "%APP%" (
  start "" "%APP%"
  exit /b 0
)
cd /d "%~dp0"
dotnet run --project "src\Atlas.App\Atlas.App.csproj"
