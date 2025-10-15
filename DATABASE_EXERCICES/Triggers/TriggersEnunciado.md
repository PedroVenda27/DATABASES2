
# Exercícios – Triggers (MD)

## Exercício 1
**Altere a ação do trigger** acima apresentado para considerar que **é a mesma pessoa** se:
- tiver **nascido na mesma data** e  
- **tiver o mesmo nome**.

---

## Exercício 2
**Constitua um trigger** associado ao `UPDATE` com a seguinte semântica:

- Se a conta **tem dois titulares** e o **segundo** titular **deixa de ser titular**, mantém-se o **primeiro titular** e a conta **mantém-se ativa**;  
- Se a conta **tem dois titulares** e o **primeiro** deixa a conta, o **segundo** deve **passar a primeiro titular** e a conta **mantém-se ativa**;  
- Se a conta **só tem um titular** e o **primeiro titular é removido**, a conta fica **imediatamente inativa**.

---

## Exercício 3
**Constitua um trigger** que atue sobre a tabela `Movimentos`, com a seguinte semântica:

- Se é um **depósito**, deverá **creditar** na conta;  
- Se é um **levantamento**, deverá **debitar** na conta;  
- Se é uma **transferência intra-bancária**, deverá **debitar** a primeira conta e **creditar em igual valor** na **conta destino**;  
- Se é uma **transferência interbancária**, funciona como um **débito** em relação à **conta origem** (do próprio banco).  
  - O **crédito por compensação** (em ambos os casos) **está fora do âmbito** deste exercício.

---

## Exercício 4
**Constitua um trigger** associado ao **evento de inserção** da tabela `ContasBancarias` com a seguinte semântica:

- **Após abertura** de uma nova conta bancária deverá ser **registada essa abertura** nos **movimentos associados** (`Movimentos`).

---

## Exercício 5
**Constitua** em resposta ao **evento de encerramento da conta** (`Movimentos`), o **eliminar (`DELETE`)** da conta em `ContasBancarias`.  
**Antes**, associe ao **evento `DELETE`** sobre `ContasBancarias` o **efeito de desativar a conta** e **não** a sua remoção concreta da base de dados.
