describe("Smoke Test - Cadastro Lacrei Saúde", () => {
  it("Deve carregar a página de cadastro", () => {
    cy.visit("/saude/paciente/cadastrar/");
    cy.get("#firstName").should("be.visible");
    cy.get("#lastName").should("be.visible");
    cy.get("#email").should("be.visible");
  });
});
