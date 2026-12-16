# Medidas DAX e Indicadores | DAX Measures & KPIs

## 🇧🇷 1. Visão geral

Este documento apresenta o inventário das medidas DAX desenvolvidas no projeto Olist Ecommerce Analytics, incluindo indicadores comerciais, logísticos, análises de retenção, comparações temporais e componentes HTML personalizados.

As medidas foram organizadas conforme suas finalidades analíticas e utilização nos dashboards.

O inventário também registra medidas antigas, duplicadas, substituídas e itens que necessitam de validação, preservando o histórico de desenvolvimento do projeto.

### 🇺🇸 Overview

This document presents the inventory of DAX measures developed in the Olist Ecommerce Analytics project, including commercial and logistics KPIs, customer retention analysis, time comparisons, and custom HTML components.

Measures are organized according to their analytical purposes and dashboard usage.

The inventory also identifies legacy, duplicated, replaced, and pending-validation measures.

---

## 2. Organização das medidas | Measures Organization

As medidas estão organizadas nas seguintes categorias:

| Categoria / Category | Finalidade / Purpose |
|---|---|
| Comerciais / Commercial | Indicadores de receita, pedidos, frete e vendas. |
| Logísticos / Logistics | Indicadores gerais de entrega e prazo. |
| Comparação temporal / Time Comparison | Comparação de períodos e variações percentuais. |
| Retenção / Retention | Recorrência e comportamento dos clientes. |
| SLA Logística / Logistics SLA | Monitoramento do cumprimento dos prazos de entrega. |
| Visuais HTML / HTML Visuals | Componentes personalizados para apresentação dos indicadores. |

---

## 3. Medidas comerciais | Commercial Measures

As medidas comerciais permitem acompanhar o desempenho de vendas, receita, frete, pedidos e itens comercializados.

| Medida / Measure | Regra de cálculo / Calculation Logic |
|---|---|
| Receita Total | `SUM(f_base[Price])`. Receita de produtos, sem frete, considerando todos os status de pedidos. |
| Frete Total | `SUM(f_base[Freight_Value])`. |
| Receita com Frete | Receita Total + Frete Total. |
| Total de Pedidos | `DISTINCTCOUNT(f_base[Order_Id])`. |
| Total de Itens Vendidos | `COUNTROWS(f_base)`. Cada linha representa um item de pedido. |
| Ticket Médio | `DIVIDE(Receita Total, Total de Pedidos)`. |
| Participação na Receita | Receita Total dividida pela receita nacional, removendo os filtros de estado e categoria. |

### English

Commercial measures provide an overview of sales performance, revenue, freight costs, orders, and items sold.

Revenue measures consider product revenue separately from freight costs. The main revenue indicator includes all order statuses, according to the implemented business rule.

---

## 4. Medidas logísticas gerais | General Logistics Measures

As medidas logísticas originais foram desenvolvidas sem aplicação de filtro de status de pedido.

| Medida / Measure | Regra de cálculo / Calculation Logic |
|---|---|
| Pedidos Entregues | Distinct orders with a non-empty `Data_Entrega_Cliente`. |
| Diagnostico - Linhas | Nome atual da medida anteriormente chamada de Pedidos Atrasados. Finalidade atual pendente de revisão. |
| Tempo Médio de Entrega | Média por pedido do intervalo entre entrega e compra, utilizando timestamps. |
| Percentual de Entregas no Prazo | Pedidos entregues até a data estimada divididos pelo total de pedidos entregues. |

### English

The original logistics measures were developed without an explicit order-status filter.

They evaluate delivery completion, delivery time, and on-time performance.

The measure `Diagnostico - Linhas` requires further investigation because its previous description refers to a different name.

---

## 5. Comparação temporal | Time Comparison

As medidas de comparação temporal permitem analisar o desempenho atual em relação a períodos anteriores de mesma duração.

### 5.1 Medidas de períodos anteriores

