# language: pt

@recuperacao-senha
Funcionalidade: Recuperação de senha
  Como usuário da Lacrei Saúde
  Quero recuperar ou redefinir minha senha
  Para voltar a acessar minha conta

  Cenário: Solicitar recuperação com e-mail cadastrado
    Dado que tenho uma conta ativa
    E tenho acesso ao e-mail cadastrado
    Quando seleciono "Esqueci minha senha"
    E informo meu e-mail cadastrado
    E clico em "Enviar link"
    Então devo visualizar a confirmação de envio do link de recuperação

  Cenário: Impedir solicitação sem informar e-mail
    Quando seleciono "Esqueci minha senha"
    E clico em "Enviar link" sem preencher o e-mail
    Então a solicitação não deve ser enviada
    E devo visualizar uma mensagem indicando que o e-mail é obrigatório

  Cenário: Impedir solicitação com e-mail inválido
    Quando seleciono "Esqueci minha senha"
    E informo um e-mail em formato inválido
    E clico em "Enviar link"
    Então a solicitação não deve ser enviada
    E devo visualizar uma mensagem orientando a corrigir o formato do e-mail

  Cenário: Impedir redefinição com senhas divergentes
    Dado que abri um link válido de redefinição de senha
    Quando informo uma nova senha válida
    E informo uma confirmação de senha diferente
    E tento concluir a redefinição
    Então a senha não deve ser alterada
    E devo visualizar uma mensagem indicando que as senhas são incompatíveis

  Cenário: Redefinir senha com sucesso
    Dado que abri um link válido de redefinição de senha
    Quando informo uma nova senha que atende aos requisitos
    E confirmo a mesma senha
    E concluo a redefinição
    Então devo visualizar a confirmação de alteração da senha
