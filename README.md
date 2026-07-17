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