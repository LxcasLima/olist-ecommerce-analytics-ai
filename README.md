# Olist Ecommerce Analytics

**Business Intelligence | Data Analytics | AI-Assisted Development**

Projeto de análise de dados aplicado ao e-commerce brasileiro, utilizando Python, PostgreSQL, SQL, Power BI e ferramentas de Inteligência Artificial.

A data analytics project applied to Brazilian e-commerce, using Python, PostgreSQL, SQL, Power BI, and Artificial Intelligence tools.

---

## 🇧🇷 1. Sobre o projeto | About the Project

O **Olist Ecommerce Analytics** é um projeto de Business Intelligence e Data Analytics desenvolvido com o objetivo de transformar dados transacionais de um marketplace brasileiro em informações estratégicas para a tomada de decisão.

Utilizando a base pública de e-commerce da Olist, o projeto explora diferentes dimensões do negócio, incluindo desempenho comercial, comportamento dos consumidores, distribuição geográfica das vendas e eficiência logística.

O desenvolvimento contempla um fluxo de processamento e preparação de dados utilizando Python, integração de informações por meio de consultas SQL e uma VIEW no PostgreSQL, modelagem analítica e construção de dashboards interativos no Power BI.

Além das ferramentas tradicionais de análise de dados, o projeto explora a aplicação de Inteligência Artificial no desenvolvimento de componentes visuais personalizados, utilizando Claude Code, Engenharia de Prompt, HTML e integração via MCP.

### 🇺🇸 About the Project

**Olist Ecommerce Analytics** is a Business Intelligence and Data Analytics project designed to transform transactional data from a Brazilian marketplace into strategic insights for business decision-making.

Using Olist's public e-commerce dataset, the project explores different business dimensions, including commercial performance, customer behavior, geographic sales distribution, and logistics efficiency.

The development includes data processing and preparation using Python, data integration through SQL queries and a PostgreSQL VIEW, analytical data modeling, and interactive dashboard development using Power BI.

In addition to traditional data analytics tools, the project explores the application of Artificial Intelligence in custom visual component development, using Claude Code, Prompt Engineering, HTML, and MCP integration.

---

## 🎯 2. Objetivos | Objectives

### Português

- Desenvolver um fluxo de ETL utilizando Python.
- Estruturar e consultar dados utilizando PostgreSQL.
- Aplicar SQL em análises exploratórias e de negócio.
- Desenvolver uma VIEW para integrar informações de diferentes tabelas.
- Utilizar a VIEW como fonte para a construção da tabela `f_base` no Power BI.
- Construir uma modelagem de dados voltada à análise de negócios.
- Desenvolver dashboards interativos no Power BI.
- Criar indicadores utilizando DAX e Power Query.
- Analisar desempenho comercial, comportamento dos consumidores e eficiência logística.
- Explorar Inteligência Artificial no desenvolvimento de componentes visuais personalizados.
- Transformar análises técnicas em informações compreensíveis para a tomada de decisão.

### English

- Develop an ETL workflow using Python.
- Structure and query data using PostgreSQL.
- Apply SQL to exploratory and business analysis.
- Develop a VIEW to integrate information from different tables.
- Use the VIEW as the source for building the `f_base` table in Power BI.
- Build a data model designed for business analytics.
- Develop interactive dashboards using Power BI.
- Create business metrics using DAX and Power Query.
- Analyze commercial performance, customer behavior, and logistics efficiency.
- Explore Artificial Intelligence for custom visual component development.
- Transform technical analyses into actionable business insights.

---

## 🛠️ 3. Tecnologias e ferramentas | Technologies & Tools

| Tecnologia / Technology | Aplicação / Application |
|---|---|
| Python | Processamento, tratamento e automação de dados / Data processing and automation |
| PostgreSQL | Banco de dados relacional / Relational database |
| SQL | Consultas, integração e análises de negócio / Queries, integration and business analytics |
| SQL Views | Camada de integração para o modelo analítico / Data integration layer |
| Power BI | Dashboards e visualização de dados / Dashboards and data visualization |
| DAX | Criação de métricas e indicadores / Metrics and KPI development |
| Power Query | Transformação e preparação de dados / Data transformation and preparation |
| HTML | Desenvolvimento de componentes visuais personalizados / Custom visual components |
| Claude Code | Assistência ao desenvolvimento / AI-assisted development |
| Prompt Engineering | Estruturação de instruções para geração de componentes / Structured instructions for component generation |
| MCP | Integração entre ferramentas e contexto de desenvolvimento / Integration between tools and development context |
| Git & GitHub | Versionamento e documentação / Version control and documentation |

