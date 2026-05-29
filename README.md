# Todo List V360 🚀

O **Todo List V360** é um gerenciador de tarefas e lista de afazeres moderno, focado em alta performance, clareza mental e produtividade premium. Projetado com uma interface elegante e reativa, ele oferece uma experiência completa em múltiplos idiomas e temas.

---

## ✨ Funcionalidades Principais

* 🌐 **Internacionalização Completa**: Suporte nativo e dinâmico para **Português (Brasil)**, **Español** e **English** (com calendários, datas e badges dinâmicos).
* 🌓 **Modo Escuro / Obsidian**: Tema escuro premium integrado que respeita as preferências do sistema ou do perfil do usuário.
* ⚡ **Performance Veloz com Turbo**: Atualizações parciais de tela ultrarrápidas sem necessidade de recarregar a página inteira usando Rails Hotwire.
* ✍️ **Reconhecimento de Linguagem Natural**: Crie tarefas rapidamente simplesmente digitando comandos como "Comprar mantimentos amanhã às 17h".
* 📁 **Filtros e Etiquetas**: Crie consultas avançadas para priorizar e organizar suas tarefas e sub-tarefas da maneira mais eficiente.

---

## 🛠️ Tecnologias Utilizadas

* **Backend**: Ruby on Rails (v8.1)
* **Frontend**: HTML5, TailwindCSS, Hotwire (Turbo + Stimulus.js)
* **Banco de Dados**: PostgreSQL
* **Cache, Background Jobs & Cable**: Solid Cache, Solid Queue e Solid Cable (Nativo do Rails 8)
* **Testes**: RSpec, FactoryBot, Faker

---

## 🏃 Como Rodar o Projeto Localmente

### 1. Clonar o repositório
```bash
git clone https://github.com/AllejandroSousa/todo-list-v360.git
cd todo-list-v360
```

### 2. Iniciar o Banco de Dados (PostgreSQL via Docker)
Certifique-se de que o Docker está em execução e inicie o banco de dados:
```bash
docker-compose up -d
```

### 3. Instalar as dependências e criar o banco
```bash
bundle install
bin/rails db:prepare
```

### 4. Iniciar o Servidor de Desenvolvimento
Inicie o servidor Puma e o watcher de compilação do TailwindCSS:
```bash
bin/dev
```
Acesse `http://localhost:3000` no seu navegador!

---

## 🧪 Como Rodar os Testes

Para garantir que tudo esteja funcionando corretamente, você pode executar o conjunto de testes automatizados com o RSpec:
```bash
bundle exec rspec
```
Todos os testes são integrados e devem rodar com 100% de sucesso.
