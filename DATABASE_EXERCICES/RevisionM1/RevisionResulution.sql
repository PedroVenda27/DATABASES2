-- Exerc�cio 1
alter proc AlteraChavePais
@key char(3),
@newkey char(3) as
begin try
	-- TPC: fazer o mesmo tipo de valida��es que no exerc�cio 2 (com RAISERROR)

	begin tran  --incrementa @@TRANCOUNT
		insert into pais select @newkey, nome, continente_id from pais where sigla=@key
		update piloto set pais=@newkey where pais=@key
		update construtor set pais=@newkey where pais=@key
		update circuito set pais_id=@newkey where pais_id=@key
		delete from pais where sigla=@key
	commit --decrementa @@TRANCOUNT
end try
begin catch
	-- undo some stuff...
	if(@@TRANCOUNT>0)
		rollback tran
	print 'AlteraChavePais:' + ERROR_MESSAGE()
end catch

exec AlteraChavePais @key='ARG', @newkey='GRA'
-- funciona mas � preciso fazer uma de 2 coisas: 1) remover restri��o de 'nome' �nico (UQ__pais__6F71C0DCC884D95D); 2) no insert (primeira instru��o dentro da transa��o) mudar a coluna nome para outra coisa qualquer (ex: string 'XXXXXXX')

-- Exerc�cio 2
-- Exemplo de update na tabela equipa
update equipa set piloto1_id=9 where piloto1_id=3 and ano=1975
-- ter�o que ser inclu�das v�rias valida��es, a mais importante das quais prevenir que seja introduzido na tabela equipa um par (ano,piloto_id) j� existente
-- para al�m disso...

create trigger atualizaEpoca on equipa
after update as
begin
	-- FIXME: fazer valida��es
	-- 1 - piloto existe na tabela dos pilotos
	-- 2 - par (ano,piloto_id) n�o pode existir na tabela epoca
	if update(piloto1_id)
	begin
		declare @p1_id_ori int
		declare @ano_ori smallint
		declare @p1_id_new int
		declare @ano_new smallint
		select @p1_id_ori=piloto1_id, @ano_ori=ano from deleted
		select @p1_id_new=piloto1_id, @ano_new=ano from inserted
		begin tran
			insert into epoca select @ano_new, @p1_id_new, vitorias, partidas, pontos from epoca where ano=@ano_ori and piloto_id=@p1_id_ori
			delete from epoca where ano=@ano_ori and piloto_id=@p1_id_ori
		commit
	end
end

-- caso de teste
update equipa set piloto1_id=9 where piloto1_id=3 and ano=1975

-- repor dados
update equipa set piloto1_id=3 where piloto1_id=9 and ano=1975