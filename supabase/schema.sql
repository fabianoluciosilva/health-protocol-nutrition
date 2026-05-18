-- Health Protocol — Módulo 2: Nutrição
-- Roda no MESMO projeto Supabase do Módulo 1.
-- Cria 3 novas tabelas (meals, meal_logs, water_logs) + seed do cardápio.

CREATE TABLE IF NOT EXISTS meals (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  day_of_week INTEGER NOT NULL CHECK (day_of_week BETWEEN 1 AND 7),
  meal_type TEXT NOT NULL CHECK (meal_type IN ('breakfast','lunch','snack','dinner')),
  meal_time TIME NOT NULL,
  option_a TEXT NOT NULL,
  option_b TEXT NOT NULL,
  option_c TEXT NOT NULL,
  calories_est INTEGER,
  protein_g INTEGER,
  notes TEXT,
  tags TEXT[] DEFAULT '{}',
  created_at TIMESTAMPTZ DEFAULT now()
);

CREATE TABLE IF NOT EXISTS meal_logs (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  log_date DATE NOT NULL,
  meal_type TEXT NOT NULL,
  option_chosen TEXT CHECK (option_chosen IN ('a','b','c','skip')),
  no_appetite BOOLEAN DEFAULT false,
  notes TEXT,
  calories_actual INTEGER,
  protein_actual INTEGER,
  created_at TIMESTAMPTZ DEFAULT now(),
  UNIQUE(log_date, meal_type)
);

CREATE TABLE IF NOT EXISTS water_logs (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  log_date DATE NOT NULL UNIQUE,
  ml_consumed INTEGER DEFAULT 0,
  goal_ml INTEGER DEFAULT 3000,
  is_training_day BOOLEAN DEFAULT false,
  created_at TIMESTAMPTZ DEFAULT now()
);

ALTER TABLE meals DISABLE ROW LEVEL SECURITY;
ALTER TABLE meal_logs DISABLE ROW LEVEL SECURITY;
ALTER TABLE water_logs DISABLE ROW LEVEL SECURITY;