---

## 🏗️ 4. Arquitetura do projeto | Project Architecture

O projeto foi estruturado em diferentes etapas, desde a preparação dos dados até a apresentação dos indicadores.

The project was structured into different stages, from data preparation to business indicator visualization.

### 4.1 Fluxo de dados | Data Workflow

```text
Olist Public Dataset
        |
        v
Python - Data Processing
        |
        v
PostgreSQL - Staging
        |
        v
SQL - Data Integration
        |
        v
analytics.vw_sales_base_v2
        |
        v
Power BI - f_base
        |
        v
Data Modeling / DAX
        |
        v
Interactive Dashboards
```

### 4.2 Integração de dados com PostgreSQL | PostgreSQL Data Integration

**Português**

Foi desenvolvida a VIEW `analytics.vw_sales_base_v2` no PostgreSQL para integrar informações de diferentes tabelas do dataset Olist.

A VIEW reúne informações provenientes de:

- `order_items`: itens dos pedidos, preços e valores de frete.
- `orders`: status dos pedidos e datas relacionadas à entrega.
- `products`: informações e categorias dos produtos.
- `customers`: informações dos consumidores e localização geográfica.

Também foi incorporada a geolocalização dos clientes, utilizando uma agregação por prefixo de CEP para obter coordenadas médias de latitude e longitude.

A integração foi estruturada para preservar a granularidade de item de pedido, evitando que a combinação das tabelas alterasse indevidamente o nível de detalhe dos registros.

A VIEW foi utilizada como fonte para a construção da tabela `f_base` no Power BI, centralizando a integração dos dados e facilitando o desenvolvimento do modelo analítico.

**English**

The `analytics.vw_sales_base_v2` VIEW was developed in PostgreSQL to integrate information from different tables in the Olist dataset.

The VIEW combines information from:

- `order_items`: order items, prices, and freight values.
- `orders`: order statuses and delivery-related dates.
- `products`: product information and categories.
- `customers`: customer information and geographic location.

Customer geolocation was also incorporated using aggregation by ZIP code prefix to obtain average latitude and longitude coordinates.

The integration was designed to preserve order-item granularity, preventing table joins from unintentionally changing the level of detail of the records.

This VIEW was used as the source for building the `f_base` table in Power BI, centralizing data integration and supporting the development of the analytical model.

### 4.3 Desenvolvimento visual com IA | AI-Assisted Visual Development

Além do desenvolvimento tradicional dos dashboards, foi explorada uma abordagem de criação de componentes visuais personalizados com apoio de Inteligência Artificial.

In addition to traditional dashboard development, an AI-assisted approach was explored to create custom visual components.

```text
Visual Requirements
        |
        v
Prompt Engineering
        |
        v
Claude Code
        |
        v
MCP Integration
        |
        v
HTML Components
        |
        v
Power BI Dashboard
```

Essa representação demonstra a camada de desenvolvimento visual, não necessariamente uma sequência obrigatória de execução das ferramentas.

This diagram represents the visual development layer, not necessarily a mandatory execution sequence between tools.

---

## 🤖 5. Inteligência Artificial aplicada ao desenvolvimento | AI-Assisted Development

### Português

Durante o desenvolvimento do projeto, foram utilizadas ferramentas de Inteligência Artificial para apoiar a criação e personalização de elementos visuais dos dashboards.

O **Claude Code** foi utilizado como assistente de desenvolvimento, apoiando a implementação, adaptação e refinamento de componentes HTML personalizados.

Por meio de técnicas de **Engenharia de Prompt**, foram elaboradas instruções estruturadas para orientar a criação de cards e elementos visuais, considerando requisitos como:

- Hierarquia e organização das informações.
- Identidade visual e consistência entre componentes.
- Layout e distribuição dos elementos.
- Apresentação de indicadores e métricas.
- Refinamento visual e ajustes de implementação.

O **HTML Content Visual** foi utilizado como meio de apresentação dos componentes personalizados dentro do Power BI.

