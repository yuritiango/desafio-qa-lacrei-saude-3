# Plano de Testes — Lacrei Saúde

## Objetivo
Avaliar os fluxos críticos de cadastro, pós-cadastro, busca de profissionais e recuperação de senha, além de aspectos de responsividade, acessibilidade e performance.

## Escopo funcional
- Cadastro: fluxo positivo, campos obrigatórios, e-mail, confirmação e requisitos de senha, termos e maioridade.
- Pós-cadastro: obrigatoriedade das respostas e avanço.
- Busca: sem filtros, com filtros, sem resultados e início de agendamento/contato.
- Recuperação: solicitação, validações e redefinição.

## Ambientes e viewport
- Desktop: largura superior a 1024px.
- Mobile: larguras entre 350px e 450px.
- Registrar navegador, versão, data e ambiente em cada execução.
- Não testar larguras inferiores a 350px como critério de aceite deste desafio.

## Critérios de entrada
- Staging disponível e autorizado.
- Conta(s) de teste preparadas.
- Cenários revisados e dados de teste definidos.
- Nenhuma credencial real armazenada no repositório.

## Critérios de saída
- Cenários executados e evidências registradas.
- Bugs documentados com passos reproduzíveis e severidade.
- Limitações/bloqueios identificados.
- Pipeline validado, quando aplicável.

## Registro de execução
Para cada cenário: ID, data, viewport, pré-condição, passos, esperado, obtido, status (Passou/Falhou/Bloqueado), evidência e observações.

## Plano teórico de carga — 30 usuários
Não executar carga ou estresse no staging. Em um ambiente autorizado e isolado, uma ferramenta como k6/JMeter poderia simular 30 usuários virtuais com rampa gradual, duração controlada e cenários representativos. Monitorar p95/p90 de tempo de resposta, taxa de erro, throughput, disponibilidade e recursos do servidor. Os limites de aceite devem ser definidos com o responsável técnico/SLA antes da execução; não inventar metas sem requisito.
