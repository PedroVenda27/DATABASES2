-- Exercício 1


CREATE PROCEDURE AlteraChavePais
@key CHAR(3),
@newkey CHAR(3) AS
BEGIN TRY

-- Validações

-- Verifica se os parâmetros são vazios ou nulos
IF @key IS NULL OR @newkey IS NULL OR @key = '' OR @newkey = ''
BEGIN
    RAISERROR('Os parâmetros não podem ser nulos ou vazios.', 16, 1)
END

-- Verifica se os parâmetros são os mesmos
IF @key = @newkey
BEGIN
    RAISERROR('A nova chave não pode ser igual à chave antiga.', 16, 2)
END

-- Verifica se @newkey já existe
IF EXISTS (SELECT 1 FROM pais WHERE sigla = @newkey)
BEGIN
    RAISERROR('A nova chave já existe em outra entrada.', 16, 3)
END

-- Verifica se @key existe
IF NOT EXISTS (SELECT 1 FROM pais WHERE sigla = @key)
BEGIN
    RAISERROR('A chave original não foi encontrada.', 16, 4)
END

-- Validações

	-- parametros são Vazios ou Nulos
	-- parametros são os mesmos
	-- @newkey já existe
	-- @key não existe

-- Processo

	-- cria um novo registro com os mesmos dados, mas @newkey
	-- atualizar registros relacionados
	-- exclui o registro original com "old" @key 

	

BEGIN TRAN  --incrementa @@TRANCOUNT

-- Vai bucar a Pais todos os valores onde Sigla é igual a @key 
-- De seguida Re-ensere em pais a sua @newkew nome e continente_id
	INSERT INTO pais SELECT @newkey, nome, continente_id
	FROM pais WHERE sigla=@key

-- Atualiza todos os locais onde existia pais
	UPDATE piloto SET pais=@newkey WHERE pais=@key
	UPDATE construtor SET pais=@newkey WHERE pais=@key
	UPDATE circuito SET pais_id=@newkey WHERE pais_id=@key
	DELETE FROM pais WHERE sigla=@key
COMMIT --decrementa @@TRANCOUNT

END TRY
BEGIN CATCH
	-- undo some stuff...
	IF(@@TRANCOUNT>0)
		ROLLBACK TRAN
	PRINT 'AlteraChavePais:' + ERROR_MESSAGE()
END CATCH


-- CASOS DE USOS --

EXEC AlteraChavePais NULL, 'BRA'  -- Parâmetros nulos ou vazios

EXEC AlteraChavePais 'USA', 'USA' -- Parâmetros iguais

EXEC AlteraChavePais 'USA', 'BRA'  -- Assumindo que 'BRA' já existe na tabela pais

EXEC AlteraChavePais 'XYZ', 'FRA'  -- Assumindo que 'XYZ' não existe na tabela pais

EXEC AlteraChavePais 'USA', 'UKR'  -- Assumindo que 'USA' existe e 'UKR' não existe na tabela pais











-- Exercício 2
-- Exemplo de update na tabela equipa

-- Terão que ser incluídas várias validações, a mais importante das quais prevenir que seja introduzido na tabela equipa um par (ano, piloto_id) já existente
-- Para além disso...

alter trigger atualizaEpoca on equipa
after update as
begin
    -- Validações:
	-- 1 - O piloto1_id não pode ser nulo ou vazio
    -- 2 - Piloto existe na tabela de piloto
    -- 3 - Par (ano, piloto_id) não pode existir na tabela epoca
    
    if update(piloto1_id)
    begin
        declare @p1_id_ori int;
        declare @ano_ori smallint;
        declare @p1_id_new int;
        declare @ano_new smallint;

        select @p1_id_ori = piloto1_id, @ano_ori = ano from deleted;
        select @p1_id_new = piloto1_id, @ano_new = ano from inserted;

		-- Verificar se o novo piloto1_id é nulo ou zero (ou outro valor inválido)
    

		if @p1_id_new is null or @p1_id_new <= 0
        begin
            raiserror ('O novo piloto1_id é inválido (nulo ou zero).', 16, 1);
            rollback tran;
            return;
        end

		-- Verificar se o piloto existe na tabela de piloto

        if not exists (select 1 from piloto where id = @p1_id_new)
        begin
            raiserror ('O piloto com ID %d não existe na tabela de piloto.', 16, 1, @p1_id_new);
            rollback tran;
            return;
        end

        -- Verificar se o par (ano, piloto_id) já existe na tabela epoca
        if exists (select 1 from epoca where ano = @ano_new and piloto_id = @p1_id_new)
        begin
            raiserror ('O par (ano, piloto_id) já existe na tabela epoca.', 16, 1);
            rollback tran;
            return;
        end

        -- Transação para atualizar a tabela epoca
        begin tran
            -- Inserir novos dados na tabela epoca
            insert into epoca select @ano_new, @p1_id_new, vitorias, partidas, pontos from epoca
            where ano = @ano_ori and piloto_id = @p1_id_ori;

            -- Remover os dados antigos
            delete from epoca where ano = @ano_ori and piloto_id = @p1_id_ori;
        commit tran;
    end
end




-- Atualizar para um piloto1_id nulo (deve falhar)
update equipa set piloto1_id = null where piloto1_id = 3 and ano = 1975;

-- Atualizar para um piloto1_id inválido (zero) (deve falhar)
update equipa set piloto1_id = 4 where piloto1_id = 3 and ano = 1975;

-- Atualizar para um piloto1_id que não existe na tabela de pilotos (ex. 999) (deve falhar)
update equipa set piloto1_id = 4 where piloto1_id = 9 and ano = 1975;




-- Caso de teste
update equipa set piloto1_id=9 where piloto1_id=3 and ano=1975;

-- Repor dados
update equipa set piloto1_id=3 where piloto1_id=9 and ano=1975;






