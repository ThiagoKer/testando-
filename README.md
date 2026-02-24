# 🎮 Gamer Alpha - Projeto Completo

## 📋 Sobre o Projeto

Gamer Alpha é um fórum de discussões sobre jogos desenvolvido para a disciplina de Engenharia de Software. O projeto consiste em um front-end em HTML/CSS/JavaScript puro e um back-end em Node.js com PostgreSQL.

## 🏗️ Arquitetura do Sistema

```
engenharia_software_trabalho_01/
├── front-end/              # Interface do usuário
│   ├── index.html          # Página principal (feed de tópicos)
│   ├── login.html          # Login
│   ├── cadastro.html       # Registro de usuário
│   ├── criar_topico.html   # Criar novo tópico
│   ├── exibir_topico.html  # Visualizar tópico e comentários
│   ├── editar_topico.html  # Editar tópico
│   ├── perfil.html         # Perfil do usuário
│   ├── editar_perfil.html  # Editar perfil
│   ├── categorias.html     # Listar categorias
│   ├── admin.html          # Painel administrativo
│   ├── app.js              # Lógica JavaScript
│   ├── style.css           # Estilos
│   └── uploads/            # Arquivos de upload
│
└── back-end/               # API REST
    ├── config/             # Configurações
    │   └── database.js     # Conexão PostgreSQL
    ├── middleware/         # Middlewares
    │   └── auth.js         # Autenticação JWT
    ├── routes/             # Rotas da API
    │   ├── auth.js         # Autenticação (login, registro)
    │   ├── topics.js       # Tópicos
    │   ├── users.js        # Usuários
    │   ├── categories.js   # Categorias
    │   └── admin.js        # Administração
    ├── database/           # Scripts SQL
    │   └── schema.sql      # Schema do banco
    ├── uploads/            # Uploads de avatar
    ├── server.js           # Servidor Express
    ├── package.json        # Dependências
    ├── .env.example        # Exemplo de variáveis de ambiente
    └── README.md           # Documentação
```

## ✨ Funcionalidades

### 👤 Usuários
- ✅ Registro de nova conta
- ✅ Login/Logout com JWT
- ✅ Visualizar e editar perfil
- ✅ Upload de avatar
- ✅ Deletar conta

### 📝 Tópicos
- ✅ Criar novo tópico
- ✅ Listar tópicos (com filtro por categoria)
- ✅ Visualizar tópico completo
- ✅ Editar próprio tópico
- ✅ Deletar próprio tópico
- ✅ Curtir/descurtir tópicos
- ✅ Comentar em tópicos

### 🏷️ Categorias
- ✅ Listar categorias
- ✅ Filtrar tópicos por categoria
- ✅ Criar categoria (admin)
- ✅ Editar categoria (admin)
- ✅ Deletar categoria (admin)

### 👑 Administração
- ✅ Painel de moderação
- ✅ Gerenciar categorias
- ✅ Visualizar denúncias
- ✅ Resolver denúncias (excluir ou ignorar)
- ✅ Estatísticas do sistema

## 🛠️ Tecnologias Utilizadas

### Front-end
- HTML5
- CSS3 (design cyberpunk/gamer)
- JavaScript (Vanilla - sem frameworks)
- Fetch API para requisições

### Back-end
- Node.js 14+
- Express.js - Framework web
- PostgreSQL - Banco de dados
- JWT - Autenticação
- Bcrypt - Hash de senhas
- Multer - Upload de arquivos
- Cookie-Parser - Gerenciamento de cookies

## 🚀 Como Executar o Projeto

### Pré-requisitos
- Node.js 14+ instalado
- PostgreSQL 12+ instalado
- Navegador web moderno
- Editor de código (opcional)

### Passo a Passo Completo

#### 1. Configurar o Back-end

```bash
# 1.1 Navegar até a pasta do back-end
cd back-end

# 1.2 Instalar dependências
npm install

# 1.3 Criar o banco de dados PostgreSQL
psql -U postgres
CREATE DATABASE gamer_alpha;
\q

# 1.4 Executar o script SQL
psql -U postgres -d gamer_alpha -f database/schema.sql

# 1.5 Configurar variáveis de ambiente
cp .env.example .env
# Edite o arquivo .env com suas credenciais

# 1.6 Iniciar o servidor
npm run dev
```

O servidor estará rodando em `http://localhost:3000`

#### 2. Executar o Front-end

