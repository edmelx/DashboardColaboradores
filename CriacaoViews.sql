USE db_colaboradores;
GO

drop view if exists vw_folha;
drop view if exists vw_avaliacoes;
GO

-- Visão 1 - folha de pagamentos
--Combina colaboradores e departamentos em uma única visão com cálculos de tempo e faixa salarial

create view vw_folha as 
select
	c.id, -- identificador único do colaborador
	c.nome, 
	c.cargo,
	c.salario,
	c.status,
	c.data_admissao,

	d.nome as departamento, -- nome do departamento vindo da tabela departamentos

	-- Calcula quantos anos o colaborador está na empresa
	datediff(year, c.data_admissao, getdate()) as anos_empresa,

	 -- Classifica o colaborador em uma faixa salarial
	 -- baseada no valor do salário
	case
		when c.salario < 3000 then 'Até 3k'
		when c.salario < 6000 then '3k a 6k'
		when c.salario < 9000 then '6k a 9k'
		else  'Acima de 9k'
	end as faixa_salarial
from colaboradores c -- tabela principal com apelido 'c'
join departamentos d  -- join traz o nome do departamento
	on c.id_departamento = d.id; -- condição de ligação entre as tabelas
GO

-- Visão 2 - avaliação de desempenho
-- Combina avaliações, colaboradores e departamentos e classifica cada avaliação por nota final

create view vw_avaliacoes as 
select
	a.id,
	a.periodo,
	a.nota_desempenho,
	a.nota_comportamento,
	a.nota_final,

	c.nome as colaborador,
	c.cargo,
	d.nome as departamento,

	case
		when a.nota_final >= 9 then 'Excelente'
		when a.nota_final >= 7 then 'Bom'
		when a.nota_final >= 5 then 'Regular'
		else 'Abaixo do esperado'
	end as classificacao 

from avaliacoes a -- tabela principal com apelido 'a'
join colaboradores c -- join traz dados do colaborador, cujo apelido da tabela é 'c'
	on a.id_colaborador = c.id -- condição de ligação
join departamentos d -- segundo join traz o departamento à tabela de apelido d, departamento
	on c.id_departamento = d.id; -- condição de ligação