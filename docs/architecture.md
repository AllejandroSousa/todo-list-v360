# Documentação Técnica e Arquitetura - Todoist Clone

## 1. Visão Geral da Arquitetura
A aplicação é um monolito construído com **Ruby on Rails** focado em produtividade e gerenciamento de tarefas, inspirado no Todoist. 
Nossa filosofia central é: **Arquitetura Limpa, Código Idiomático e Simplicidade**.

- **Backend:** Ruby on Rails (Padrão MVC)
- **Frontend:** HTML renderizado no servidor com Hotwire (Turbo + Stimulus) para uma experiência SPA-like sem o custo de uma SPA real.
- **Estilização:** TailwindCSS.
- **Banco de Dados:** PostgreSQL.
- **Testes:** RSpec + FactoryBot.

## 2. Decisões Arquiteturais e Trade-offs
- **Hotwire sobre SPA:** Optamos por não utilizar um framework JavaScript pesado (como React/Vue) para evitar complexidade desnecessária e duplicação de estado. O Hotwire permite atualizações parciais da tela (Turbo Frames/Streams) que entregam a reatividade necessária para uma aplicação de tarefas.
- **Devise para Autenticação:** Ao invés de construir um sistema de autenticação do zero (usando `has_secure_password`), usaremos a gem Devise por sua maturidade, segurança e facilidade de extensão (ex: reset de senha, bloqueios).
- **PostgreSQL Local via Docker:** Mantém o host limpo e aproxima o ambiente de desenvolvimento da produção.

## 3. Modelagem do Banco de Dados (Previsão)
A modelagem inicial contemplará:
- **Users:** (Gerenciado pelo Devise).
- **Projects:** Coleções de tarefas (nome, cor, favoritado). Relaciona com User.
- **Tasks:** (nome, descrição, data_conclusao, prioridade, status). Relaciona com Project e User.

*(A modelagem exata, constraints e índices serão detalhados aqui conforme as tabelas forem geradas).*

## 4. Regras de Negócio e Services
- Evitaremos lógica complexa em Controllers e Views.
- Utilizaremos **Service Objects** estritamente para lógicas que envolvem múltiplas etapas ou integrações complexas (ex: `TaskCompletionService` se houver disparo de e-mails ou pontuação de karma no futuro).
- **Modelos gordos, controllers magros**, mas mantendo os modelos coesos através de **Concerns** caso cresçam muito.

## 5. Estratégias de Autenticação e Autorização
- **Autenticação:** Devise (Sessões).
- **Autorização:** Futuramente implementada (Pundit ou nativa via escopos) para garantir que um usuário nunca consiga acessar ou modificar tarefas de outro (`current_user.tasks`).

## 6. Fluxo das Requisições
1. Usuário interage com a UI.
2. Turbo intercepta cliques/forms e faz chamadas fetch (AJAX).
3. Controller processa e responde com HTML ou Turbo Stream (para atualizar apenas o pedaço da página modificado).
4. Stimulus gerencia estados efêmeros do frontend (como modais abertos, dropdowns, validações visuais).

## 7. Observações para Onboarding
- Para iniciar a aplicação, certifique-se de que o Docker está rodando.
- Rode `docker-compose up -d` para o banco.
- Rode `bin/dev` para iniciar o servidor web + watcher do Tailwind.
- Siga as convenções do Rails. O código deve ser lido como prosa!
