class BasePage {
  visit(path) {
    cy.visit(path);
  }

  // Centralize seletores aqui depois de inspecionar a aplicação.
  // Prefira data-testid/data-cy estáveis; evite classes CSS voláteis.
}

module.exports = BasePage;
