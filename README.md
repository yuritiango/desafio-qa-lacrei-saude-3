# Desafio QA — Lacrei Saúde

Projeto de Quality Assurance desenvolvido para praticar atividades de testes de software, incluindo elaboração de cenários Gherkin, testes manuais, automação com Cypress, documentação de qualidade e integração contínua (CI/CD).

O objetivo é avaliar funcionalidades da aplicação, identificar possíveis problemas e documentar os resultados dos testes.

## 🔗 Links do projeto

- **Aplicação de staging:** https://paciente-staging.lacreisaude.com.br
- **Repositório GitHub:** https://github.com/yuritiango/desafio-qa-lacrei-saude-3
- **Documentação Notion:** https://app.notion.com/p/Desafio-QA-Lacrei-Sa-de-43acc70f70b6801da3ddd5da447ae0ed?source=copy_link

## 🛠️ Tecnologias e ferramentas

- Cypress — automação de testes.
- Cucumber e Gherkin — especificação de cenários.
- JavaScript — suporte à automação.
- Node.js e npm — ambiente e gerenciamento de dependências.
- Git e GitHub — versionamento.
- GitHub Actions — integração contínua (CI/CD).
- Lighthouse e DevTools — análise de performance.
- Navegador e ferramentas de acessibilidade — validações manuais.

## 📋 Escopo dos testes

Foram trabalhados os seguintes fluxos:

1. Cadastro de paciente.
2. Pós-cadastro.
3. Busca por profissionais.
4. Recuperação de senha.

Também foram abordados aspectos não funcionais:

- Acessibilidade: navegação por teclado, leitor de tela e contraste.
- Responsividade: avaliação em diferentes tamanhos de tela.
- Performance: análise com Lighthouse e DevTools.
- Testes de carga: elaboração de um plano teórico, sem execução no ambiente de staging.

## 📁 Estrutura do projeto

```text
.
├── .github/
│   └── workflows/
│       └── cypress.yml
├── cypress/
│   ├── e2e/
│   │   ├── 00-smoke/
│   │   │   └── formulario.cy.js
│   │   ├── 01-cadastro/
│   │   ├── 02-pos-cadastro/
│   │   ├── 03-busca/
│   │   └── 04-recuperacao-senha/
│   ├── support/
│   │   ├── pages/
│   │   └── step_definitions/
│   └── videos/
├── docs/
├── cypress.config.js
├── package.json
├── package-lock.json
├── .gitignore
└── README.md
```

## ⚙️ Como executar o projeto

### Requisitos

- Node.js
- npm
- Git

### Instalação

Clone o repositório:

```bash
git clone https://github.com/yuritiango/desafio-qa-lacrei-saude-3.git
```

Entre na pasta:

```bash
cd desafio-qa-lacrei-saude-3
```

Instale as dependências:

```bash
npm ci
```

### Executar o teste Smoke

```bash
npx cypress run --spec "cypress/e2e/00-smoke/formulario.cy.js"
```

Para abrir a interface do Cypress:

```bash
npx cypress open
```

## 🧪 Automação implementada

Foi criado um teste Smoke com Cypress para verificar o carregamento da página de cadastro.

**Arquivo:** `cypress/e2e/00-smoke/formulario.cy.js`

O teste verifica se os seguintes campos estão visíveis:

- Nome.
- Sobrenome.
- E-mail.

### Resultado da execução

- 1 teste aprovado.
- 0 testes reprovados.

O teste foi executado localmente e também no GitHub Actions.

**Importante:** os demais cenários Gherkin fazem parte da documentação e da estrutura do projeto, mas ainda não possuem automação completa validada. Portanto, não são apresentados como testes aprovados.

## 🔄 CI/CD — GitHub Actions

Foi configurado o workflow:

`.github/workflows/cypress.yml`

O pipeline executa automaticamente em:

- Push na branch `main` ou `master`.
- Pull Request direcionado a essas branches.

### Etapas do pipeline

1. Download do código.
2. Configuração do Node.js.
3. Instalação das dependências.
4. Execução do teste Smoke.
5. Armazenamento de vídeos e screenshots como artefatos, quando gerados.

**Resultado:** execução mais recente concluída com sucesso no GitHub Actions.

Foi identificado um aviso de compatibilidade relacionado ao Node.js 20 nas versões das Actions utilizadas. O aviso não impediu a execução.

[Consultar execuções do GitHub Actions](https://github.com/yuritiango/desafio-qa-lacrei-saude-3/actions)

## 📊 Testes não funcionais

Foram realizadas atividades de avaliação e documentação relacionadas a:

- Acessibilidade.
- Responsividade.
- Performance.
- Planejamento de testes de carga.

Os resultados e evidências devem ser consultados na documentação correspondente do projeto.

O plano de carga é teórico. Não foram realizados testes de estresse no ambiente de staging.

## 🔐 Segurança

- Não compartilhar credenciais reais no repositório.
- Manter arquivos locais de configuração e credenciais fora do versionamento.
- Utilizar contas e dados fictícios autorizados para testes.
- Não incluir informações pessoais em screenshots ou relatórios.

## 🤖 Uso de inteligência artificial

A inteligência artificial foi utilizada como ferramenta de apoio para organização da documentação, revisão de cenários e orientação durante o desenvolvimento da automação.

As sugestões foram revisadas e devem ser validadas de acordo com o comportamento observado na aplicação.
