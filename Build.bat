@echo off
setlocal

dotnet build "%~dp0Source\GravshipNullThingFix.csproj" --configuration Release
set "BUILD_EXIT_CODE=%ERRORLEVEL%"

if "%BUILD_EXIT_CODE%"=="0" (
    echo Build succeeded: "%~dp0Assemblies\GravshipNullThingFix.dll"
) else (
    echo Build failed with exit code %BUILD_EXIT_CODE%.
)

exit /b %BUILD_EXIT_CODE%
