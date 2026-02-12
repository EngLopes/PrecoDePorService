@echo off
REM ================================
REM Nomes dos serviços
REM ================================
set SERVICO_ANTIGO=ObtemSqLiteService
set SERVICO_NOVO=PrecoDePorService
set CAMINHO_EXE="C:\PrecoDePorService\PrecoDePorService.exe"

REM ================================
REM Credenciais do serviço
REM ================================
set USUARIO=UsuarioTeste
set SENHA=SenhaTeste

REM ================================
REM Verifica se o serviço antigo existe
REM ================================
sc query "%SERVICO_ANTIGO%" >nul 2>&1
if %errorlevel%==0 (
    echo Serviço %SERVICO_ANTIGO% encontrado. Parando...
    sc stop "%SERVICO_ANTIGO%"
    timeout /t 5 >nul

    echo Desativando serviço %SERVICO_ANTIGO%...
    sc config "%SERVICO_ANTIGO%" start= disabled
) else (
    echo Serviço %SERVICO_ANTIGO% não existe.
)

REM ================================
REM Instala o novo serviço COM credenciais
REM ================================
echo Instalando serviço %SERVICO_NOVO%...
sc create "%SERVICO_NOVO%" ^
 binPath= %CAMINHO_EXE% ^
 start= auto ^
 obj= "%USUARIO%" ^
 password= "%SENHA%"

REM ================================
REM Inicia o novo serviço
REM ================================
sc start "%SERVICO_NOVO%"

echo Processo concluído.
pause
