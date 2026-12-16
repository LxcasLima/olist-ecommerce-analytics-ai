# Arquitetura do Projeto | Project Architecture

[Português](#português) | [English](#english)

---

# Português

## 1. Visão Geral

O projeto Olist foi desenvolvido utilizando uma arquitetura de dados organizada em camadas, integrando processos de ETL, armazenamento relacional, transformação de dados e visualização analítica.

O objetivo dessa arquitetura é transformar dados brutos de um e-commerce em informações estruturadas, permitindo análises comerciais, executivas e logísticas por meio de dashboards interativos.

### Fluxo da arquitetura

```text
        BASES DE DADOS ORIGINAIS
             OLIST DATASET
                   |
                   v
          PYTHON + PANDAS
          Extração e ETL
                   |
                   v
              POSTGRESQL
                   |
          +--------+--------+
          |                 |
          v                 v
       STAGING           ANALYTICS
    Dados carregados   Views SQL e regras
    e organizados      de transformação
          |                 |
          +--------+--------+
                   |
                   v
             POWER BI
          Modelo de dados
          Fato + Dimensões
                   |
                   v
          MEDIDAS E INDICADORES
                  DAX
                   |
                   v
          DASHBOARDS INTERATIVOS
          Executivo | Comercial
                Logística
```

## 2. Camadas da Arquitetura

### 2.1. Origem dos Dados — Data Source

O projeto utiliza o conjunto de dados públicos da Olist, contendo informações relacionadas às operações de um e-commerce.

Entre as principais entidades utilizadas estão:

- Orders;
- Order Items;
- Customers;
- Products;
- Sellers;
- Payments;
- Reviews;
- Geolocation.

Os arquivos originais são utilizados como fonte para os processos de ingestão e transformação.

### 2.2. Processamento e ETL — Python

Python, com a biblioteca Pandas, foi utilizado para executar o processamento inicial dos dados.

Principais responsabilidades:

- Leitura dos arquivos de origem;
- Tratamento e preparação dos dados;
- Padronização de estruturas;
- Organização dos conjuntos de dados;
- Carga das informações no PostgreSQL.

Essa etapa estabelece uma estrutura organizada para as transformações posteriores.

### 2.3. Armazenamento — PostgreSQL

O PostgreSQL foi utilizado como banco de dados relacional para armazenar e organizar os dados processados.

O banco foi estruturado em dois schemas principais:

**Staging**

Camada responsável por armazenar os dados carregados e organizados a partir das fontes originais.

**Analytics**

Camada destinada à construção de consultas analíticas e views SQL, reunindo informações de diferentes tabelas para atender às necessidades do modelo de BI.

### 2.4. Transformação e Views SQL

A transformação analítica foi realizada utilizando SQL no PostgreSQL.

Foram desenvolvidas consultas envolvendo:

- JOINs entre diferentes entidades;
- Agregações;
- Tratamento de informações;
- Regras de negócio;
- Cálculos relacionados a indicadores operacionais;
- Organização dos dados para consumo pelo Power BI.

Uma das principais estruturas desenvolvidas foi a view:

`analytics.vw_sales_base_v2`

Essa view integra informações de pedidos, itens, produtos e clientes, consolidando os dados necessários para as análises comerciais e logísticas.

A view foi utilizada como fonte para a construção da tabela fato `f_base` no Power BI.

Essa abordagem centraliza parte da lógica de transformação no banco de dados, reduzindo a necessidade de replicar consultas complexas dentro do Power BI.

### 2.5. Modelagem Analítica — Power BI

O Power BI foi utilizado para construir o modelo dimensional e desenvolver os dashboards.

A tabela fato principal é:

**f_base**

Contém informações no nível de granularidade de item do pedido (order-item level), permitindo análises por produto, pedido, cliente, período e localização.

O modelo também utiliza dimensões para organizar os diferentes contextos analíticos:

- `d_calendario` — dimensão temporal;
- `d_state` — dimensão de estados;
- `d_city` — dimensão de cidades;
- `d_product` — dimensão de produtos.

Os relacionamentos entre a tabela fato e as dimensões permitem a aplicação de filtros e análises consistentes.

### 2.6. Camada de Indicadores — DAX

As medidas DAX foram desenvolvidas para calcular indicadores e métricas de negócio.

Entre as principais aplicações:

- Receita;
- Quantidade de pedidos;
- Ticket médio;
- Indicadores de entrega;
- Análise de desempenho comercial;
- Comparações temporais;
- Indicadores de SLA.

A utilização de medidas permite que os indicadores respondam dinamicamente aos filtros aplicados nos dashboards.

### 2.7. Camada de Apresentação — Dashboards

O projeto possui três páginas analíticas principais:

**Visão Executiva**

Apresenta os principais indicadores de desempenho do e-commerce, oferecendo uma visão consolidada da operação.

**Comercial**

Permite analisar o desempenho de vendas, comportamento da receita, distribuição geográfica e desempenho de produtos ao longo do tempo.

**Logística**

Concentra indicadores relacionados às entregas, cumprimento de prazos e desempenho operacional.

### 2.8. Desenvolvimento de Componentes HTML com IA

Durante o desenvolvimento visual dos dashboards, também foram utilizados Claude Code, engenharia de prompt e integração via MCP para auxiliar na criação de componentes HTML personalizados.

Essa abordagem foi utilizada para desenvolver cards e elementos visuais que complementam os recursos nativos do Power BI.

Os componentes HTML são integrados ao relatório por meio do visual HTML Content, utilizando medidas DAX para alimentar dinamicamente os elementos.

---

## 3. Tecnologias Utilizadas

| Tecnologia | Responsabilidade |
|---|---|
| Python | Processamento e ETL |
| Pandas | Manipulação e tratamento de dados |
| PostgreSQL | Armazenamento relacional |
| SQL | Transformação e consultas analíticas |
| Power BI | Modelagem e visualização |
| DAX | Indicadores e métricas |
| Power Query | Preparação e transformação de dados |
| Claude Code | Assistência no desenvolvimento de componentes |
| MCP | Integração de ferramentas no fluxo de desenvolvimento |
| HTML / CSS | Componentes visuais personalizados |
| Git / GitHub | Versionamento e documentação |

---

## 4. Decisões Arquiteturais

Algumas decisões foram adotadas durante o desenvolvimento:

1. Utilizar Python para o processamento inicial e a ingestão dos dados.
2. Centralizar as transformações analíticas no PostgreSQL sempre que apropriado.
3. Utilizar views SQL para preparar os dados consumidos pelo Power BI.
4. Adotar uma modelagem dimensional com uma tabela fato principal e dimensões.
5. Manter a granularidade de item do pedido na tabela `f_base`.
6. Utilizar medidas DAX para cálculos dinâmicos dos indicadores.
7. Separar a camada de dados da camada de apresentação.
8. Utilizar HTML e CSS para desenvolver elementos visuais personalizados.

---

## 5. Considerações sobre a Arquitetura

A arquitetura foi projetada para demonstrar a integração entre diferentes tecnologias utilizadas em projetos de Business Intelligence.

A separação entre processamento, armazenamento, transformação e visualização permite organizar as responsabilidades de cada ferramenta e facilita a manutenção e evolução do projeto.

---

# English

## 1. Overview

The Olist project was developed using a layered data architecture, integrating ETL processes, relational data storage, data transformation, and analytical visualization.

The main objective is to transform raw e-commerce data into structured information, enabling commercial, executive, and logistics analysis through interactive dashboards.

### Architecture Flow

```text
          RAW DATA SOURCES
             OLIST DATASET
                   |
                   v
          PYTHON + PANDAS
          Data Extraction & ETL
                   |
                   v
              POSTGRESQL
                   |
          +--------+--------+
          |                 |
          v                 v
       STAGING           ANALYTICS
     Loaded Data       SQL Views and
                       Transformations
          |                 |
          +--------+--------+
                   |
                   v
              POWER BI
            Data Model
          Fact + Dimensions
                   |
                   v
          MEASURES & METRICS
                  DAX
                   |
                   v
          INTERACTIVE DASHBOARDS
          Executive | Commercial
                 Logistics
```

## 2. Architecture Layers

### 2.1. Data Sources

The project uses Olist's public e-commerce dataset, containing information about different aspects of e-commerce operations.

Main entities include:

- Orders;
- Order Items;
- Customers;
- Products;
- Sellers;
- Payments;
- Reviews;
- Geolocation.

The original datasets serve as the input for the data ingestion and transformation processes.

### 2.2. Data Processing and ETL — Python

Python, using the Pandas library, was used for initial data processing.

Main responsibilities:

- Reading source files;
- Data preparation and cleaning;
- Data structure standardization;
- Dataset organization;
- Loading processed information into PostgreSQL.

### 2.3. Data Storage — PostgreSQL

PostgreSQL was selected as the relational database management system.

The database was organized into two main schemas:

**Staging**

Responsible for storing and organizing the data loaded from the original sources.

**Analytics**

Designed to contain analytical SQL queries and views, integrating information from different tables to support the BI data model.

### 2.4. Data Transformation and SQL Views

SQL transformations were performed in PostgreSQL.

The main operations included:

- JOIN operations;
- Data aggregations;
- Data treatment;
- Business rules;
- Operational metric calculations;
- Data preparation for Power BI.

One of the main structures developed was:

`analytics.vw_sales_base_v2`

This view integrates order, order-item, product, and customer information, consolidating the data required for commercial and logistics analysis.

The view was used as the source for the `f_base` fact table in Power BI.

This approach centralizes part of the transformation logic in the database, reducing the need to replicate complex queries inside Power BI.

### 2.5. Analytical Data Modeling — Power BI

Power BI was used to build the dimensional data model and develop the dashboards.

The main fact table is:

**f_base**

It contains data at the order-item level of granularity, enabling analysis by product, order, customer, date, and location.

The model also includes the following dimensions:

- `d_calendario` — date dimension;
- `d_state` — state dimension;
- `d_city` — city dimension;
- `d_product` — product dimension.

Relationships between the fact table and dimensions support consistent filtering and analytical operations.

### 2.6. Metrics Layer — DAX

DAX measures were developed to calculate business indicators and metrics.

Main applications include:

- Revenue;
- Order volume;
- Average order value;
- Delivery indicators;
- Commercial performance;
- Time-based comparisons;
- SLA indicators.

Measures dynamically respond to dashboard filters and user interactions.

### 2.7. Presentation Layer — Dashboards

The project contains three main analytical pages:

**Executive Overview**

Presents the main e-commerce performance indicators, providing a consolidated view of business operations.

**Commercial**

Enables analysis of sales performance, revenue behavior, geographic distribution, and product performance over time.

**Logistics**

Focuses on delivery indicators, on-time performance, and operational efficiency.

### 2.8. AI-Assisted HTML Component Development

Claude Code, prompt engineering, and MCP integration were also used during the dashboard development process to assist in creating custom HTML components.

This approach supported the development of customized cards and visual elements that complement Power BI's native features.

The HTML components are integrated into reports through the HTML Content visual, using DAX measures to dynamically populate the visual elements.

---

## 3. Technologies

| Technology | Responsibility |
|---|---|
| Python | Data processing and ETL |
| Pandas | Data manipulation and preparation |
| PostgreSQL | Relational data storage |
| SQL | Data transformation and analytical queries |
| Power BI | Data modeling and visualization |
| DAX | Business metrics and calculations |
| Power Query | Data preparation and transformation |
| Claude Code | AI-assisted component development |
| MCP | Tool integration in the development workflow |
| HTML / CSS | Custom visual components |
| Git / GitHub | Version control and documentation |

---

## 4. Architectural Decisions

The following architectural decisions were adopted:

1. Use Python for initial data processing and ingestion.
2. Centralize analytical transformations in PostgreSQL whenever appropriate.
3. Use SQL views to prepare data for Power BI consumption.
4. Adopt a dimensional model with one primary fact table and supporting dimensions.
5. Maintain order-item granularity in the `f_base` table.
6. Use DAX measures for dynamic business calculations.
7. Separate the data layer from the presentation layer.
8. Use HTML and CSS to develop customized visual components.

---

## 5. Architecture Considerations

The architecture was designed to demonstrate the integration of different technologies commonly used in Business Intelligence projects.

Separating data processing, storage, transformation, and visualization helps organize the responsibilities of each technology while supporting project maintenance and future improvements.

---

**Project:** Olist E-commerce Analytics  
**Architecture:** Python → PostgreSQL → Power BI  
**Documentation:** Portuguese / English