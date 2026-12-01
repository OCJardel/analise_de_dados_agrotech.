# 🌱 AgroTech Solutions — Análise de Dados

## 1. Sobre o projeto

O projeto AgroTech Solutions foi desenvolvido como atividade acadêmica do curso de **Análise e Desenvolvimento de Sistemas (ADS)**.

O objetivo é realizar o tratamento, a organização e a análise de uma base de dados agrícola, utilizando SQL para transformar registros em informações que auxiliem a tomada de decisões gerenciais.

O projeto está dividido em três etapas:

- **Parte 1 — Limpeza e tratamento de dados:** identificação e correção de inconsistências na base.
- **Parte 2 — Relatório gerencial:** consultas para analisar produtos, fornecedores, categorias, estados, quantidades e valores.
- **Parte 3 — Indicadores (KPIs):** criação de 10 indicadores para acompanhar o desempenho e apoiar decisões da empresa.

## 2. Integrante

Octavio Henrique

## 3. Tecnologias e ferramentas utilizadas

| Tecnologia/Ferramenta | Utilização |
|---|---|
| MySQL | Gerenciamento do banco de dados |
| SQL | Criação, tratamento e consulta dos dados |
| MySQL Workbench | Execução dos comandos SQL |
| GitHub | Armazenamento e compartilhamento do projeto |
| PowerPoint | Apresentação dos resultados e indicadores |

## 4. Estrutura do repositório

```text
analise_de_dados_agrotech/
│
├── README.md
├── analise_de_dados_agrotech.sql
└── AgroTech - Parte 3 - KPIs com Interpretacao Gerencial.pptx
```

## 5. Como executar o projeto

### Requisitos

- MySQL instalado.
- MySQL Workbench ou ferramenta compatível.
- Arquivo `analise_de_dados_agrotech.sql`.

### Passo a passo

1. Abra o MySQL Workbench.
2. Conecte-se ao servidor MySQL.
3. Crie ou selecione um banco de dados para a atividade.
4. Abra o arquivo `analise_de_dados_agrotech.sql`.
5. Execute o script na ordem apresentada.
6. Confira os resultados das consultas.

**Observação:** o script enviado começa pela criação da tabela `tb_vendas_agro`, mas não apresenta os comandos `CREATE DATABASE` e `USE`. Por isso, é necessário selecionar previamente o banco de dados correto.

Exemplo de preparação do ambiente:

```sql
CREATE DATABASE IF NOT EXISTS agrotech_solutions;

USE agrotech_solutions;
```

## 6. Estrutura da tabela e dicionário de dados

### Tabela: `tb_vendas_agro`

A tabela armazena os registros de produtos utilizados nas análises da AgroTech Solutions.

Cada linha representa um registro de produto cadastrado na base.

### Estrutura SQL

```sql
CREATE TABLE tb_vendas_agro (
    id INT PRIMARY KEY,
    produto VARCHAR(100),
    categoria VARCHAR(50),
    fornecedor VARCHAR(100),
    estado VARCHAR(50),
    quantidade INT,
    valor_unitario DECIMAL(10,2),
    data_venda DATE,
    estoque BOOLEAN
);
```

### Dicionário de dados

| Campo | Tipo | Descrição | Exemplo |
|---|---|---|---|
| id | INT | Identificador único do registro | 1 |
| produto | VARCHAR(100) | Nome do produto | Milho Safrinha |
| categoria | VARCHAR(50) | Categoria do produto | Grãos |
| fornecedor | VARCHAR(100) | Nome do fornecedor | AgroSul |
| estado | VARCHAR(50) | Estado relacionado ao registro | PR |
| quantidade | INT | Quantidade de unidades registradas | 120 |
| valor_unitario | DECIMAL(10,2) | Valor unitário do produto | 89.90 |
| data_venda | DATE | Data associada ao registro | 2025-01-10 |
| estoque | BOOLEAN | Indica se o produto está disponível | TRUE |

### Regras importantes

- `id`: identifica cada registro e não pode se repetir.
- `quantidade`: representa o número de unidades.
- `valor_unitario`: armazena valores monetários com duas casas decimais.
- `data_venda`: utiliza o formato de data do MySQL.
- `estoque`: utiliza `TRUE` para disponível e `FALSE` para indisponível.

## 7. Parte 1 — Limpeza e tratamento de dados

A base original começou com **75 registros**. Foram realizadas verificações e correções para melhorar a qualidade das informações.

### Questões de tratamento