Opção 1 - Live Server (VS Code):
```
1. Abra a pasta front-end no VS Code
2. Clique com botão direito em index.html
3. Selecione "Open with Live Server"
```

Opção 2 - Servir diretamente:
```
1. Abra o arquivo front-end/index.html no navegador
2. Ou use qualquer servidor HTTP simples
```

#### 3. Acessar o Sistema

1. Abra `http://localhost:5500` (ou a porta do seu servidor)
2. Faça login com:
   - **Usuário:** admin
   - **Senha:** admin123
3. Ou crie uma nova conta

## 📡 API Endpoints

Veja a documentação completa da API em: `back-end/README.md`

Principais endpoints:

```
POST   /api/auth/register          # Criar conta
POST   /api/auth/login             # Login
GET    /api/topics                 # Listar tópicos
POST   /api/topics                 # Criar tópico
GET    /api/topics/:id             # Ver tópico
POST   /api/topics/:id/comments    # Comentar
POST   /api/topics/:id/like        # Curtir
GET    /api/categories             # Listar categorias
POST   /api/admin/categories       # Criar categoria (admin)
```

## 🗄️ Modelo de Dados

### Tabelas Principais

**users** - Usuários do sistema
```sql
- id (PK)
- username (único)
- email (único)
- password_hash
- avatar_url
- is_admin
- created_at
```

**categories** - Categorias de tópicos
```sql
- id (PK)
- name (único)
- slug (único)
- description
- created_at
```

**topics** - Tópicos/Posts
```sql
- id (PK)
- title
- content
- user_id (FK → users)
- category_id (FK → categories)
- created_at
- updated_at
```

**comments** - Comentários
```sql
- id (PK)
- content
- user_id (FK → users)
- topic_id (FK → topics)
- created_at
```

**likes** - Curtidas
```sql
- id (PK)
- user_id (FK → users)
- topic_id (FK → topics)
- created_at
```

**reports** - Denúncias
```sql
- id (PK)
- topic_id (FK → topics)
- reporter_user_id (FK → users)
- reason
- status
- created_at
```

## 🔐 Segurança

- ✅ Senhas criptografadas com bcrypt (10 rounds)
- ✅ Autenticação via JWT em cookies HTTP-only
- ✅ Proteção CSRF via SameSite cookies
- ✅ Validação de dados de entrada
- ✅ Proteção contra SQL Injection (queries parametrizadas)
- ✅ CORS configurado
- ✅ Middleware de autenticação para rotas protegidas

## 📱 Funcionalidades por Página

### index.html - Feed Principal
- Lista todos os tópicos recentes
- Filtrar por categoria
- Ver contagem de likes e comentários
- Acesso rápido para criar novo tópico

### login.html & cadastro.html
- Formulários de autenticação
- Validação de campos
- Redirecionamento automático após sucesso

### criar_topico.html
- Formulário para novo tópico
- Seleção de categoria
- Preview do conteúdo

### exibir_topico.html
- Visualização completa do tópico
- Sistema de likes
- Seção de comentários
- Adicionar comentários

### editar_topico.html
- Edição de tópicos do usuário
- Alteração de categoria
- Atualização de conteúdo

### perfil.html
- Informações do usuário
- Lista de tópicos criados
- Acesso para editar perfil

### editar_perfil.html
- Atualizar username/email
- Upload de avatar
- Opção de deletar conta

### categorias.html
- Grid de todas as categorias
- Descrição de cada categoria
- Link direto para tópicos da categoria

### admin.html
- Gerenciar categorias
- Resolver denúncias
- Painel de moderação

## 🎨 Design

O projeto utiliza um tema cyberpunk/gamer com:
- Cores neon (cyan, magenta)
- Efeitos de glow/shadow
- Design futurista
- Responsivo (adaptável a diferentes telas)

## 📝 Melhorias Futuras

- [ ] Sistema de notificações
- [ ] Chat em tempo real
- [ ] Busca avançada de tópicos
- [ ] Sistema de badges/conquistas
- [ ] Suporte a markdown nos posts
- [ ] Paginação dos tópicos
- [ ] Sistema de ranking de usuários
- [ ] Temas claro/escuro

## 🐛 Troubleshooting

Consulte o arquivo `back-end/INSTALACAO.md` para soluções de problemas comuns.

## 👥 Contribuidores

Projeto desenvolvido para a disciplina de Engenharia de Software.

## 📄 Licença

MIT License - Uso educacional
