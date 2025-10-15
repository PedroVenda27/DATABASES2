-------------------------------
--- Criação da base de dados---
-------------------------------


--use master
--if exists(select * from sys.databases where name = 'DEA_revisao') drop database DEA_revisao
--go
--create database DEA_revisao
--go
use DEA_revisao

--if exists(select * from information_schema.tables where table_name = 'cliente') drop table cliente

---------------------------------
------- Criação das tabelas -----
---------------------------------

--create table cliente (
--       nif int primary key,
--       nome nvarchar(300),
--	   morada varchar(300)
--)

--create table telefone (
--	num varchar(15) primary key,
--	cliente_nif int foreign key references cliente(nif)
--)

--create table fatura (
--	nfatura int identity(1,1) primary key,
--	ntelef varchar(15) foreign key references telefone(num)
--)

--create table linha_fatura (
--	nfatura int references fatura(nfatura),
--	linha smallint not null,
--	origem varchar(25),
--	destino varchar(25),
--	datahora_inicio datetime2,
--	datahora_fim datetime2,
--	custo_chamada decimal(8,2),
--	primary key (nfatura, linha)
--)

--create table chamada (
--	chamada_id int identity(1,1) primary key,
--	internacional bit,
--	num_origem varchar(15) foreign key references telefone(num),
--	num_destino varchar(15),
--	nfatura int,
--	linha smallint,
--	foreign key (nfatura,linha) references linha_fatura(nfatura,linha)
--)

------------------------------------------------
-- Inserção de dados
------------------------------------------------

--insert into cliente values
--(111222333, 'António Silva', 'Rua da Alegria, 456'),
--(123123123, 'Américo Silva', 'Rua da Escura, 123'),
--(321321321, 'Maria José', 'Rua da Luz, 333')

--insert into telefone values
--('915555556',111222333),
--('+33998765432',111222333),
--('964325555',123123123),
--('+351999888777',123123123),
--('929239249',321321321)
--('998887776',321321321)

--insert into fatura values
--('915555556'),
--('+33998765432'),
--('964325555'),
--('+351999888777'),
--('929239249')

--insert into linha_fatura values
--(1,1,'origem: '+'915555556','destino: '+'961928374',getdate(),getdate(),1)

--insert into chamada values
--(0,'915555556','961928374',1,1)

-- E se fosse possível introduzir dados na tabela linha_fatura e chamada ao mesmo tempo, chamando apenas uma função?

------------------------------------------------------------
-- Introdução aos Stored Procedures
------------------------------------------------------------

-- 1. Fazer um Stored Procedure que liste o nome de todos os clientes e respetivos números de telefone

create procedure ListaClienteNum
as
select nome,num from cliente
join telefone on nif=cliente_nif

exec ListaClienteNum

-- 2. Fazer um Stored Procedure que liste o nome dos clientes, cujos números de telefone começam por um determinado prefixo

create procedure ListaClienteNumPrefix @prefix varchar(4)
as
select nome,num from cliente
join telefone on nif=cliente_nif
where num like @prefix

exec ListaClienteNumPrefix @prefix='+3'
-- não retornou resultados

alter procedure ListaClienteNumPrefix @prefix varchar(4)
as
select nome,num from cliente
join telefone on nif=cliente_nif
where num like @prefix+'%'

exec ListaClienteNumPrefix @prefix='+3'

--3. Inserir linhas de fatura e chamadas a partir dos seguintes parâmetros:
--número de origem, número de destino, número de fatura, número de linha e duração da chamada em segundos
--Deve assumir que este stored procedure é chamado no momento exato em que termina a chamada telefonica e que o custo da mesma é taxado ao minuto, com um custo de 10 cêntimos por minuto

create procedure InserirLinhaseChamadas
@origem varchar(15),
@destino varchar(15),
@nfatura int,
@linha smallint,
@duracao int
as begin
	declare @hora_fim datetime2
	declare @hora_inicio datetime2
	set @hora_fim=getdate()
	set @hora_inicio=dateadd(second,-@duracao,@hora_fim)
	insert into linha_fatura values (@nfatura,@linha,'origem: '+@origem,'destino: '+@destino,@hora_inicio,@hora_fim,0)
end

exec InserirLinhaseChamadas 
@origem='915555556',
@destino='967879701',
@nfatura=1,
@linha=2,
@duracao=200

-- melhorar, introduzindo também a chamada correspondente
alter procedure InserirLinhaseChamadas
@origem varchar(15),
@destino varchar(15),
@nfatura int,
@linha smallint,
@duracao int
as begin
	declare @hora_fim datetime2
	declare @hora_inicio datetime2
	declare @custo decimal(8,2)
	set @hora_fim=getdate()
	set @hora_inicio=dateadd(second,-@duracao,@hora_fim)
	set @custo=@duracao/60*0.1
	insert into linha_fatura values (@nfatura,@linha,'origem: '+@origem,'destino: '+@destino,@hora_inicio,@hora_fim,@custo)
	insert into chamada values (0,@origem,@destino,@nfatura,@linha)
