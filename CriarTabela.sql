-- Cria o banco de dados
create database db_colaboradores;
GO
use db_colaboradores;
GO

-- Cria a tabela de departamentos. Armazena os departamentos da empresa
create table departamentos (
	id INT PRIMARY KEY IDENTITY(1,1),
	nome VARCHAR(50)
);

-- Cria a tabela de colaboradores. Armazena os dados de cada funcionário
create table colaboradores (
	id INT PRIMARY KEY IDENTITY(1,1),
	nome varchar(100),
	cargo varchar(50),
	id_departamento int references departamentos(id),
	salario decimal(10,2),
	data_admissao date,
	status varchar(20)
);

-- Cria a tabela de avaliações; Armazena as avaliações de desempenho de cada colaborador
create table avaliacoes (
	id INT PRIMARY KEY IDENTITY(1,1),
	id_colaborador INT REFERENCES COLABORADORES(id),
	periodo VARCHAR(10),
	nota_desempenho DECIMAL(3,1),
	nota_comportamento DECIMAL(3,1),
	nota_final DECIMAL(3,1)
);
