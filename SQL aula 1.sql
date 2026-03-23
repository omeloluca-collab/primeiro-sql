-- 1. Banco de dados
CREATE DATABASE Empresa;
USE Empresa;

-- 2. Tabela Funcionarios
CREATE TABLE Funcionarios (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    cargo VARCHAR(100) NOT NULL
);

-- 3. Tabela Salarios
CREATE TABLE Salarios (
    id INT AUTO_INCREMENT PRIMARY KEY,
    funcionario_id INT NOT NULL,
    salario DECIMAL(10,2) NOT NULL,
    data_pagamento DATE NOT NULL,
    FOREIGN KEY (funcionario_id) REFERENCES Funcionarios(id)
);

-- 4. 5 funcionários
INSERT INTO Funcionarios (nome, cargo) VALUES
('Ana Souza', 'Analista'),
('Bruno Lima', 'Desenvolvedor'),
('Carla Mendes', 'Gerente'),
('Diego Alves', 'Analista'),
('Eduarda Costa', 'Designer');

-- 5. Salários dos 5 funcionários
INSERT INTO Salarios (funcionario_id, salario, data_pagamento) VALUES
(1, 3000.00, '2026-03-01'),
(2, 4500.00, '2026-03-01'),
(3, 7000.00, '2026-03-01'),
(4, 3200.00, '2026-03-01'),
(5, 4000.00, '2026-03-01');

-- 6. Salário de pelo menos um funcionário
UPDATE Salarios
SET salario = 5000.00
WHERE funcionario_id = 2;

-- 7. Excluir primeiro o salário do funcionário
DELETE FROM Salarios
WHERE funcionario_id = 5;

-- 8. Excluir o funcionário
DELETE FROM Funcionarios
WHERE id = 5;

-- 9. Listar todos os funcionários com seus salários
SELECT 
    f.id,
    f.nome,
    f.cargo,
    s.salario,
    s.data_pagamento
FROM Funcionarios f
INNER JOIN Salarios s ON f.id = s.funcionario_id;

-- 10. Mostrar o salário médio por cargo
SELECT 
    f.cargo,
    AVG(s.salario) AS media_salarial
FROM Funcionarios f
INNER JOIN Salarios s ON f.id = s.funcionario_id
GROUP BY f.cargo;

-- 11. Mostrar nome, salário e cargo juntando as tabelas
SELECT
    f.nome,
    f.cargo,
    s.salario
FROM Funcionarios f
INNER JOIN Salarios s ON f.id = s.funcionario_id;