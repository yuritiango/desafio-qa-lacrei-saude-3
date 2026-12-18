
Funcionalidade: Busca e contato com profissionais
  Como paciente da Lacrei Saúde
  Quero buscar profissionais utilizando filtros
  Para encontrar um profissional adequado às minhas necessidades

  Cenário: Busca sem filtros
    Dado que estou na tela de busca de profissionais
    Quando eu clico em "Buscar" sem selecionar filtros
    Então o sistema exibe todos os profissionais disponíveis na localidade
    E mostra o botão "Agendar consulta"

  Cenário: Busca com filtros
    Dado que estou na tela de busca de profissionais
    Quando eu seleciono o filtro "Bissexual"
    E clico em "Buscar"
    Então o sistema exibe apenas profissionais com sexualidade "Bissexual"

  Cenário: Contatando o profissional
    Dado que visualizo os profissionais encontrados
    Quando eu seleciono um profissional
    E clico em "Agendar atendimento"
    Então a página carrega com a mensagem "Por segurança, confirme o número do seu celular para prosseguir no agendamento da consulta."

  Cenário: Busca com combinação incomum
    Dado que estou na tela de busca de profissionais
    Quando eu seleciono os filtros "Transsexual" e "Gay"
    E clico em "Buscar"
    Então o sistema carrega a página
    E exibe a mensagem "Não encontramos o que você procura"

