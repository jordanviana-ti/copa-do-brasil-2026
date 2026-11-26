# 🏆 Copa do Brasil 2026 | Projeto de Análise de Dados

**Simulação fictícia desenvolvida para fins de estudo e portfólio.** Os confrontos, resultados, estatísticas e premiações apresentados **não correspondem aos resultados oficiais da Copa do Brasil de 2026**.

Projeto de análise de dados de uma edição simulada da Copa do Brasil, desenvolvido com **SQLite, SQL e Microsoft Power BI**. O objetivo foi estruturar um banco relacional, explorar os dados por meio de consultas SQL e construir um relatório interativo com informações de clubes, jogos, classificação, jogadores e premiações.

## 📊 Visão geral do projeto

| Indicador | Total |
|---|---:|
| Clubes participantes | 16 |
| Jogadores cadastrados | 384 |
| Partidas simuladas | 29 |
| Gols registrados | 116 |
| Disputas decididas nos pênaltis | 2 |
| Tabelas no SQLite | 12 |
| Visualizações SQL (*views*) | 6 |

Na simulação, o **Cruzeiro é o campeão**, após vencer o Santos por **4 × 3** na final.

### 🏅 Premiações da competição

| Premiação | Destaque | Resultado |
|---|---|---|
| Artilheiro | **Kaio Jorge** (Cruzeiro) | 7 gols |
| Garçom (líder de assistências) | **Neymar Jr.** (Santos) | 7 assistências |
| Melhor goleiro | **Otávio** (Cruzeiro) | 38 defesas |
| Craque da Copa | **Matheus Pereira** (Cruzeiro) | 10 participações em gols |
| Revelação | **Kevin Viveros** (Athletico-PR) | 8 participações em gols |
| Melhor técnico | **Artur Jorge** (Cruzeiro) | Campeão |

## 🛠️ Tecnologias e competências

- **SQLite:** organização de dados em tabelas relacionais, chaves primárias e estrangeiras e validações de integridade.
- **SQL:** consultas com `JOIN`, agregações, subconsultas e criação de *views* para rankings e indicadores.
- **Power BI:** modelagem, medidas DAX, filtros dinâmicos, indicadores, gráficos, tabelas, mapa e páginas de *tooltip* personalizadas.
- **ODBC:** conexão entre o Power BI Desktop e o banco SQLite.

## 🖥️ Páginas do dashboard

### 1. Visão Geral

Indicadores da competição, histórico de campeões, distribuição dos gols por fase, informações da final e mapa dos estados participantes.

![Visão Geral](capturas/01_Visao_Geral.png)

### 2. Clubes

Seleção dinâmica de clubes, campanha na competição, elenco, destaques individuais e estádio associado ao clube selecionado.

![Clubes](capturas/02_Clubes.png)

### 3. Chaveamento

Visualização das oitavas de final até a decisão, com confrontos de ida e volta, placares agregados e disputas de pênaltis.

![Chaveamento](capturas/03_Chaveamento.png)

### 4. Estatísticas

Rankings de artilharia, assistências, defesas de goleiros, cartões amarelos e cartões vermelhos.

![Estatísticas](capturas/04_Estatisticas.png)

### 5. Destaques

Premiações individuais e seleção da competição organizada em formação **4-3-3**.

![Destaques](capturas/05_Destaques.png)

## 🔎 Funcionalidades interativas

O relatório também inclui três páginas auxiliares de *tooltip*, ocultas da navegação principal, que exibem informações contextuais ao passar o cursor sobre os visuais:

**Mapa dos estados:** mostra os clubes associados ao estado selecionado.

![Tooltip dos estados](capturas/06_Tooltip_Estados.png)

**Confrontos:** apresenta resultados de ida e volta, locais, datas e autores dos gols.

![Tooltip dos confrontos](capturas/07_Tooltip_Confrontos.png)

**Final:** reúne o placar da decisão, o campeão e os principais acontecimentos da partida.

![Tooltip da final](capturas/08_Tooltip_Final.png)

## 🗂️ Arquivos do repositório

```text
copa-do-brasil-2026/
├── README.md
├── Copa do Brasil 2026.pbix
├── copa_brasil_2026.db
├── estrutura_copa_brasil_2026.sql
├── capturas/
│   ├── 01_Visao_Geral.png
│   ├── 02_Clubes.png
│   ├── 03_Chaveamento.png
│   ├── 04_Estatisticas.png
│   ├── 05_Destaques.png
│   ├── 06_Tooltip_Estados.png
│   ├── 07_Tooltip_Confrontos.png
│   └── 08_Tooltip_Final.png
└── imagens/
    └── estadios/                 # Recursos de imagem já existentes no repositório
```

- **`.pbix`** — arquivo do relatório para abrir no Power BI Desktop.
- **`.db`** — banco SQLite com os dados fictícios.
- **`.sql`** — exportação da estrutura das tabelas, índices e visualizações SQL (sem inserir os registros; os dados estão no arquivo `.db`).
- **`capturas/`** — imagens das páginas e dos recursos interativos.

## ▶️ Como explorar e atualizar o projeto

1. Baixe o arquivo **`Copa do Brasil 2026.pbix`** e abra-o no **Power BI Desktop**. Os dados já importados ficam disponíveis no relatório salvo.
2. Para **atualizar a fonte de dados** em outro computador, instale um **driver ODBC SQLite3 de 64 bits** compatível com o Power BI Desktop.
3. No **Administrador de Fonte de Dados ODBC (64 bits)** do Windows, crie um **DSN de Sistema** com o nome exato **`Copa_Brasil_2026`**, usando o driver **SQLite3 ODBC Driver**.
4. No campo **Database Name**, selecione o arquivo `copa_brasil_2026.db` que você baixou. O caminho deve corresponder à localização do arquivo **no seu computador**.
5. Abra o Power BI e, se necessário, ajuste as **Configurações da fonte de dados** e atualize as consultas.

> **Observação:** o relatório também utiliza imagens de estádios hospedadas neste repositório. Essas imagens exigem conexão com a internet para carregar quando usadas por URL. Não altere seus caminhos sem atualizar as referências no relatório.

## 🧱 Estrutura do banco e consultas SQL

O banco contém 12 tabelas: `clubes`, `jogadores`, `confrontos`, `partidas`, `gols`, `participacoes`, `cartoes`, `desempenho_goleiros`, `desempenho_defensivo`, `disputas_penaltis`, `premiacoes` e `suspensoes`.

As seis visualizações são: `estatisticas_jogadores`, `ranking_artilheiros`, `ranking_assistencias`, `ranking_cartoes`, `ranking_defensores` e `ranking_goleiros`.

As views centralizam cálculos e rankings usados na análise, como contagens de gols e assistências por jogador, cartões e desempenho dos goleiros.

## ℹ️ Avisos

- **Projeto fictício e não oficial:** elaborado exclusivamente como exercício de análise de dados e visualização.
- **Marcas, escudos e imagens:** pertencem a seus respectivos titulares; sua inclusão tem caráter ilustrativo e não implica vínculo, patrocínio ou autorização oficial. A reutilização deve respeitar os direitos aplicáveis.
- **Reprodução:** a abertura do `.pbix` não exige a recriação manual do banco; a atualização da conexão ODBC em outra máquina depende da configuração local descrita acima.

---

**Projeto de portfólio | SQL • SQLite • Power BI**
