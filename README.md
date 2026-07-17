# Análise Preditiva e Segmentação de Clientes — E-commerce Olist

Projeto de ciência de dados end-to-end aplicado ao dataset público de e-commerce da 
Olist, desenvolvido como portfólio para a área de Ciência de Dados.

## 🎯 Objetivo

Analisar dados de pedidos, clientes e produtos de um marketplace brasileiro para:
- Identificar os principais fatores associados à insatisfação do cliente (review negativo)
- Segmentar a base de clientes por comportamento de compra (RFM)
- Gerar insights de negócio automatizados com IA generativa

## 📊 Dataset

[Brazilian E-Commerce Public Dataset by Olist](https://www.kaggle.com/olistbr/brazilian-ecommerce) 
— 9 tabelas relacionais com ~100 mil pedidos entre 2016 e 2018.

## 🛠️ Stack técnica

- **Python:** pandas, numpy, scikit-learn, matplotlib, seaborn
- **Machine Learning:** Random Forest (classificação), KMeans (clusterização)
- **IA Generativa:** Google Gemini API (engenharia de prompt: Few-Shot + Chain-of-Thought)
- **Banco de Dados:** SQLite (SQL puro: JOIN, WHERE, GROUP BY)
- **Ambiente:** Jupyter Notebooks, ambiente conda isolado

## 📁 Estrutura do projeto

```
notebooks/
  01_exploracao_inicial.ipynb       → consolidação das tabelas, limpeza inicial
  02_engenharia_features_eda.ipynb  → features derivadas, EDA e visualizações
  03_segmentacao_rfm_kmeans.ipynb   → segmentação de clientes e insights via LLM
  04_analise_sql.ipynb              → consultas SQL relacionais
sql/
  analises.sql                      → queries SQL documentadas
reports/
  img/                              → gráficos exportados das análises
  insights_clusters_llm.md          → insights gerados via IA generativa
data/
  raw/                              → dados originais (não versionados)
  processed/                        → dados tratados (não versionados)
```

## 🔍 Principais insights

**1. Atraso na entrega é o principal fator de insatisfação**

Pedidos atrasados têm **4,8x mais chance** de gerar review negativo (61,3% vs 12,8% 
em pedidos entregues no prazo).

![Impacto do atraso na satisfação do cliente](reports/img/atraso_review.png)

**2. Baixíssima taxa de recompra**

97% dos clientes realizaram apenas uma compra no período analisado — um desafio 
estrutural de retenção para o negócio.

**3. Distribuição de preços com cauda longa**

A maioria dos produtos custa menos de R$ 135 (mediana de R$ 75), com poucos itens de 
alto valor puxando a média para cima — padrão log-normal típico de e-commerce.

![Distribuição de preços dos produtos](reports/img/distribuicao_precos.png)

**4. Categoria do produto tem influência moderada na satisfação**

Categorias com produtos maiores/frágeis (móveis, cama/mesa/banho) apresentam taxas de 
review negativo ligeiramente maiores que categorias de itens menores — um efeito bem 
mais sutil que o do atraso na entrega.

![Taxa de review negativo por categoria](reports/img/categoria_review_negativo.png)

**5. Segmentação de clientes (RFM + KMeans, k=4)**

Número de clusters definido pelo Método do Cotovelo:

![Método do Cotovelo](reports/img/metodo_cotovelo.png)

| Segmento | Recência | Frequência | Valor Médio | % da base |
|---|---|---|---|---|
| Clientes Recentes | 132 dias | 1,0 | R$ 113,60 | 54,4% |
| Clientes Inativos/Dormentes | 393 dias | 1,0 | R$ 114,48 | 40,2% |
| Clientes que Recompram | 225 dias | 2,1 | R$ 243,05 | 3,0% |
| Clientes de Alto Valor | 243 dias | 1,0 | R$ 1.145,31 | 2,4% |

## 🤖 Modelo de Classificação

Random Forest para prever review negativo, com discussão explícita do trade-off entre 
precision e recall em cenário de classes desbalanceadas (~16% de reviews negativas):

| Métrica (classe negativa) | Padrão | Balanceado |
|---|---|---|
| Recall | 0,40 | **0,52** |
| Precision | 0,62 | 0,48 |
| Acurácia | 86,7% | 83,4% |

O modelo balanceado foi escolhido como versão final, priorizando a identificação de 
clientes insatisfeitos (recall) em detrimento da precisão geral.

## 🧠 Engenharia de Prompt

Geração automatizada de insights de negócio a partir dos clusters, usando Google Gemini 
com técnicas de:
- **Few-Shot:** exemplos de formato de resposta fornecidos no prompt
- **Chain-of-Thought:** raciocínio estruturado em etapas antes da conclusão

Resultado completo em [`reports/insights_clusters_llm.md`](reports/insights_clusters_llm.md).

## 🗄️ Consultas SQL

Consultas relacionais em SQLite cobrindo `JOIN`, `WHERE` e `GROUP BY`, replicando 
análises feitas anteriormente com pandas. Ver [`sql/analises.sql`](sql/analises.sql).

## ⚠️ Limitações conhecidas

- Identificada possível anomalia sistêmica em datas de entrega (concentração de 
  registros em 19/09/2017), não tratada nesta versão
- Segmentação RFM tem baixo poder discriminativo na dimensão Frequência, dado que 97% 
  da base comprou apenas uma vez
- Tratamento de nulos em features do modelo de classificação feito por remoção de 
  linhas (~1,4% da base), não por imputação

## 🚀 Como executar

```bash
git clone https://github.com/Talexandre-3/ecommerce-analise-preditiva.git
cd ecommerce-analise-preditiva
conda create -n radix-ecommerce python=3.11 -y
conda activate radix-ecommerce
pip install -r requirements.txt
```

Baixe o [dataset da Olist no Kaggle](https://www.kaggle.com/olistbr/brazilian-ecommerce) 
e extraia os CSVs em `data/raw/`.

## 👤 Autor

Thiago Pereira dos Santos Alexandre
