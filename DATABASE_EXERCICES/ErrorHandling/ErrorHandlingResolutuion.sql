-- 1. Exerc�cio Error Handling
-- Na BD da F�rmula 1, constitua uma stored procedure para permitir atualizar o nome de um pa�s. Tenhaem conta a necessidade de garantir a consist�ncia da base de dados e a l�gica de �neg�cio� associada � no��o de pa�s. A sua stored procedure dever� receber o nome atual e o novo; deve ainda devolver um c�digo (INT) para diferenciar entre erro(s) e sucesso (devolva ZERO em caso de sucesso).
-- 1) verificar se os argumentos s�o nulos ou vazios: erro=-1
-- 2) verificar se os argumentos s�o iguais:  erro=-2
-- 3) verificar se n�o estamos a introduzir um pa�s repetido: erro=-3
-- 4) verificar se o pa�s que estamos a tentar atualizar n�o existe: erro: -4
create procedure MudaNomePais
@atual nvarchar(30),
@novo nvarchar(30)
as begin
	declare @erro int=0
	if(@atual is null or @novo is null or @atual='' or @novo='')
		set @erro=-1
	else begin
		if(@atual=@novo)
			set @erro=-2
		else begin
			if exists(select nome from pais where nome=@novo)
				set @erro=-3
			else begin
				if exists(select nome from pais where nome=@atual)
					update pais set nome=@novo where nome=@atual
				else
					set @erro=-4
			end
		end
	end
	return @erro
end

declare @output int
exec @output=MudaNomePais @atual='', @novo=''
print @output

declare @output int
exec @output=MudaNomePais @atual=null, @novo=''
print @output

declare @output int
exec @output=MudaNomePais @atual='ert', @novo='ert'
print @output

declare @output int
exec @output=MudaNomePais @atual='China', @novo='China'
print @output

declare @output int
exec @output=MudaNomePais @atual='China', @novo='Brasil'
print @output

declare @output int
exec @output=MudaNomePais @atual='Portugal', @novo='But�o'
print @output

declare @output int
exec @output=MudaNomePais @atual='China', @novo='Portugal'
print @output

declare @output int
exec @output=MudaNomePais @atual='Portugal', @novo='China'
print @output


-- 2. Constitua uma stored procedure para permitir atualizar/corrigir o ano de nascimento de um piloto; tenha em conta a necessidade de garantir a consist�ncia da base de dados e a l�gica de �neg�cio�: n�o pode haver um piloto do mesmo pa�s com o mesmo nome e ano de nascimento. A sua stored procedure deve receber como par�metros o primeiro nome e o �ltimo nome para identificar o piloto. Deve ainda receber um inteiro com o novo ano de nascimento. Deve devolver um c�digo (INT) para diferenciar entre erro (qual erro) e ter alterado com sucesso.
--1) verificar se os argumentos s�o nulos: erro=-1
--2) verificar se o piloto n�o existe: erro=-2
--3) verificar se n�o existe um piloto do mesmo pa�s com o mesmo nome e ano de nascimento: erro= -3

-- sugest�o: usar a fun��o RAISERROR 
alter procedure AtualizaNascPiloto
@pnome nvarchar(30),
@unome nvarchar(30),
@anoNasc smallint
as begin
	declare @error_msg varchar(50)
	declare @error_sev int=0
	declare @error_state int
	declare @pais_original char(3)
	declare @id_aux int
	if(isnull(@pnome,'')='' or isnull(@unome,'')='' or isnull(@anoNasc,'')='')
	begin
		set @error_msg='par�metros vazios ou nulos'
		set @error_state=1
		raiserror(@error_msg,@error_state,@error_sev)
	end else begin
		if not exists(select pnome, unome from piloto where pnome=@pnome and unome=@unome)
		begin
			set @error_msg='n�o existe esse piloto'
			set @error_state=2
			raiserror(@error_msg,@error_state,@error_sev)
		end else begin
			select top 1 @id_aux=id, @pais_original=pais from piloto where pnome=@pnome and unome=@unome
			if exists(select id from piloto where pnome=@pnome and unome=@unome and anoNasc=@anoNasc and pais=@pais_original)
			begin
				set @error_msg='piloto duplicado'
				set @error_state=3
				raiserror(@error_msg,@error_state,@error_sev)
			end else
				update piloto set anoNasc=@anoNasc where id=@id_aux
		end
	end
end

-- caso1: argumentos nulos ou vazios
exec AtualizaNascPiloto
@pnome='',
@unome='',
@anoNasc=1957
-- resultado: passou

