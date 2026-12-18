# Análise Histórica de Risco de Crédito | Lending Club

Projeto final do bootcamp de Data Analytics da TripleTen. Análise descritiva de uma carteira histórica de empréstimos da Lending Club, utilizando Python, PostgreSQL e Power BI para investigar a concentração de contratos classificados como `Charged Off` e apoiar a discussão de políticas de monitoramento de risco de crédito.

[Dashboard interativo (Power BI)](dashboard/projeto_analise_de_credito_tripleten.pbix) · [Apresentação em PDF](presentation/analise_credito.pdf) · [Fonte dos dados](data/README.md)

## Problema de negócio

Quais safras de concessão e características dos empréstimos apresentam maiores proporções de contratos classificados como `Charged Off`?

O objetivo é analisar o desempenho histórico da carteira, comparar segmentos de risco e identificar grupos que merecem investigação e monitoramento adicionais.

## Dados e escopo

- **Fonte:** [LendingClub — Historical Loan Data (Kaggle)](https://www.kaggle.com/datasets/wordsforthewise/lending-club).
- **Período:** empréstimos concedidos entre 2011 e 2015.
- **Prazo dos contratos:** 36 meses.
- **Base analítica:** 603.736 empréstimos e 11 variáveis selecionadas.
- **Indicador de perdas:** proporção de contratos `Charged Off` entre os contratos classificados como `Fully Paid` ou `Charged Off`. Não mede a perda financeira líquida.

## Dashboard

![Dashboard de análise de risco de crédito](dashboard/dashboard_01.png)

O relatório desenvolvido no Power BI permite explorar indicadores da carteira e comparar os resultados por ano de concessão.

## Principais resultados

| Indicador | Resultado |
| --- | ---: |
| Empréstimos analisados | 603.736 |
| Valor total financiado | US$ 7,58 bilhões |
| Contratos encerrados considerados no indicador | 603.589 |
| Contratos Fully Paid | 519.362 |
| Contratos Charged Off | 84.227 |
| Taxa de Charged Off entre os encerrados | **13,95%** |

### Desempenho por safra

| Ano de concessão | Taxa de Charged Off |
| --- | ---: |
| 2011 | 10,63% |
| 2012 | 13,58% |
| 2013 | 12,33% |
| 2014 | 13,73% |
| 2015 | 14,89% |

A safra de 2015 apresentou a maior taxa observada no período. A diferença entre 2011 e 2015 foi de 4,26 pontos percentuais, com oscilações entre os anos.

### Características dos contratos

- **Taxa de juros:** a proporção de Charged Off variou de 6,98% nos contratos com juros inferiores a 10% a 28,24% na faixa de 20% ou mais.
- **Endividamento (DTI):** a proporção variou de 10,76% para DTI inferior a 10% a 20,11% para DTI de 30% ou mais. Registros sem DTI informado foram excluídos dessa segmentação.
- **Finalidade:** pequenos negócios apresentaram taxa de 22,30% (6.672 contratos), consolidação de dívidas 14,63% (344.289 contratos) e pagamento de cartão de crédito 11,66% (148.087 contratos). O volume de cada grupo é relevante para interpretar a comparação.
- **Classificação de risco:** as grades de A a G foram utilizadas para segmentar a carteira e comparar o desempenho histórico.

As associações observadas são descritivas e não demonstram relações causais.

## Metodologia

1. **Python e Pandas:** carregamento, inspeção de tipos e valores ausentes, verificação de duplicidades, filtragem por período e prazo, seleção de variáveis e exportação da base tratada.
2. **PostgreSQL e SQL:** estruturação da tabela analítica e criação de 11 views para calcular indicadores consolidados e segmentados por ano, grade, juros, DTI e finalidade.
3. **Power BI:** construção de relatório interativo para visualização dos indicadores e exploração por ano de concessão.
4. **Apresentação:** comunicação dos resultados, recomendações e limitações da análise.

## Recomendações de negócio

- Priorizar a revisão periódica de segmentos com taxas históricas de Charged Off mais elevadas, considerando também a quantidade de contratos.
- Avaliar grade, juros, DTI e finalidade em conjunto, evitando decisões baseadas em uma variável isolada.
- Validar os padrões em outras safras e investigar diferenças de composição da carteira.
- Complementar a análise com valores efetivamente recuperados e perdas financeiras líquidas.

## Limitações

A análise é histórica, restrita às concessões de 2011 a 2015 com prazo de 36 meses. A métrica de Charged Off é baseada na contagem de contratos encerrados selecionados, não no valor monetário perdido. Categorias de baixa representatividade exigem cautela: despesas educacionais, por exemplo, tinham apenas um contrato encerrado. O estudo não estabelece causalidade, não estima perdas líquidas e não prevê inadimplência individual.

## Estrutura do repositório

| Diretório ou arquivo | Conteúdo |
| --- | --- |
| [data/](data/) | Fonte e instruções para obtenção da base |
| [python/](python/) | Script de inspeção e preparação dos dados |
| [sql/](sql/) | Criação da tabela e das views analíticas |
| [dashboard/](dashboard/) | Relatório Power BI e imagens |
| [presentation/](presentation/) | Apresentação final do projeto |
| [requirements.txt](requirements.txt) | Dependências Python |

## Como reproduzir a análise

**Pré-requisitos:** Python com Pandas, PostgreSQL, pgAdmin (ou outro cliente SQL) e Power BI Desktop para abrir o relatório interativo.

1. Clone ou baixe este repositório.
2. Consulte [data/README.md](data/README.md), baixe o CSV original e coloque `accepted_2007_to_2018Q4.csv` no diretório `data/`.
3. A partir da raiz do projeto, instale as dependências e execute o script Python:

   ```bash
   python -m pip install -r requirements.txt
   python python/inspecao_dados.py
   ```

   O arquivo `data/credit_risk_data.csv` será gerado. O CSV original é grande; reserve memória e espaço em disco suficientes.

4. Crie um banco PostgreSQL e execute [estrutura_lending_club.sql](sql/estrutura_lending_club.sql).
5. Importe `credit_risk_data.csv` na tabela `public.emprestimos_lending_club` como CSV, com cabeçalho, delimitador vírgula, codificação UTF-8 e campos vazios tratados como nulos.
6. Execute [analise_credito.sql](sql/analise_credito.sql) para criar as 11 views.
7. Abra o relatório Power BI. Para atualizar os dados em outra instalação, ajuste a conexão com a fonte de dados conforme seu ambiente.

Os arquivos brutos e tratados não são distribuídos neste repositório; eles podem ser obtidos ou gerados seguindo essas instruções.

## Tecnologias

Python · Pandas · SQL · PostgreSQL · pgAdmin · Power BI · Visual Studio Code

---

## English summary

**Historical Credit Risk Analysis | Lending Club**

This TripleTen Data Analytics capstone project examines 603,736 loans issued between 2011 and 2015 with 36-month terms. Using Python (Pandas), PostgreSQL, SQL and Power BI, the analysis explores historical charged-off rates across loan origination cohorts, credit grades, interest-rate and debt-to-income bands, and loan purposes.

Among 603,589 loans classified as either Fully Paid or Charged Off, 84,227 were charged off (13.95%). The 2015 origination cohort recorded the highest rate (14.89%). Higher interest rates and debt-to-income ratios were associated with higher historical charged-off rates. These are descriptive findings, not evidence of causation or predictions of individual default.

The repository documents data preparation, database schema, 11 analytical SQL views, an interactive Power BI report and a business presentation. The charged-off rate measures contract counts rather than net financial losses.

**Author:** Camila Kugler Azevedo — Final Project, TripleTen.