end

-- altere o procedimento anterior por forma a que a flag de chamada internacional seja calculada automaticamente
alter procedure InserirLinhaseChamadas
@origem varchar(15),
@destino varchar(15),
@nfatura int,
@linha smallint,
@duracao int
as begin
	declare @hora_fim datetime2
	declare @hora_inicio datetime2
	declare @custo decimal(8,2)
	declare @int bit
	set @hora_fim=getdate()
	set @hora_inicio=dateadd(second,-@duracao,@hora_fim)
	set @custo=@duracao/60*0.1	
	set @int=0
	if substring(@destino,1,1)='+' and substring(@destino,2,3)!='351' set @int=1
	insert into linha_fatura values (@nfatura,@linha,'origem: '+@origem,'destino: '+@destino,@hora_inicio,@hora_fim,@custo)
	insert into chamada values (@int,@origem,@destino,@nfatura,@linha)
end

-- Altere o procedimento anterior por forma a que a linha de fatura seja calculada automaticamente.

-- select max(linha)+1 from linha_fatura where nfatura=1
-- funcionaria para calcular a próxima linha de fatura

-- select max(linha)+1 from linha_fatura where nfatura=2
-- mas não funciona para NULL

-- possível solução:
-- select @linha=isnull(max(linha),0)+1 from linha_fatura where nfatura=@nfatura

alter procedure InserirLinhaseChamadas
@origem varchar(15),
@destino varchar(15),
@nfatura int,
--@linha smallint,
@duracao int
as begin
	declare @hora_fim datetime2
	declare @hora_inicio datetime2
	declare @custo decimal(8,2)
	declare @int bit
	declare @linha smallint
	set @hora_fim=getdate()
	set @hora_inicio=dateadd(second,-@duracao,@hora_fim)
	set @custo=@duracao/60*0.1	
	set @int=0
	if substring(@destino,1,1)='+' and substring(@destino,2,3)!='351' set @int=1
	select @linha=isnull(max(linha),0)+1 from linha_fatura where nfatura=@nfatura
	insert into linha_fatura values (@nfatura,@linha,'origem: '+@origem,'destino: '+@destino,@hora_inicio,@hora_fim,@custo)
	insert into chamada values (@int,@origem,@destino,@nfatura,@linha)
end

exec InserirLinhaseChamadas 
@origem='915555556',
@destino='967879701',
@nfatura=1,
@duracao=400
-- funcionou


exec InserirLinhaseChamadas 
@origem='964325555',
@destino='967879701',
@nfatura=3,
@duracao=400
-- também funcionou


-- Assumir que as novas chamadas são inseridas na última fatura existente para um dado número de telefone. Obter automaticamente o número de fatura (deixa de ser um parâmetro)

-- select max(nfatura) from fatura where ntelef='964325555'
-- funcionaria bem

-- select max(nfatura) from fatura where ntelef='998887776'
-- não funcionaria, porque devolve NULL

-- possível solução
-- if not exists(select nfatura from fatura where ntelef='998887776') print 'insert into fatura values (998887776)'

alter procedure InserirLinhaseChamadas
@origem varchar(15),
@destino varchar(15),
--@nfatura int,
--@linha smallint,
@duracao int
as begin
	declare @hora_fim datetime2
	declare @hora_inicio datetime2
	declare @custo decimal(8,2)
	declare @int bit
	declare @linha smallint
	declare @nfatura int
	set @hora_fim=getdate()
	set @hora_inicio=dateadd(second,-@duracao,@hora_fim)
	set @custo=@duracao/60*0.1	
	set @int=0
	if substring(@destino,1,1)='+' and substring(@destino,2,3)!='351' set @int=1
	if not exists(select nfatura from fatura where ntelef=@origem)
		insert into fatura values (@origem)
	select @nfatura=max(nfatura) from fatura where ntelef=@origem
	select @linha=isnull(max(linha),0)+1 from linha_fatura where nfatura=@nfatura
	insert into linha_fatura values (@nfatura,@linha,'origem: '+@origem,'destino: '+@destino,@hora_inicio,@hora_fim,@custo)
	insert into chamada values (@int,@origem,@destino,@nfatura,@linha)
end

-- teste para números que têm pelo menos uma fatura
exec InserirLinhaseChamadas 
@origem='964325555',
@destino='967879701',
@duracao=400
-- funcionou

-- teste para números que não têm faturas
exec InserirLinhaseChamadas 
@origem='998887776',
@destino='967879701',
@duracao=400
-- também funcionou