create schema if not exists Loja;
use Loja;
-- Essas tabelas permitem testr SELECT, JOIN, INSERT, UPDATE, DELETE, WHERE,
-- LIKE, BETWEEN E ETC.

create table Clientes(
	id int primary key,
    nome varchar(40),
    email varchar(40),
    idade int,
    estado varchar(2)
);

create	table Produtos(
	id int primary key,
    nome varchar(100),
    preco decimal(10,2),
    estoque int
);

CREATE TABLE Pedidos (
  id INT PRIMARY KEY,
  cliente_id INT,
  produto_id INT,
  data_pedido DATE,
  quantidade INT,
  FOREIGN KEY (cliente_id) REFERENCES Clientes(id),
  FOREIGN KEY (produto_id) REFERENCES Produtos(id)
);

show tables;


-- Populando as tabelas com dados ficticios para testes
INSERT INTO clientes (id, nome, email, idade, estado) VALUES
(1, 'Marcio Silva', 'marcio@email.com', 35, 'SP'),
(2, 'Ana Costa', 'ana@email.com', 28, 'RJ'),
(3, 'João Lima', 'joao@email.com', 42, 'MG'),
(4, 'Beatriz Rocha', 'bia@email.com', 19, 'SP'),
(5, 'Carlos Mendes', 'carlos@email.com', 50, 'RS');

INSERT INTO produtos (id, nome, preco, estoque) VALUES
(1, 'Fone de Ouvido', 89.90, 150),
(2, 'Mouse Gamer', 129.99, 80),
(3, 'Teclado Mecânico', 199.90, 60),
(4, 'Monitor 24"', 749.00, 40),
(5, 'Webcam HD', 159.50, 100);


INSERT INTO pedidos (id, cliente_id, produto_id, data_pedido, quantidade) VALUES
(1, 1, 2, '2025-09-10', 1),
(2, 3, 1, '2025-09-12', 2),
(3, 2, 4, '2025-09-15', 1),
(4, 5, 3, '2025-09-20', 1),
(5, 4, 5, '2025-09-25', 3);

SHOW TABLES;
-- Verificando as estruturas das tabelas
desc clientes;
desc produtos;
desc Pedidos;

-- Verificando dados inseridos
select * from clientes;
select * from produtos;
select * from pedidos;

-- Testando os filtros com Where, Like e Between
-- Clientes de São Paulo
select * from clientes where estado = 'SP';

-- Produtos com "Gamer" no nome
select * from produtos where nome like '%Gamer%';

-- Pedidos feitos entre 10 e 20 de setembro
select* from pedidos where data_pedido between '2025-09-10' and '2025-09-20';

-- Testar Join entre tabelas
select c.nome As cliente, p.nome As produto, pe.quantidade, pe.data_pedido
from pedidos pe
join clientes c on pe.cliente_id = c.id
join produtos p on pe.produto_id = p.id
LIMIT 0, 1000;











