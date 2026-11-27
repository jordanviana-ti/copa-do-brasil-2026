--
-- Arquivo gerado com Letos v4.0.2 em Thu Nov 26 17:52:11 2026
--
-- Codificação de texto usada: UTF-8
--
PRAGMA foreign_keys = off;
BEGIN TRANSACTION;

-- Tabela: cartoes
CREATE TABLE IF NOT EXISTS cartoes (id INTEGER PRIMARY KEY, partida_id INTEGER NOT NULL REFERENCES partidas(id), jogador_id INTEGER NOT NULL REFERENCES jogadores(id), tipo TEXT NOT NULL CHECK(tipo IN ('Amarelo','Vermelho')), minuto INTEGER NOT NULL CHECK(minuto BETWEEN 1 AND 130));

-- Tabela: clubes
CREATE TABLE IF NOT EXISTS clubes (id INTEGER PRIMARY KEY, nome TEXT NOT NULL UNIQUE, tecnico TEXT NOT NULL, estadio TEXT);

-- Tabela: confrontos
CREATE TABLE IF NOT EXISTS confrontos (id INTEGER PRIMARY KEY, fase TEXT NOT NULL CHECK(fase IN ('Oitavas','Quartas','Semifinais','Final')), chave INTEGER NOT NULL, clube_a_id INTEGER REFERENCES clubes(id), clube_b_id INTEGER REFERENCES clubes(id), classificado_id INTEGER REFERENCES clubes(id));

-- Tabela: desempenho_defensivo
CREATE TABLE IF NOT EXISTS desempenho_defensivo (partida_id INTEGER NOT NULL REFERENCES partidas(id),jogador_id INTEGER NOT NULL REFERENCES jogadores(id),desarmes INTEGER NOT NULL,interceptacoes INTEGER NOT NULL,PRIMARY KEY(partida_id,jogador_id));

-- Tabela: desempenho_goleiros
CREATE TABLE IF NOT EXISTS desempenho_goleiros (partida_id INTEGER NOT NULL REFERENCES partidas(id),jogador_id INTEGER NOT NULL REFERENCES jogadores(id),defesas INTEGER NOT NULL CHECK(defesas>=0),gols_sofridos INTEGER NOT NULL CHECK(gols_sofridos>=0),jogo_sem_sofrer_gols INTEGER NOT NULL CHECK(jogo_sem_sofrer_gols IN(0,1)),PRIMARY KEY(partida_id,jogador_id));

-- Tabela: disputas_penaltis
CREATE TABLE IF NOT EXISTS disputas_penaltis (confronto_id INTEGER PRIMARY KEY REFERENCES confrontos(id), gols_clube_a INTEGER NOT NULL, gols_clube_b INTEGER NOT NULL, vencedor_id INTEGER NOT NULL REFERENCES clubes(id));

-- Tabela: gols
CREATE TABLE IF NOT EXISTS gols (id INTEGER PRIMARY KEY, partida_id INTEGER NOT NULL REFERENCES partidas(id), jogador_id INTEGER NOT NULL REFERENCES jogadores(id), assistente_id INTEGER REFERENCES jogadores(id), minuto INTEGER NOT NULL CHECK(minuto BETWEEN 1 AND 130), gol_contra INTEGER NOT NULL DEFAULT 0 CHECK(gol_contra IN (0,1)), CHECK(assistente_id IS NULL OR assistente_id <> jogador_id));

-- Tabela: jogadores
CREATE TABLE IF NOT EXISTS jogadores (id INTEGER PRIMARY KEY, clube_id INTEGER NOT NULL REFERENCES clubes(id), nome TEXT NOT NULL, numero INTEGER, posicao TEXT NOT NULL CHECK(posicao IN ('Goleiro','Zagueiro','Lateral','Meio-campista','Meia-atacante','Atacante')), UNIQUE(clube_id,nome));

-- Tabela: participacoes
CREATE TABLE IF NOT EXISTS participacoes (partida_id INTEGER NOT NULL REFERENCES partidas(id), jogador_id INTEGER NOT NULL REFERENCES jogadores(id), minutos_jogados INTEGER NOT NULL CHECK(minutos_jogados BETWEEN 1 AND 90), PRIMARY KEY(partida_id,jogador_id));

-- Tabela: partidas
CREATE TABLE IF NOT EXISTS partidas (id INTEGER PRIMARY KEY, confronto_id INTEGER NOT NULL REFERENCES confrontos(id), jogo INTEGER NOT NULL CHECK(jogo IN (1,2)), mandante_id INTEGER NOT NULL REFERENCES clubes(id), visitante_id INTEGER NOT NULL REFERENCES clubes(id), gols_mandante INTEGER NOT NULL DEFAULT 0, gols_visitante INTEGER NOT NULL DEFAULT 0, data TEXT, horario TEXT, estadio TEXT, cidade TEXT, estado TEXT, UNIQUE(confronto_id,jogo), CHECK(mandante_id <> visitante_id));