A integração via **MCP (Model Context Protocol)** fez parte do fluxo de interação entre as ferramentas utilizadas no desenvolvimento.

Essa abordagem permitiu explorar a Inteligência Artificial como aceleradora do desenvolvimento de interfaces analíticas, mantendo a validação dos resultados e as decisões técnicas sob responsabilidade do desenvolvedor.

### English

Artificial Intelligence tools were used throughout the project to support the creation and customization of dashboard visual elements.

**Claude Code** was used as a development assistant, supporting the implementation, adaptation, and refinement of custom HTML components.

Through **Prompt Engineering** techniques, structured instructions were created to guide the development of cards and visual elements, considering requirements such as:

- Information hierarchy and organization.
- Visual identity and consistency across components.
- Layout and element positioning.
- KPI and metric presentation.
- Visual refinement and implementation adjustments.

The **HTML Content Visual** was used to display custom components within Power BI.

Integration through **MCP (Model Context Protocol)** was part of the interaction workflow between the tools used during development.

This approach allowed Artificial Intelligence to be explored as an accelerator for analytical interface development, while keeping result validation and technical decisions under the developer's responsibility.

---

## 📊 6. Dashboards desenvolvidos | Developed Dashboards

O projeto contempla três perspectivas principais de análise.

The project covers three main analytical perspectives.

### 6.1 Visão Executiva | Executive Overview

Visão consolidada do desempenho do negócio, com indicadores estratégicos para acompanhamento gerencial.

A consolidated view of business performance, featuring strategic indicators for management monitoring.

![Executive Dashboard](images/executive/Executive_Visao.png)

### 6.2 Análise Comercial | Commercial Analytics

Análise do desempenho comercial, incluindo distribuição geográfica dos pedidos, comportamento da receita e desempenho dos produtos ao longo do tempo.

Analysis of commercial performance, including geographic order distribution, revenue behavior, and product performance over time.

![Commercial Dashboard](images/commercial/Comercial_BI.png)

### 6.3 Análise Logística | Logistics Analytics

Análise dos indicadores relacionados ao processo de entrega, cumprimento de prazos e desempenho logístico.

Analysis of indicators related to the delivery process, delivery deadlines, and logistics performance.

![Logistics Dashboard](images/logistics/Logistic_BI.png)

---

## 📈 7. Indicadores e análises | Metrics & Analytics

Entre as principais análises desenvolvidas, destacam-se:

Key analytical areas include:

| Dimensão / Dimension | Indicadores e análises / Metrics and Analytics |
|---|---|
| Comercial / Commercial | Receita, pedidos, desempenho por produto e estado / Revenue, orders, product and state performance |
| Clientes / Customers | Clientes recorrentes, taxa de recompra e receita recorrente / Repeat customers, repeat purchase rate and recurring revenue |
| Logística / Logistics | Entregas no prazo, atrasos e desempenho de entrega / On-time deliveries, delays and delivery performance |
| Pagamentos / Payments | Participação por método de pagamento / Payment method distribution |
| Produtos / Products | Receita, preço médio e classificação de produtos / Revenue, average price and product classification |

### 7.1 Análise de recorrência | Customer Repeat Purchase Analysis

A análise de recorrência foi desenvolvida para investigar o comportamento de recompra dos consumidores e a participação dos clientes recorrentes na receita.

The repeat purchase analysis was developed to investigate customer repurchase behavior and the contribution of repeat customers to revenue.

**Resultados / Results**

| Indicador / Metric | Resultado / Result |
|---|---:|
| Clientes com pedidos entregues / Customers with delivered orders | 93.358 |
| Clientes recorrentes / Repeat customers | 2.801 |
| Taxa de recompra / Repeat purchase rate | 3,00% |
| Participação da receita recorrente / Recurring revenue share | 5,51% |
| Intervalo médio entre compras / Average time between purchases | 89,25 dias / days |

**Critérios metodológicos | Methodological criteria**

A taxa de recompra utiliza como denominador os clientes com pedidos entregues. A análise do intervalo médio considera os clientes recorrentes, desconsiderando 236 registros com compras realizadas no mesmo instante.

The repeat purchase rate uses customers with delivered orders as its denominator. The average time between purchases considers repeat customers, excluding 236 records with purchases occurring at the exact same timestamp.

