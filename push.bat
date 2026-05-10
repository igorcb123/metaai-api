@echo off
setlocal

set "COMMIT_MSG=%*"

if "%COMMIT_MSG%"=="" (
    set /p COMMIT_MSG=Descripcion del push: 
)

if "%COMMIT_MSG%"=="" (
    for /f "usebackq delims=" %%i in (`powershell -NoProfile -Command "Get-Date -Format 'yyyy-MM-dd HH:mm:ss'"`) do set "COMMIT_MSG=Auto commit %%i"
)

git add .
if errorlevel 1 goto :error

git diff --cached --quiet
if not errorlevel 1 (
    echo No hay cambios para commitear.
    goto :end
)

git commit -m "%COMMIT_MSG%"
if errorlevel 1 goto :error

git push -u origin HEAD
if errorlevel 1 goto :error

goto :end

:error
echo Error: no se pudo completar el push.
exit /b 1

:end

endlocal
