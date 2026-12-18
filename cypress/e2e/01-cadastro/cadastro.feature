# language: pt

Funcionalidade: Cadastro de usuário na Lacrei Saúde


  Cenário: Criar conta com dados válidos
    Quando preencho um nome civil ou social válido
    E informo um sobrenome válido
    E informo um e-mail válido
    E repito o mesmo e-mail na confirmação
    E informo uma senha que atende a todos os requisitos
    E repito a mesma senha na confirmação
    E aceito os termos de uso e a política de privacidade
    E confirmo que tenho 18 anos ou mais
    E aciono "Criar cadastro no site Lacrei Saúde"
    Então devo visualizar a confirmação ou a próxima etapa do cadastro

  Cenário: Impedir cadastro com todos os campos obrigatórios vazios
    Quando aciono "Criar cadastro no site Lacrei Saúde" sem preencher o formulário
    Então o cadastro não deve ser enviado
    E cada campo obrigatório vazio deve apresentar a mensagem "Este campo é obrigatório."

  Cenário: Impedir cadastro com e-mail em formato inválido
    Quando informo "invalid-email" no campo "E-mail"
    E preencho os demais campos obrigatórios com dados válidos
    E tento criar o cadastro
    Então o cadastro não deve ser enviado
    E devo visualizar uma mensagem orientando a informar um e-mail válido

  Cenário: Impedir cadastro quando os e-mails não coincidem
    Quando informo endereços diferentes nos campos "E-mail" e "Confirme seu e-mail"
    E preencho os demais campos obrigatórios com dados válidos
    E tento criar o cadastro
    Então o cadastro não deve ser enviado
    E devo visualizar uma mensagem indicando a divergência entre os e-mails

  Cenário: Impedir cadastro com senha inferior a 8 caracteres
    Quando informo uma senha com menos de 8 caracteres
    Então o requisito "8 Caracteres ou mais" deve permanecer pendente
    Quando tento criar o cadastro
    Então o cadastro não deve ser concluído

  Cenário: Impedir cadastro com senha sem letra maiúscula
    Quando informo uma senha sem letra maiúscula, mas que atende aos demais requisitos
    Então o requisito "1 Letra maiúscula ou mais" deve permanecer pendente
    Quando tento criar o cadastro
    Então o cadastro não deve ser concluído

  Cenário: Impedir cadastro com senha sem letra minúscula
    Quando informo uma senha sem letra minúscula, mas que atende aos demais requisitos
    Então o requisito de letra minúscula deve permanecer pendente
    Quando tento criar o cadastro
    Então o cadastro não deve ser concluído

  Cenário: Impedir cadastro com senha sem número
    Quando informo uma senha sem número, mas que atende aos demais requisitos
    Então o requisito de número deve permanecer pendente
    Quando tento criar o cadastro
    Então o cadastro não deve ser concluído

  Cenário: Impedir cadastro com senha sem caractere especial
    Quando informo uma senha sem caractere especial, mas que atende aos demais requisitos
    Então o requisito de caractere especial deve permanecer pendente
    Quando tento criar o cadastro
    Então o cadastro não deve ser concluído

  Cenário: Impedir cadastro quando a confirmação da senha diverge
    Quando informo senhas diferentes nos campos "Senha" e "Confirme sua senha"
    E preencho os demais campos obrigatórios com dados válidos
    E tento criar o cadastro
    Então o cadastro não deve ser enviado
    E devo visualizar uma indicação de que as senhas precisam coincidir

  Cenário: Exigir concordância com os termos de uso e a política de privacidade
    Dado que preencho todos os campos obrigatórios com dados válidos
    E confirmo que tenho 18 anos ou mais
    Quando não aceito os termos de uso e a política de privacidade
    E aciono "Criar cadastro no site Lacrei Saúde"
    Então o cadastro não deve ser enviado
    E devo visualizar a mensagem "Você precisa concordar com os termos de uso e política de privacidade."

  Cenário: Exigir confirmação de maioridade
    Dado que preencho todos os campos obrigatórios com dados válidos
    E aceito os termos de uso e a política de privacidade
    Quando não confirmo que tenho 18 anos ou mais
    E aciono "Criar cadastro no site Lacrei Saúde"
    Então o cadastro não deve ser enviado