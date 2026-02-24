# 🚀 Início Rápido - Gamer Alpha

Este guia mostra como colocar o projeto em funcionamento em **menos de 5 minutos**.

## ⚡ Quick Start (Windows)

### 1. Pré-requisitos

Certifique-se de ter instalado:
- ✅ [Node.js 14+](https://nodejs.org/)
- ✅ [PostgreSQL 12+](https://www.postgresql.org/download/)

### 2. Configuração Automática

Abra o PowerShell **como Administrador** na pasta `back-end`:

```powershell
cd back-end
.\start.ps1
```

O script vai:
- ✅ Verificar instalações
- ✅ Instalar dependências
- ✅ Configurar .env
- ✅ Configurar banco de dados
- ✅ Iniciar o servidor

### 3. Abrir o Front-end

1. Instale a extensão **Live Server** no VS Code
2. Abra a pasta `front-end`
3. Clique com botão direito em `index.html` → "Open with Live Server"

### 4. Acessar o Sistema

1. Acesse: `http://localhost:5500`
2. Faça login:
   - **Usuário:** admin
   - **Senha:** admin123

## ⚡ Quick Start (Linux/macOS)

### 1. Pré-requisitos

```bash
# Ubuntu/Debian
sudo apt update
sudo apt install nodejs npm postgresql

# macOS
brew install node postgresql
brew services start postgresql
```

### 2. Configuração

```bash
cd back-end

# Instalar dependências
npm install

# Executar setup
chmod +x setup.sh
./setup.sh

# Iniciar servidor
npm run dev
```

### 3. Abrir Front-end

```bash
cd ../front-end
# Use qualquer servidor HTTP ou abra o index.html no navegador
```

## 🔧 Configuração Manual (se o automático falhar)

### Passo 1: Criar banco de dados

```sql
-- No terminal do PostgreSQL (psql)
CREATE DATABASE gamer_alpha;
\q
```

### Passo 2: Executar SQL

```bash
cd back-end
psql -U postgres -d gamer_alpha -f database/schema.sql
```

### Passo 3: Configurar .env

Copie `.env.example` para `.env` e edite:

```env
DB_PASSWORD=sua_senha_postgres  # ALTERE AQUI
```

### Passo 4: Iniciar

```bash
npm install
npm run dev
```

## ✅ Verificar se está funcionando

### Backend:
```bash
curl http://localhost:3000/api/health
```

Resposta esperada:
```json
{
  "status": "OK",
  "message": "Gamer Alpha API está funcionando!"
}
```

### Frontend:
Abra `http://localhost:5500` e veja a página inicial

## 🎯 Próximos Passos

1. ✅ Login como admin (admin/admin123)
2. ✅ Criar algumas categorias
3. ✅ Criar tópicos de teste
4. ✅ Testar comentários e likes
5. ✅ Explorar o painel admin

## 🆘 Problemas Comuns

### PostgreSQL não inicia

**Windows:**
```powershell
# Verificar serviço
Get-Service postgresql*
# Iniciar serviço
Start-Service postgresql-x64-15
```

**Linux:**
```bash
sudo service postgresql start
sudo service postgresql status
```

### Porta 3000 já em uso

No `.env`, altere:
```env
PORT=3001
```

E no `front-end/app.js`, altere:
```javascript
const API_BASE_URL = 'http://localhost:3001';
```

### Erro de autenticação no PostgreSQL

1. Abra `pg_hba.conf`
2. Altere `md5` para `trust` (apenas para desenvolvimento)
3. Reinicie PostgreSQL

### Não consigo fazer login

1. Verifique se o backend está rodando
2. Verifique o console do navegador (F12)
3. Certifique-se de que o .env está configurado
4. Tente criar uma nova conta

## 📚 Documentação Completa

Para mais detalhes, consulte:
- `README.md` - Documentação completa do projeto
- `back-end/README.md` - Documentação da API
- `back-end/INSTALACAO.md` - Guia detalhado de instalação
- `back-end/API_TESTS.md` - Testes manuais da API

## 🎮 Divirta-se!

O Gamer Alpha está pronto para uso! 🚀
