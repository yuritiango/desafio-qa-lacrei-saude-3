import { When, Then } from "@badeball/cypress-cucumber-preprocessor";
import CadastroPage from "../pages/CadastroPage";

const cadastro = new CadastroPage();

When("preencho um nome civil ou social válido", () => {
  cy.get(cadastro.selectors.name).type("Pessoa");
});

When("informo um sobrenome válido", () => {
  cy.get(cadastro.selectors.surname).type("Teste");
});

When("informo um e-mail válido", () => {
  const email = Cypress.env("userEmail") || Cypress.env("CYPRESS_USER_EMAIL");
  if (!email) throw new Error("Configure um e-mail de teste em cypress.env.json ou GitHub Secrets.");
  cy.get(cadastro.selectors.email).type(email);
});

When("repito o mesmo e-mail na confirmação", () => {
  const email = Cypress.env("userEmail") || Cypress.env("CYPRESS_USER_EMAIL");
  cy.get(cadastro.selectors.confirmEmail).type(email);
});

When("informo uma senha que atende a todos os requisitos", () => {
  const password = Cypress.env("userPassword") || Cypress.env("CYPRESS_USER_PASSWORD");
  if (!password) throw new Error("Configure uma senha de teste em cypress.env.json ou GitHub Secrets.");
  cy.get(cadastro.selectors.password).type(password, { log: false });
});

When("repito a mesma senha na confirmação", () => {
  const password = Cypress.env("userPassword") || Cypress.env("CYPRESS_USER_PASSWORD");
  cy.get(cadastro.selectors.confirmPassword).type(password, { log: false });
});

When("aceito os termos de uso e a política de privacidade", () => {
  cy.get(cadastro.selectors.terms).check({ force: true });
});

When("confirmo que tenho 18 anos ou mais", () => {
  cy.get(cadastro.selectors.age).check({ force: true });
});

When("aciono {string}", (label) => {
  cy.contains("button", label).click();
});

Then("devo visualizar a confirmação ou a próxima etapa do cadastro", () => {
  // TODO: substituir por asserção específica observada no ambiente.
  cy.location("pathname").should("not.include", "/cadastrar/");
});
