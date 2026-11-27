@echo off
set "ENGINE_DIR=C:\UE\UE_5.8"
start %ENGINE_DIR%/Engine/Binaries/Win64/UnrealEditor.exe "%~dp0\UELab.uproject" -log -newconsole