| Nº | Procedimento | Ação realizada |
|---|---|---|
| 01 | Remoção de duplicados | Exclusão dos três registros duplicados |
| 02 | Nomes dos produtos | Correção de erros de digitação |
| 03 | Fornecedores | Padronização dos nomes |
| 04 | Valores unitários | Correção de preços inconsistentes |
| 05 | Quantidades | Correção de quantidades negativas ou zeradas |
| 06 | Estados | Padronização das siglas |
| 07 | Categorias | Correção de grafia e acentuação |
| 08 | Datas | Exclusão de registros posteriores a 31/12/2025 |
| 09 | Registros de teste | Comando para remover dados de teste |
| 10 | Bloqueio comercial | Atualização da disponibilidade de defensivos acima de R$ 800,00 |

### Recursos SQL utilizados

**SELECT — visualizar os dados antes da alteração**

```sql
SELECT *
FROM tb_vendas_agro;
```

**UPDATE — corrigir informações**

```sql
UPDATE tb_vendas_agro
SET estado = 'PR'
WHERE estado = 'PARANA';
```

**DELETE — excluir registros**

```sql
DELETE FROM tb_vendas_agro
WHERE data_venda > '2025-12-31';
```

**CASE WHEN — realizar diferentes correções**

```sql
UPDATE tb_vendas_agro
SET fornecedor = CASE fornecedor
    WHEN 'Campo Vrede' THEN 'Campo Verde'
    WHEN 'NutriCamp' THEN 'NutriCampo'
    WHEN 'Bio Planti' THEN 'BioPlant'
END
WHERE fornecedor IN (
    'Campo Vrede',
    'NutriCamp',
    'Bio Planti'
);
```

### Resultado do tratamento

| Etapa | Registros |
|---|---:|
| Base inicial | 75 |
| Duplicados removidos | 3 |
| Datas posteriores ao limite removidas | 4 |
| Base após essas exclusões | **68** |

As demais etapas corrigem informações ou alteram a disponibilidade sem excluir os registros.

A questão 09 também apresenta o comando de exclusão de registros de teste. Como os registros identificados como teste possuem datas posteriores ao limite estabelecido na questão 08, eles já terão sido removidos caso a execução siga essa ordem.

## 8. Parte 2 — Relatório gerencial

Foram elaboradas 10 consultas para analisar a base tratada.

### Recursos SQL utilizados

| Comando | Finalidade |
|---|---|
| SELECT | Consultar informações |
| WHERE | Filtrar registros |
| GROUP BY | Agrupar resultados |
| ORDER BY | Ordenar resultados |
| COUNT() | Contar registros |
| SUM() | Somar valores |
| AVG() | Calcular médias |
| MAX() | Identificar o maior valor |
| MIN() | Identificar o menor valor |
| LIKE | Pesquisar padrões de texto |
| BETWEEN | Filtrar intervalos |
| HAVING | Filtrar agrupamentos |
| Subqueries | Executar consultas dentro de outras consultas |

### Consultas desenvolvidas

| Nº | Consulta | Objetivo |
|---|---|---|
| 01 | Produtos disponíveis | Contar registros com estoque TRUE |
| 02 | Participação dos fornecedores | Contar registros por fornecedor |
| 03 | Produtos de maior valor unitário | Identificar produtos com maiores valores |
| 04 | Valor médio por categoria | Calcular a média dos preços |
| 05 | Distribuição por estado | Contar registros por estado |
| 06 | Sementes e grãos disponíveis | Filtrar categorias disponíveis |
| 07 | Produtos com grande quantidade | Identificar quantidades superiores a 200 |
| 08 | Valor potencial do estoque disponível | Calcular o valor potencial disponível |
| 09 | Produtos indisponíveis por categoria | Agrupar registros com estoque FALSE |
| 10 | Vendas entre março e maio de 2025 | Consultar registros em um período |

### Exemplos de consultas

**Quantidade de registros disponíveis**

```sql
SELECT COUNT(*) AS total_registros
FROM tb_vendas_agro
WHERE estoque = TRUE;
```

**Quantidade de registros por fornecedor**

```sql
SELECT
    fornecedor,
    COUNT(*) AS quantidade_registros
FROM tb_vendas_agro
GROUP BY fornecedor
ORDER BY quantidade_registros DESC;
```

**Valor médio por categoria**

```sql
SELECT
    categoria,
    ROUND(AVG(valor_unitario), 2) AS valor_medio
FROM tb_vendas_agro
GROUP BY categoria;
```

**Valor potencial do estoque disponível**

```sql
SELECT
    ROUND(SUM(quantidade * valor_unitario), 2)
    AS valor_potencial_estoque
FROM tb_vendas_agro
WHERE estoque = TRUE;
```

**Consulta por período**

```sql
SELECT
    produto,
    categoria,
    data_venda,
    valor_unitario,
    estado
FROM tb_vendas_agro
WHERE data_venda BETWEEN '2025-03-01' AND '2025-05-31'
ORDER BY data_venda ASC;
```

### Resultados gerenciais observados

