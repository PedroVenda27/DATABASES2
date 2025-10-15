# Com base no modelo de BD Fórmula 1 (F1):

1. Crie uma "stored procedure" que recebe como argumentos a sigla de um país (existente) na tabela País e uma nova sigla. O objetivo é deixar a base de dados consistente. Note que este campo é chave da referida tabela.

    1.Faça as validações necessárias e lance os erros caso falhem.<BR>
    2.Altere todas as chaves estrangeiras em tabelas relacionadas.<BR>
    3.Proteja sempre que necessário a consistência das suas transações.

2.Crie um trigger associado à atualização da tabela Equipa que deixa também consistente a tabela Época. Em particular, se houverem alterações aos pilotos na tabela Equipa (naquele ano), estas devem ser refletidas na tabela Época