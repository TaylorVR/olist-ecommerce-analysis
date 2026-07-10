# Olist E-commerce — Análise de Performance Comercial

Projecto de análise de dados desenvolvido com o dataset público da Olist, plataforma brasileira de e-commerce. O dataset contém mais de 100.000 pedidos entre 2016 e 2018 e está disponível gratuitamente no Kaggle.

O objectivo foi praticar SQL e Power BI respondendo a perguntas reais de negócio, como faria um analista numa equipa de produto ou operações.

---

## Ferramentas utilizadas

- SQL Server — extracção e análise dos dados
- Power BI — visualização e dashboard final
- Dataset original: https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce

---

## Perguntas analisadas

**1. Quais categorias geram mais receita e têm melhor avaliação?**

health_beauty lidera com R$123M em receita e avaliação média de 4.19. Já bed_bath_table, apesar de ser o terceiro maior em receita, tem avaliação de apenas 3.92 — o que sugere problemas de qualidade ou entrega que podem afectar a retenção.

**2. Qual o impacto do tempo de entrega na satisfação do cliente?**

A correlação é bastante clara. Entregas até 10 dias mantêm avaliação acima de 4.2. A partir dos 29 dias a avaliação cai abaixo de 3.0. Isso dá um threshold concreto para definir SLAs de entrega.

**3. Quais estados têm melhor e pior performance?**

SP domina com quase metade da receita total e tempo médio de entrega de 8 dias. Estados do Norte como AM e AP têm entregas de 26-28 dias, mas mantêm avaliações razoáveis — possivelmente porque o cliente já tem essa expectativa. O caso mais preocupante é o RJ: segundo maior mercado, mas com avaliação de 3.87.

**4. O que distingue os top vendedores dos restantes?**

Os vendedores do Top 10% combinam alto volume com avaliações consistentemente acima de 4.0. Os do Bottom 10% têm muita variância na avaliação, o que sugere inconsistência na operação mais do que baixo volume.

---

## Estrutura do repositório

```
queries/
    01_receita_por_categoria.sql
    02_entrega_vs_avaliacao.sql
    03_performance_geografica.sql
    04_segmentacao_vendedores.sql

data/
    01_receita_por_categoria.csv
    02_entrega_vs_avaliacao.csv
    03_performance_geografica.csv
    04_segmentacao_vendedores.csv

dashboard/
    olist_dashboard.pbix
```

---

## Como reproduzir

1. Faz download do dataset no Kaggle (link acima)
2. Importa os 9 CSVs para o SQL Server
3. Corre as queries na ordem numerada
4. Abre o ficheiro .pbix no Power BI Desktop e actualiza a fonte de dados para a tua instância local

---

## Notas

Este é o meu primeiro projecto de portfólio em dados. Estou em transição de carreira para a área de Data Analytics, com background em gestão comercial B2B e certificações em Google Data Analytics e Python (University of Michigan). Qualquer feedback é bem-vindo.

Victor Oliveira
LinkedIn: linkedin.com/in/vireoliveira
