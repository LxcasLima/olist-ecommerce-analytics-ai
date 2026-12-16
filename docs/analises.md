# Análises de Negócio | Business Analysis

[Português](#português) | [English](#english)

---

# Português

## 1. Objetivo das Análises

Este documento apresenta as principais análises desenvolvidas no projeto **Olist E-commerce Analytics**, demonstrando como dados transacionais podem ser transformados em informações relevantes para o acompanhamento e a tomada de decisões de negócio.

O trabalho foi organizado em três perspectivas analíticas:

- **Visão Executiva:** acompanhamento consolidado do desempenho do negócio.
- **Análise Comercial:** investigação do comportamento das vendas e do desempenho dos produtos.
- **Análise Logística:** monitoramento das entregas e da eficiência operacional.

Cada perspectiva foi desenvolvida para responder a diferentes necessidades gerenciais e operacionais, permitindo explorar os dados sob diferentes ângulos.

## 2. Visão Executiva

A página executiva apresenta uma visão consolidada do desempenho do e-commerce, reunindo indicadores comerciais e operacionais em uma interface de acompanhamento gerencial.

### 2.1. Objetivos

- Acompanhar o desempenho geral do negócio;
- Monitorar indicadores relevantes da operação;
- Identificar tendências e variações de desempenho;
- Facilitar a interpretação dos resultados;
- Apoiar a identificação de pontos que exigem investigação.

### 2.2. Perspectivas de análise

A visão executiva permite acompanhar os principais resultados de forma consolidada, reduzindo a necessidade de consultar individualmente diferentes conjuntos de informações.

A utilização de indicadores e elementos visuais facilita a identificação de variações e permite direcionar análises mais detalhadas nas páginas Comercial e Logística.

### 2.3. Interpretação para o negócio

A visão executiva funciona como ponto de partida para o acompanhamento da operação. Seus indicadores permitem identificar situações relevantes e direcionar a investigação para dimensões específicas, como produtos, localidades e desempenho das entregas.

## 3. Análise Comercial

A página comercial foi desenvolvida para investigar o comportamento das vendas, a distribuição geográfica dos pedidos e o desempenho dos produtos ao longo do tempo.

### 3.1. Desempenho Comercial

A análise comercial permite acompanhar a evolução das vendas e investigar variações no desempenho do e-commerce.

As principais perspectivas consideradas são:

- Evolução da receita;
- Volume de pedidos;
- Desempenho dos produtos;
- Distribuição geográfica das vendas;
- Comparação entre períodos.

A análise conjunta dessas informações permite observar não apenas o resultado consolidado, mas também os fatores que contribuem para sua composição.

### 3.2. Distribuição Geográfica das Vendas

A análise por estado permite investigar a distribuição geográfica das vendas e identificar diferenças de desempenho entre localidades.

Essa perspectiva possibilita:

- Identificar estados com maior participação nas vendas;
- Comparar o desempenho comercial entre estados;
- Observar a concentração geográfica dos pedidos;
- Investigar possíveis oportunidades de expansão comercial.

**Interpretação para o negócio:** a distribuição geográfica permite compreender onde a operação possui maior presença comercial. Essas informações podem apoiar decisões relacionadas à expansão, ao planejamento comercial e à avaliação de oportunidades regionais.

A identificação de estados com maior participação não representa, isoladamente, maior rentabilidade ou potencial de mercado. Essas conclusões exigiriam análises adicionais de custos, margem e contexto regional.

### 3.3. Desempenho dos Produtos ao Longo do Tempo

Foi desenvolvida uma matriz de produtos por mês para investigar o comportamento comercial dos produtos ao longo dos períodos.

A visualização permite analisar:

- Evolução das vendas por produto;
- Variações mensais;
- Possíveis padrões de sazonalidade;
- Produtos com maior contribuição para a receita;
- Mudanças no comportamento das vendas.

A matriz temporal facilita a comparação entre produtos e períodos, permitindo identificar padrões que poderiam não ser evidentes em indicadores consolidados.

**Interpretação para o negócio:** a análise pode apoiar o planejamento comercial, a priorização de produtos e a investigação de variações na demanda.

É importante considerar que a identificação de padrões sazonais exige cautela: variações observadas no histórico não comprovam, por si só, que determinado comportamento se repetirá em períodos futuros.

### 3.4. Análise da Taxa de Recompra ao Longo do Tempo

Foi realizada uma análise mensal da taxa de recompra para investigar o comportamento dos clientes ao longo do período selecionado.

A análise considerou a janela de março a agosto de 2018 (2018-03 a 2018-08), apresentando uma média mensal de recompra de **2,55%**.

**Interpretação para o negócio:** o resultado indica que, na janela analisada, a taxa mensal de recompra apresentou uma média de 2,55%. Esse indicador permite acompanhar o comportamento de recompra ao longo do tempo e investigar possíveis oportunidades de relacionamento e retenção de clientes.

A média mensal do período deve ser diferenciada da taxa geral de recompra de 3,00%, calculada considerando a base de clientes com pedidos entregues. Os dois indicadores possuem recortes de análise distintos e não devem ser comparados sem considerar suas respectivas regras de cálculo.

### 3.5. Resultados e Aplicações

As análises comerciais estruturam informações que podem apoiar decisões relacionadas a:

- Planejamento de vendas;
- Priorização de produtos;
- Identificação de diferenças regionais;
- Acompanhamento de tendências;
- Investigação de variações de receita e volume de pedidos;
- Monitoramento da recompra de clientes.

Os resultados devem ser interpretados considerando o período selecionado, os filtros aplicados e a granularidade dos dados.

## 4. Análise Logística

A página logística foi desenvolvida para acompanhar o desempenho das entregas e investigar aspectos relacionados à eficiência operacional.

### 4.1. Objetivos

- Monitorar o desempenho das entregas;
- Acompanhar o cumprimento dos prazos;
- Identificar possíveis desvios operacionais;
- Avaliar o comportamento das entregas ao longo do tempo;
- Apoiar a identificação de oportunidades de melhoria.

### 4.2. Indicadores e Perspectivas

A análise utiliza informações relacionadas aos pedidos e às entregas para investigar o desempenho operacional.

Entre as perspectivas consideradas estão:

- Situação dos pedidos;
- Cumprimento dos prazos de entrega;
- Diferença entre a data estimada e a data efetiva de entrega;
- Comportamento das entregas ao longo do tempo;
- Percentual de pedidos entregues fora do prazo por estado.

A comparação entre a data estimada e a data efetiva permite classificar o comportamento das entregas em relação ao prazo previsto.

### 4.3. Entregas Fora do Prazo por Estado

A análise geográfica do percentual de entregas fora do prazo permite identificar diferenças no desempenho logístico entre os estados.

Entre os estados apresentados na visualização, destacam-se:

| Estado | Entregas fora do prazo |
|---|---:|
| AL | 21,37% |
| MA | 17,63% |
| SE | 15,32% |
| PI | 13,86% |
| CE | 13,59% |
| RR | 12,82% |
| BA | 12,16% |
| RJ | 12,14% |
| PA | 11,30% |
| ES | 10,62% |
| PB | 10,61% |
| TO | 9,96% |
| MS | 9,68% |

**Interpretação para o negócio:** entre os estados visíveis na visualização, Alagoas apresenta o maior percentual de entregas fora do prazo, com 21,37%, seguido pelo Maranhão, com 17,63%.

Esses resultados permitem identificar localidades que merecem uma investigação mais aprofundada sobre o desempenho das entregas.

A análise pode apoiar a identificação de possíveis diferenças regionais, o monitoramento da eficiência logística e a investigação de oportunidades de melhoria.

*Observação: os percentuais apresentados correspondem aos estados visíveis na captura do dashboard e não representam necessariamente o ranking completo.*

### 4.4. Interpretação para o Negócio

O acompanhamento dos prazos permite identificar situações que merecem investigação, como atrasos recorrentes ou variações no desempenho das entregas.

A eficiência logística influencia a experiência do consumidor e a percepção de qualidade do serviço. Por isso, o monitoramento desses indicadores pode contribuir para:

- Identificação de possíveis gargalos;
- Investigação de desvios operacionais;
- Acompanhamento da eficiência das entregas;
- Avaliação de oportunidades de melhoria nos processos logísticos.

A ocorrência de atrasos não deve ser atribuída automaticamente a uma causa específica. Para identificar suas origens, seriam necessárias análises complementares sobre transportadoras, localidades, períodos e características dos pedidos.

## 5. Indicadores Complementares de Recorrência

Além das perspectivas comerciais e operacionais, foram realizadas análises complementares para investigar o comportamento de recompra dos clientes.

Essas análises utilizaram os pedidos entregues como referência para avaliar a recorrência de compra.

### 5.1. Resultados Encontrados

| Indicador | Resultado |
|---|---:|
| Pedidos entregues | 96.478 |
| Clientes com pedidos entregues | 93.358 |
| Clientes recorrentes | 2.801 |
| Taxa geral de recompra | 3,00% |
| Participação da receita recorrente | 5,51% |
| Intervalo médio entre compras recorrentes | 89,25 dias |

### 5.2. Interpretação dos Resultados

A taxa geral de recompra de 3,00% indica que uma parcela reduzida dos clientes com pedidos entregues realizou mais de uma compra na base analisada.

A participação de 5,51% da receita recorrente demonstra que os clientes recorrentes contribuíram para a receita total, embora representem uma parcela pequena da base de clientes.

O intervalo médio de 89,25 dias entre compras recorrentes fornece uma referência sobre o tempo médio entre transações de clientes que compraram mais de uma vez.

Para esse cálculo, foram desconsiderados 236 registros de compras recorrentes com o mesmo instante de registro, evitando que intervalos iguais a zero distorcessem a média.

**Importante:** a taxa geral de recompra de 3,00% é um indicador calculado sobre a base analisada. Já a média mensal de 2,55% corresponde à análise temporal entre março e agosto de 2018. São indicadores com recortes distintos.

### 5.3. Relevância para o Negócio

Os resultados indicam oportunidades para investigar estratégias relacionadas à retenção e à recompra de clientes.

Entre as possíveis aplicações estão:

- Investigar fatores associados à baixa recorrência;
- Avaliar estratégias de relacionamento com clientes;
- Identificar categorias de produtos associadas à recompra;
- Investigar diferenças de comportamento entre grupos de clientes;
- Avaliar oportunidades de aumento da receita recorrente.

**Limitação:** a taxa de recompra representa o comportamento observado na base e no período analisado. Ela não deve ser interpretada automaticamente como uma taxa de retenção de longo prazo ou como evidência de satisfação ou insatisfação dos consumidores.

## 6. Integração das Perspectivas Analíticas

As três páginas do dashboard foram desenvolvidas de forma complementar, permitindo analisar diferentes dimensões da operação.

| Perspectiva | Principal objetivo |
|---|---|
| Executiva | Acompanhar o desempenho geral do negócio |
| Comercial | Investigar vendas, produtos e distribuição geográfica |
| Logística | Monitorar entregas e eficiência operacional |

A integração dessas perspectivas permite relacionar resultados comerciais ao desempenho operacional, oferecendo uma visão mais abrangente do funcionamento do e-commerce.

## 7. Abordagem Analítica e Considerações Metodológicas

O desenvolvimento das análises considerou os seguintes princípios:

### 7.1. Contextualização dos Indicadores

Os indicadores devem ser interpretados considerando suas regras de cálculo, período de referência, filtros aplicados e significado para o negócio.

### 7.2. Granularidade

A tabela `f_base` possui granularidade de item do pedido. Portanto, análises que envolvem pedidos e clientes utilizam contagens distintas quando necessário, evitando duplicidades decorrentes de pedidos com múltiplos itens.

### 7.3. Segmentação

As dimensões de calendário, estado, cidade e produto permitem explorar diferentes perspectivas dos resultados e aprofundar as investigações.

### 7.4. Interatividade

Os dashboards utilizam filtros e segmentações para permitir que os usuários explorem os dados de acordo com diferentes necessidades analíticas.

### 7.5. Limitações das Análises

Os resultados representam o comportamento observado na base histórica disponibilizada pela Olist.

As análises são descritivas e exploratórias. Portanto, não estabelecem relações de causalidade nem garantem que padrões históricos se repetirão no futuro.

Conclusões sobre rentabilidade, causas de atrasos, satisfação dos clientes ou potencial de expansão exigiriam dados adicionais e investigações específicas.

## 8. Considerações Finais

O projeto demonstra como técnicas de Business Intelligence podem transformar dados transacionais em informações relevantes para o acompanhamento de uma operação de e-commerce.

A construção das perspectivas executiva, comercial e logística permitiu organizar diferentes dimensões do negócio em dashboards interativos.

As análises de recompra e de desempenho logístico por estado também demonstraram como os dados podem ser utilizados para investigar o comportamento dos clientes, identificar diferenças regionais e encontrar oportunidades de aprofundamento analítico.

Mais do que apresentar indicadores, o objetivo do projeto foi estruturar uma solução de análise que conectasse dados, métricas e questões de negócio, apoiando uma interpretação mais consistente dos resultados.

---

# English

## 1. Analysis Objectives

This document presents the main analyses developed in the **Olist E-commerce Analytics** project, demonstrating how transactional data can be transformed into relevant information for business monitoring and decision-making.

The project was organized into three analytical perspectives:

- **Executive Overview:** consolidated monitoring of overall business performance.
- **Commercial Analysis:** investigation of sales behavior and product performance.
- **Logistics Analysis:** monitoring of deliveries and operational efficiency.

Each perspective addresses different management and operational needs, allowing users to explore the data from multiple angles.

## 2. Executive Overview

The executive page provides a consolidated view of e-commerce performance, bringing together commercial and operational indicators in a management-oriented dashboard.

### 2.1. Objectives

- Monitor overall business performance;
- Track relevant operational indicators;
- Identify performance trends and variations;
- Improve result interpretation;
- Support the identification of areas requiring further investigation.

### 2.2. Analytical Perspectives

The executive overview allows users to monitor key results in a consolidated format, reducing the need to consult different datasets individually.

The use of indicators and visual elements makes it easier to identify variations and direct further analysis toward specific dimensions, such as products, locations, and delivery performance.

### 2.3. Business Interpretation

The executive overview serves as a starting point for operational monitoring. Its indicators help identify relevant situations and direct further investigation toward specific business dimensions, including products, locations, and delivery performance.

## 3. Commercial Analysis

The commercial page was developed to investigate sales behavior, geographic order distribution, and product performance over time.

### 3.1. Commercial Performance

The commercial analysis allows users to monitor sales trends and investigate variations in e-commerce performance.

The main analytical perspectives include:

- Revenue trends;
- Order volume;
- Product performance;
- Geographic sales distribution;
- Period comparisons.

Analyzing these dimensions together provides insight not only into consolidated results but also into the factors contributing to them.

### 3.2. Geographic Sales Distribution

State-level analysis helps investigate the geographic distribution of sales and identify performance differences across locations.

This perspective enables users to:

- Identify states with a higher share of sales;
- Compare commercial performance across states;
- Observe geographic order concentration;
- Investigate potential commercial expansion opportunities.

**Business interpretation:** geographic distribution helps identify where the business has a stronger commercial presence. This information can support expansion decisions, commercial planning, and regional opportunity assessments.

However, a higher sales share does not necessarily indicate higher profitability or greater market potential. These conclusions would require additional analysis of costs, margins, and regional context.

### 3.3. Product Performance Over Time

A monthly product matrix was developed to investigate product sales behavior across different periods.

This visualization supports the analysis of:

- Product sales trends;
- Monthly variations;
- Potential seasonal patterns;
- Products with higher revenue contribution;
- Changes in sales behavior.

The time-based matrix facilitates comparisons across products and periods, making it easier to identify patterns that might not be evident in consolidated indicators.

**Business interpretation:** this analysis can support commercial planning, product prioritization, and the investigation of demand variations.

Seasonality should be interpreted carefully. Historical variations alone do not prove that a particular pattern will repeat in future periods.

### 3.4. Repeat-Purchase Rate Over Time

A monthly repeat-purchase analysis was conducted to investigate customer behavior throughout the selected period.

The analysis considered the period from March to August 2018 (2018-03 to 2018-08), with an average monthly repeat-purchase rate of **2.55%**.

**Business interpretation:** the result indicates that the monthly repeat-purchase rate averaged 2.55% during the analyzed period. This metric helps monitor customer repeat-purchase behavior over time and investigate potential opportunities for customer engagement and retention.

The monthly average for this period must be distinguished from the overall repeat-purchase rate of 3.00%, calculated using the customer base with delivered orders. These indicators have different analytical scopes and should not be compared without considering their respective calculation rules.

### 3.5. Results and Business Applications

Commercial analyses provide structured information that can support decisions related to:

- Sales planning;
- Product prioritization;
- Identification of regional differences;
- Trend monitoring;
- Investigation of revenue and order-volume variations;
- Monitoring customer repeat purchases.

Results should always be interpreted considering the selected period, applied filters, and data granularity.

## 4. Logistics Analysis

The logistics page was developed to monitor delivery performance and investigate aspects related to operational efficiency.

### 4.1. Objectives

- Monitor delivery performance;
- Track delivery deadline compliance;
- Identify potential operational deviations;
- Evaluate delivery behavior over time;
- Support the identification of improvement opportunities.

### 4.2. Indicators and Analytical Perspectives

The analysis uses order and delivery information to investigate operational performance.

The main perspectives include:

- Order status;
- Delivery deadline compliance;
- Differences between estimated and actual delivery dates;
- Delivery trends over time;
- Percentage of late deliveries by state.

Comparing estimated and actual delivery dates allows deliveries to be classified according to their compliance with the expected deadline.

### 4.3. Late Deliveries by State

The geographic analysis of late-delivery percentages makes it possible to identify differences in logistics performance across states.

Among the states displayed in the visualization, the following results stand out:

| State | Late deliveries |
|---|---:|
| AL | 21.37% |
| MA | 17.63% |
| SE | 15.32% |
| PI | 13.86% |
| CE | 13.59% |
| RR | 12.82% |
| BA | 12.16% |
| RJ | 12.14% |
| PA | 11.30% |
| ES | 10.62% |
| PB | 10.61% |
| TO | 9.96% |
| MS | 9.68% |

**Business interpretation:** among the states visible in the visualization, Alagoas has the highest late-delivery percentage, at 21.37%, followed by Maranhão, at 17.63%.

These results help identify locations that deserve further investigation into delivery performance.

This analysis can support the identification of regional differences, logistics efficiency monitoring, and the investigation of potential improvement opportunities.

*Note: the percentages correspond to the states visible in the dashboard screenshot and do not necessarily represent the complete ranking.*

### 4.4. Business Interpretation

Monitoring delivery deadlines helps identify situations requiring further investigation, such as recurring delays or variations in delivery performance.

Logistics efficiency influences customer experience and perceived service quality. Therefore, monitoring these indicators can contribute to:

- Identifying potential bottlenecks;
- Investigating operational deviations;
- Monitoring delivery efficiency;
- Evaluating opportunities to improve logistics processes.

Delivery delays should not automatically be attributed to a specific cause. Identifying their root causes would require additional analysis of carriers, locations, periods, and order characteristics.

## 5. Additional Customer Repeat-Purchase Indicators

In addition to the commercial and operational perspectives, complementary analyses were conducted to investigate customer repeat-purchase behavior.

These analyses used delivered orders as the reference for evaluating customer recurrence.

### 5.1. Results

| Indicator | Result |
|---|---:|
| Delivered orders | 96,478 |
| Customers with delivered orders | 93,358 |
| Repeat customers | 2,801 |
| Overall repeat-purchase rate | 3.00% |
| Repeat-customer revenue share | 5.51% |
| Average interval between repeat purchases | 89.25 days |

### 5.2. Results Interpretation

The overall repeat-purchase rate of 3.00% indicates that a relatively small share of customers with delivered orders made more than one purchase in the analyzed dataset.

The 5.51% repeat-customer revenue share shows that repeat customers contributed to total revenue, although they represent a small portion of the customer base.

The average interval of 89.25 days between purchases provides a reference for the time between transactions among customers who purchased more than once.

For this calculation, 236 repeat-purchase records with identical timestamps were excluded to prevent zero-day intervals from distorting the average.

**Important:** the overall repeat-purchase rate of 3.00% is calculated using the analyzed customer base. The 2.55% monthly average refers to the time-based analysis from March to August 2018. These indicators have different analytical scopes.

### 5.3. Business Relevance

These results indicate opportunities to investigate customer retention and repeat-purchase strategies.

Potential applications include:

- Investigating factors associated with low repeat-purchase rates;
- Evaluating customer relationship strategies;
- Identifying product categories associated with repeat purchases;
- Investigating behavioral differences across customer groups;
- Assessing opportunities to increase recurring revenue.

**Limitation:** the repeat-purchase rate represents observed behavior within the analyzed dataset and period. It should not automatically be interpreted as a long-term customer retention rate or as evidence of customer satisfaction or dissatisfaction.

## 6. Integration of Analytical Perspectives

The three dashboard pages were designed to complement each other, allowing users to analyze different dimensions of business operations.

| Perspective | Main Objective |
|---|---|
| Executive | Monitor overall business performance |
| Commercial | Investigate sales, products, and geographic distribution |
| Logistics | Monitor deliveries and operational efficiency |

Integrating these perspectives makes it possible to relate commercial results to operational performance, providing a broader understanding of e-commerce operations.

## 7. Analytical Approach and Methodological Considerations

The development of the analyses followed the principles below.

### 7.1. Metric Contextualization

Indicators must be interpreted according to their calculation rules, reference periods, applied filters, and business meaning.

### 7.2. Data Granularity

The `f_base` table has order-item granularity. Therefore, analyses involving orders and customers use distinct counts whenever necessary to avoid duplication caused by orders containing multiple items.

### 7.3. Segmentation

Calendar, state, city, and product dimensions allow users to explore different perspectives and investigate results in greater depth.

### 7.4. Interactivity

The dashboards use filters and slicers to enable data exploration according to different analytical needs.

### 7.5. Analytical Limitations

The results represent observed behavior within the historical dataset provided by Olist.

The analyses are descriptive and exploratory. Therefore, they do not establish causal relationships or guarantee that historical patterns will repeat in the future.

Conclusions regarding profitability, causes of delivery delays, customer satisfaction, or expansion potential would require additional data and specific investigations.

## 8. Final Considerations

This project demonstrates how Business Intelligence techniques can transform transactional data into relevant information for monitoring e-commerce operations.

The development of executive, commercial, and logistics perspectives made it possible to organize different business dimensions into interactive dashboards.

The repeat-purchase and state-level logistics analyses also demonstrated how data can be used to investigate customer behavior, identify regional differences, and uncover opportunities for further analytical exploration.

Beyond presenting indicators, the project's objective was to structure an analytical solution connecting data, metrics, and business questions, supporting a more consistent interpretation of results.

---

**Project:** Olist E-commerce Analytics  
**Analytical Perspectives:** Executive, Commercial, and Logistics  
**Tools:** PostgreSQL, SQL, and Power BI  
**Documentation:** Portuguese / English