| Medida / Measure | Descrição / Description |
|---|---|
| Receita Total Anterior | Receita do período anterior de mesma duração, considerando a validade das datas. |
| Frete Total Anterior | Mesma lógica aplicada ao frete. |
| Total de Pedidos Anterior | Mesma lógica aplicada à quantidade de pedidos. |
| Ticket Médio Anterior | Receita anterior dividida pelos pedidos anteriores. |
| Receita com Frete Anterior | Mesma lógica aplicada à receita com frete. |
| Total de Itens Vendidos Anterior | Mesma lógica aplicada à quantidade de itens. |

### 5.2 Medidas de variação

A variação percentual é calculada pela diferença entre o resultado atual e o anterior, dividida pelo resultado anterior.

\[
Variação(\%) = \frac{Atual-Anterior}{Anterior}
\]

| Medida / Measure | Indicador comparado |
|---|---|
| Variação Receita | Receita Total |
| Variação Frete | Frete Total |
| Variação Pedidos | Total de Pedidos |
| Variação Ticket Médio | Ticket Médio |
| Variação Receita com Frete | Receita com Frete |
| Variação Total de Itens Vendidos | Total de Itens Vendidos |

**Regra especial:** quando não há filtro de período, a medida de Variação Receita utiliza o último mês completo em comparação com o mês completo anterior. As demais medidas de variação seguem a mesma lógica de comparação de seus respectivos indicadores.

### English

Time comparison measures evaluate current performance against previous periods of equivalent duration.

Previous-period measures calculate the corresponding metric for the comparison period, while variation measures calculate the percentage difference between current and previous results.

When no period filter is applied, the revenue variation uses the latest completed month compared with the previous completed month.

---

## 6. Retenção de clientes | Customer Retention

As medidas de retenção analisam o comportamento de compra dos consumidores, considerando pedidos com status `delivered`.

| Medida / Measure | Regra de cálculo / Calculation Logic |
|---|---|
| Pedidos Concluídos | Pedidos distintos com status `delivered`. |
| Clientes Únicos | Clientes distintos com pelo menos um pedido `delivered`. |
| Clientes Recorrentes | Clientes com dois ou mais pedidos `delivered`. |
| Taxa de Recompra | Clientes recorrentes divididos pelos clientes únicos. Resultado histórico: 3,00%. |
| Média de Pedidos por Cliente | Pedidos concluídos divididos pelos clientes únicos. |
| Receita Clientes Recorrentes | Receita de produtos dos clientes com dois ou mais pedidos. |
| Receita Clientes Novos | Receita dos clientes com exatamente um pedido. |
| Participação Receita Recorrentes | Receita recorrente dividida pela receita de pedidos `delivered`. |
| Tempo Médio entre Compras | Média de dias entre a primeira e a segunda data de compra, excluindo intervalos iguais a zero. |
| Taxa de Recompra no Mês | Clientes do período que já haviam realizado compras anteriormente. Utilizada no card da Visão Comercial. |
| Cor Taxa de Recompra | Verde acima de 2%, vermelho até 2% e cinza quando não há valor. |

### Critérios metodológicos

- A análise considera somente pedidos com status `delivered`.
- Clientes recorrentes são aqueles com pelo menos dois pedidos concluídos.
- A taxa histórica de recompra utiliza clientes únicos com pedidos entregues como denominador.
- O tempo médio entre compras considera o intervalo entre a primeira e a segunda compra.
- Intervalos iguais a zero são desconsiderados no cálculo do tempo médio.

### English

Customer retention measures analyze purchasing behavior based on orders with `delivered` status.

The analysis distinguishes between new and repeat customers, calculates repeat purchase rates, and evaluates recurring revenue.

The historical repeat purchase rate is 3.00%, using unique customers with delivered orders as the denominator.

Zero-day intervals are excluded from the average time between purchases calculation.

---

## 7. SLA Logística | Logistics SLA

O conjunto de medidas de SLA foi desenvolvido para monitorar o cumprimento dos prazos de entrega, permitindo identificar atrasos e acompanhar a eficiência operacional.

### 7.1 Indicadores principais

