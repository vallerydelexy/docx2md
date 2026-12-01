@echo off
rem Release build: the exe carries the icon, version info and a DPI manifest.
setlocal
lis build || exit /b 1
copy /y "mygo.json" "target\mygo.json" >nul
if not exist "target\resources" mkdir "target\resources"
copy /y "resources\icon.png" "target\resources\icon.png" >nul
pushd target
go mod edit -tool github.com/egoist/mygo/cmd/mygo
go get github.com/egoist/mygo/cmd/mygo@v0.10.0 >nul 2>&1
go tool mygo build -skip-installer || (popd & exit /b 1)
popd
copy /y "target\build\windows-amd64\docx2md.exe" "docx2md.exe" >nul
copy /y "resources\icon.png" "icon.png" >nul
echo docx2md.exe
