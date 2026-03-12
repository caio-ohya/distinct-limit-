create schema sucos_vendas;
use sucos_vendas;

select embalagem, tamanho from tabela_de_produtos;

select distinct embalagem, tamanho from tabela_de_produtos;

select distinct embalagem, tamanho, sabor, preco_de_lista from tabela_de_produtos where sabor = 'Laranja';

-- Quais bairros do Rio de Janeiro tem cliente --
select distinct cidade, bairro, estado from tabela_de_clientes where cidade = 'Rio de Janeiro';

select * from  tabela_de_produtos limit 20,5;

-- Obtenha as 10 primeiras vendas
-- Do dia 01/01/2017

select * from notas_fiscais where data_venda = '2017/01/01' limit 10;

-- QUESTÃO 1 Selecione os campos nome, de_ferias e bairro a partir da tabela de vendedores.
-- Em seguida, selecione a vendedora com o nome de ‘Cláudia Morais’, cujo bairro é ‘Jardins’. Ela está de férias? --

select nome, de_ferias, bairro from tabela_de_vendedores
where nome = "Cláudia Morais" and bairro = "Jardins";
-- sim, ela está de férias --

-- QUESTÃO 2 A partir da tabela de vendedores, selecione a pessoa que possui comissão acima de 0.10 e que está de férias. --

select * from tabela_de_vendedores where percentual_comissao >= 0.10;

-- QUESTÃO 3 Realize uma consulta na tabela de notas fiscais, identificando o número de matrícula 00237 ou a data de venda do dia 12-01-2015.
-- Por que o CPF desta tabela não é uma chave primária (PK)? --

select * from notas_fiscais where matricula = "00237" or data_venda = "2015-01-12"
-- o CPF não é uma PK pois por cpf é possível fazer mais de uma compra e na tabela mostra repetidamente o mesmo CPF, por isso o número é utilizado como PK --

