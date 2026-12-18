# Análise de Desempenho Comercial e Rentabilidade de um E-commerce

[![Abrir no Colab](https://colab.research.google.com/assets/colab-badge.svg)](https://colab.research.google.com/github/Mikaella-Lucindo/ecommerce-sales-analysis/blob/main/notebooks/ecommerce_sales_analysis.ipynb)

Projeto de análise de dados de ponta a ponta sobre as vendas de uma empresa fictícia de comércio eletrônico, do tratamento em Python à visualização no Power BI.

## Objetivo

Analisar dados históricos de vendas para identificar padrões de faturamento, lucratividade, desempenho de produtos e distribuição regional, e entender como descontos, categorias e regiões se relacionam com a rentabilidade.

## Fonte dos dados

- **Dataset:** Superstore Sales, disponibilizado pelo Tableau em sua [página de dados de exemplo](https://public.tableau.com/app/learn/sample-data).
- **Volume:** 10.194 registros originais (aba `Orders`), 21 colunas.
- **Período:** 03/01/2023 a 30/12/2026.
- **Países:** Estados Unidos (maioria dos registros) e Canadá (199 registros após a limpeza).

## Ferramentas

Python (Pandas, NumPy, Matplotlib) no Google Colab · PostgreSQL · Power BI Desktop · Excel (apenas para visualizar a tabela baixada)

## Fluxo do projeto

```
sample_superstore.xls  →  Colab (limpeza e EDA)  →  ecommerce_clean.csv  →  PostgreSQL  →  Power BI
```

1. **Python (Colab):** inspeção, limpeza e análise exploratória. O resultado é exportado em `ecommerce_clean.csv`.
2. **PostgreSQL:** o CSV é carregado na tabela `vendas`, onde as análises são reproduzidas em SQL.
3. **Power BI:** o dashboard consome a tabela `vendas` do PostgreSQL.

O Colab roda na nuvem e não acessa um banco local, por isso a passagem entre o Python e o PostgreSQL é feita pelo arquivo CSV.

## Limpeza dos dados

- Não há valores nulos nem registros com vendas ou quantidade menores ou iguais a zero.
- Descontos estão sempre entre 0 e 1.
- `Order ID` se repete por design, já que cada linha é um item do pedido. A chave única da linha é `Row ID`.
- Foram encontrados **2 pares de registros idênticos** em todas as colunas, exceto `Row ID`. Eles foram removidos por serem prováveis duplicações de lançamento. O impacto era de **US$ 380,49 em vendas e US$ 23,36 em lucro**.
- Resultado: **10.194 → 10.192 registros**, sem alteração na quantidade de pedidos (5.111).

> A remoção parte de uma suposição: duas linhas idênticas no mesmo pedido podem ser um erro de lançamento ou duas compras legítimas do mesmo item. Como o impacto é pequeno, a análise não é afetada.

## Validação entre as etapas

Os mesmos totais foram conferidos no CSV, no PostgreSQL e no Power BI:

| Métrica | Valor |
|---|---|
| Registros | 10.192 |
| Pedidos | 5.111 |
| Produtos distintos | 1.862 |
| Receita total | US$ 2.326.153,86 |
| Lucro total | US$ 292.273,46 |
| Unidades vendidas | 38.644 |
| Margem de lucro | 12,56% |

## Principais resultados

**Descontos e rentabilidade**
- Nenhum registro sem desconto gerou prejuízo.
- Com 30% de desconto, 91,7% dos registros deram prejuízo. Com 40%, 87,4%.
- A partir de 45% de desconto, todos os registros tiveram prejuízo.
- Os resultados indicam associação, não causalidade: categoria, produto e custos não foram isolados.

**Categorias e subcategorias**
- Technology tem a maior receita (US$ 839,9 mil), com margem de 17,45%.
- Furniture tem receita de US$ 754,4 mil, mas margem de apenas 2,61%.
- Tables tem o pior resultado, com prejuízo de US$ 17.753 (margem de -8,53%), apesar de uma das maiores receitas. Bookcases e Supplies também têm margem negativa.
- Copiers gera o maior lucro absoluto (US$ 56,1 mil) com apenas 242 unidades vendidas.

**Regiões e segmentos**
- West lidera em receita, lucro e margem (14,98%). Central tem a menor margem (7,92%), apesar de faturar mais que South.
- Consumer tem a maior receita, mas Home Office tem a maior margem (14,03%).

**Evolução no tempo**
- Entre 2023 e 2026, a receita cresceu cerca de 51% e o número de pedidos cerca de 73%, enquanto o ticket médio caiu de US$ 496,14 para US$ 432,71 (-12,78%).
- Apenas dois meses tiveram prejuízo: julho de 2023 e janeiro de 2024.
- Há concentração de receita em setembro e no último trimestre, mas são necessários mais dados para confirmar sazonalidade.

**Produtos**
- Canon imageCLASS 2200 Advanced Copier tem a maior receita e o maior lucro (US$ 25,2 mil).
- Cubify CubeX 3D Printer Double Head Print tem o maior prejuízo (US$ 8,9 mil).
- Produtos de alta receita nem sempre são lucrativos.

## Dashboard

O dashboard do Power BI traz cartões de indicadores (lucro, pedidos, registros, unidades e margem), evolução mensal de receita e lucro, receita por categoria, lucro por região, os 10 produtos com maior prejuízo e filtros por região, categoria e data.

![Dashboard](images/dashboard.png)

## Estrutura do repositório

```
.
├── data/
│   ├── sample_superstore.xls
│   └── ecommerce_clean.csv
├── notebooks/
│   └── ecommerce_sales_analysis.ipynb
├── sql/
│   └── ecommerce_analysis.sql
├── powerbi/
│   └── ecommerce_dashboard.pbix
├── images/
│   └── dashboard.png
├── LICENSE
└── README.md
```

## Como reproduzir

1. Abra o notebook no Google Colab pelo botão no topo deste README e execute todas as células. Os dados são lidos diretamente da pasta `data/` deste repositório, e o notebook gera o `ecommerce_clean.csv`.
2. No PostgreSQL, crie o banco, execute o `CREATE TABLE` do arquivo `ecommerce_analysis.sql` e carregue o CSV na tabela `vendas`.
3. Rode a consulta de validação do SQL e compare com os totais da tabela acima.
4. No Power BI, abra o `.pbix` e, se necessário, atualize a conexão com o seu servidor PostgreSQL.

## Limitações

- **CEPs:** o dataset armazena os CEPs dos EUA como número, então os que começam com zero (Nova Inglaterra e Nova Jersey, 438 registros) perderam o dígito inicial. Nenhuma análise deste projeto usa essa coluna.
- **Datas:** o dataset é de exemplo e as datas vão até dezembro de 2026.
- **Custos:** não há informação de custo separada, então a análise de rentabilidade usa apenas o campo `Profit` já fornecido.
- **Dashboard:** os cartões do Power BI exibem os valores abreviados (por exemplo, "5,111 Mil"). Os valores exatos estão na tabela de validação acima.

## Licença

Consulte o arquivo [LICENSE](LICENSE).

## Autor

Mikaella Lucindo

- GitHub: [Mikaella-Lucindo](https://github.com/Mikaella-Lucindo)
- LinkedIn: [mikaella-lucindo](https://www.linkedin.com/in/mikaella-lucindo/)
- E-mail: [mikaellalucindo@gmail.com](mailto:mikaellalucindo@gmail.com)
