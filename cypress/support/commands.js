// Comandos reutilizáveis do Cypress.
// Adicione comandos somente quando houver reutilização real entre cenários.

Cypress.Commands.add("visitApp", (path = "/") => {
  cy.visit(path);
});

// Exemplo de sessão reutilizável.
// Ajuste URL, seletores e fluxo de autenticação após validar a interface real.
// Não habilite este comando antes de configurar os seletores.
Cypress.Commands.add("loginWithSession", () => {
  const email = Cypress.env("userEmail") || Cypress.env("CYPRESS_USER_EMAIL");
  const password = Cypress.env("userPassword") || Cypress.env("CYPRESS_USER_PASSWORD");

  if (!email || !password) {
    throw new Error(
      "Credenciais ausentes. Configure cypress.env.json localmente ou os GitHub Secrets."
    );
  }

  cy.session(
    ["usuario-teste", email],
    () => {
      cy.visit("/saude/paciente/entrar/");
      cy.get('[data-testid="email"]').should("be.visible").type(email);
      cy.get('[data-testid="password"]').should("be.visible").type(password, {
        log: false,
      });
      cy.get('[data-testid="login-submit"]').click();
      // TODO: validar um elemento real que confirme o login.
      cy.location("pathname").should("not.include", "/entrar");
    },
    {
      validate() {
        cy.visit("/");
        // TODO: substituir por uma verificação real de sessão autenticada.
      },
    }
  );
});
