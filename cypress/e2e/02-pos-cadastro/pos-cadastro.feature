
Funcionalidade: Pós-cadastro de pacientes
  Como paciente da Lacrei Saúde
  Quero responder às perguntas do pós-cadastro
  Para concluir meu cadastro na plataforma

  Cenário: Impedir avanço sem selecionar uma opção no pós-cadastro
    Dado que estou na etapa de pós-cadastro
    Quando não seleciono nenhuma opção
    E clico em "Próximo"
    Então permaneço na etapa de pós-cadastro
    E vejo a mensagem "Por favor, selecione uma das opções disponíveis."

  Cenário: Concluir o pós-cadastro com os campos obrigatórios preenchidos
    Dado que estou na etapa de pós-cadastro
    Quando seleciono uma opção em cada pergunta obrigatória
    E clico em "Próximo"
    Então o sistema carrega a próxima página
    E vejo a mensagem "Seu cadastro foi concluído!"
