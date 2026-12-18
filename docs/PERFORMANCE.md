# Performance — Lighthouse e Chrome DevTools

Executar somente medições leves, individuais, sem carga/estresse.

## Páginas
- [ ] Página inicial
- [ ] Cadastro
- [ ] Busca de profissionais

## Registro
| Página | Data | Performance score | FCP | LCP | CLS | TBT | Observações |
|---|---|---:|---:|---:|---:|---:|---|
| Inicial | | | | | | | |
| Cadastro | | | | | | | |
| Busca | | | | | | | |

## DevTools
Registrar recursos lentos, tamanho de payload, requisições com falha, gargalos de renderização e evidências do painel Network/Performance.

## Plano teórico para 30 usuários simultâneos
**Não executar no staging.** Em ambiente isolado/autorizado, planejar 30 VUs com rampa progressiva. Monitorar p95, taxa de erro, throughput e estabilidade. Definir thresholds com o responsável pelo ambiente antes de qualquer execução.
