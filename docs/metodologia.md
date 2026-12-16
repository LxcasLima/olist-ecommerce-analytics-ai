# Metodologia do Projeto | Project Methodology

[Português](#português) | [English](#english)

---

# Português

## 1. Objetivo da Metodologia

Este documento apresenta os critérios técnicos e analíticos adotados no desenvolvimento do projeto Olist E-commerce Analytics.

A metodologia contempla as etapas de ingestão, tratamento, transformação, modelagem, validação e análise dos dados.

O objetivo é garantir consistência nas informações utilizadas pelos dashboards e transparência nas decisões tomadas durante o desenvolvimento.

## 2. Origem e Preparação dos Dados

O projeto utiliza o conjunto de dados público da Olist, composto por diferentes arquivos relacionados às operações de um e-commerce.

As principais entidades utilizadas foram:

- Pedidos;
- Itens dos pedidos;
- Clientes;
- Produtos;
- Vendedores;
- Pagamentos;
- Avaliações;
- Geolocalização.

### 2.1. Ingestão e preparação

A preparação inicial foi realizada utilizando Python e Pandas.

As principais atividades envolveram:

- Leitura dos arquivos originais;
- Verificação das estruturas;
- Tratamento inicial dos dados;
- Padronização de informações;
- Preparação dos arquivos para carregamento no PostgreSQL.

## 3. Transformação dos Dados com SQL

Após a ingestão, foram desenvolvidas consultas SQL no PostgreSQL para integrar e preparar os dados para análise.

As principais técnicas utilizadas foram:

| Técnica | Aplicação |
|---|---|
| INNER JOIN | Integração de entidades relacionadas |
| LEFT JOIN | Preservação de registros da tabela principal |
| GROUP BY | Agregação de informações |
| CASE WHEN | Criação de classificações e regras de negócio |
| CTEs | Organização de consultas complexas |
| Subqueries | Aplicação de análises comparativas |
| Window Functions | Cálculos analíticos por partições |
| Views | Organização e disponibilização de dados analíticos |

As transformações foram desenvolvidas considerando a granularidade necessária para cada análise.

## 4. Construção da Base Analítica

Uma das principais etapas foi a construção da view:

`analytics.vw_sales_base_v2`

A view foi desenvolvida para integrar informações de diferentes entidades e disponibilizar uma estrutura consolidada para o Power BI.

Ela foi utilizada como fonte para a tabela fato `f_base`.

### 4.1. Granularidade

A tabela `f_base` possui granularidade de item do pedido (order-item level).

Isso significa que cada registro representa um item comercializado dentro de um pedido.

Essa definição permite:

- Analisar receita por produto;
- Comparar categorias;
- Avaliar desempenho comercial;
- Analisar pedidos e clientes;
- Investigar padrões logísticos;
- Construir indicadores com diferentes níveis de agregação.

É importante considerar essa granularidade para evitar duplicidade de valores em métricas relacionadas a pedidos.

## 5. Modelagem de Dados

Foi adotada uma estrutura dimensional no Power BI, composta por uma tabela fato principal e dimensões auxiliares.

### 5.1. Tabela Fato

**f_base**

Concentra as informações transacionais utilizadas nas análises comerciais e logísticas.

### 5.2. Dimensões

| Dimensão | Finalidade |
|---|---|
| d_calendario | Análises temporais |
| d_state | Análises geográficas por estado |
| d_city | Análises geográficas por cidade |
| d_product | Análises por produto |

A modelagem permite segmentar os indicadores por diferentes perspectivas, mantendo uma estrutura organizada para os cálculos DAX.

## 6. Regras de Negócio e Critérios Analíticos

Durante o desenvolvimento, foram estabelecidos critérios para garantir consistência na interpretação dos indicadores.

### 6.1. Pedidos Entregues

As análises de desempenho relacionadas à conclusão da compra consideram o status `delivered` quando aplicável.

Pedidos cancelados ou em outros estados não devem ser tratados como vendas efetivamente entregues.

### 6.2. Receita

A receita comercial é analisada considerando o valor dos itens dos pedidos.

O frete deve ser tratado separadamente quando o indicador representar exclusivamente a receita dos produtos.

### 6.3. Ticket Médio

O ticket médio deve respeitar o nível de análise:

- Ticket médio por pedido: receita considerada dividida pela quantidade de pedidos distintos;
- Valor médio por item: receita considerada dividida pela quantidade de itens.

Essa distinção evita interpretar incorretamente a média de valores dos itens como ticket médio dos pedidos.

### 6.4. Análises Temporais

A dimensão calendário permite realizar comparações entre períodos, identificar tendências e observar variações no desempenho comercial e operacional.

### 6.5. Análises Geográficas

As análises geográficas utilizam as informações de localização associadas aos clientes e pedidos.

As dimensões de estado e cidade permitem avaliar a distribuição geográfica das operações.

## 7. Indicadores de Retenção e Recorrência

As análises de recorrência foram desenvolvidas considerando os clientes que realizaram mais de um pedido entregue.

### 7.1. Clientes Recorrentes

São classificados como recorrentes os clientes com mais de um pedido entregue.

### 7.2. Taxa de Recorrência

O indicador utiliza a seguinte fórmula:

**Taxa de Recorrência = Clientes Recorrentes / Clientes com Pedidos Entregues × 100**

O denominador considera os clientes com pelo menos um pedido entregue.

### 7.3. Receita Recorrente

Representa a participação da receita associada aos clientes recorrentes em relação à receita total considerada na análise.

### 7.4. Intervalo Médio entre Compras

Foi calculado considerando a diferença de tempo entre compras consecutivas de clientes recorrentes.

Clientes com pedidos registrados no mesmo instante foram tratados separadamente na interpretação da média, evitando distorções decorrentes de intervalos iguais a zero.

## 8. Validação e Qualidade dos Dados

A validação foi realizada durante as etapas de preparação, transformação e modelagem.

Entre os procedimentos utilizados:

- Verificação de registros duplicados;
- Conferência de contagens de registros;
- Verificação de chaves utilizadas nos relacionamentos;
- Análise de valores nulos;
- Comparação de resultados entre consultas SQL e indicadores;
- Verificação da consistência dos filtros e agregações.

### 8.1. Consistência da Granularidade

Foi necessário considerar a diferença entre a quantidade de pedidos e a quantidade de itens.

Como a tabela fato trabalha no nível de item do pedido, a contagem de registros não representa diretamente a quantidade de pedidos únicos.

Por esse motivo, indicadores de pedidos utilizam contagens distintas de identificadores de pedido quando necessário.

## 9. Ferramentas e Apoio de Inteligência Artificial

O desenvolvimento contou com o uso de ferramentas de inteligência artificial como apoio à produtividade e à construção dos componentes visuais.

Claude Code foi utilizado em conjunto com engenharia de prompt e integração via MCP para auxiliar na criação e refinamento de componentes HTML.

A utilização dessas ferramentas não substituiu a validação técnica. Os resultados foram avaliados e ajustados conforme as necessidades do projeto.

## 10. Considerações Finais

A metodologia adotada busca garantir que os indicadores apresentados nos dashboards sejam construídos sobre critérios consistentes e dados estruturados.

A combinação de Python, SQL, PostgreSQL e Power BI permite demonstrar um fluxo de trabalho de Business Intelligence que contempla desde a preparação dos dados até a entrega de informações para tomada de decisão.

---

# English

## 1. Methodology Objective

This document describes the technical and analytical criteria adopted during the development of the Olist E-commerce Analytics project.

The methodology covers data ingestion, preparation, transformation, modeling, validation, and analysis.

Its purpose is to ensure consistency across dashboard metrics and transparency regarding the technical decisions made throughout the project.

## 2. Data Sources and Preparation

The project uses Olist's public dataset, which contains different entities related to e-commerce operations.

The main entities include:

- Orders;
- Order Items;
- Customers;
- Products;
- Sellers;
- Payments;
- Reviews;
- Geolocation.

### 2.1. Data Ingestion and Preparation

Initial data preparation was performed using Python and Pandas.

Main activities included:

- Reading source files;
- Inspecting data structures;
- Initial data cleaning;
- Standardizing information;
- Preparing datasets for PostgreSQL ingestion.

## 3. Data Transformation with SQL

After ingestion, SQL queries were developed in PostgreSQL to integrate and prepare the data for analysis.

The main techniques included:

| Technique | Application |
|---|---|
| INNER JOIN | Integration of related entities |
| LEFT JOIN | Preserving records from the primary table |
| GROUP BY | Data aggregation |
| CASE WHEN | Business rules and classifications |
| CTEs | Organizing complex queries |
| Subqueries | Comparative analysis |
| Window Functions | Partition-based analytical calculations |
| Views | Organizing analytical datasets |

Transformations were designed according to the required analytical granularity.

## 4. Analytical Dataset Construction

One of the main development steps was creating the view:

`analytics.vw_sales_base_v2`

The view integrates information from different entities and provides a consolidated structure for Power BI.

It was used as the source for the `f_base` fact table.

### 4.1. Data Granularity

The `f_base` table operates at the order-item level.

Each record represents an individual item within an order.

This structure enables:

- Revenue analysis by product;
- Category comparisons;
- Commercial performance analysis;
- Order and customer analysis;
- Logistics investigations;
- Metrics at different aggregation levels.

This granularity must be considered to prevent duplicated values in order-level metrics.

## 5. Data Modeling

A dimensional structure was adopted in Power BI, consisting of one primary fact table and supporting dimensions.

### 5.1. Fact Table

**f_base**

Contains transactional information used for commercial and logistics analysis.

### 5.2. Dimensions

| Dimension | Purpose |
|---|---|
| d_calendario | Time-based analysis |
| d_state | Geographic analysis by state |
| d_city | Geographic analysis by city |
| d_product | Product-level analysis |

The model supports different analytical perspectives while maintaining an organized structure for DAX calculations.

## 6. Business Rules and Analytical Criteria

Business rules and analytical criteria were established to ensure consistent interpretation of metrics.

### 6.1. Delivered Orders

Performance analyses related to completed purchases consider the `delivered` status whenever applicable.

Canceled orders and orders with other statuses should not be treated as successfully delivered sales.

### 6.2. Revenue

Commercial revenue is analyzed based on order-item values.

Freight should be handled separately whenever the metric represents product revenue only.

### 6.3. Average Order Value

The calculation must respect the analytical level:

- Average order value: relevant revenue divided by distinct orders;
- Average item value: relevant revenue divided by the number of items.

This distinction prevents item-level averages from being incorrectly interpreted as order-level metrics.

### 6.4. Time-Based Analysis

The calendar dimension supports period comparisons, trend identification, and analysis of commercial and operational performance.

### 6.5. Geographic Analysis

Geographic analysis uses customer and order location information.

State and city dimensions support the evaluation of the geographic distribution of operations.

## 7. Retention and Repeat Purchase Metrics

Repeat purchase analysis was developed using customers who placed more than one delivered order.

### 7.1. Repeat Customers

Customers are classified as repeat customers when they have more than one delivered order.

### 7.2. Repeat Customer Rate

The metric follows this formula:

**Repeat Customer Rate = Repeat Customers / Customers with Delivered Orders × 100**

The denominator includes customers with at least one delivered order.

### 7.3. Repeat Revenue

Represents the share of revenue associated with repeat customers relative to the total revenue considered in the analysis.

### 7.4. Average Time Between Purchases

Calculated using the time difference between consecutive purchases made by repeat customers.

Customers with purchases recorded at the same timestamp were treated separately when interpreting the average, avoiding distortions caused by zero-length intervals.

## 8. Data Quality and Validation

Validation was performed throughout data preparation, transformation, and modeling.

The main procedures included:

- Duplicate record checks;
- Record count verification;
- Relationship key validation;
- Null value analysis;
- Comparison between SQL query results and analytical metrics;
- Filter and aggregation consistency checks.

### 8.1. Granularity Consistency

The difference between the number of orders and the number of order items was considered throughout the project.

Since the fact table operates at the order-item level, its record count does not directly represent the number of unique orders.

Therefore, order-related metrics use distinct order identifiers whenever necessary.

## 9. Artificial Intelligence Tools

AI tools were used to support productivity and visual component development.

Claude Code was combined with prompt engineering and MCP integration to assist in creating and refining HTML components.

These tools did not replace technical validation. Generated results were reviewed and adjusted according to project requirements.

## 10. Final Considerations

The adopted methodology aims to ensure that dashboard metrics are built on consistent criteria and structured data.

Combining Python, SQL, PostgreSQL, and Power BI demonstrates a Business Intelligence workflow covering the entire process, from data preparation to decision-support information delivery.

---

**Project:** Olist E-commerce Analytics  
**Methodology:** Data Preparation, Transformation, Modeling and Validation  
**Documentation:** Portuguese / English