# 🛒 Banco de Dados: Loja

Este projeto simula um pequeno sistema de vendas com três tabelas principais: `Clientes`, `Produtos` e `Pedidos`. Ele permite testar comandos SQL como `SELECT`, `JOIN`, `INSERT`, `UPDATE`, `DELETE`, `WHERE`, `LIKE`, `BETWEEN`, entre outros.

---

## 📦 Estrutura do Banco

### 🔹 Schema
```sql
CREATE DATABASE Loja;
USE Loja;
🔹 Tabela: Clientes
sql
CREATE TABLE Clientes (
  id INT PRIMARY KEY,
  nome VARCHAR(40),
  email VARCHAR(40),
  idade INT,
  estado VARCHAR(2)
);
🔹 Tabela: Produtos
sql
CREATE TABLE Produtos (
  id INT PRIMARY KEY,
  nome VARCHAR(100),
  preco DECIMAL(10,2),
  estoque INT
);
🔹 Tabela: Pedidos
sql
CREATE TABLE Pedidos (
  id INT PRIMARY KEY,
  cliente_id INT,
  produto_id INT,
  data_pedido DATE,
  quantidade INT,
  FOREIGN KEY (cliente_id) REFERENCES Clientes(id),
  FOREIGN KEY (produto_id) REFERENCES Produtos(id)
);

🧪 Dados de Teste
👥 Clientes
sql
INSERT INTO Clientes (id, nome, email, idade, estado) VALUES
(1, 'Marcio Silva', 'marcio@email.com', 35, 'SP'),
(2, 'Ana Costa', 'ana@email.com', 28, 'RJ'),
(3, 'João Lima', 'joao@email.com', 42, 'MG'),
(4, 'Beatriz Rocha', 'bia@email.com', 19, 'SP'),
(5, 'Carlos Mendes', 'carlos@email.com', 50, 'RS');

📦 Produtos
sql
INSERT INTO Produtos (id, nome, preco, estoque) VALUES
(1, 'Fone de Ouvido', 89.90, 150),
(2, 'Mouse Gamer', 129.99, 80),
(3, 'Teclado Mecânico', 199.90, 60),
(4, 'Monitor 24"', 749.00, 40),
(5, 'Webcam HD', 159.50, 100);

🧾 Pedidos
sql
INSERT INTO Pedidos (id, cliente_id, produto_id, data_pedido, quantidade) VALUES
(1, 1, 2, '2025-09-10', 1),
(2, 3, 1, '2025-09-12', 2),
(3, 2, 4, '2025-09-15', 1),
(4, 5, 3, '2025-09-20', 1),
(5, 4, 5, '2025-09-25', 3);

🔍 Exemplos de Consultas
🔗 JOIN entre tabelas
sql
SELECT c.nome AS cliente, p.nome AS produto, pe.quantidade, pe.data_pedido
FROM Pedidos pe
JOIN Clientes c ON pe.cliente_id = c.id
JOIN Produtos p ON pe.produto_id = p.id;
🎯 Filtros com WHERE e LIKE
sql
SELECT * FROM Clientes WHERE estado = 'SP';
SELECT * FROM Produtos WHERE nome LIKE '%Gamer%';
SELECT * FROM Pedidos WHERE data_pedido BETWEEN '2025-09-10' AND '2025-09-20';

✅ Status
[x] Schema criado

[x] Tabelas criadas

[x] Dados inseridos

[x] Consultas testadas

Criado por Marcio • Última atualização: setembro de 2025
