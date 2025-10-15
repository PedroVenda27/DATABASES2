# 📊 Bases de Dados 2 — Error Handling, Pipelines, Stored Procedures & Triggers

Este repositório contém todo o Conteudo Dado Nas Aulas Bem como o Projeto final da unidade curricular De Base de Dados 2 do  curso de Informática (2.º ano, UMAIA).

Neste caso Todas as aulas foram dadas em SQL com recurso a ferramenta MongoDBCompass

---

## 🚀 Estrutura do Repositório

📂 [DATABASE_EXERCICES](./DATABASE_EXERCICES) — Conteúdo, exercícios e revisões de exame  
📂 [DATABASE_PROJECT](./DATABASE_PROJECT) — Projeto Final

---

## 📌 Conteúdos Abordados

- **Error Handling**  
  Transações, `TRY...CATCH`, códigos de erro, atomicidade e consistência.

- **Pipelines (MongoDB Aggregation Framework)**  
  `$match`, `$group`, `$lookup`, `$unwind`, `$project`, `$set`, `$sort`.

- **Stored Procedures**  
  Validações, consistência referencial, refactoring seguro e mensagens de erro.

- **Triggers**  
  Lógica de negócio reativa, manutenção de integridade e cascatas consistentes.

---

# Projeto Final

## 🧩 Projeto Final — Editora Internacional (MongoDB Compass)

Como Projeto Final da Disciplina foi desenvolvido Projeto de grupo que modela e consulta a operação de uma editora de livros internacional: registo de livros, autores, traduções e edições, com países de publicação/venda, custos e vendas, implementado e explorado em MongoDB Compass

### 🎯 Objetivos (5 Pipelines)

Este tinha como Objetivos Realizar 5 Pipelines sendo elas:

- **Q1 – Por autor**  
  Nome, idade, anos de escrita, **total de livros vendidos**.

- **Q2 – Por livro**  
  **Vendas globais**, n.º de edições, **custo total de produção**.

- **Q3 – Publicação por país**  
  **Nomes de publicação por país** para cada livro.

- **Q4 – Por livro/edição**  
  Título (traduzido), ano, n.º edição, tradutor(es), autor(es), **título original**, **ano de escrita**.

- **Q5 (adaptada) – Edições por livro**  
  Todas as edições por livro com **língua**, **tradutor(es)** e **países de venda**,  
  **ordenado por ID do livro e da edição**.

> Abaixo estão **excertos/prints** (carregamento preguiçoso) — clique para abrir.

  > #### [CODIGO - ColeçãoLivros](./DATABASE_PROJECT/Livros.json)  
> <a href="./DATABASE_PROJECT/Livros.json">
>   <img width="420" loading="lazy" alt="Coleção Livros" src="https://github.com/user-attachments/assets/b09cea32-6c0e-4187-86e4-02d23cf64210" />
> </a>

> #### [CODIGO -ColeçãoAutores /Autores.json](./DATABASE_PROJECT/Autores.json)  
> <a href="./DATABASE_PROJECT/Autores.json">
>   <img width="420" loading="lazy" alt="Coleção Autores" src="https://github.com/user-attachments/assets/bf8e6040-34f8-4ecf-a41e-f2c8a25784e5" />
> </a>

> #### [CODIGO - Query1](./DATABASE_PROJECT/Query1)  
> <a href="./DATABASE_PROJECT/Query1">
>   <img width="420" loading="lazy" alt="Query 1" src="https://github.com/user-attachments/assets/9d22f0a9-57b7-48fb-abc7-ef7929319f4e" />
> </a>

> #### [CODIGO - Query2](./DATABASE_PROJECT/Query2)  
> <a href="./DATABASE_PROJECT/Query2">
>   <img width="420" loading="lazy" alt="Query 2" src="https://github.com/user-attachments/assets/8be94769-91b8-4f99-9301-e27087b67ca1" />
> </a>

> #### [QCODIGO - Query3](./DATABASE_PROJECT/Query3)  
> <a href="./DATABASE_PROJECT/Query3">
>   <img width="420" loading="lazy" alt="Query 3" src="https://github.com/user-attachments/assets/5d54519b-e4d3-41ac-91c7-6f81372928fd" />
> </a>

> #### [CODIGO - Query4](./DATABASE_PROJECT/Query4)  
> <a href="./DATABASE_PROJECT/Query4">
>   <img width="420" loading="lazy" alt="Query 4" src="https://github.com/user-attachments/assets/6c57e719-6e7d-494e-9fea-3651b1b9d58f" />
> </a>

> #### [CODIGO - Query5](./DATABASE_PROJECT/Query5)  
> <a href="./DATABASE_PROJECT/Query5">
>   <img width="420" loading="lazy" alt="Query 5" src="https://github.com/user-attachments/assets/c94594ce-9b45-4024-bfc4-d60e2a304ad7" />
> </a>

--- 
## 🛠️ Tecnologias Utilizadas

- [**MongoDB Compass**](https://www.mongodb.com/products/tools/compass) – UI para consultas e agregações em MongoDB
- **SQL / T-SQL** – Transações, SPs, triggers e tratamento de erros

---

## 👤 Autor

Repositório individual desenvolvido por [**Pedro Venda**](https://github.com/PedroVenda27)


