# language: pt

@pos-cadastro
Funcionalidade: Preenchimento das informações de pós-cadastro
  Como usuário recém-cadastrado
  Quero responder às perguntas do pós-cadastro
  Para concluir meu cadastro na plataforma

  Contexto:
    Dado que estou na etapa de pós-cadastro

  Cenário: Impedir avanço sem selecionar uma opção obrigatória
    Quando não seleciono nenhuma opção obrigatória
    E clico em "Próximo"
    Então devo permanecer na etapa de pós-cadastro
    E devo visualizar a mensagem "Por favor, selecione uma das opções disponíveis."

  Cenário: Avançar com as opções obrigatórias preenchidas
    Quando seleciono uma opção em cada pergunta obrigatória
    E clico em "Próximo"
    Então devo ser direcionado para a próxima etapa do fluxo

  Cenário: Impedir avanço quando uma pergunta obrigatória não for respondida
    Quando deixo uma pergunta obrigatória sem resposta
    E respondo às demais perguntas obrigatórias
    E clico em "Próximo"
    Então devo permanecer na etapa de pós-cadastro
    E devo visualizar a indicação de que existe uma pergunta obrigatória sem resposta
