# Modelagem de Dados | Data Modeling

[Português](#português) | [English](#english)

---

# Português

## 1. Visão Geral

A modelagem de dados do projeto Olist E-commerce Analytics foi desenvolvida no Power BI utilizando uma abordagem dimensional, com uma tabela fato principal e dimensões auxiliares.

O objetivo é organizar os dados transacionais em uma estrutura que permita análises comerciais, executivas e logísticas, mantendo consistência nos relacionamentos e nos cálculos dos indicadores.

O modelo foi estruturado considerando a granularidade dos dados e as necessidades analíticas dos dashboards.

## 2. Arquitetura do Modelo Dimensional

O modelo utiliza uma estrutura semelhante a um Star Schema (Esquema Estrela), na qual a tabela fato concentra os registros transacionais e as dimensões fornecem diferentes perspectivas de análise.

### Estrutura do modelo

```text
                 d_calendario
                      |
                      |
d_state ------ f_base ------ d_product
                      |
                      |
                   d_city
```

A tabela `f_base` funciona como núcleo do modelo, enquanto as dimensões permitem segmentar as informações por período, localização e produto.

## 3. Tabela Fato — f_base

A tabela `f_base` é a principal tabela transacional do modelo.

Sua origem é a view SQL:

`analytics.vw_sales_base_v2`

A view consolida informações de diferentes entidades do banco PostgreSQL e disponibiliza os dados para consumo no Power BI.

### 3.1. Granularidade

A granularidade definida é de item do pedido (Order Item Level).

Cada registro representa um item comercializado dentro de um pedido.

Essa definição é fundamental para evitar erros de agregação, especialmente em indicadores que utilizam valores de pedidos e clientes.

### 3.2. Responsabilidades

A tabela fato permite:

- Análise de receita;
- Quantificação de pedidos;
- Análise de produtos comercializados;
- Avaliação de desempenho por localização;
- Análise temporal;
- Construção de indicadores comerciais e logísticos.

### 3.3. Cuidados com a agregação

Como um pedido pode possuir vários itens, a quantidade de registros da `f_base` não representa diretamente a quantidade de pedidos.

Por isso:

- Receita por item pode ser agregada por soma;
- Pedidos devem ser contabilizados por identificadores distintos;
- Clientes devem ser contabilizados por identificadores distintos;
- Indicadores no nível do pedido precisam respeitar a granularidade da tabela.

## 4. Tabelas Dimensão

As dimensões fornecem contexto para os registros da tabela fato.

### 4.1. d_calendario

**Finalidade:** permitir análises temporais.

Utilizada para:

- Receita por período;
- Evolução mensal;
- Comparações entre períodos;
- Análise de tendências;
- Indicadores temporais.

### 4.2. d_state

**Finalidade:** permitir análises geográficas por estado.

Utilizada para:

- Distribuição de receita;
- Volume de pedidos por estado;
- Comparação de desempenho regional;
- Identificação de concentração geográfica.

### 4.3. d_city

**Finalidade:** permitir análises geográficas por cidade.

Utilizada para:

- Distribuição de clientes;
- Receita por município;
- Concentração de pedidos;
- Análises territoriais.

### 4.4. d_product

**Finalidade:** permitir análises relacionadas aos produtos.

Utilizada para:

- Receita por produto;
- Desempenho comercial;
- Comparação de produtos;
- Análise de categorias;
- Identificação de produtos com maior participação nas vendas.

## 5. Relacionamentos e Cardinalidade

Os relacionamentos conectam a tabela fato às dimensões, permitindo que os filtros sejam propagados pelo modelo.

A estrutura dimensional utiliza relacionamentos entre dimensões e tabela fato, respeitando a unicidade das chaves nas dimensões.

### Características esperadas

| Elemento | Característica |
|---|---|
| Tabela principal | f_base |
| Dimensões | d_calendario, d_state, d_city, d_product |
| Cardinalidade predominante | 1:N |
| Direção de filtro | Dimensão para fato |
| Estrutura | Modelo dimensional |

A direção de filtro foi planejada para manter um fluxo de filtragem simples e previsível.

A cardinalidade deve respeitar a unicidade das chaves utilizadas nas dimensões.

## 6. Granularidade e Integridade Analítica

A granularidade é uma das decisões mais importantes do modelo.

Como a tabela fato opera no nível de item do pedido, alguns indicadores exigem tratamentos específicos.

### Exemplos:

**Receita**

Pode ser calculada pela soma dos valores dos itens, considerando os critérios definidos para o indicador.

**Quantidade de pedidos**

Deve utilizar a contagem distinta dos identificadores de pedidos.

**Quantidade de clientes**

Deve utilizar a contagem distinta dos identificadores de clientes.

**Ticket médio**

Deve considerar a receita dividida pela quantidade de pedidos distintos, respeitando os filtros aplicados.

Esses cuidados evitam duplicidades e interpretações incorretas dos indicadores.

## 7. Benefícios da Modelagem

A estrutura adotada oferece benefícios importantes:

- Organização das entidades analíticas;
- Separação entre dados transacionais e dimensões;
- Facilidade na criação de medidas DAX;
- Flexibilidade para análises multidimensionais;
- Melhor organização dos filtros;
- Facilidade de manutenção e evolução;
- Reutilização das dimensões em diferentes análises.

## 8. Considerações Finais

A modelagem dimensional foi desenvolvida para oferecer uma estrutura analítica consistente e flexível.

A utilização de uma tabela fato principal, associada às dimensões de calendário, localização e produto, permite explorar diferentes perspectivas do negócio sem comprometer a consistência das métricas.

---

# English

## 1. Overview

The Olist E-commerce Analytics data model was developed in Power BI using a dimensional modeling approach, with one primary fact table and supporting dimensions.

The objective is to organize transactional data into a structure that supports commercial, executive, and logistics analysis while maintaining consistent relationships and metric calculations.

## 2. Dimensional Model Architecture

The model follows a structure similar to a Star Schema, where the fact table contains transactional records and dimensions provide different analytical perspectives.

### Model Structure

```text
                 d_calendario
                      |
                      |
d_state ------ f_base ------ d_product
                      |
                      |
                   d_city
```

The `f_base` table serves as the central component of the model, while dimensions enable analysis by date, location, and product.

## 3. Fact Table — f_base

The `f_base` table is the primary transactional table.

Its source is the SQL view:

`analytics.vw_sales_base_v2`

The view consolidates information from different PostgreSQL entities and provides the dataset consumed by Power BI.

### 3.1. Granularity

The table operates at the order-item level.

Each record represents an individual item within an order.

This definition is essential to prevent aggregation errors, especially in metrics involving orders and customers.

### 3.2. Responsibilities

The fact table supports:

- Revenue analysis;
- Order volume calculations;
- Product sales analysis;
- Geographic performance analysis;
- Time-based analysis;
- Commercial and logistics metrics.

### 3.3. Aggregation Considerations

Since an order may contain multiple items, the number of records in `f_base` does not directly represent the number of orders.

Therefore:

- Item revenue can be aggregated using SUM;
- Orders should be counted using distinct identifiers;
- Customers should be counted using distinct identifiers;
- Order-level metrics must account for fact table granularity.

## 4. Dimension Tables

Dimensions provide context for fact table records.

### 4.1. d_calendario

**Purpose:** Support time-based analysis.

Used for:

- Revenue by period;
- Monthly trends;
- Period comparisons;
- Trend analysis;
- Time-based metrics.

### 4.2. d_state

**Purpose:** Support geographic analysis by state.

Used for:

- Revenue distribution;
- Order volume by state;
- Regional performance comparisons;
- Geographic concentration analysis.

### 4.3. d_city

**Purpose:** Support geographic analysis by city.

Used for:

- Customer distribution;
- Revenue by city;
- Order concentration;
- Geographic analysis.

### 4.4. d_product

**Purpose:** Support product-related analysis.

Used for:

- Revenue by product;
- Commercial performance;
- Product comparisons;
- Category analysis;
- Identification of top-selling products.

## 5. Relationships and Cardinality

Relationships connect the fact table to dimensions, allowing filters to propagate throughout the model.

The dimensional structure uses relationships between dimensions and the fact table, ensuring unique keys within dimension tables.

### Expected Characteristics

| Element | Characteristic |
|---|---|
| Main table | f_base |
| Dimensions | d_calendario, d_state, d_city, d_product |
| Predominant cardinality | 1:N |
| Filter direction | Dimension to fact |
| Structure | Dimensional model |

Filter direction was designed to maintain a simple and predictable filtering flow.

Cardinality must respect the uniqueness of the keys used in dimension tables.

## 6. Granularity and Analytical Integrity

Granularity is one of the most important decisions in the data model.

Since the fact table operates at the order-item level, some metrics require specific calculation approaches.

### Examples

**Revenue**

Can be calculated by summing item values according to the metric's defined criteria.

**Order Count**

Should use distinct order identifiers.

**Customer Count**

Should use distinct customer identifiers.

**Average Order Value**

Should consider revenue divided by distinct orders, respecting the applied filters.

These practices prevent duplication and incorrect metric interpretation.

## 7. Modeling Benefits

The adopted structure provides several benefits:

- Organized analytical entities;
- Separation between transactional data and dimensions;
- Easier DAX measure development;
- Flexible multidimensional analysis;
- Improved filter organization;
- Easier maintenance and evolution;
- Reusable dimensions across different analyses.

## 8. Final Considerations

The dimensional model was designed to provide a consistent and flexible analytical structure.

Using one primary fact table connected to calendar, geographic, and product dimensions enables different business perspectives without compromising metric consistency.

---

**Project:** Olist E-commerce Analytics  
**Model:** Dimensional Data Model  
**Main Fact Table:** f_base  
**Source:** PostgreSQL View — analytics.vw_sales_base_v2  
**Documentation:** Portuguese / English