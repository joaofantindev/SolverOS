@echo off
setlocal
set "ROOT=%~dp0"

echo ============================================================
echo  SolverOS - remocao completa do projeto gerado
echo  Destino: %ROOT%
echo  Remove: build\ , README.md e este proprio arquivo
echo  Preserva: rea\ , teste_inicial.md e seus arquivos originais
echo ============================================================
echo.
set "CONF="
set /p "CONF=Digite EXCLUIR para confirmar: "
if /I not "%CONF%"=="EXCLUIR" goto cancelado

echo.
echo Removendo artefatos do projeto...
if exist "%ROOT%build" rmdir /s /q "%ROOT%build"
if exist "%ROOT%README.md" del /q "%ROOT%README.md"

echo Limpando ambiente WSL (melhor esforco)...
wsl -d docker-desktop -- sh -c "umount -l /mnt/solverroot 2>/dev/null; umount -l /mnt/solververify 2>/dev/null; rmdir /mnt/solverroot /mnt/solververify 2>/dev/null; apk del -q xorriso squashfs-tools squashfs-tools-ng aria2 imagemagick 2>/dev/null || true"

set "EXTRA="
set /p "EXTRA=Remover tambem solver_icon.png, backgrounds\ e a ISO original do Void? [s/N]: "
if /I "%EXTRA%"=="s" (
    if exist "%ROOT%solver_icon.png" del /q "%ROOT%solver_icon.png"
    if exist "%ROOT%backgrounds" rmdir /s /q "%ROOT%backgrounds"
    if exist "%ROOT%void-live-x86_64-20250202-xfce.iso" del /q "%ROOT%void-live-x86_64-20250202-xfce.iso"
)

echo.
echo Remocao concluida.
del /q "%~f0" 2>nul
goto fim

:cancelado
echo Cancelado. Nada foi removido.

:fim
endlocal
pause
