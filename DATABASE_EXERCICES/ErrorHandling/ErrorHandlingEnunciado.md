# Exercícios de "Error Handling"

1. **Na BD da Fórmula 1, constitua uma stored procedure para permitir atualizar o nome de um país.**  
   Tenha em conta a necessidade de garantir a consistência da base de dados e a lógica de “negócio” associada à noção de país. A sua stored procedure deverá receber o nome atual e o novo; deve ainda devolver um código (INT) para diferenciar entre erro(s) e sucesso (devolva ZERO em caso de sucesso).
   1. verificar se os argumentos são nulos ou vazios: erro=-1  
   2. verificar se os argumentos são iguais: erro=-2  
   3. verificar se não estamos a introduzir um país repetido: erro=-3  
   4. verificar se o país que estamos a tentar atualizar não existe: erro: -4

2. **Constitua uma stored procedure para permitir atualizar/corrigir o ano de nascimento de um piloto;**  
   tenha em conta a necessidade de garantir a consistência da base de dados e a lógica de “negócio”: não pode haver um piloto do mesmo país com o mesmo nome e ano de nascimento. A sua stored procedure deve receber como parâmetros o primeiro nome e o último nome para identificar o piloto. Deve ainda receber um inteiro com o novo ano de nascimento. Deve devolver um código (INT) para diferenciar entre erro (qual erro) e ter alterado com sucesso.
   1. verificar se os argumentos são nulos: erro=-1  
   2. verificar se o piloto não existe: erro=-2  
   3. verificar se não existe um piloto do mesmo país com o mesmo nome e ano de nascimento: erro = -3

3. **Constitua uma solução que previna, que a edição (UPDATE) da data de fundação de um construtor não deixa a relação das equipas inconsistente.**  
   Recorra à noção de trigger para anular todos os casos onde isso possa ocorrer. Proteja sempre que necessário a consistência das suas transações.

4. **Suponha que existiu um lapso no registo da chave de um circuito e é necessário proceder à alteração do identificador (que é chave primária!).**  
   Construa uma stored procedure capaz de mudar a chave, por exemplo, alterando o identificador de 5 para 555. Garanta sempre a integridade referencial da base de dados. Proteja sempre que necessário a consistência das suas transações. Teste e valide os resultados para que a BD não fique adulterada.
