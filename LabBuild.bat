@echo off
pushd %~dp0

set "ENGINE_DIR=C:\UE\UE_5.8"
SET ROOT_PATH=%~dp0..\
echo %ROOT_PATH%

echo.
echo 1. UELab Editor Build
echo 2. Gen ProjectFiles
echo.

choice /c 12 /t 3 /d 1 /m "> input(default=1, 3 secs) :"

if errorlevel 2 goto L2
if errorlevel 1 goto L1
goto END

:L1
call %ENGINE_DIR%\Engine\Build\BatchFiles\Build.bat UELabEditor Win64 Development -Project="%~dp0\UELab.uproject" -WaitMutex -FromMsBuild
goto END

:L2
call "%ENGINE_DIR%\Engine\Build\BatchFiles\GetDotnetPath.bat"
dotnet "%ENGINE_DIR%\Engine\Binaries\DotNET\UnrealBuildTool\UnrealBuildTool.dll" -ProjectFiles -project="%~dp0\UELab.uproject" -game
goto END

:END
popd