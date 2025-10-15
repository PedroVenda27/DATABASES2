# Exercícios – StoredProcedure 

## Exercício 1
Fazer um Stored Procedure que liste o nome de todos os clientes e respetivos números de telefone

## Exercício 2
Fazer um Stored Procedure que liste o nome dos clientes e cujos números de telefone começam por um determinado prefixo

Inserir linhas de fatura a partir dos seguintes parâmetros:
Número de origem, número de destino, número de fatura, número de linha e duração da chamada em segundos
Deve assumir que este stored procedure é chamado no momento exato em que termina a chamada e que o custo da mesma é taxado ao minuto, com um custo de 10 cêntimos
Melhorar, introduzindo também a chamada correspondente à linha de fatura. 

## Exercício 2(Modificações)

Altere o procedimento anterior por forma a que a flag de chamada internacional seja calculada automaticamente. 

Altere o procedimento anterior por forma a que a linha de fatura seja calculada automaticamente.

Assumir que as novas chamadas são inseridas na última fatura existente para um dado número de telefone. Obter automaticamente o número de fatura (deixa de ser um parâmetro) mande um markdown com isto pf