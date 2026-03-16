USE db_colaboradores;
GO

delete from avaliacoes;
delete from colaboradores;
delete from departamentos;

dbcc checkident ('departamentos', reseed, 0);
dbcc checkident ('colaboradores', reseed, 0);
dbcc checkident ('avaliacoes', reseed, 0);