| Medida / Measure | Regra de cálculo / Calculation Logic |
|---|---|
| SLA Entregas Realizadas | Pedidos `Delivered` com data de entrega preenchida. Base de cálculo do SLA. |
| SLA Entregas Dentro do Prazo | Entregas realizadas até a data estimada, por dia. |
| SLA Entregas Fora do Prazo | Entregas realizadas após a data estimada, por dia. |
| SLA Percentual de Cumprimento | Entregas dentro do prazo divididas pelas entregas realizadas. Formato 0,0%. |
| SLA Média de Dias de Atraso | Média dos dias de atraso por pedido atrasado. |
| SLA Média de Dias de Entrega | Média do intervalo entre compra e entrega por pedido `Delivered`. |
| SLA Total de Dias de Atraso | Soma dos dias de atraso por pedido atrasado. |
| SLA Pedidos Atraso Acima do Limite | Pedidos com atraso superior ao limite selecionado no segmentador. |
| SLA Percentual Fora do Prazo | Entregas fora do prazo divididas pelas entregas realizadas. |

### 7.2 Indicadores de acompanhamento e variação

| Medida / Measure | Descrição / Description |
|---|---|
| SLA Cor Cumprimento | Vermelho abaixo de 90% e verde a partir de 90%. |
| SLA Variação Cumprimento | Variação percentual do cumprimento do SLA. |
| SLA Variação Entregas Realizadas | Variação percentual das entregas realizadas. |
| SLA Variação Dentro do Prazo | Variação percentual das entregas dentro do prazo. |
| SLA Variação Fora do Prazo | Variação percentual das entregas fora do prazo. |
| SLA Variação Média Dias de Atraso | Variação percentual da média de dias de atraso. |
| SLA Variação Fora do Prazo % | Variação percentual do indicador de entregas fora do prazo. |

As medidas de variação seguem a lógica de comparação temporal utilizada nos demais indicadores.

### 7.3 Segmentação de atraso

Foi criada uma tabela auxiliar chamada `Limite Atraso`, contendo os valores:

- 2 dias;
- 4 dias;
- 6 dias.

Esses valores são utilizados em um segmentador para permitir a análise de pedidos cujo atraso ultrapassa o limite selecionado.

### English

The Logistics SLA measures monitor delivery performance and deadline compliance.

The indicators distinguish on-time and late deliveries, calculate average delivery delays, and provide configurable delay thresholds.

The `Limite Atraso` auxiliary table contains three selectable thresholds: 2, 4, and 6 days.

---

## 8. Componentes HTML gerais | General HTML Components

Foram desenvolvidas medidas DAX responsáveis pela geração de componentes HTML e SVG utilizados na apresentação de indicadores e gráficos personalizados.

| Medida / Measure | Funcionalidade / Functionality | Situação / Status |
|---|---|---|
| HTML Cartões | Quatro cards com variação, seguindo o padrão da Visão Executiva. | Desenvolvida |
| HTML Evolução Mensal | Gráfico SVG da receita mensal, incluindo meses completos, zeros e tendência. | Desenvolvida |
| HTML Receita por Estado | Ranking dos 12 estados com maior receita e participação. | Substituída |
| HTML Receita por Categoria | Ranking das 10 categorias com maior receita, incluindo outras e sem categoria. | Desenvolvida |

### English

Custom HTML and SVG components were developed to improve the presentation of KPIs and analytical visualizations.

The state revenue component was replaced by a visualization developed for the Commercial dashboard.

---

## 9. Componentes HTML comerciais e logísticos | Commercial and Logistics HTML Components

| Medida / Measure | Funcionalidade / Functionality | Situação / Status |
|---|---|---|
| HTML Comercial | Componente monolítico com cinco KPIs e rankings. | Substituído |
| Card Receita com Frete | Card antigo com fundo escuro. | Duplicado |
| HTML Receita com Frete | Novo card de receita com frete. | Duplicado da faixa |
| HTML KPIs Comercial | Faixa com seis KPIs e respectivas variações. | Em uso |
| HTML Gráfico Receita por Estado | Ranking dos 10 estados por receita com frete. | Em uso |
| HTML Gráfico Pedidos por Estado | Ranking dos 10 estados por quantidade de pedidos. | Em uso |
| HTML Matriz Itens por Categoria e Mês | Matriz de itens por categoria nas linhas e mês nas colunas. | Em validação |
| HTML KPIs Logística | Faixa de SLA com seis cards, variações e percentual fora do prazo. | Em uso |
| HTML Card Fora do Prazo | Card individual de percentual fora do prazo. | Duplicado da faixa |

