create table vendedores (
id_vendedores INT AUTO_INCREMENT PRIMARY KEY,
nome VARCHAR(100) NOT NUll
);

create table cliente (
id_cliente INT auto_increment primary key,
nome VARCHAR(100) NOT NULL,
idade INT NOT NULL
);

create table produto (
id_produto int auto_increment primary key,
nome varchar(100) NOT NULL
);

create table vendas (
id_vendas INT AUTO_INCREMENT PRIMARY KEY,
vendedor_id INT NOT NULL,
cliente_id INT NOT NULL,
data_da_venda date NOT NULL,
valor_da_venda DECIMAL(10,2) NOT NULL,
produto_id INT NOT NULL,

FOREIGN KEY (vendedor_id) REFERENCES vendedores(id_vendedores),
FOREIGN KEY (cliente_id) REFERENCES cliente(id_cliente),
FOREIGN KEY (produto_id) REFERENCES produto(id_produto)
);

INSERT into vendedores (nome) VALUES
('Rodrigo'),
('Louise'),
('Mario');

INSERT into cliente (nome, idade) VALUES
('Leonardo', 20),
('Sabrina', 35),
('Sayonara', 32),
('Maria', 40);

INSERT into produto (nome) VALUES
('Chocolate Prestigio 10g'),
('Chocolate Chokito 10g'),
('Chocolate Laka 10g'),
('Chocolate Cacau show 30g'),
('Chocolate Kopenhagen 15g'),
('Chocolate Lindt 10g');

INSERT into vendas values
(1, 1, 1, '2025-04-10', 10000.00, 1),
(2, 2, 2, '2025-04-04', 12000.00, 2),
(3, 3, 1, '2025-05-04', 12000.00, 3),
(4, 2, 3, '2025-06-04', 22000.00, 5),
(5, 2, 4, '2025-06-04', 32000.00, 4),
(6, 3, 2, '2025-07-04', 2000.00, 3),
(7, 2, 4, '2025-07-04', 4000.00, 1),
(8, 2, 3, '2025-07-04', 42000.00, 2),
(9, 2, 1, '2025-08-04', 5000.00, 2),
(10, 1, 3, '2025-08-04', 7000.00, 5),
(11, 1, 4, '2025-08-04', 9000.00, 6),
(12, 1, 4, '2025-08-04', 10000.00, 6),
(13, 2, 4, '2025-09-04', 4500.00, 6),
(14, 2, 1, '2025-09-04', 1000.00, 4),
(15, 3, 1, '2025-09-04', 500.00, 2),
(16, 2, 2, '2025-09-04', 600.00, 3),
(17, 3, 1, '2025-09-04', 700.00, 4),
(18, 2, 3, '2025-09-04', 800.00, 1),
(19, 3, 3, '2025-04-04', 400.00, 1),
(20, 2, 4, '2025-10-04', 300.00, 3),
(21, 1, 4, '2025-10-04', 200.00, 4),
(22, 1, 4, '2025-10-04', 300.00, 5),
(23, 3, 4, '2025-10-04', 2000.00, 6);  

SELECT
  v.nome AS vendedor,
  YEAR(ve.data_da_venda) AS ano,
  MONTH(ve.data_da_venda) AS mes,
  COUNT(*) AS quantidade_vendas,
  SUM(ve.valor_da_venda) AS total_vendas
FROM vendas ve
JOIN vendedores v ON ve.vendedor_id = v.id_vendedores
GROUP BY v.nome, ano, mes
ORDER BY v.nome, ano, mes;
