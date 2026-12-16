# Resultados e Descobertas | Results and Findings

[Português](#português) | [English](#english)

---

# Português

## 1. Visão Geral dos Resultados

Este documento apresenta os principais resultados quantitativos e descobertas identificados durante o desenvolvimento do projeto Olist E-commerce Analytics.

As análises foram realizadas utilizando Python, PostgreSQL, SQL e Power BI, considerando informações comerciais, transacionais e operacionais do conjunto de dados público da Olist.

O objetivo é apresentar os resultados obtidos e demonstrar como a análise de dados pode revelar padrões relevantes para a compreensão de uma operação de e-commerce.

## 2. Dimensão dos Dados

Durante a preparação e exploração dos dados, foram identificados os seguintes volumes:

| Entidade | Registros |
|---|---:|
| Customers | 99.441 |
| Orders | 99.441 |
| Order Items | 112.650 |
| Payments | 103.886 |
| Reviews | 99.224 |
| Products | 32.951 |
| Sellers | 3.095 |
| Geolocation | 1.000.163 |

Os volumes demonstram a diversidade e a dimensão das informações utilizadas na construção do projeto.

A tabela fato `f_base` possui 112.650 registros, com 98.666 pedidos distintos identificados nessa estrutura.

## 3. Resultados Operacionais

### 3.1. Pedidos Entregues

Foram identificados:

- **96.478 pedidos entregues**;
- **93.358 clientes com pelo menos um pedido entregue**.

Esses indicadores foram utilizados como referência para as análises relacionadas ao desempenho das entregas e ao comportamento dos clientes.

### 3.2. Análise de Recorrência

A análise de recorrência identificou 2.801 clientes que realizaram mais de um pedido entregue.

| Indicador | Resultado |
|---|---:|
| Clientes com pedidos entregues | 93.358 |
| Clientes recorrentes | 2.801 |
| Taxa de recorrência | 3,00% |

A taxa de recorrência foi calculada utilizando como denominador os clientes com pelo menos um pedido entregue.

**Fórmula:**

Taxa de Recorrência = (Clientes Recorrentes / Clientes com Pedidos Entregues) × 100

Resultado:

2.801 / 93.358 × 100 ≈ 3,00%

Esse resultado indica que aproximadamente 3% dos clientes com pedidos entregues realizaram mais de uma compra entregue no período analisado.

## 4. Participação da Receita Recorrente

A análise identificou que os clientes recorrentes representaram aproximadamente **5,51% da receita considerada no estudo**.

Esse indicador permite avaliar a participação comercial dos clientes que realizaram compras repetidas.

A participação da receita recorrente foi calculada considerando a receita associada aos clientes recorrentes em relação à receita total utilizada na análise.

O resultado demonstra que a contribuição desses clientes em receita é superior à sua participação na quantidade de clientes.

## 5. Intervalo entre Compras

Também foi realizada uma análise do intervalo de tempo entre compras consecutivas dos clientes recorrentes.

O intervalo médio identificado foi de aproximadamente **89,25 dias**.

Na interpretação desse indicador, foram tratados separadamente 236 clientes recorrentes que apresentavam compras registradas no mesmo instante, evitando que intervalos iguais a zero distorcessem a média.

Esse resultado permite investigar o comportamento temporal de recompra dos clientes identificados como recorrentes.

## 6. Descobertas sobre os Dados Geográficos

Durante a exploração das informações geográficas, foram identificadas características importantes:

- 4.110 nomes distintos de cidades;
- 4.300 combinações distintas de cidade e estado;
- 190 nomes de cidades associados a mais de um estado;
- 118 clientes associados a múltiplas cidades;
- 37 clientes associados a mais de um estado.

Essas descobertas demonstram a importância de considerar o estado junto ao nome da cidade nas análises geográficas.

A utilização isolada do nome do município poderia gerar agrupamentos incorretos, reunindo localidades diferentes que compartilham a mesma denominação.

## 7. Principais Descobertas Analíticas

A partir das análises desenvolvidas, destacam-se as seguintes descobertas:

### 7.1. Recorrência de Clientes

A taxa de recorrência de aproximadamente 3% evidencia uma baixa participação de clientes com mais de um pedido entregue dentro do critério adotado.

Esse resultado representa uma oportunidade de investigação sobre retenção, experiência de compra e estratégias de relacionamento com clientes.

### 7.2. Participação na Receita

Embora os clientes recorrentes representem aproximadamente 3% dos clientes com pedidos entregues, sua participação na receita analisada corresponde a 5,51%.

Isso demonstra uma diferença entre participação na base de clientes e contribuição para a receita.

### 7.3. Comportamento de Recompra

O intervalo médio de 89,25 dias oferece uma referência inicial para investigar o tempo entre compras consecutivas.

Esse indicador pode contribuir para futuras análises de comportamento e segmentação de clientes.

### 7.4. Qualidade dos Dados Geográficos

A existência de cidades com nomes repetidos em diferentes estados reforça a necessidade de utilizar identificadores geográficos compostos e critérios adequados de relacionamento.

## 8. Considerações sobre os Resultados

Os resultados apresentados representam os dados e critérios utilizados durante o desenvolvimento do projeto.

É importante considerar algumas limitações:

- Os resultados refletem o período histórico disponível no dataset;
- A recorrência considera exclusivamente pedidos entregues;
- A taxa de recorrência depende da definição adotada para cliente recorrente;
- A média de intervalo entre compras desconsidera os casos tratados separadamente por apresentarem o mesmo instante de registro;
- Os indicadores não representam necessariamente o comportamento atual do mercado de e-commerce.

As descobertas devem ser interpretadas considerando essas condições.

## 9. Conclusão dos Resultados

O projeto permitiu identificar padrões relacionados ao comportamento de recompra, à participação da receita recorrente, ao desempenho das entregas e à qualidade das informações geográficas.

A combinação de SQL, Python e Power BI possibilitou transformar um conjunto de dados transacionais em indicadores e descobertas que podem apoiar investigações e decisões de negócio.

---

# English

## 1. Results Overview

This document presents the main quantitative results and findings identified during the development of the Olist E-commerce Analytics project.

The analyses were performed using Python, PostgreSQL, SQL, and Power BI, considering commercial, transactional, and operational information from Olist's public dataset.

The objective is to present the findings and demonstrate how data analysis can reveal relevant patterns in e-commerce operations.

## 2. Dataset Size

During data preparation and exploration, the following record volumes were identified:

| Entity | Records |
|---|---:|
| Customers | 99,441 |
| Orders | 99,441 |
| Order Items | 112,650 |
| Payments | 103,886 |
| Reviews | 99,224 |
| Products | 32,951 |
| Sellers | 3,095 |
| Geolocation | 1,000,163 |

These figures demonstrate the diversity and scale of the information used in the project.

The `f_base` fact table contains 112,650 records, with 98,666 distinct orders identified in this structure.

## 3. Operational Results

### 3.1. Delivered Orders

The analysis identified:

- **96,478 delivered orders**;
- **93,358 customers with at least one delivered order**.

These indicators were used as a reference for delivery performance and customer behavior analysis.

### 3.2. Repeat Purchase Analysis

The analysis identified 2,801 customers who placed more than one delivered order.

| Metric | Result |
|---|---:|
| Customers with delivered orders | 93,358 |
| Repeat customers | 2,801 |
| Repeat customer rate | 3.00% |

The repeat customer rate uses customers with at least one delivered order as its denominator.

**Formula:**

Repeat Customer Rate = (Repeat Customers / Customers with Delivered Orders) × 100

Result:

2,801 / 93,358 × 100 ≈ 3.00%

This result indicates that approximately 3% of customers with delivered orders made more than one delivered purchase during the analyzed period.

## 4. Repeat Revenue Contribution

The analysis identified that repeat customers accounted for approximately **5.51% of the revenue considered in the study**.

This metric evaluates the commercial contribution of customers who made repeat purchases.

Repeat revenue contribution was calculated by comparing revenue associated with repeat customers against the total revenue considered in the analysis.

The result indicates that their revenue contribution is higher than their share of the customer base.

## 5. Time Between Purchases

An analysis was also conducted to investigate the time between consecutive purchases made by repeat customers.

The identified average interval was approximately **89.25 days**.

During the interpretation of this metric, 236 repeat customers with purchases recorded at the same timestamp were treated separately, preventing zero-length intervals from distorting the average.

This result provides an initial reference for investigating repeat purchase behavior over time.

## 6. Geographic Data Findings

During geographic data exploration, the following characteristics were identified:

- 4,110 distinct city names;
- 4,300 distinct city-and-state combinations;
- 190 city names associated with more than one state;
- 118 customers associated with multiple cities;
- 37 customers associated with more than one state.

These findings demonstrate the importance of considering state information alongside city names in geographic analysis.

Using city names alone could result in incorrect groupings by combining different locations with identical names.

## 7. Main Analytical Findings

The following findings stand out from the analyses:

### 7.1. Customer Recurrence

The repeat customer rate of approximately 3% indicates a relatively low share of customers with more than one delivered order under the adopted criteria.

This finding provides an opportunity to investigate customer retention, purchasing experience, and relationship strategies.

### 7.2. Revenue Contribution

Although repeat customers represent approximately 3% of customers with delivered orders, they account for 5.51% of the revenue considered in the analysis.

This highlights the difference between customer base participation and revenue contribution.

### 7.3. Repeat Purchase Behavior

The average interval of 89.25 days provides an initial reference for investigating the time between consecutive purchases.

This metric can support future customer behavior and segmentation analyses.

### 7.4. Geographic Data Quality

The existence of city names repeated across different states reinforces the importance of using appropriate geographic identifiers and relationship criteria.

## 8. Results Considerations

The presented results reflect the dataset and analytical criteria adopted during the project.

Some limitations should be considered:

- Results reflect the historical period available in the dataset;
- Repeat purchase analysis considers delivered orders only;
- The repeat customer rate depends on the adopted customer classification criteria;
- The average purchase interval excludes cases treated separately due to identical purchase timestamps;
- The indicators do not necessarily represent current e-commerce market behavior.

Findings should be interpreted within these conditions.

## 9. Results Conclusion

The project identified patterns related to repeat purchase behavior, repeat revenue contribution, delivery performance, and geographic data quality.

Combining SQL, Python, and Power BI enabled the transformation of transactional datasets into meaningful indicators and findings that can support further business investigations and decisions.

---

**Project:** Olist E-commerce Analytics  
**Focus:** Quantitative Results and Business Findings  
**Technologies:** Python, PostgreSQL, SQL and Power BI  
**Documentation:** Portuguese / English