# Health Protocol — Módulo 2: Nutrição

App web mobile-first para acompanhamento de nutrição (cardápio diário, hidratação e metas).

Consome o perfil criado pelo [Módulo 1: Medicamentos](https://github.com/fabianoluciosilva/health-protocol) no mesmo banco Supabase.

## Stack
- Next.js 14 (App Router) + TypeScript
- Tailwind CSS (dark, mobile-first)
- Supabase (mesmo projeto do Módulo 1)
- Deploy na Vercel

## Desenvolvimento

```bash
npm install
npm run dev
```

Acesse http://localhost:3000

## Banco de dados

Antes de rodar, aplique [`supabase/schema.sql`](supabase/schema.sql) no SQL Editor do Supabase. Cria 3 novas tabelas (`meals`, `meal_logs`, `water_logs`) + cardápio seed dos 7 dias.

## Telas

- `/nutrition` — Hoje: cardápio do dia, macros, água, alertas
- `/nutrition/week` — Cardápio completo da semana
- `/nutrition/water` — Hidratação com toggle treino/descanso
- `/nutrition/goals` — Metas personalizadas (TMB/TDEE/macros/peso)

## Lógica chave

- **Cardápio por dia da semana** — 4 refeições × 3 opções (A/B/C), filtro `casa/viagem/rápido`
- **Modo sem fome (Mounjaro)** — opções de volume mínimo + proteína máxima
- **Meta de água dinâmica** — 3000ml treino / 2500ml descanso
- **Alertas dos exames** — cruza `lab_results` (Módulo 1) com mapeamento marker → dieta
- **Cálculos** — Mifflin-St Jeor + déficit 500 kcal + 2g proteína/kg alvo
