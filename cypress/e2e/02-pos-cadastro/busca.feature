# language: pt

@busca
Funcionalidade: Busca de profissionais de saúde
  Como usuário cadastrado
  Quero buscar profissionais de saúde
  Para encontrar um profissional adequado às minhas necessidades

  Contexto:
    Dado que estou na tela de busca de profissionais

  Cenário: Buscar profissionais sem selecionar filtros
    Quando clico em "Buscar" sem selecionar filtros
    Então o sistema deve exibir os profissionais disponíveis na localidade
    E deve apresentar a opção "Agendar consulta"

  Cenário: Buscar profissionais utilizando um filtro
    Quando seleciono o filtro "Bissexual"
    E clico em "Buscar"
    Então o sistema deve exibir apenas profissionais que correspondam ao filtro selecionado

  Cenário: Visualizar confirmação do celular ao iniciar agendamento
    Dado que visualizo os profissionais encontrados
    Quando seleciono um profissional
    E clico em "Agendar atendimento"
    Então devo visualizar a mensagem de confirmação do número de celular

  Cenário: Realizar busca com combinação de filtros sem resultados
    Quando seleciono os filtros "Transsexual" e "Gay"
    E clico em "Buscar"
    Então devo visualizar a mensagem "Não encontramos o que você procura"
