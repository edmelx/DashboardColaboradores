USE db_colaboradores;
GO

insert into departamentos (nome) VALUES
('TI'), ('RH'), ('Financeiro'), ('Comercial'), ('Operacoes');

insert into colaboradores (nome, cargo, id_departamento, salario, data_admissao, status) VALUES
('Ana Silva', 'Analista Sr', 1, 8500.00, '2020-03-15', 'Ativo'),
('Carlos Lima', 'Assistente', 2, 2200.00, '2022-06-01', 'Ativo'),
('Juliana Costa', 'Coordenador', 3, 12000.00, '2019-01-10', 'Ativo'),
('Pedro Alves', 'Analista Jr', 1, 3500.00, '2023-02-20', 'Ativo'), 
('Mariana Reis', 'Analista Pl', 4, 5500.00, '2021-08-05', 'Ativo'),
('Fernando Neto', 'Assistente', 5, 2100.00, '2022-11-15', 'Ativo'),
('Patricia Souza', 'Analista Sr', 2, 7800.00, '2020-07-22', 'Ativo'), 
('Diego Martins', 'Analista Jr', 3, 3200.00, '2023-05-10', 'Ativo'),
('Camila Rocha', 'Coordenador', 1, 13500.00, '2018-04-30', 'Ativo'),
('Marcos Dias', 'Analista Pl',   4, 5800.00, '2021-03-18', 'Desligado'),
('Vanessa Lima', 'Assistente', 5, 2300.00, '2022-09-07', 'Ativo'),
('Rafael Souza', 'Analista Sr', 3, 8200.00, '2020-12-01', 'Ativo'),
('Tatiane Reis', 'Analista Jr', 2, 3400.00, '2023-08-14', 'Ativo'),
('Bruno Costa', 'Analista Pl', 1, 5200.00, '2021-06-25', 'Ativo'),
('Edgar Melo', 'Coordenador', 4, 11000.00, '2019-09-03', 'Ativo');

insert into avaliacoes (id_colaborador, periodo, nota_desempenho, nota_comportamento, nota_final) VALUES
(1, '2024-S1', 9.2, 8.8, 9.0),
(1, '2023-S2', 8.5, 9.0, 8.8), -- Colaborador 1 se repete, pois dois semestres diferentes são avaliados
(2, '2024-S1', 7.0, 8.0, 7.5),
(3, '2024-S1', 9.5, 9.2, 9.4),
(4, '2024-S1', 6.5, 7.2, 6.8),
(5, '2024-S1', 8.0, 8.5, 8.3),
(6, '2024-S1', 7.5, 7.0, 7.3),
(7, '2024-S1', 9.0, 8.5, 8.3),
(8, '2024-S1', 6.0, 6.5, 6.3),
(9, '2024-S1', 9.8, 9.5, 9.7),
(11, '2024-S1', 7.2, 7.8, 7.5), -- Colaborador 10 não existe, pois consta como DESLIGADO
(12, '2024-S1', 8.8, 9.0, 8.9),
(13, '2024-S1', 7.0, 7.5, 7.3),
(14, '2024-S1', 8.5, 8.0, 8.3),
(15, '2024-S1', 9.3, 9.1, 9.1);

select id, nome, status from colaboradores order by id;

