create database Contas;
show tables;

create table Faturas (
nome_fatura varchar(40),
numero_fatura INT Not Null Primary Key,
valor_fatura decimal(10,2),
vencimento_fatura Date,
banco_fatura Varchar(20)
);

Insert into Faturas (nome_fatura, numero_fatura, valor_fatura, vencimento_fatura, banco_fatura) VALUES
('ABC Papelaria', 100100, 5000.00, '2017-01-20', 'ITAU'),
('Livraria Fernandes', 100110, 2500.00, '2017-01-22', 'ITAU'),
('Livraria Fernandes', 100120, 1500.00, '2016-10-15', 'BRADESCO'),
('ABC Papelaria', 100130, 8000.00, '2016-10-15', 'SANTANDER'),
('Ler e saber', 200120, 10500.00, '2018-04-26', 'BANCO DO BRASIL'),
('Livros e cia', 200125, 2000.00, '2018-04-26', 'BANCO DO BRASIL'),
('Ler e saber', 200130, 11000.00, '2018-09-26', 'ITAU'),
('Livros e cia Silva', 250350, 1500.00, '2018-01-26', 'BRADESCO'), 
('Livros MM', 250360, 500.00, '2018-12-18', 'SANTANDER'),
('Livros MM', 250370, 3400.00, '2018-04-26', 'BANCO DO BRASIL'),
('Papelaria Silva', 250380, 3500.00, '2018-04-26', 'BANCO DO BRASIL'),
('Livros e cia', 453360, 1500.00, '2018-06-15', 'ITAU'),
('Livros MM', 453365, 5400.00, '2018-06-15', 'BRADESCO'),
('Papelaria Silva', 453370, 2350.00, '2017-12-27', 'ITAU'),
('Livros e CIA', 453380, 1550.00, '2017-12-27', 'BANCO DO BRASIL'),
('ABC PAPELARIA', 980130, 4000.00, '2016-12-11', 'ITAU'),
('Livraria Fernandes', 770710, 2500.00, '2016-11-15', 'SANTANDER'),
('ABC Papelaria', 985001, 3000.00, '2016-09-11', 'ITAU'),
('Papel e afins', 985002, 2500.00, '2016-03-12', 'SANTANDER'),
('Ler e saber', 888132, 2500.00, '2017-03-05', 'ITAU');

Select nome_fatura, numero_fatura, valor_fatura from Faturas;

Select numero_fatura from Faturas where banco_fatura = 'ITAU';

Select Count(numero_fatura) from Faturas where banco_fatura = 'ITAU';

Select numero_fatura, vencimento_fatura, valor_fatura, nome_fatura from Faturas where year(vencimento_fatura) = '2017';

Select numero_fatura, vencimento_fatura, valor_fatura, nome_fatura from Faturas where banco_fatura <> 'ITAU' or 'SANTANDER';

SELECT * FROM Faturas WHERE banco_fatura = 'BANCO DO BRASIL';

SET SQL_SAFE_UPDATES = 0;
Update Faturas 
set banco_fatura = 'SANTANDER'
where banco_fatura = 'BANCO DO BRASIL';

SELECT * 
FROM Faturas 
WHERE banco_fatura = 'SANTANDER';

SET SQL_SAFE_UPDATES = 1;

Select Sum(valor_fatura) from Faturas where vencimento_fatura > '2016-01-01' and vencimento_fatura < '2016-12-31';

Select sum(valor_fatura) from Faturas where vencimento_fatura > '2016-08-01' and vencimento_fatura < '2016-08-30';

Select nome_fatura from Faturas where valor_fatura > 10000.00;

Select sum(valor_fatura)* 1.15 as total_com_multa from Faturas where vencimento_fatura > '2016-01-01' and vencimento_fatura < '2016-12-31'; 

select nome_fatura, sum(valor_fatura) * 1.15 from Faturas where year (vencimento_fatura) = '2016' Group by nome_fatura; 

select nome_fatura, sum(valor_fatura) * 1.05 as total_com_juros from Faturas where UPPER(nome_fatura) = 'Ler e saber' and vencimento_fatura > '2017-01-01' and vencimento_fatura < '2017-05-31' Group by nome_fatura;

select avg(valor_fatura) as media_valor_fatura from Faturas where vencimento_fatura > '2016-01-01' and vencimento_fatura < '2016-12-31';
