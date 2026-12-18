class CadastroPage {
  selectors = {
    name: '[data-testid="name"]', // TODO: confirmar seletor real
    surname: '[data-testid="surname"]', // TODO: confirmar seletor real
    email: '[data-testid="email"]', // TODO: confirmar seletor real
    confirmEmail: '[data-testid="confirm-email"]', // TODO: confirmar seletor real
    password: '[data-testid="password"]', // TODO: confirmar seletor real
    confirmPassword: '[data-testid="confirm-password"]', // TODO: confirmar seletor real
    terms: '[data-testid="terms"]', // TODO: confirmar seletor real
    age: '[data-testid="age-confirmation"]', // TODO: confirmar seletor real
    submit: '[data-testid="register-submit"]', // TODO: confirmar seletor real
  };

  visit() {
    cy.visit("/saude/paciente/cadastrar/");
  }

  fillValidForm(data) {
    cy.get(this.selectors.name).type(data.name);
    cy.get(this.selectors.surname).type(data.surname);
    cy.get(this.selectors.email).type(data.email);
    cy.get(this.selectors.confirmEmail).type(data.email);
    cy.get(this.selectors.password).type(data.password, { log: false });
    cy.get(this.selectors.confirmPassword).type(data.password, { log: false });
    cy.get(this.selectors.terms).check({ force: true });
    cy.get(this.selectors.age).check({ force: true });
  }

  submit() {
    cy.get(this.selectors.submit).click();
  }
}

module.exports = CadastroPage;
