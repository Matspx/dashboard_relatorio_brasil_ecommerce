# 📊 Análise de Dados - E-commerce Olist

Projeto de análise de dados desenvolvido utilizando o dataset público da **Olist**, com foco em todo o processo de Business Intelligence: tratamento de dados, modelagem, consultas SQL e construção de dashboards no Power BI.

O objetivo do projeto é transformar dados brutos em informações estratégicas por meio de uma pipeline completa de análise de dados.

---

# Tecnologias Utilizadas

- Python
- Pandas
- SQLite
- SQL
- Power BI
- DAX

---

# Pipeline do Projeto

## 1. Análise Exploratória (EDA)

Realização da análise inicial dos dados para:

- identificação das tabelas;
- validação das chaves de relacionamento;
- análise de qualidade dos dados;
- identificação de valores nulos;
- identificação de inconsistências;
- definição das regras de tratamento.

- Efetuado em src/analysis/analise.ipynb

---

## 2. Tratamento dos Dados

Todo o processo de ETL foi desenvolvido utilizando **Pandas**.

Principais transformações:

- Conversão das colunas de data para `datetime`;
- Tratamento de valores nulos;
- Remoção de registros inconsistentes;
- Padronização dos tipos de dados;
- Criação de colunas auxiliares para análises logísticas.

Entre elas:

- Tempo de entrega;
- Tempo de entrega em minutos;
- Entregue no prazo;
- Faixa de tempo de entrega.

- Efetuado em src/data_processing/processamento.ipynb
---

## 3. Banco de Dados

Após o tratamento, os dados foram carregados para um banco **SQLite**, utilizado posteriormente como fonte de dados do Power BI.

Também foram realizados testes SQL para validar:

- relacionamentos;
- quantidade de registros;
- consistência dos dados;
- consultas analíticas.

- Gerado em src/data_generation/gerador_db.py, em database/database.db
---

## 4. Modelagem no Power BI

Foi desenvolvido um modelo relacional contendo:

- Calendário
- Clientes
- Pedidos
- Itens do Pedido
- Produtos
- Estados
- Tabelas auxiliares para análises de clientes

Também foram desenvolvidas medidas DAX para cálculo dos principais indicadores do negócio.

---

## 📄 Dashboard 

[Visualizar Dashboard (PDF)](docs/dashboard.pdf)

O dashboard foi dividido em três páginas.

## 📈 Página 1 - Visão Geral de Vendas

![Dashboard Vendas](assets/dashboard_vendas.png)

Indicadores principais:

- Receita Total
- Quantidade de Pedidos
- Ticket Médio
- Quantidade de Clientes

Visualizações:

- Receita por mês
- Receita por estado
- Top 10 categorias
- Top 10 produtos

---

## 👥 Página 2 - Visão de Clientes

![Dashboard Clientes](assets/dashboard_clientes.png)

Indicadores:

- Clientes recorrentes
- Clientes de compra única

Visualizações:

- Receita por cliente
- Ticket médio por estado
- Distribuição geográfica dos clientes

---

## 🚚 Página 3 - Visão Logística

![Dashboard Logística](assets/dashboard_logistica.png)

Indicadores:

- Tempo médio de despacho
- Tempo médio de entrega
- Percentual de entregas no prazo
- Total de entregas

Visualizações:

- Evolução do tempo médio de entrega
- Distribuição por faixa de tempo de entrega
- Tempo médio por estado

---

# Principais KPIs

## Vendas

- Receita Total
- Ticket Médio
- Receita por Categoria
- Receita por Produto
- Receita por Estado

## Clientes

- Clientes Recorrentes
- Clientes de Compra Única
- Receita por Cliente
- Ticket Médio por Estado

## Logística

- Tempo Médio de Despacho
- Tempo Médio de Entrega
- Percentual de Entregas no Prazo
- Total de Entregas
- Distribuição do Tempo de Entrega

---

# Aprendizados

Durante o desenvolvimento deste projeto foram aplicados conhecimentos em:

- Limpeza e tratamento de dados com Pandas;
- Modelagem relacional;
- SQL para validação e consultas analíticas;
- Construção de indicadores utilizando DAX;
- Desenvolvimento de dashboards interativos no Power BI;
- Análise exploratória de dados (EDA);
- Storytelling com dados.

---

# Fonte dos Dados

Dataset público disponibilizado pela **Olist** no Kaggle.