| Análise | Resultado |
|---|---:|
| Registros disponíveis | 48 |
| Fornecedor com mais registros | Campo Verde — 16 |
| Categoria com mais registros | Grãos — 16 |
| Estado com mais registros | MT — 14 |
| Valor potencial do estoque disponível | R$ 769.784,00 |
| Registros com quantidade superior a 200 | 11 |

**Importante:** `COUNT(*)` contabiliza registros, enquanto `SUM(quantidade)` contabiliza unidades. São medidas diferentes e não devem ser confundidas.

## 9. Parte 3 — Indicadores de desempenho (KPIs)

Foram desenvolvidos 10 indicadores-chave de desempenho para acompanhar a situação dos produtos e apoiar a tomada de decisões.

### KPI 01 — Taxa de disponibilidade

**Objetivo:** medir o percentual de registros disponíveis para comercialização em relação ao total cadastrado.

**Fórmula:**

```text
(Registros disponíveis / Total de registros) × 100
```

**SQL:**

```sql
SELECT ROUND(
    CASE
        WHEN (SELECT COUNT(*) FROM tb_vendas_agro) = 0
        THEN 0
        ELSE
            (SELECT COUNT(*)
             FROM tb_vendas_agro
             WHERE estoque = TRUE) * 100.0 /
            (SELECT COUNT(*) FROM tb_vendas_agro)
    END,
    2
) AS taxa_disponibilidade_percentual;
```

**Resultado:** 70,59%.

**Interpretação:** permite acompanhar a proporção de registros disponíveis. Um percentual menor pode indicar maior indisponibilidade.

### KPI 02 — Total de unidades disponíveis

**Objetivo:** identificar a quantidade total de unidades nos registros disponíveis.

```sql
SELECT SUM(quantidade) AS total_unidades_disponiveis
FROM tb_vendas_agro
WHERE estoque = TRUE;
```

**Resultado:** 5.681 unidades.

**Interpretação:** auxilia no acompanhamento do volume de unidades disponíveis e no planejamento de reposição.

### KPI 03 — Média de unidades disponíveis

**Objetivo:** identificar a quantidade média de unidades por registro disponível.

```sql
SELECT ROUND(AVG(quantidade), 2) AS media_unidades
FROM tb_vendas_agro
WHERE estoque = TRUE;
```

**Resultado:** 118,35 unidades.

**Interpretação:** permite acompanhar a quantidade média armazenada por registro disponível.

### KPI 04 — Valor potencial do estoque disponível

**Objetivo:** calcular o valor potencial dos produtos disponíveis.

**Fórmula:**

```text
Quantidade × Valor unitário
```

**SQL:**

```sql
SELECT ROUND(
    SUM(quantidade * valor_unitario), 2
) AS valor_potencial_disponivel
FROM tb_vendas_agro
WHERE estoque = TRUE;
```

**Resultado:** R$ 769.784,00.

**Interpretação:** demonstra o valor potencial associado aos produtos disponíveis.

### KPI 05 — Valor potencial do estoque indisponível

**Objetivo:** identificar o valor potencial dos produtos indisponíveis.

```sql
SELECT ROUND(
    SUM(quantidade * valor_unitario), 2
) AS valor_potencial_indisponivel
FROM tb_vendas_agro
WHERE estoque = FALSE;
```

**Resultado:** R$ 326.690,50.

**Interpretação:** permite identificar o valor potencial associado aos produtos indisponíveis e investigar as causas dessa situação.

### KPI 06 — Participação dos fornecedores

**Objetivo:** comparar a participação de cada fornecedor no total de registros cadastrados.

**Fórmula:**

```text
(Registros do fornecedor / Total de registros) × 100
```

**SQL:**

```sql
SELECT
    fornecedor,
    COUNT(*) AS quantidade_registros,
    ROUND(
        CASE
            WHEN (SELECT COUNT(*) FROM tb_vendas_agro) = 0
            THEN 0
            ELSE COUNT(*) * 100.00 /
                 (SELECT COUNT(*) FROM tb_vendas_agro)
        END,
        2
    ) AS participacao_percentual
FROM tb_vendas_agro
GROUP BY fornecedor
ORDER BY quantidade_registros DESC;
```

**Resultado de destaque:** Campo Verde — 23,53%.

**Interpretação:** demonstra quais fornecedores possuem maior participação nos registros cadastrados.

### KPI 07 — Índice de concentração dos fornecedores (HHI)

**Objetivo:** medir o nível de concentração dos registros entre os fornecedores.

**Regra de cálculo:** somar o quadrado da participação percentual de cada fornecedor.

**SQL:**

