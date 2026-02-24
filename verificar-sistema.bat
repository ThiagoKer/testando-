@echo off
echo ========================================
echo   GAMER ALPHA - Verificacao do Sistema
echo ========================================
echo.

echo [1/5] Verificando Node.js...
node --version > nul 2>&1
if %ERRORLEVEL% NEQ 0 (
    echo [X] Node.js nao encontrado! Instale em: https://nodejs.org
    pause
    exit /b 1
) else (
    echo [OK] Node.js instalado
)

echo.
echo [2/5] Verificando dependencias...
if exist back-end\node_modules (
    echo [OK] Dependencias instaladas
) else (
    echo [!] Instalando dependencias...
    cd back-end
    call npm install
    cd ..
)

echo.
echo [3/5] Verificando arquivo .env...
if exist back-end\.env (
    echo [OK] Arquivo .env encontrado
) else (
    echo [X] Arquivo .env nao encontrado!
    echo     Copie o arquivo .env.example para .env e configure
    pause
    exit /b 1
)

echo.
echo [4/5] Testando conexao com PostgreSQL...
cd back-end
node -e "const {pool} = require('./config/database'); pool.query('SELECT NOW()', (err, res) => { if(err) { console.log('[X] Erro ao conectar:', err.message); process.exit(1); } else { console.log('[OK] PostgreSQL conectado'); pool.end(); } });" 2>nul
if %ERRORLEVEL% NEQ 0 (
    echo [!] Verifique se o PostgreSQL esta rodando e se as credenciais no .env estao corretas
)
cd ..

echo.
echo [5/5] Verificando tabelas do banco...
cd back-end
psql -U postgres -d gamer_alpha -c "SELECT COUNT(*) FROM users;" > nul 2>&1
if %ERRORLEVEL% NEQ 0 (
    echo [!] Tabelas nao encontradas. Execute o schema.sql:
    echo     psql -U postgres -d gamer_alpha -f database\schema.sql
) else (
    echo [OK] Tabelas existem
)
cd ..

echo.
echo ========================================
echo   RESUMO DAS VERIFICACOES
echo ========================================
echo.
echo Para iniciar o sistema:
echo   1. Backend: cd back-end ; npm run dev
echo   2. Frontend: Abra front-end/index.html com Live Server
echo   3. Login: admin / admin123
echo.
echo Problemas? Consulte PROBLEMAS_CORRIGIDOS.md
echo.
pause
