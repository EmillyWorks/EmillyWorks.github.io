@echo off
cd /d "%~dp0"
echo Publicando o portfolio da Emilly Campos no GitHub...
echo.
git remote get-url origin >nul 2>&1
if errorlevel 1 (
  set /p USUARIO=Digite o nome de usuario do GitHub da Emilly e aperte Enter:
  call git remote add origin https://%%USUARIO%%@github.com/%%USUARIO%%/%%USUARIO%%.github.io.git
)
git config http.postBuffer 524288000
git pull --rebase --autostash origin main
git add -A
git -c user.name="Emilly Campos" -c user.email="emilly@users.noreply.github.com" commit -m "Atualiza portfolio" >nul 2>&1
git push -u origin main
echo.
for /f "delims=" %%u in ('git remote get-url origin') do set URL=%%u
echo Pronto. Em 1 a 3 minutos o site abre no endereco do repositorio:
echo %URL%
echo (troque github.com/USUARIO/USUARIO.github.io.git por https://USUARIO.github.io)
pause