### English

Commercial and logistics HTML components were developed to provide customized KPI layouts and analytical visualizations.

Some earlier components were replaced or duplicated during dashboard refinement.

The current implementation prioritizes reusable KPI sections and focused visualizations.

---

## 10. Colunas calculadas e tabelas auxiliares | Calculated Columns and Auxiliary Tables

Além das medidas DAX, foram criadas colunas e estruturas auxiliares para apoiar a modelagem e as análises.

### 10.1 Tabela fato `f_base`

| Coluna / Column | Finalidade / Purpose |
|---|---|
| Data_Compra | Data da compra sem horário. |
| Data_Aprovacao | Data da aprovação sem horário. |
| Data_Envio_Transportadora | Data de envio à transportadora sem horário. |
| Data_Entrega_Cliente | Data da entrega ao cliente sem horário. |
| Data_Entrega_Estimada | Data estimada de entrega sem horário. |
| Dias_Atraso | Diferença em dias relacionada ao atraso da entrega. |
| Flag_Atraso | Indicador auxiliar de atraso. |

### 10.2 Dimensão `d_calendario`

| Coluna / Column | Finalidade / Purpose |
|---|---|
| Mes_Abreviado | Nome abreviado do mês, ordenado pela coluna `Mes`. |

### 10.3 Dimensão `d_state`

| Coluna / Column | Finalidade / Purpose |
|---|---|
| Ranking_Pedidos | Coluna auxiliar de classificação de pedidos por estado. |

### 10.4 Tabela auxiliar `Limite Atraso`

Estrutura utilizada para oferecer seleção dinâmica do limite de atraso nos indicadores logísticos.

---

## 11. Pendências de validação | Validation Pending

Alguns elementos precisam de revisão antes de serem considerados parte definitiva da documentação funcional.

| Elemento | Pendência |
|---|---|
| Diagnostico - Linhas | Confirmar a finalidade atual da medida e atualizar sua descrição. |
| Média_Dias | Identificar a origem, a expressão DAX e a utilização no modelo. |
| HTML Comercial | Registrar como componente substituído. |
| HTML Receita por Estado | Registrar sua substituição pelo gráfico da Visão Comercial. |
| Card Receita com Frete | Avaliar a remoção da versão duplicada. |
| HTML Receita com Frete | Avaliar a remoção da versão duplicada da faixa. |
| HTML Card Fora do Prazo | Avaliar a remoção da versão duplicada da faixa de KPIs Logística. |
| HTML Matriz Itens por Categoria e Mês | Concluir a validação do componente. |

---

## 12. Considerações técnicas | Technical Considerations

### Português

As medidas DAX foram desenvolvidas para atender às diferentes perspectivas de análise do projeto, considerando regras específicas para receita, pedidos, retenção e eficiência logística.

É importante distinguir:

- Indicadores comerciais que consideram todos os status de pedidos.
- Indicadores de retenção que consideram exclusivamente pedidos `delivered`.
- Medidas logísticas originais que não possuem filtro explícito de status.
- Medidas de SLA que consideram pedidos `Delivered` com data de entrega preenchida.
- Medidas de variação temporal que dependem das regras de comparação entre períodos.
- Medidas HTML utilizadas para gerar componentes visuais personalizados.

As regras de negócio documentadas devem ser consideradas em conjunto com os filtros e relacionamentos do modelo de dados.

### English

DAX measures were developed to support different analytical perspectives, considering specific business rules for revenue, orders, retention, and logistics performance.

It is important to distinguish between commercial metrics, customer retention metrics, general logistics measures, and SLA indicators, as they use different filtering criteria.

The documented business rules must be interpreted together with the data model relationships and report filters.

---

*Olist Ecommerce Analytics — DAX Measures & KPI Documentation*

*Transformando dados em informações, e informações em decisões.*

*Turning data into insights, and insights into decisions.*