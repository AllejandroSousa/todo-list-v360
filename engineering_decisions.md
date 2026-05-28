# Engineering Decisions Log

Este documento detalha as decisões arquiteturais e técnicas tomadas durante o desenvolvimento do Todo List V360, com suas respectivas justificativas.

## 1. Stack Base
- **Framework:** Ruby on Rails 7. O ecossistema completo do Rails (ActiveRecord, ActionView) nos proporciona extrema velocidade de desenvolvimento.
- **Banco de Dados:** PostgreSQL. Escolhido por sua robustez em sistemas relacionais e compatibilidade futura com ferramentas de análise avançada.
- **Frontend:** Hotwire (Turbo + Stimulus) e Tailwind CSS. 
  - *Justificativa Turbo:* Permite atualizações em tempo real (SPA-like) sem precisarmos manter uma API separada ou usar um framework pesado como React.
  - *Justificativa Stimulus:* Adiciona pitadas de interatividade pontual no DOM (como dropdowns e manipuladores de menus) com baixo overhead.
  - *Justificativa Tailwind:* Agiliza drasticamente o CSS, mantendo o estilo direto no HTML. Permite criar UIs responsivas idênticas ao Todoist sem precisar escrever longos arquivos CSS.

## 2. Autenticação e Segurança
- **Devise:** Utilizado para gerenciar a autenticação e sessão dos usuários. É o padrão da indústria no ecossistema Ruby e garante segurança criptográfica robusta sem precisarmos reinventar a roda.

## 3. Estrutura de Projetos (Hierarquia de Pastas)
- A lógica de negócio foi projetada para suportar a funcionalidade central do Todoist: a divisão de `Tasks` por `Projects`.
- Criamos a tabela `Projects` pertencente a um `User`, permitindo que os usuários isolem e organizem suas tarefas. Se uma tarefa for criada sem um projeto atrelado, ela automaticamente cai na *Inbox*.

## 4. Estrutura das Tarefas (Tasks) e Meta-dados
Na Fase 7, construímos o motor de tarefas para suportar atributos complexos como o Todoist:
- **`due_date` (Date):** Suporta o agendamento de datas.
- **`priority` (Integer):** Para mapear P1 (vermelha), P2 (laranja), P3 (azul) e P4 (cinza/padrão).
- **`project_id` (References):** Associação relacional para colocar a tarefa na pasta certa. O form de criação possui um modal seletor com ícones dinâmicos.

## 5. UI/UX: Interatividade Sem API Externa (The "Rails Way")
- **Customização extrema do Flatpickr:** Para lidar com datas e imitar precisamente a aba de calendário do Todoist (com atalhos "Today", "Tomorrow" e afins), escolhemos a biblioteca `flatpickr` importada via importmap. Em vez de usar a UI padrão deles (que não pareceria o Todoist), aplicamos um CSS customizado profundo no `.flatpickr-calendar.inline` e ocultamos o `<input>` original por completo, usando Stimulus (`task_form_controller.js`) para capturar e espelhar as datas para as tags escondidas no Rails form.
- Essa decisão nos economizou o esforço gigantesco de codar as lógicas complexas de cálculo de dias do mês de um calendário na mão, mantendo a responsabilidade puramente visual do nosso lado.

## 6. Acessibilidade (a11y)
- Durante o desenvolvimento do form visual, garantimos o uso das tags `<button type="button">` em vez de divs para menus dropdowns e atalhos, melhorando a resposta a leitores de tela e a navegação por teclado (Tab).

*Última atualização: Fase 7 (Motor de Tarefas e UI de criação idêntica ao Todoist)*
