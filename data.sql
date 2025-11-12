create database Meta;
show tables;
select * from Associado;
select * from Plano;

create table Plano (
id_plano Int Not Null Primary Key auto_increment,
numero_plano varchar(20),
descricao_plano varchar(100),
valor_plano decimal(10,2)
);

Insert into Plano ( numero_plano, descricao_plano, valor_plano ) Values
('B1', 'Básico 1', 200.00),
('B2', 'Básico 2', 150.00),
('B3', 'Básico 3', 100.00),
('E1', 'Executivo 1', 350.00),
('E2', 'Executivo 2', 300.00),
('E3', 'Executivo 3', 250.00),
('M1', 'Master 1', 500.00),
('M2', 'Master 2', 450.00),
('M3', 'Master 3', 400.00);


create table Associado (
id_associado Int not Null Primary key auto_increment, 
id_plano Int Not Null,
nome_associado varchar(100),
endereco_associado varchar(100),
cidade_associado varchar(100),
estado_associado varchar(100),
cep_associado varchar(100),
FOREIGN KEY (id_plano) REFERENCES Plano(id_plano)
);

iNSERT into Associado ( id_plano, nome_associado, endereco_associado, cidade_associado, estado_associado, cep_associado ) values
('3', 'JOSE ANTONIO DA SILVA', 'R. FELIPE DO AMARAL, 3450', 'COTIA', 'SP', '06700-000'),
('1', 'MARIA DA SILVA SOBRINHO', 'R. FELIPE DE JESUS, 1245', 'COTIA', 'SP', '06700-000'),
('7', 'PEDRO JOSE DE OLIVEIRA', 'R. PROF. JOSE DE OLIVEIRA, 123', 'COTIA', 'SP', '06700-000'),
('2', 'ANTONIO DE FERNANDES', 'R. EZEQUIEL,567', 'GUARULHOS', 'SP', '07000-000'),
('5', 'ANTONIO DO PRADO', 'R. INDRIO TABAJARA, 5', 'GUARULHOS', 'SP', '07000-000'),
('9', 'WILSON DE SENA', 'R. SENA', 'SÃO PAULO', 'SP', '01000-000'),
('4', 'SILVIA DE ABREU', 'R. SILVIA DE ABREU', 'SÃO PAULO', 'SP', '01000-000'),
('6', 'JOAO CARLOS MACEDO', 'R. VOLUNTARIOS DA PATRIA, 10', 'SÃO PAULO', 'SP', '01000-000'),
('1', 'CONCEIÇÃO DE SOUZA', 'R. RIO BRANCO, 456', 'SANTO ANDRE', 'SP', '09000-000'),
('8', 'WALDEMAR DE OLIVEIRA', 'R. AGRONOMO BRILHANTE, 50', 'BARUERI', 'SP', '06400-000'),
('2', 'MARCOS DO AMARAL', 'R. RIO BRANCO,456', 'SANTO ANDRE', 'SP', '09000-000'),
('3', 'MURILO DE SOUZA', 'R. VICENTE DE ABREU,5', 'SANTO ANDRE', 'SP', '09000-000'),
('6', 'MARIA JOSE DA CONCEIÇÃO', 'R. RIO BRANCO,456', 'SANTO ANDRE', 'SP', '09000-000'),
('9', 'ACUSTA DE OLIVEIRA', 'R. RIO BRANCO,456', 'SANTO ANDRE', 'SP', '09000-000'),
('7', 'ILDA DE MELODA CUNHA', 'AV. PEDROS DE MORAES)', 'SÃO PAULO', 'SP', '01000-000'),
('5', 'MARCEOS DA SILVA', 'AV. PEDROS DE MORAES', 'SÃO PAULO', 'SP', '01000-000'),
('4', 'LUIZ FERNANDO DE ALMEIDA', 'R. DAS PALMEIRAS, 789', 'OSASCO', 'SP', '06200-000'),
('8', 'FABIANA COSTA', 'R. DOS CRAVOS,321', 'SANTOS', 'SP', '11000-000'),
('2', 'RICARDO MOURA', 'R. DOS LÍRIOS,654', 'CAMPINAS', 'SP', '13000-000'),
('6', 'ANA PAULA DE SOUZA', 'R. DAS ROSAS,987', 'SÃO BERNARDO', 'SP', '03000-000');

-- Extrair uma relação geral de todos associados e os planos que eles possuem
select * from Associado;

-- Quantos associados possuem plano B1 ?
select count(*) from Associado inner join Plano on Associado.id_plano = Plano.id_plano where numero_plano = 'B1';

-- Crie uma consulta que retorne o Nome, o Plano e o Valor de todos os associados, utilizando as tabelas associado e plano
select nome_associado as Nome, valor_plano as valor, numero_plano as plano from Associado inner join Plano on Associado.id_plano = Plano.id_plano;

-- Quais são os associados que moram em cotia ou diadema ?
select * from Associado where cidade_associado = 'COTIA' or cidade_associado = 'DIADEMA';

-- Apresente o nome, plano e valor dos associados que moram em barueri e possuem o plano M1
select nome_associado as Nome, valor_plano as valor, numero_plano as plano from Associado inner join Plano on Associado.id_plano = Plano.id_plano where Associado.cidade_associado = 'BARUERI' and Plano.id_plano = 'M1';

-- Apresente uma relação com nome, plano e valor de todos os associados residentes em são paulo.
select nome_associado as Nome, valor_plano as valor, numero_plano as plano from Associado inner join Plano on Associado.id_plano = Plano.id_plano where Associado.cidade_associado = 'SÃO PAULO';

-- Apresente uma relação completa de todos os campos de ambas as tabelas em que o associado possua SILVA no nome
select * from Associado inner join Plano on Associado.id_plano = Plano.id_plano where Associado.nome_associado like '%SILVA%';

-- O associado PEDRO JOSE DE OLIVEIRA alterou seu plano de B1 para E3. Faça a devida atualização.
update Associado inner join Plano AS p_antigo ON Associado.id_plano = p_antigo.id_plano INNER JOIN Plano AS p_novo ON p_novo.numero_plano = 'E3' SET Associado.id_plano = p_novo.id_plano WHERE Associado.nome_associado = 'PEDRO JOSE DE OLIVEIRA' AND p_antigo.numero_plano = 'B1';

-- Devido ao aumento do índice IGPM, a empresa reajustou os valores dos planos básicos em 10%, dos planos executivos em 5% e dos planos Máster em 3%. Atualize os valores na tabela plano.


-- Liste o nome e o valor de todos os associados que possuem os planos B1, E1 e M1.


-- A empresa fechou seu escritório na cidade de SANTO ANDRE e transferiu os clientes para um terceirizado. Remova da tabela associados todos os registros existentes de associados da cidade de SANTO ANDRE.