-- Tabela: premiacoes
CREATE TABLE IF NOT EXISTS premiacoes (id INTEGER PRIMARY KEY, categoria TEXT NOT NULL, jogador_id INTEGER REFERENCES jogadores(id), clube_id INTEGER REFERENCES clubes(id), tecnico TEXT, observacao TEXT);

-- Tabela: suspensoes
CREATE TABLE IF NOT EXISTS suspensoes (partida_id INTEGER NOT NULL REFERENCES partidas(id),jogador_id INTEGER NOT NULL REFERENCES jogadores(id),motivo TEXT NOT NULL,PRIMARY KEY(partida_id,jogador_id));

-- Visualizar: estatisticas_jogadores
CREATE VIEW IF NOT EXISTS estatisticas_jogadores as select j.id jogador_id,j.clube_id,c.nome clube,j.nome jogador,j.numero camisa,j.posicao,
 (select count(*) from participacoes p where p.jogador_id=j.id) partidas_disputadas,
 (select coalesce(sum(p.minutos_jogados),0) from participacoes p where p.jogador_id=j.id) minutos_jogados,
 (select count(*) from gols g where g.jogador_id=j.id and g.gol_contra=0) gols,
 (select count(*) from gols g where g.assistente_id=j.id) assistencias,
 (select count(*) from cartoes ca where ca.jogador_id=j.id and ca.tipo='Amarelo') cartoes_amarelos,
 (select count(*) from cartoes ca where ca.jogador_id=j.id and ca.tipo='Vermelho') cartoes_vermelhos,
 (select coalesce(sum(d.defesas),0) from desempenho_goleiros d where d.jogador_id=j.id) defesas,
 (select coalesce(sum(d.gols_sofridos),0) from desempenho_goleiros d where d.jogador_id=j.id) gols_sofridos,
 (select coalesce(sum(d.jogo_sem_sofrer_gols),0) from desempenho_goleiros d where d.jogador_id=j.id) jogos_sem_sofrer_gols
 from jogadores j join clubes c on c.id=j.clube_id;

-- Visualizar: ranking_artilheiros
CREATE VIEW IF NOT EXISTS ranking_artilheiros AS SELECT j.id,j.nome,c.nome AS clube,COUNT(g.id) AS gols FROM jogadores j JOIN clubes c ON c.id=j.clube_id LEFT JOIN gols g ON g.jogador_id=j.id AND g.gol_contra=0 GROUP BY j.id ORDER BY gols DESC,j.nome;

-- Visualizar: ranking_assistencias
CREATE VIEW IF NOT EXISTS ranking_assistencias AS SELECT j.id,j.nome,c.nome AS clube,COUNT(g.id) AS assistencias FROM jogadores j JOIN clubes c ON c.id=j.clube_id LEFT JOIN gols g ON g.assistente_id=j.id GROUP BY j.id ORDER BY assistencias DESC,j.nome;

-- Visualizar: ranking_cartoes
CREATE VIEW IF NOT EXISTS ranking_cartoes AS SELECT j.nome,c.nome clube,SUM(CASE WHEN ca.tipo='Amarelo' THEN 1 ELSE 0 END) amarelos,SUM(CASE WHEN ca.tipo='Vermelho' THEN 1 ELSE 0 END) vermelhos FROM cartoes ca JOIN jogadores j ON j.id=ca.jogador_id JOIN clubes c ON c.id=j.clube_id GROUP BY j.id ORDER BY amarelos DESC,vermelhos DESC;

-- Visualizar: ranking_defensores
CREATE VIEW IF NOT EXISTS ranking_defensores AS SELECT j.nome,c.nome clube,SUM(d.desarmes) desarmes,SUM(d.interceptacoes) interceptacoes FROM desempenho_defensivo d JOIN jogadores j ON j.id=d.jogador_id JOIN clubes c ON c.id=j.clube_id GROUP BY j.id ORDER BY desarmes+interceptacoes DESC;

-- Visualizar: ranking_goleiros
CREATE VIEW IF NOT EXISTS ranking_goleiros AS SELECT j.nome,c.nome clube,COUNT(*) jogos,SUM(d.defesas) defesas,SUM(d.gols_sofridos) gols_sofridos,SUM(d.jogo_sem_sofrer_gols) jogos_sem_sofrer FROM desempenho_goleiros d JOIN jogadores j ON j.id=d.jogador_id JOIN clubes c ON c.id=j.clube_id GROUP BY j.id ORDER BY jogos_sem_sofrer DESC,defesas DESC;

COMMIT TRANSACTION;
PRAGMA foreign_keys = on;
