import { Given } from "@badeball/cypress-cucumber-preprocessor";

Given("que acesso a página de cadastro da Lacrei Saúde", () => {
  cy.visit("/saude/paciente/cadastrar/");
});

Given("que estou na tela de busca de profissionais", () => {
  cy.visit("/saude/paciente/profissionais/buscar/");
});

Given("que estou na etapa de pós-cadastro", () => {
  // TODO: iniciar sessão/cadastro de teste e navegar até a etapa real.
  // Não simule estado sem confirmar o fluxo e a URL reais.
  cy.log("Pré-condição pendente: preparar usuário na etapa de pós-cadastro.");
});

Given("que tenho uma conta ativa", () => {
  cy.log("Pré-condição pendente: preparar conta de teste válida.");
});

Given("que tenho acesso ao e-mail cadastrado", () => {
  cy.log("Usar caixa de e-mail de teste, sem dados pessoais reais.");
});

Given("que abri um link válido de redefinição de senha", () => {
  cy.log("Pré-condição pendente: obter link de redefinição de uma conta de teste.");
});

Given("que visualizo os profissionais encontrados", () => {
  cy.visit("/saude/paciente/profissionais/buscar/");
});
