# Dados de teste

Use somente contas fictícias/temporárias autorizadas no ambiente de staging. Não documente senhas em arquivos versionados.

| Finalidade | Identificador fictício | Observações |
|---|---|---|
| Cadastro positivo | Gerado durante a execução | Preferir e-mail temporário permitido |
| Cadastro negativo | Dados sintéticos | Não usar dados de pessoas reais |
| Recuperação | Conta de teste controlada | Verificar acesso à caixa de teste |

Credenciais para automação devem ficar localmente em `cypress.env.json` (ignorado pelo Git) ou nos GitHub Secrets.