Os resultados representam o histórico disponível na base pública utilizada no projeto e dependem dos critérios de tratamento e filtragem adotados.

These results represent the historical data available in the public dataset and depend on the data processing and filtering criteria adopted.

---

## 🗂️ 8. Estrutura do repositório | Repository Structure

```text
olist-ecommerce-analytics-ai/
│
├── data/
├── docs/
├── images/
│   ├── commercial/
│   ├── executive/
│   └── logistics/
│
├── powerbi/
├── python/
│   └── notebooks/
│
├── sql/
│   └── practice/
│
├── Queries/
├── Tratamento_PD/
│
├── .gitignore
└── README.md
```

A estrutura representa a organização lógica do projeto. Arquivos locais, bases de dados brutas ou temporárias podem ser excluídos do versionamento por meio do `.gitignore`.

The structure represents the logical organization of the project. Local files, raw datasets, and temporary data may be excluded from version control through `.gitignore`.

---

## 📚 9. Documentação técnica | Technical Documentation

A documentação técnica complementar está organizada em arquivos Markdown dentro da pasta `docs/`.

The complementary technical documentation is organized into Markdown files inside the `docs/` directory.

| Documento / Document | Descrição / Description |
|---|---|
| `arquitetura.md` | Arquitetura, tecnologias e fluxo de dados / Architecture, technologies, and data workflow |
| `metodologia.md` | Processamento, tratamento e critérios metodológicos / Data processing and methodological criteria |
| `modelagem.md` | Tabelas fato, dimensões e relacionamentos / Fact tables, dimensions, and relationships |
| `medidas_dax.md` | Definições e implementação dos indicadores / KPI definitions and DAX implementation |
| `conclusoes_analises_resultados.md` | Análises, resultados, conclusões e oportunidades futuras / Analyses, results, conclusions, and future opportunities |

---

## ⚠️ 10. Considerações e limitações | Considerations & Limitations

### Português

Este projeto utiliza uma base pública e histórica de transações de e-commerce. Portanto, os dados não representam necessariamente o comportamento atual do mercado ou de uma operação comercial em tempo real.

As análises são orientadas à exploração de dados históricos e à demonstração de técnicas de Business Intelligence e Data Analytics.

Os indicadores apresentados dependem das regras de tratamento, filtros e critérios metodológicos adotados durante o desenvolvimento.

A análise de recorrência considera exclusivamente os critérios definidos para identificação de pedidos entregues e clientes recorrentes. Portanto, seus resultados devem ser interpretados dentro desse contexto.

### English

This project uses a public and historical e-commerce transaction dataset. Therefore, the data does not necessarily represent current market behavior or a real-time business operation.

The analyses focus on historical data exploration and demonstrating Business Intelligence and Data Analytics techniques.

The reported metrics depend on the data processing rules, filters, and methodological criteria adopted throughout development.

The repeat purchase analysis follows specific criteria for identifying delivered orders and repeat customers. Therefore, its results should be interpreted within this context.

---

## 🚀 11. Próximos passos | Future Improvements

### Português

- Expandir as análises de comportamento e recorrência dos clientes.
- Explorar técnicas de análise preditiva e forecasting.
- Desenvolver soluções de monitoramento utilizando APIs e dados atualizados.
- Aprimorar a documentação técnica e a reprodutibilidade do projeto.
- Explorar novas aplicações de Inteligência Artificial no desenvolvimento de soluções analíticas.

### English

- Expand customer behavior and repeat purchase analysis.
- Explore predictive analytics and forecasting techniques.
- Develop monitoring solutions using APIs and updated data.
- Improve technical documentation and project reproducibility.
- Explore new applications of Artificial Intelligence in analytical solution development.

---

## 👨‍💻 12. Autor | Author

Projeto desenvolvido como parte da construção de um portfólio profissional em **Data Analytics, Business Intelligence e Inteligência Artificial aplicada ao desenvolvimento**.

Project developed as part of a professional portfolio in **Data Analytics, Business Intelligence, and AI-assisted development**.

**GitHub:** [Lucas Lima](https://github.com/LxcasLima)

---

*Transformando dados em informações, e informações em decisões.*

*Turning data into insights, and insights into decisions.*