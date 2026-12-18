# Desafio QA — Lacrei Saúde

Projeto de Quality Assurance com cenários Gherkin, testes manuais, automação Cypress + Cucumber, documentação de acessibilidade, performance, responsividade e pipeline CI/CD.

> **Status:** estrutura inicial criada. Os seletores, fluxos de autenticação e alguns comportamentos esperados precisam ser confirmados no ambiente de staging antes de considerar os testes executáveis/aprovados.

## Repositório e ambiente

- Aplicação de staging: https://paciente-staging.lacreisaude.com.br
- Repositório: https://github.com/yuritiango/desafio-qa-lacrei-saude-
- Documentação Notion: **ADICIONAR LINK PÚBLICO AQUI**

## Estrutura

```text
.
├── .github/workflows/cypress.yml
├── cypress/
│   ├── e2e/
│   │   ├── cadastro/cadastro.feature
│   │   ├── pos-cadastro/pos-cadastro.feature
│   │   ├── busca/busca.feature
│   │   └── recuperacao-senha/recuperacao-senha.feature
│   └── support/
│       ├── pages/
│       └── step_definitions/
├── docs/
├── cypress.config.js
├── cypress.env.example.json
├── .gitignore
└── package.json
```

## Requisitos

- Node.js 20 (recomendado para este projeto)
- npm
- Git
- Navegador Chromium/Electron instalado pelo Cypress

## Instalação

```bash
npm ci
npx cypress verify
```

Se ainda não houver `package-lock.json`, gere-o uma única vez com:

```bash
npm install
```

Depois versione o `package-lock.json` e use `npm ci` nas próximas instalações e no CI.

## Configuração de credenciais

1. Copie `cypress.env.example.json` para `cypress.env.json`.
2. Preencha somente com credenciais fictícias/de teste autorizadas.
3. Nunca versione `cypress.env.json` — ele já está no `.gitignore`.
4. No GitHub, configure os Secrets:
   - `CYPRESS_USER_EMAIL`
   - `CYPRESS_USER_PASSWORD`

Não use dados pessoais reais em evidências, prompts ou arquivos do repositório. Use uma caixa de e-mail de teste/temporária quando permitido.

## Executar

```bash
npm run cy:open
npm run cy:run
npm run cy:run:smoke
```

O fluxo `@smoke` é o cenário de cadastro positivo. **Antes da primeira execução**, confira os seletores `data-testid` nos Page Objects e ajuste-os para os atributos realmente existentes na aplicação.

## Cucumber e Gherkin

Os arquivos `.feature` ficam em `cypress/e2e/`. Os Step Definitions ficam em `cypress/support/step_definitions/`.

## Automação: estado e limitações conhecidas

- A configuração Cypress + Cucumber está preparada.
- O Page Object de cadastro centraliza seletores de exemplo.
- Os seletores `data-testid` são placeholders e precisam ser inspecionados/substituídos.
- Alguns passos dos fluxos de pós-cadastro, busca e recuperação ainda não têm implementação automatizada completa.
- A sessão `cy.session()` está demonstrada em `cypress/support/commands.js`, mas o fluxo de login e a validação de sessão dependem de seletores/URL reais.
- Não marque cenários como aprovados até executá-los e guardar evidências.

Prefira seletores estáveis (`data-testid`, `data-cy` ou roles acessíveis) em vez de classes CSS que podem mudar com o layout.

## CI/CD — GitHub Actions

O workflow `.github/workflows/cypress.yml` executa em `push`, `pull_request` e manualmente. Adicione os dois GitHub Secrets antes de depender de cenários que exigem autenticação.

Os vídeos e screenshots são publicados como artefatos da execução. O relatório HTML/Mochawesome pode ser adicionado após validar a configuração local de reporter.

## Segurança

- `cypress.env.json` não deve ser commitado.
- `cypress.env.example.json` contém apenas placeholders.
- Credenciais no CI devem ficar em GitHub Secrets.
- Nunca registrar tokens, senhas, e-mails pessoais ou dados sensíveis em screenshots.
- Use contas de teste autorizadas e dados fictícios.
- Revise o histórico Git antes da entrega. Se um segredo for publicado, revogue-o/rotacione-o imediatamente; removê-lo do arquivo atual não apaga o histórico.

## Rollback

Para reverter um commit publicado sem reescrever o histórico:

```bash
git revert <hash-do-commit>
git push
```

Para mudanças locais ainda não commitadas, use `git restore <arquivo>` somente depois de confirmar que não precisa preservar as alterações.

## Testes não funcionais

Consulte `docs/` para os modelos de execução manual de:
- Acessibilidade (teclado, leitor de tela, contraste e Lighthouse).
- Performance (Lighthouse e DevTools).
- Responsividade (350–450px e acima de 1024px).
- Plano teórico de carga para 30 usuários simultâneos.

**Não execute carga/estresse no staging.** O plano é apenas teórico, conforme o escopo do desafio.

## Uso de IA

A IA pode apoiar revisão de Gherkin, estruturação de documentação e sugestões de refatoração. Todo conteúdo gerado deve ser revisado e validado contra o comportamento real. Limitações a registrar: seletores inventados/instáveis, falsos positivos, cobertura incompleta e risco de assumir mensagens que não foram observadas. Não enviar credenciais ou dados pessoais em prompts.

## Entrega

- [ ] Adicionar link público do Notion neste README.
- [ ] Validar todos os seletores e steps automatizados.
- [ ] Executar os cenários manuais em Desktop e Mobile.
- [ ] Registrar bugs com evidências sem dados pessoais.
- [ ] Executar acessibilidade, performance e responsividade.
- [ ] Configurar GitHub Secrets e validar Actions.
- [ ] Anexar relatórios e evidências.
