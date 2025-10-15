# 📊 Bases de Dados 2 — Error Handling, Pipelines, Stored Procedures & Triggers

Este repositório reúne **todo o conteúdo das aulas** e o **projeto final** da unidade curricular **Bases de Dados 2** (2.º ano, UMAIA).

As aulas focaram **SQL** e **MongoDB**, com exploração prática no **MongoDB Compass**.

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

Projeto de grupo que **modela e consulta** a operação de uma **editora de livros internacional**:  
registo de livros, autores, traduções e edições; países de publicação/venda; custos e vendas.  
Implementado e explorado em **MongoDB Compass**.

### 🎯 Objetivos (5 Pipelines)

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

- [Coleção Livros](./DATABASE_PROJECT/Livros.json)  
  <details><summary>ver screenshot</summary>
  <img width="420" loading="lazy" alt="Livros" src="https://github.com/user-attachments/assets/b09cea32-6c0e-4187-86e4-02d23cf64210" />
  </details>

- [Coleção Autores](./DATABASE_PROJECT/Autores.json)  
  <details><summary>ver screenshot</summary>
  <img width="420" loading="lazy" alt="Autores" src="https://github.com/user-attachments/assets/bf8e6040-34f8-4ecf-a41e-f2c8a25784e5" />
  </details>

- [Query1](./DATABASE_PROJECT/Query1)  
  <details><summary>ver screenshot</summary>
  <img width="420" loading="lazy" alt="Query1" src="https://github.com/user-attachments/assets/9d22f0a9-57b7-48fb-abc7-ef7929319f4e" />
  </details>

- [Query2](./DATABASE_PROJECT/Query2)  
  <details><summary>ver screenshot</summary>
  <img width="420" loading="lazy" alt="Query2" src="https://github.com/user-attachments/assets/8be94769-91b8-4f99-9301-e27087b67ca1" />
  </details>

- [Query3](./DATABASE_PROJECT/Query3)  
  <details><summary>ver screenshot</summary>
  <img width="420" loading="lazy" alt="Query3" src="https://github.com/user-attachments/assets/5d54519b-e4d3-41ac-91c7-6f81372928fd" />
  </details>

- [Query4](./DATABASE_PROJECT/Query4)  
  <details><summary>ver screenshot</summary>
  <img width="420" loading="lazy" alt="Query4" src="https://github.com/user-attachments/assets/6c57e719-6e7d-494e-9fea-3651b1b9d58f" />
  </details>

- [Query5](./DATABASE_PROJECT/Query5)  
  <details><summary>ver screenshot</summary>
  <img width="420" loading="lazy" alt="Query5" src="https://github.com/user-attachments/assets/c94594ce-9b45-4024-bfc4-d60e2a304ad7" />
  </details>

--- 
## 🛠️ Tecnologias Utilizadas

- **MongoDB Compass** – UI para consultas e agregações em MongoDB  
  👉 https://www.mongodb.com/products/tools/compass
- **SQL / T-SQL** – Transações, SPs, triggers e tratamento de erros

---

## 👤 Autor

Repositório individual desenvolvido por **Pedro Venda**  
GitHub: https://github.com/PedroVenda27