```sql
SELECT
    ROUND(
        SUM(
            CASE
                WHEN total_registros = 0 THEN 0
                ELSE
                    (quantidade_fornecedor * 100.0 / total_registros) *
                    (quantidade_fornecedor * 100.0 / total_registros)
            END
        ),
        2
    ) AS indice_concentracao
FROM (
    SELECT
        fornecedor,
        COUNT(*) AS quantidade_fornecedor,
        (SELECT COUNT(*) FROM tb_vendas_agro)
            AS total_registros
    FROM tb_vendas_agro
    GROUP BY fornecedor
) AS participacao;
```

**Resultado:** 1.769,03.

**Interpretação:** permite avaliar se os registros estão distribuídos entre vários fornecedores ou concentrados em poucos. O indicador mede a distribuição dos registros cadastrados, não a participação financeira nas compras.

### KPI 08 — Participação das categorias

**Objetivo:** comparar a representatividade de cada categoria no cadastro de produtos.

```sql
SELECT
    categoria,
    COUNT(*) AS quantidade_registros,
    ROUND(
        CASE
            WHEN (SELECT COUNT(*) FROM tb_vendas_agro) = 0
            THEN 0
            ELSE COUNT(*) * 100.0 /
                 (SELECT COUNT(*) FROM tb_vendas_agro)
        END,
        2
    ) AS participacao_percentual
FROM tb_vendas_agro
GROUP BY categoria
ORDER BY quantidade_registros DESC;
```

**Resultado de destaque:** Grãos — 23,53%.

**Interpretação:** permite identificar as categorias com maior representatividade no cadastro.

### KPI 09 — Distribuição dos produtos por estado

**Objetivo:** analisar a distribuição dos registros entre os estados atendidos pela empresa.

```sql
SELECT
    estado,
    COUNT(*) AS quantidade_registros,
    ROUND(
        CASE
            WHEN (SELECT COUNT(*) FROM tb_vendas_agro) = 0
            THEN 0
            ELSE COUNT(*) * 100.0 /
                 (SELECT COUNT(*) FROM tb_vendas_agro)
        END,
        2
    ) AS participacao_percentual
FROM tb_vendas_agro
GROUP BY estado
ORDER BY quantidade_registros DESC;
```

**Resultado de destaque:** MT — 20,59%.

**Interpretação:** demonstra quais estados possuem maior participação nos registros cadastrados.

### KPI 10 — Valor unitário médio por categoria

**Objetivo:** comparar o valor unitário médio dos produtos entre as categorias.

```sql
SELECT
    categoria,
    ROUND(AVG(valor_unitario), 2) AS valor_medio
FROM tb_vendas_agro
GROUP BY categoria
ORDER BY valor_medio DESC;
```

**Resultado de destaque:** Defensivos — R$ 739,91.

**Interpretação:** permite identificar quais categorias apresentam os maiores e menores valores unitários médios.

### Resumo dos 10 KPIs

| Código | Indicador | Resultado |
|---|---|---:|
| KPI 01 | Taxa de disponibilidade | 70,59% |
| KPI 02 | Total de unidades disponíveis | 5.681 |
| KPI 03 | Média de unidades disponíveis | 118,35 |
| KPI 04 | Valor potencial disponível | R$ 769.784,00 |
| KPI 05 | Valor potencial indisponível | R$ 326.690,50 |
| KPI 06 | Participação dos fornecedores | 23,53% |
| KPI 07 | Concentração dos fornecedores (HHI) | 1.769,03 |
| KPI 08 | Participação das categorias | 23,53% |
| KPI 09 | Distribuição por estado | 20,59% |
| KPI 10 | Valor unitário médio | R$ 739,91 |

## 10. Conclusão gerencial

A análise da base permitiu identificar informações importantes sobre a disponibilidade dos produtos, a participação dos fornecedores, a distribuição regional e os valores potenciais do estoque.

Três indicadores foram destacados para apoiar as decisões da diretoria:

- **KPI 01 — Taxa de disponibilidade:** acompanha a proporção de registros disponíveis para comercialização.
- **KPI 05 — Valor potencial do estoque indisponível:** demonstra o valor potencial associado aos produtos indisponíveis.
- **KPI 06 — Participação dos fornecedores:** identifica a representatividade de cada fornecedor na base.

Esses indicadores podem auxiliar no acompanhamento do estoque, na análise dos fornecedores e na definição de prioridades operacionais.

## 11. Arquivos do projeto

| Arquivo | Descrição |
|---|---|
| `analise_de_dados_agrotech.sql` | Script de criação, carga, tratamento e análise dos dados |
| `AgroTech - Parte 3 - KPIs com Interpretacao Gerencial.pptx` | Apresentação dos 10 indicadores e suas interpretações |
| `README.md` | Documentação geral do projeto |

---

**Projeto acadêmico — Análise e Desenvolvimento de Sistemas (ADS).**

