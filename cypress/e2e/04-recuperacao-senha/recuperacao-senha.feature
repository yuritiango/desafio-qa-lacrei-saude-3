
Funcionalidade: Recuperação de senha
  Como usuário da Lacrei Saúde
  Quero recuperar ou redefinir minha senha
  Para voltar a acessar minha conta

  Cenário: Recuperar a senha com sucesso
    Dado que tenho uma conta ativa e acesso ao e-mail cadastrado
    Quando seleciono "Esqueci minha senha"
    E informo meu e-mail cadastrado
    E clico em "Enviar link"
    Então vejo a confirmação de envio do link

  Cenário: Solicitar recuperação sem informar e-mail
    Quando seleciono "Esqueci minha senha"
    E clico em "Enviar link" sem preencher o e-mail
    Então a solicitação não é enviada
    E vejo uma mensagem indicando que o e-mail é obrigatório

  Cenário: Solicitar recuperação com e-mail em formato inválido
    Quando seleciono "Esqueci minha senha"
    E informo um e-mail em formato inválido
    E clico em "Enviar link"
    Então a solicitação não é enviada
    E vejo uma mensagem orientando a corrigir o formato do e-mail

  Cenário: Informar senhas divergentes na redefinição
    Dado que abri um link válido de redefinição
    Quando informo uma nova senha válida
    E informo uma confirmação diferente
    E tento concluir a redefinição
    Então a senha não é alterada
    E vejo a mensagem "Senhas incompatíveis, tente novamente."

