# 📋 Checklist de Funcionalidades - Gamer Alpha

Use este checklist para verificar se todas as funcionalidades estão funcionando corretamente.

## ✅ Pré-requisitos

- [ ] PostgreSQL instalado e rodando
- [ ] Node.js instalado
- [ ] Dependências instaladas (`npm install`)
- [ ] Arquivo `.env` configurado
- [ ] Banco de dados criado e schema executado
- [ ] Backend rodando (`npm run dev`)
- [ ] Frontend aberto no navegador

## 🔐 Autenticação

### Login
- [ ] Página de login carrega
- [ ] Login com credenciais corretas (admin/admin123) funciona
- [ ] Login com credenciais incorretas mostra erro
- [ ] Após login, redireciona para o feed
- [ ] Token JWT é armazenado em cookie

### Registro
- [ ] Página de cadastro carrega
- [ ] Campos de validação funcionam
- [ ] Cadastro com dados válidos funciona
- [ ] Cadastro com email duplicado mostra erro
- [ ] Cadastro com username duplicado mostra erro
- [ ] Após registro, redireciona para o feed

### Logout
- [ ] Botão de SAIR funciona
- [ ] Após logout, redireciona para login
- [ ] Não consegue acessar páginas protegidas após logout

## 📝 Tópicos

### Visualizar
- [ ] Feed principal mostra tópicos
- [ ] Contador de likes aparece
- [ ] Contador de comentários aparece
- [ ] Nome do autor aparece
- [ ] Categoria aparece
- [ ] Data de criação aparece
- [ ] Clicar em "Ver" abre o tópico

### Criar
- [ ] Página de criar tópico carrega
- [ ] Select de categorias é preenchido
- [ ] Formulário valida campos obrigatórios
- [ ] Criar tópico funciona
- [ ] Após criar, redireciona para o tópico criado

### Editar
- [ ] Apenas dono pode ver botão de editar
- [ ] Página de editar carrega
- [ ] Campos são preenchidos com dados atuais
- [ ] Alterar dados funciona
- [ ] Após salvar, redireciona para o tópico

### Deletar
- [ ] Apenas dono pode deletar
- [ ] Confirmação aparece antes de deletar
- [ ] Deletar remove o tópico

### Curtir
- [ ] Botão de curtir funciona
- [ ] Contador de likes atualiza
- [ ] Descurtir funciona (clicar novamente)
- [ ] Apenas usuários autenticados podem curtir

## 💬 Comentários

- [ ] Lista de comentários aparece
- [ ] Formulário de comentar aparece para usuários autenticados
- [ ] Adicionar comentário funciona
- [ ] Nome do autor do comentário aparece
- [ ] Data do comentário aparece
- [ ] Página recarrega após comentar

## 🏷️ Categorias

### Visualizar
- [ ] Página de categorias carrega
- [ ] Todas as categorias aparecem
- [ ] Descrição das categorias aparece
- [ ] Clicar na categoria filtra tópicos

### Filtrar
- [ ] Feed filtra por categoria na URL
- [ ] Link "VER TODAS AS CATEGORIAS" funciona
- [ ] Voltar ao feed principal funciona

## 👤 Perfil

### Visualizar
- [ ] Página de perfil carrega
- [ ] Nome do usuário aparece
- [ ] Data de criação da conta aparece
- [ ] Avatar aparece (ou imagem padrão)
- [ ] Lista de tópicos do usuário aparece
- [ ] Botão "Editar Perfil" funciona

### Editar
- [ ] Página de editar perfil carrega
- [ ] Campos são preenchidos com dados atuais
- [ ] Alterar username funciona
- [ ] Alterar email funciona
- [ ] Upload de avatar funciona
- [ ] Imagem enviada aparece no perfil
- [ ] Salvar alterações funciona
- [ ] Após salvar, redireciona para perfil

### Deletar Conta
- [ ] Botão "EXCLUIR CONTA" aparece
- [ ] Confirmação aparece
- [ ] Deletar conta remove usuário
- [ ] Após deletar, redireciona para login

## 👑 Administração

### Acesso
- [ ] Apenas admin vê link "ADMINISTRADOR"
- [ ] Usuários normais não acessam painel admin
- [ ] Página admin carrega para admin

### Categorias
- [ ] Tabela de categorias aparece
- [ ] Formulário de criar categoria funciona
- [ ] Criar categoria adiciona à lista
- [ ] Botão "Editar" funciona
- [ ] Prompt de edição aparece
- [ ] Editar categoria atualiza nome
- [ ] Botão "Excluir" funciona
- [ ] Confirmação de exclusão aparece
- [ ] Deletar categoria remove da lista
- [ ] Não pode deletar categoria com tópicos

### Denúncias
- [ ] Seção de denúncias aparece
- [ ] Lista de denúncias pendentes aparece
- [ ] Botão "EXCLUIR" funciona
- [ ] Excluir remove tópico e denúncia
- [ ] Botão "IGNORAR" funciona
- [ ] Ignorar marca denúncia como resolvida

## 🎨 Interface

### Navegação
- [ ] Logo clicável leva ao feed
- [ ] Links do menu funcionam
- [ ] Botões têm efeito hover
- [ ] Design responsivo funciona

### Visual
- [ ] Cores neon aparecem
- [ ] Efeitos de sombra/glow funcionam
- [ ] Tags de categoria coloridas
- [ ] Formulários estilizados

## 🔒 Segurança

- [ ] Páginas protegidas redirecionam para login
- [ ] Apenas donos podem editar seus tópicos
- [ ] Apenas donos podem deletar seus tópicos
- [ ] Apenas admin acessa rotas admin
- [ ] Senhas são hasheadas
- [ ] JWT expira corretamente
- [ ] CORS configurado

## 🐛 Erros

- [ ] Erro 401 redireciona para login
- [ ] Erro 404 mostra mensagem
- [ ] Erros de formulário mostram alert
- [ ] Erros de validação aparecem
- [ ] Console sem erros JavaScript

## 🚀 Performance

- [ ] Páginas carregam rapidamente
- [ ] Imagens carregam
- [ ] Queries executam rápido
- [ ] Sem memory leaks
- [ ] Backend responde rápido

## 📱 Compatibilidade

- [ ] Funciona no Chrome
- [ ] Funciona no Firefox
- [ ] Funciona no Edge
- [ ] Funciona no Safari (se disponível)
- [ ] Responsivo em mobile

---

## 📝 Notas

- Marque cada item conforme testa
- Se algo falhar, consulte PROBLEMAS_CORRIGIDOS.md
- Em caso de dúvida, verifique os logs do backend
- Use F12 no navegador para ver erros JavaScript

## ✅ Resumo

Total de funcionalidades: **~80 itens**

- [ ] Todas básicas funcionando (autenticação, CRUD)
- [ ] Todas intermediárias funcionando (comentários, likes)
- [ ] Todas avançadas funcionando (admin, denúncias)
- [ ] Interface completa
- [ ] Sistema pronto para produção

**Data do teste:** ___/___/______
**Testado por:** ______________
**Resultado:** ⭐⭐⭐⭐⭐
