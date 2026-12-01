CREATE DATABASE agropecuaria_db;
USE agropecuaria_db;

create table tb_vendas_agro ( 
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

INSERT INTO tb_vendas_agro
(id, produto, categoria, fornecedor, estado, quantidade, valor_unitario, data_venda, estoque)
VALUES
(1, 'Milho Safrinha', 'Grãos', 'AgroSul', 'PR', 120, 89.90, '2025-01-10', true),
(2, 'Soja Premium', 'Grãos', 'Campo Verde', 'MT', 200, 145.50, '2025-01-15', true),
(3, 'Ração Bovina 25kg', 'Rações', 'NutriCampo', 'SC', 80, 110.00, '2025-01-18', true),
(4, 'Fertilizante NPK', 'Fertilizantes', 'AgroMax', 'GO', 50, 320.75, '2025-01-22', false),
(5, 'Herbicida ForteMax', 'Defensivos', 'BioPlant', 'MS', 30, 450.00, '2025-01-25', true),
(6, 'Calcário Agrícola', 'Minerais', 'Solo Forte', 'PR', 300, 45.90, '2025-01-27', true),
(7, 'Semente de Trigo', 'Sementes', 'AgroSul', 'RS', 90, 99.99, '2025-02-01', false),
(8, 'Inseticida Power', 'Defensivos', 'Campo Verde', 'MT', 25, 599.00, '2025-02-03', true),
(9, 'Farelo de Soja', 'Rações', 'NutriCampo', 'SC', 110, 76.50, '2025-02-05', true),
(10, 'Adubo Orgânico', 'Fertilizantes', 'BioPlant', 'SP', 60, 180.00, '2025-02-08', true),
(11, 'Milheto', 'Sementes', 'AgroSul', 'GO', 70, 88.80, '2025-02-10', false),
(12, 'Sal Mineral Bovino', 'Minerais', 'NutriCampo', 'MG', 95, 67.40, '2025-02-12', true),
(13, 'Soja Convencional', 'Grãos', 'Campo Verde', 'MT', 180, 139.00, '2025-02-15', true),
(14, 'Ração Suína 20kg', 'Rações', 'NutriCampo', 'SC', 55, 98.00, '2025-02-17', false),
(15, 'Fungicida Max', 'Defensivos', 'AgroMax', 'PR', 22, 799.90, '2025-02-20', true),
(16, 'Semente de Aveia', 'Sementes', 'AgroSul', 'RS', 65, 72.30, '2025-02-22', true),
(17, 'Ureia Agrícola', 'Fertilizantes', 'Solo Forte', 'GO', 140, 210.00, '2025-02-25', true),
(18, 'Milho Híbrido', 'Grãos', 'Campo Verde', 'MS', 210, 155.90, '2025-03-01', false),
(19, 'Ração Equina', 'Rações', 'NutriCampo', 'SP', 40, 132.75, '2025-03-04', true),
(20, 'Herbicida Select', 'Defensivos', 'BioPlant', 'MT', 28, 499.90, '2025-03-06', true),
(21, 'Calcário Premium', 'Minerais', 'Solo Forte', 'PR', 310, 55.50, '2025-03-08', true),
(22, 'Semente de Pastagem', 'Sementes', 'AgroSul', 'GO', 85, 120.00, '2025-03-10', false),
(23, 'Soja Exportação', 'Grãos', 'Campo Verde', 'MT', 260, 160.00, '2025-03-12', true),
(24, 'Fertilizante Potássico', 'Fertilizantes', 'AgroMax', 'MS', 48, 420.00, '2025-03-14', true),
(25, 'Inseticida Ultra', 'Defensivos', 'BioPlant', 'SP', 18, 890.00, '2025-03-16', false),
(26, 'Ração Avícola', 'Rações', 'NutriCampo', 'SC', 130, 89.50, '2025-03-18', true),
(27, 'Milho Orgânico', 'Grãos', 'AgroSul', 'PR', 95, 110.00, '2025-03-20', true),
(28, 'Adubo Nitrogenado', 'Fertilizantes', 'Solo Forte', 'GO', 75, 275.00, '2025-03-22', true),
(29, 'Semente de Arroz', 'Sementes', 'Campo Verde', 'RS', 60, 140.00, '2025-03-24', false),
(30, 'Fungicida Premium', 'Defensivos', 'AgroMax', 'MT', 15, 950.00, '2025-03-26', true),
(31, 'Farelo Bovino', 'Rações', 'NutriCampo', 'MG', 120, 82.30, '2025-03-28', true),
(32, 'Soja Safra 2025', 'Grãos', 'Campo Verde', 'MS', 230, 150.00, '2025-03-30', false),
(33, 'Calcário Fino', 'Minerais', 'Solo Forte', 'PR', 340, 42.00, '2025-04-01', true),
(34, 'Herbicida AgroPlus', 'Defensivos', 'BioPlant', 'GO', 26, 620.00, '2025-04-03', true),
(35, 'Ração Premium Bovina', 'Rações', 'NutriCampo', 'SC', 88, 145.00, '2025-04-05', false),
(36, 'Semente de Feijão', 'Sementes', 'AgroSul', 'PR', 77, 115.90, '2025-04-07', true),
(37, 'Milho Tradicional', 'Grãos', 'Campo Verde', 'MT', 170, 100.00, '2025-04-10', true),
(38, 'Fertilizante Especial', 'Fertilizantes', 'AgroMax', 'SP', 54, 380.00, '2025-04-12', true),
(39, 'Inseticida Verde', 'Defensivos', 'BioPlant', 'MS', 19, 720.00, '2025-04-15', false),
(40, 'Sal Mineral Premium', 'Minerais', 'Solo Forte', 'MG', 105, 92.00, '2025-04-18', true),
(41, 'Ração Ovina', 'Rações', 'NutriCampo', 'RS', 66, 118.00, '2025-04-20', true),
(42, 'Soja Natural', 'Grãos', 'Campo Verde', 'GO', 190, 148.00, '2025-04-22', false),
(43, 'Semente Especial', 'Sementes', 'AgroSul', 'PR', 59, 132.50, '2025-04-24', true),
(44, 'Fungicida Rural', 'Defensivos', 'AgroMax', 'MT', 24, 845.00, '2025-04-26', true),
(45, 'Adubo Premium', 'Fertilizantes', 'Solo Forte', 'SC', 81, 299.90, '2025-04-28', false),
(46, 'Milho Exportação', 'Grãos', 'Campo Verde', 'MS', 250, 170.00, '2025-05-01', true),
(47, 'Ração Campo Forte', 'Rações', 'NutriCampo', 'GO', 74, 136.40, '2025-05-03', true),
(48, 'Calcário Rural', 'Minerais', 'Solo Forte', 'PR', 330, 48.90, '2025-05-05', false),
(49, 'Herbicida Platinum', 'Defensivos', 'BioPlant', 'SP', 17, 980.00, '2025-05-07', true),
(50, 'Semente Premium', 'Sementes', 'AgroSul', 'RS', 68, 155.00, '2025-05-10', true),

-- REGISTROS COM PROBLEMAS PARA LIMPEZA E TRATAMENTO DE DADOS

-- PRODUTOS DUPLICADOS
(51, 'Milho Safrinha', 'Grãos', 'AgroSul', 'PR', 120, 89.90, '2025-05-12', true),
(52, 'Soja Premium', 'Grãos', 'Campo Verde', 'MT', 200, 145.50, '2025-05-12', true),
(53, 'Ração Bovina 25kg', 'Rações', 'NutriCampo', 'SC', 80, 110.00, '2025-05-12', true),

-- NOMES INCORRETOS DE PRODUTOS
(54, 'Milhho Safrinha', 'Grãos', 'AgroSul', 'PR', 95, 88.00, '2025-05-13', true),
(55, 'Sojjja Premium', 'Grãos', 'Campo Verde', 'MT', 180, 140.00, '2025-05-13', true),
(56, 'Racão Bovina 25kg', 'Rações', 'NutriCampo', 'SC', 70, 105.00, '2025-05-13', true),
(57, 'Fertilizanti NPK', 'Fertilizantes', 'AgroMax', 'GO', 45, 310.00, '2025-05-13', false),
(58, 'Insetcida Power', 'Defensivos', 'Campo Verde', 'MT', 20, 580.00, '2025-05-13', true),

-- FORNECEDORES ESCRITOS ERRADOS
(59, 'Milho Híbrido', 'Grãos', 'Campo Vrede', 'MS', 190, 150.00, '2025-05-14', true),
(60, 'Ração Equina', 'Rações', 'NutriCamp', 'SP', 38, 130.00, '2025-05-14', true),
(61, 'Herbicida Select', 'Defensivos', 'Bio Planti', 'MT', 27, 495.00, '2025-05-14', true),

-- PREÇOS INCORRETOS / SUSPEITOS
(62, 'Soja Exportação', 'Grãos', 'Campo Verde', 'MT', 250, 1.99, '2025-05-15', true),
(63, 'Fungicida Premium', 'Defensivos', 'AgroMax', 'MT', 12, 99999.99, '2025-05-15', true),
(64, 'Calcário Premium', 'Minerais', 'Solo Forte', 'PR', 300, -45.00, '2025-05-15', true),
(65, 'Adubo Nitrogenado', 'Fertilizantes', 'Solo Forte', 'GO', 70, 0.00, '2025-05-15', true),

-- QUANTIDADES INCORRETAS
(66, 'Milho Tradicional', 'Grãos', 'Campo Verde', 'MT', -10, 100.00, '2025-05-16', true),
(67, 'Ração Ovina', 'Rações', 'NutriCampo', 'RS', 0, 118.00, '2025-05-16', true),

-- ESTADOS INCORRETOS
(68, 'Semente Especial', 'Sementes', 'AgroSul', 'PARANA', 59, 132.50, '2025-05-16', true),
(69, 'Herbicida Platinum', 'Defensivos', 'BioPlant', 'SÃO PAULO', 17, 980.00, '2025-05-16', true),

-- CATEGORIAS INCORRETAS
(70, 'Milho Exportação', 'Graos', 'Campo Verde', 'MS', 250, 170.00, '2025-05-17', true),
(71, 'Ração Campo Forte', 'Racao', 'NutriCampo', 'GO', 74, 136.40, '2025-05-17', true),

-- DATAS INCONSISTENTES
(72, 'Calcário Rural', 'Minerais', 'Solo Forte', 'PR', 330, 48.90, '2035-01-01', false),
(73, 'Semente Premium', 'Sementes', 'AgroSul', 'RS', 68, 155.00, '2028-12-30', true),

-- REGISTROS COMPLETAMENTE INCONSISTENTES
(74, 'XXXXX', 'ERRO', 'DESCONHECIDO', 'XX', -999, -500.00, '2040-01-01', false),
(75, 'TESTE PRODUTO', 'TESTE', 'TESTE', 'TT', 99999, 999999.99, '2099-01-01', true);

SELECT * FROM tb_vendas_agro;

-- Parte 1 — Limpeza e Tratamento de Dados
-- 01. Remoção de registros duplicados
SELECT * FROM tb_vendas_agro
WHERE produto IN ('Milho Safrinha', 'Soja Premium', 'Ração Bovina 25kg')
AND id NOT IN (
SELECT id_original FROM ( SELECT MIN(id) AS id_original FROM tb_vendas_agro
WHERE produto IN ( 'Milho Safrinha', 'Soja Premium', 'Ração Bovina 25kg')
GROUP BY produto
) AS originais 
);

DELETE FROM tb_vendas_agro
WHERE produto IN ('Milho Safrinha', 'Soja Premium', 'Ração Bovina 25kg')
AND id NOT IN (
SELECT id_original FROM ( SELECT MIN(id) AS id_original FROM tb_vendas_agro
WHERE produto IN ( 'Milho Safrinha', 'Soja Premium', 'Ração Bovina 25kg')
GROUP BY produto
) AS originais 
);

SELECT * FROM tb_vendas_agro;
-- 02. Padronização dos nomes dos produtos
Durante a importação, alguns produtos foram cadastrados com erros ortográficos, prejudicando os filtros de busca e os relatórios.
Localize os registros incorretos e atualize a coluna produto conforme o padrão oficial:
Nome incorreto	Nome correto
Milhho Safrinha	Milho Safrinha
Sojjja Premium	Soja Premium
Racão Bovina 25kg	Ração Bovina 25kg
Fertilizanti NPK	Fertilizante NPK
Insetcida Power	Inseticida Power
Os nomes deverão apresentar exatamente a grafia e a acentuação da coluna “Nome correto”.
SELECT * FROM tb_vendas_agro
WHERE produto IN ( 'Milhho Safrinha', 'Sojjja Premium', 'Racão Bovina 25kg', 'Fertlizanti NPK', 'Insetcida Power');

UPDATE tb_vendas_agro
SET produto = CASE produto
WHEN 'Milhho Safrinha' THEN 'Milho Safrinha'
WHEN 'Sojja Premium' THEN 'Soja Premium'
WHEN 'Racão Bovina 25kg' THEN 'Ração Bovina 25kg'
WHEN 'Fertilizanti NPK' THEN 'Fertilizante NPK'
WHEN 'Insetcida Power' THEN 'Inseticida Power'
END
WHERE produto IN (
'Milhho Safrinha',
'Sojja Premium',
'Racão Bovina 25kg',
'Fertilizanti NPK',
'Insetcida Power'
);

SELECT id, produto
FROM tb_vendas_agro
WHERE produto IN (
    'Milho Safrinha',
    'Soja Premium',
    'Ração Bovina 25kg',
    'Fertilizante NPK',
    'Inseticida Power'
)
ORDER BY id;

-- 03. Padronização dos fornecedores
Após a integração das filiais, a diretoria identificou erros nos nomes de alguns fornecedores.
Atualize a coluna fornecedor conforme a referência oficial:
Nome incorreto	Nome correto
Campo Vrede	Campo Verde
NutriCamp	NutriCampo
Bio Planti	BioPlant
Todos os registros com essas grafias incorretas deverão ser corrigidos.

SELECT * FROM tb_vendas_agro
WHERE fornecedor IN ( 'Campo Vrede', 'NutriCamp', 'Bio Planti');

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

-- 04. Correção dos valores unitários
O setor financeiro encontrou registros com valores unitários negativos, zerados ou fora do padrão comercial.
Corrija a coluna valor_unitario dos registros inconsistentes:
Produto	Problema encontrado	Valor correto
Soja Exportação	Valor muito baixo	R$ 160,00
Fungicida Premium	Valor extremamente alto	R$ 950,00
Calcário Premium	Valor negativo	R$ 55,50
Adubo Nitrogenado	Valor zerado	R$ 275,00
Utilize filtros que identifiquem os registros com valores incorretos. Todos os produtos deverão permanecer cadastrados.
SELECT * FROM tb_vendas_agro
WHERE (produto = 'Soja Exportação' AND valor_unitario < 10)
OR
(produto = 'Fungicida Premium' AND valor_unitario > 1000)
OR
(produto = 'Calcário Premium' AND valor_unitario < 0)
OR
(produto = 'Adubo Nitrogenado' AND valor_unitario = 0);

UPDATE tb_vendas_agro
SET valor_unitario = CASE
WHEN produto = 'Soja Exportação' THEN 160.00
WHEN produto = 'Fungicida Premium' THEN 950.00
WHEN produto = 'Calcário Premium' THEN 55.50
WHEN produto = 'Adubo Nitrogenado' THEN 275.00
END
WHERE (produto = 'Soja Exportação' AND valor_unitario < 10)
OR
(produto = 'Fungicida Premium' AND valor_unitario > 1000)
OR
(produto = 'Calcário Premium' AND valor_unitario < 0)
OR
(produto = 'Adubo Nitrogenado' AND valor_unitario = 0);

-- 05. Correção das quantidades
A equipe de estoque encontrou quantidades negativas e zeradas em registros que deveriam possuir unidades armazenadas.
Atualize a coluna quantidade conforme os valores definidos pela coordenação logística:
Produto	Quantidade incorreta	Quantidade correta
Milho Tradicional	-10	170
Ração Ovina	0	66
Preserve os demais dados dos registros.
SELECT * FROM tb_vendas_agro
WHERE( produto = 'Milho Tradicional' AND quantidade < 0)
OR
(produto = 'Ração Ovina' AND quantidade = 0);

UPDATE tb_vendas_agro
SET quantidade = CASE
WHEN produto = 'Milho Tradicional' THEN 170
WHEN produto = 'Ração Ovina' THEN 66
END
WHERE( produto = 'Milho Tradicional' AND quantidade < 0)
OR
(produto = 'Ração Ovina' AND quantidade = 0);

-- 06. Padronização dos estados
Alguns estados foram cadastrados por extenso, em desacordo com o padrão utilizado pela empresa.
Atualize a coluna estado conforme a tabela:
Estado incorreto	Estado correto
PARANA	PR
SÃO PAULO	SP
Todos os registros com esses valores deverão ser corrigidos.
SELECT * FROM tb_vendas_agro
WHERE estado IN ('PARANA', 'SÃO PAULO');

UPDATE tb_vendas_agro
SET estado = CASE
WHEN estado = 'PARANA' THEN 'PR'
WHEN estado = 'SÃO PAULO' THEN 'SP'
END
WHERE estado IN ('PARANA', 'SÃO PAULO');

-- 07. Padronização das categorias
A equipe de governança identificou categorias sem acentuação ou fora do padrão oficial.
Atualize a coluna categoria conforme a referência:
Categoria incorreta	Categoria correta
Graos	Grãos
Racao	Rações
Todos os registros relacionados deverão ser corrigidos.
SELECT * FROM tb_vendas_agro
WHERE categoria IN ('Graos', 'Racao');

UPDATE tb_vendas_agro
SET categoria = CASE
WHEN categoria = 'Graos' THEN 'Grãos'
WHEN categoria = 'Racao' THEN 'Rações'
END
WHERE categoria IN ('Graos', 'Racao');

-- 08. Exclusão de datas incompatíveis
Para esta atividade, considere 31 de dezembro de 2025 como a data limite do período operacional válido da empresa.
Remova permanentemente todos os registros cuja data_venda seja posterior a essa data, independentemente do produto ou de sua disponibilidade.
SELECT * FROM tb_vendas_agro
WHERE data_venda > '2025-12-31';

DELETE FROM tb_vendas_agro
WHERE data_venda > '2025-12-31';

-- 09. Exclusão de registros de teste
Registros utilizados pela equipe de desenvolvimento foram inseridos indevidamente na base.
Elabore um comando para remover registros que apresentem qualquer uma destas condições:
Produto igual a XXXXX ou TESTE PRODUTO;
-- Categoria igual a ERRO ou TESTE;
-- Fornecedor igual a DESCONHECIDO ou TESTE.
Observação: esses registros podem já ter sido excluídos na questão 08 devido às datas inválidas. Mesmo assim, apresente o comando desta questão. Nesse caso, é esperado que ele não encontre registros para excluir.
SELECT *
FROM tb_vendas_agro
WHERE
    produto IN ('XXXXX', 'TESTE PRODUTO')
    OR categoria IN ('ERRO', 'TESTE')
    OR fornecedor IN ('DESCONHECIDO', 'TESTE');

-- Excluir
DELETE FROM tb_vendas_agro
WHERE
    produto IN ('XXXXX', 'TESTE PRODUTO')
    OR categoria IN ('ERRO', 'TESTE')
    OR fornecedor IN ('DESCONHECIDO', 'TESTE');
-- 10. Bloqueio comercial de defensivos
A diretoria decidiu bloquear temporariamente defensivos agrícolas de alto valor para reavaliação estratégica.
Localize todos os registros da categoria Defensivos cujo valor_unitario seja superior a R$ 800,00 e atualize a coluna estoque para false.
Os registros deverão permanecer cadastrados, e os demais produtos não deverão ser alterados.
SELECT *
FROM tb_vendas_agro
WHERE categoria = 'Defensivos'
AND valor_unitario > 800.00;

-- Atualizar
UPDATE tb_vendas_agro
SET estoque = FALSE
WHERE categoria = 'Defensivos'
AND valor_unitario > 800.00;

Parte 2 — Relatório Gerencial da AgroTech Solutions
Após concluir a Parte 1, desenvolva as consultas abaixo utilizando a base tratada.
A atividade envolve recursos como SELECT, WHERE, GROUP BY, ORDER BY, COUNT, AVG, SUM, MAX, MIN, LIKE, BETWEEN, HAVING e subqueries. Utilize-os conforme a necessidade de cada consulta e dos indicadores da Parte 3.
-- 01. Produtos disponíveis
Calcule quantos registros de produtos permanecem disponíveis para comercialização, considerando estoque = true.
Apresente o resultado com um nome de coluna que identifique a informação calculada.
SELECT COUNT(*) AS total_registros
FROM tb_vendas_agro
WHERE estoque = TRUE;
-- 02. Participação dos fornecedores
Liste a quantidade de produtos cadastrados por fornecedor.
O relatório deverá apresentar:
Fornecedor;
Quantidade de registros.
Ordene os resultados do maior para o menor número de registros.
SELECT fornecedor, COUNT(*) AS quantidade_registros
FROM tb_vendas_agro
GROUP BY fornecedor
ORDER BY quantidade_registros DESC;

-- 03. Produtos de maior valor unitário
Liste os 10 registros de produtos com maior valor unitário.
O relatório deverá apresentar:
Nome do produto;
Categoria;
Valor unitário;
Estado.
SELECT produto, categoria, valor_unitario, estado 
FROM tb_vendas_agro
ORDER BY valor_unitario;

Ordene os resultados do maior para o menor valor unitário.
-- 04. Valor médio por categoria
Calcule o valor unitário médio dos produtos de cada categoria.
O relatório deverá apresentar:
Categoria;
Valor unitário médio, com duas casas decimais.
SELECT categoria, ROUND(AVG(valor_unitario), 2) AS valor_medio
FROM tb_vendas_agro
GROUP BY categoria;
-- 05. Distribuição por estado
Liste a quantidade de produtos cadastrados em cada estado.
O relatório deverá apresentar:
Estado;
Quantidade de registros.
SELECT estado, COUNT(*) AS quantidade_registros
FROM tb_vendas_agro
GROUP BY estado
ORDER BY quantidade_registros DESC;
Ordene os resultados do maior para o menor número de registros.
-- 06. Sementes e grãos disponíveis
Liste todos os registros das categorias Sementes e Grãos que estejam disponíveis em estoque.
O relatório deverá apresentar:
Produto;
Categoria;
Quantidade;
Valor unitário;
Estado.
SELECT produto, categoria, quantidade, valor_unitario, estado
FROM tb_vendas_agro
WHERE categoria IN('Sementes', 'Grãos')
AND estoque = TRUE; 
-- 07. Produtos com grande quantidade armazenada
Localize todos os registros cuja quantidade seja superior a 200 unidades.
O relatório deverá apresentar:
Produto;
Quantidade;
Estado.
Ordene os resultados da maior para a menor quantidade.
SELECT produto, quantidade, estado
FROM tb_vendas_agro
WHERE quantidade > 200
ORDER BY quantidade DESC;
-- 08. Valor potencial do estoque disponível
Calcule o valor total potencial dos produtos disponíveis para comercialização.
Para cada registro, considere:
Valor potencial = quantidade × valor unitário
Some os valores apenas dos registros com estoque = true e apresente o total com duas casas decimais.
SELECT ROUND(SUM(quantidade * valor_unitario), 2) AS valor_potencial_estoque
FROM tb_vendas_agro
WHERE estoque = TRUE;

-- 09. Produtos indisponíveis por categoria
Liste as categorias que possuem produtos indisponíveis.
O relatório deverá apresentar:
Categoria;
Quantidade de registros com estoque = false.
Exiba apenas categorias que possuam pelo menos um registro indisponível.
SELECT categoria, COUNT(*) AS quantidade_indisponiveis
FROM tb_vendas_agro
WHERE estoque = FALSE
GROUP BY categoria
HAVING COUNT(*) >= 1;

-- 10. Vendas entre março e maio de 2025
Liste todos os registros cuja data_venda esteja entre 1º de março e 31 de maio de 2025, incluindo as duas datas.
O relatório deverá apresentar:
Produto;
Categoria;
Data da venda;
Valor unitário;
Estado.
Ordene os resultados pela data da venda, do mais antigo para o mais recente.
SELECT produto, categoria, data_venda, valor_unitario, estado
FROM tb_vendas_agro
WHERE data_venda BETWEEN '2025-03-01' AND '2025-05-31'
ORDER BY data_venda ASC;

-- KPI 01 - TAXA DE DISPONIBILIDADE
Objetivo: medir o percentual de registros disponíveis para comercialização em relação ao total de registros cadastrados.

SELECT ROUND(CASE
WHEN(SELECT COUNT(*) FROM tb_vendas_agro) = 0
THEN 0
ELSE
(SELECT COUNT(*) FROM tb_vendas_agro
WHERE estoque = TRUE) * 100.0 /
(SELECT COUNT(*) FROM tb_vendas_agro)
END,
2) AS taxa_disponibilidade_percentual;

-- KPI 02 — Total de unidades disponíveis
SELECT SUM(quantidade) AS total_unidades_disponiveis
FROM tb_vendas_agro
WHERE estoque = TRUE;

-- KPI 03 - MEDIA DE UNIDADES DISPONIVEIS
SELECT ROUND(AVG(quantidade), 2) AS media_unidades
FROM tb_vendas_agro
WHERE estoque = TRUE;

-- KPI 04 — Valor potencial do estoque disponível
Indicador financeiro
Objetivo: calcular o valor potencial representado pelos produtos disponíveis.
SELECT ROUND(SUM(quantidade * valor_unitario), 2) AS valor_potencial_disponivel
FROM tb_vendas_agro
WHERE estoque = TRUE;

-- KPI 05 — Valor potencial do estoque indisponível
Indicador financeiro
Objetivo: identificar o valor potencial dos produtos que estão indisponíveis para comercialização.

Regra de cálculo: somar quantidade multiplicada pelo valor unitário dos registros com estoque = false.
SELECT ROUND(SUM(quantidade * valor_unitario), 2) AS valor_potencial_indisponivel
FROM tb_vendas_agro
WHERE estoque = FALSE;

-- KPI 06 — Participação dos fornecedores
Objetivo: comparar a participação de cada fornecedor no total de registros cadastrados.

Regra de cálculo:
Registros do fornecedor / Total registros x 100

SELECT fornecedor, 
COUNT(*) AS quantidade_registros,
ROUND(CASE
WHEN (SELECT COUNT(*) FROM tb_vendas_agro) = 0
THEN 0
ELSE 
COUNT(*) * 100.00 /
(SELECT COUNT(*) FROM tb_vendas_agro)
END,
2
) AS participacao_percentual
FROM tb_vendas_agro
GROUP BY fornecedor
ORDER BY quantidade_registros DESC;

-- KPI 07 — Índice de concentração dos fornecedores
Objetivo: medir o nível de concentração dos registros entre os fornecedores.

Regra de cálculo: somar o quadrado da participação percentual de cada fornecedor, utilizando o índice HHI (Herfindahl-Hirschman).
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

-- KPI 08 — Participação das categorias
Objetivo: comparar a representatividade de cada categoria no cadastro de produtos.
Regra de cálculo:
Registros do fornecedor / Total registros x 100
SELECT
    categoria,
    COUNT(*) AS quantidade_registros,
    ROUND(
        CASE
            WHEN (SELECT COUNT(*) FROM tb_vendas_agro) = 0
            THEN 0
            ELSE
                COUNT(*) * 100.0 /
                (SELECT COUNT(*) FROM tb_vendas_agro)
        END,
        2
    ) AS participacao_percentual
FROM tb_vendas_agro
GROUP BY categoria
ORDER BY quantidade_registros DESC;

-- KPI 09 — Distribuição dos produtos por estado
Objetivo: analisar a distribuição dos registros entre os estados atendidos pela empresa.
Regra de cálculo:
Registros do fornecedor / Total registros x 100
-- KPI 09 - DISTRIBUICAO POR ESTADO

SELECT
    estado,
    COUNT(*) AS quantidade_registros,
    ROUND(
        CASE
            WHEN (SELECT COUNT(*) FROM tb_vendas_agro) = 0
            THEN 0
            ELSE
                COUNT(*) * 100.0 /
                (SELECT COUNT(*) FROM tb_vendas_agro)
        END,
        2
    ) AS participacao_percentual
FROM tb_vendas_agro
GROUP BY estado
ORDER BY quantidade_registros DESC;

-- KPI 10 — Valor unitário médio por categoria
Objetivo: comparar o valor unitário médio dos produtos entre as categorias.

Regra de cálculo: calcular a média dos valores unitários de todos os registros de cada categoria.
SELECT categoria, ROUND(AVG(valor_unitario), 2) AS valor_medio
FROM tb_vendas_agro
GROUP BY categoria
ORDER BY valor_medio DESC;

Interpretação gerencial: permite identificar quais categorias apresentam os maiores e menores valores unitários médios, auxiliando a diretoria na análise do portfólio de produtos.