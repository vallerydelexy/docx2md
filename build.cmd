@echo off
lis build --go-flags "-ldflags=-H=windowsgui" || exit /b 1
copy /y "target\.lisette\bin\docx2md.exe" "docx2md.exe" >nul
echo docx2md.exe