-- Seed: Cardápio completo 7 dias (só insere se a tabela estiver vazia)
INSERT INTO meals (day_of_week, meal_type, meal_time, option_a, option_b, option_c, calories_est, protein_g, tags)
SELECT * FROM (VALUES
  -- Segunda (2)
  (2,'breakfast','09:30'::TIME,'4 ovos mexidos + 2 fatias pão integral + 1 fatia queijo branco + café sem açúcar','Omelete de hotel (3 ovos) + frios magros + suco natural','Iogurte grego 200g + 1 scoop whey + fruta',480,38,ARRAY['casa','viagem','rapido']),
  (2,'lunch','14:00'::TIME,'200g frango grelhado + arroz integral 4 col + feijão 3 col + salada + azeite','Proteína grelhada 200g + arroz + legumes no vapor','Marmita fitness: frango + batata-doce + brócolis',620,48,ARRAY['casa','viagem','rapido']),
  (2,'snack','17:30'::TIME,'1 scoop whey + 1 fruta + 10 castanhas','Iogurte grego + 1 fruta','Atum em lata (100g) + 2 torradas integrais',280,28,ARRAY['casa','viagem','rapido']),
  (2,'dinner','21:00'::TIME,'200g patinho moído refogado + abobrinha + 2 col arroz + salada','Wrap integral com frango + cream cheese light + folhas','Crepioca (2 ovos + 3 col tapioca) + queijo + peito de peru',480,40,ARRAY['casa','viagem','rapido']),
  -- Terça (3)
  (3,'breakfast','09:30'::TIME,'Mingau de aveia 5 col + 1 scoop whey + banana + canela','Pão integral + 2 ovos + queijo minas + café','2 tapiocas + queijo cottage + café',440,35,ARRAY['casa','viagem','rapido']),
  (3,'lunch','14:00'::TIME,'200g tilápia grelhada + purê de batata-doce + salada + azeite','Salmão ou atum no restaurante + legumes','Atum em lata 200g + arroz integral + tomate',580,46,ARRAY['casa','viagem','rapido']),
  (3,'snack','17:30'::TIME,'Mix de oleaginosas 30g + 1 fruta','Barra de proteína + café','Iogurte grego + mel + canela',260,18,ARRAY['casa','viagem','rapido']),
  (3,'dinner','21:00'::TIME,'3 ovos + omelete de espinafre + 2 col aveia cozida + salada','Sopa de frango com legumes (sem creme)','Iogurte grego + 1 scoop whey + aveia — opção sem fome',380,38,ARRAY['casa','viagem','rapido']),
  -- Quarta (4)
  (4,'breakfast','09:30'::TIME,'4 ovos mexidos + 1 tapioca + queijo branco + café','Vitamina: whey + leite desnatado + banana + aveia','Pão integral + pasta de amendoim + café',460,36,ARRAY['casa','viagem','rapido']),
  (4,'lunch','14:00'::TIME,'200g contrafilé grelhado + mandioca 150g + salada + limão','Churrasco: corte magro (alcatra/maminha) + salada','Marmita: carne moída + lentilha + cenoura',650,50,ARRAY['casa','viagem','rapido']),
  (4,'snack','17:30'::TIME,'2 ovos cozidos + 1 fruta','Queijo cottage 150g + tomate','1 scoop whey + água',220,24,ARRAY['casa','viagem','rapido']),
  (4,'dinner','21:00'::TIME,'150g frango + macarrão integral 3 col + molho de tomate natural','Salada de grão-de-bico + atum + azeite + limão','Crepioca + peito de peru + queijo — leve',450,38,ARRAY['casa','viagem','rapido']),
  -- Quinta (5)
  (5,'breakfast','09:30'::TIME,'Panqueca de aveia (3 ovos + 5 col aveia + banana) + mel','Iogurte grego + granola sem açúcar + fruta + café','2 ovos cozidos + 2 fatias pão integral + café',460,34,ARRAY['casa','viagem','rapido']),
  (5,'lunch','14:00'::TIME,'200g peito frango + lentilha 4 col + arroz integral + salada','Prato executivo: grelhado + acompanhamentos sem fritura','Bowl: frango + arroz + feijão + abacate + salada',600,48,ARRAY['casa','viagem','rapido']),
  (5,'snack','17:30'::TIME,'Iogurte grego + granola + mel','Mix de oleaginosas + café','1 scoop whey + fruta',240,20,ARRAY['casa','viagem','rapido']),
  (5,'dinner','21:00'::TIME,'200g atum ou sardinha + batata-doce 150g + brócolis','Omelete de claras (5) + queijo light + tomate','Mingau de aveia + whey — opção mínima sem fome',430,40,ARRAY['casa','viagem','rapido']),
  -- Sexta (6)
  (6,'breakfast','09:30'::TIME,'4 ovos + 2 fatias pão integral + abacate 1/4 + café','Ovos mexidos de hotel + fruta + café','Whey + leite + aveia + banana (shake)',500,36,ARRAY['casa','viagem','rapido']),
  (6,'lunch','14:00'::TIME,'200g frango + quinoa 4 col + legumes refogados + azeite','Restaurante: frango ou peixe grelhado + salada + arroz','Marmita: proteína + arroz integral + salada',580,46,ARRAY['casa','viagem','rapido']),
  (6,'snack','17:30'::TIME,'Pasta de amendoim 2 col + 1 banana','Atum + torrada integral','Queijo minas + fruta',230,16,ARRAY['casa','viagem','rapido']),
  (6,'dinner','21:00'::TIME,'200g patinho + salada grande + 2 col arroz + azeite','Pizza integral 2 fatias frango ou atum — se comer fora','Tapioca + queijo + peito de peru — leve',460,38,ARRAY['casa','viagem','rapido']),
  -- Sábado (7)
  (7,'breakfast','09:30'::TIME,'Omelete 4 ovos + queijo + espinafre + tapioca + café','Café da manhã variado — evitar fritura e excesso de carbo','Iogurte + whey + fruta + granola',500,40,ARRAY['casa','viagem','rapido']),
  (7,'lunch','14:00'::TIME,'Refeição livre consciente: 1 prato, sem repetição, sem sobremesa','Bufê: priorize proteínas e saladas, 1 col de carboidrato','Churrasco: alcatra/maminha + salada + mandioca',650,45,ARRAY['casa','viagem','rapido']),
  (7,'snack','17:30'::TIME,'1 taça vinho seco + tábua de frios magros (se beber)','Fruta + oleaginosas','Iogurte + mel',200,10,ARRAY['casa','viagem','rapido']),
  (7,'dinner','21:00'::TIME,'Sopa de legumes + frango desfiado — leve e digestivo','1 taça vinho seco + frios magros + pão integral','Crepioca + queijo + folhas — mínimo sem fome',380,30,ARRAY['casa','viagem','rapido']),
  -- Domingo (1)
  (1,'breakfast','09:30'::TIME,'Panqueca proteica + fruta + café — refeição caprichada','Vitamina: whey + aveia + banana + leite','Ovos + pão integral + queijo + café',480,36,ARRAY['casa','viagem','rapido']),
  (1,'lunch','14:00'::TIME,'Almoço em família: proteína + salada + 1 carboidrato com moderação','Restaurante: prato proteico + acompanhamentos','Frango assado + batata-doce + salada',620,46,ARRAY['casa','viagem','rapido']),
  (1,'snack','17:30'::TIME,'Fruta + 10 castanhas','Iogurte grego + mel','1 scoop whey + água',200,18,ARRAY['casa','viagem','rapido']),
  (1,'dinner','21:00'::TIME,'Omelete 3 ovos + salada + 1 col arroz — leve para fechar semana','Sopa proteica de lentilha + frango','Iogurte + whey — se apetite muito baixo (Mounjaro)',350,32,ARRAY['casa','viagem','rapido'])
) AS v(day_of_week, meal_type, meal_time, option_a, option_b, option_c, calories_est, protein_g, tags)
WHERE NOT EXISTS (SELECT 1 FROM meals);