-- caso2: piloto n�o existe na bd
exec AtualizaNascPiloto
@pnome='Ant�nio',
@unome='Silva',
@anoNasc=1957
-- resultado: passou

-- caso3: j� existe piloto na bd do mesmo pa�s com o mesmo nome e ano de nascimento 
exec AtualizaNascPiloto
@pnome='N�lson',
@unome='Piquet',
@anoNasc=1952
-- resultado: passou

-- caso4: update funciona de acordo com a l�gica de neg�cio
exec AtualizaNascPiloto
@pnome='Carlos',
@unome='Pace',
@anoNasc=1944

exec AtualizaNascPiloto
@pnome='N�lson',
@unome='Piquet',
@anoNasc=1952
-- resultado: passou

-- 3. Constitua uma solu��o que previna, que a edi��o (UPDATE) da data de funda��o de um construtor n�o deixa a rela��o das equipas inconsistente. Recorra � no��o de trigger para anular todos os casos onde isso possa ocorrer. Proteja sempre que necess�rio a consist�ncia das suas transa��es.
-- ACID
-------explica��o--------------------------
create trigger trg_construtor on construtor
after update as
begin try
	--begin tran: incrementa @@TRANCOUNT
		--update: quando � apenas uma instru��o n�o precisa do begin tran/commit
	--commit: decrementa @@TRANCOUNT
end try
begin catch
	-- undo some stuff...
	if(@@TRANCOUNT>0)
		rollback tran
	print 'trg_construtor:' + ERROR_MESSAGE()
end catch
----------fim de explica��o----------------------

alter trigger trg_construtor on construtor
after update as
begin try
	if update(anoFund)
	begin
		declare @anoFundInicial smallint
		declare @anoFundFinal smallint
		declare @anoEquipaMin smallint
		declare @id_construtor int

		select @anoFundInicial=anoFund from deleted
		select @id_construtor=id, @anoFundFinal=anoFund from inserted
		select @anoEquipaMin=min(ano) from equipa where construtor_id=@id_construtor
		if(@anoFundFinal>@anoEquipaMin)
		begin
			Print 'update falhou. Trancount: '
			Print @@TRANCOUNT
			update construtor set anoFund=@anoFundInicial where id=@id_construtor
		end
		else 
			Print 'update funcionou. Trancount: '
			Print @@TRANCOUNT
	end
end try
begin catch
	-- undo some stuff, although in this case no transaction was used
	if(@@TRANCOUNT>0)
		rollback tran
	print 'trg_construtor:' + ERROR_MESSAGE()
end catch

-- caso de teste 1: deve falhar porque h� registos de equipas a usar o construtor Mclaren (id=1) desde 1975 (menor ano em que h� equipas com construtor McLaren)
update construtor set anoFund=1980 where id=1
-- resultado: passou
-- caso de teste 2: deve funcionar porque cumpre as regras estabelecidas para o update
update construtor set anoFund=1970 where id=1
-- resultado: passou

-- 4. Suponha que existiu um lapso no registo da chave de um circuito e � necess�rio proceder � altera��o do identificador (que � chave prim�ria!). Construa uma stored procedure capaz de mudar a chave, por exemplo, alterando o identificador de 5 para 555. Garanta sempre a integridade referencial da base de dados. Proteja sempre que necess�rio a consist�ncia das suas transa��es. Teste e valide os resultados para que a BD n�o fique adulterada.

-- passos para alterar a chave prim�ria da tabela circuito
-- 1) inserir novo registo com id 555 e os restantes campos iguais
-- 2) atualizar todos os registos da tabela gp que usam o circuito 5 para passarem a utilizar o circuito 555
-- 3) apagar o circuito com id 5


create proc AlteraCircuitoId
@key int,
@newkey int as
begin try
	-- TPC: fazer o mesmo tipo de valida��es que no exerc�cio 2 (com RAISERROR)

	begin tran  --incrementa @@TRANCOUNT
		insert into circuito select @newkey, nome, cidade, pais_id, urbano from circuito where id=@key
		update gp set circuito_id=@newkey where circuito_id=@key
		delete from circuito where id=@key
	commit --decrementa @@TRANCOUNT
end try
begin catch
	-- undo some stuff...
	if(@@TRANCOUNT>0)
		rollback tran
	print 'AlteraCircuitoId:' + ERROR_MESSAGE()
end catch

-- caso 1
exec AlteraCircuitoId @key=5, @newkey=10

-- caso 2
exec AlteraCircuitoId @key=5, @newkey=555

-- caso 3
exec AlteraCircuitoId @key=555, @newkey=5