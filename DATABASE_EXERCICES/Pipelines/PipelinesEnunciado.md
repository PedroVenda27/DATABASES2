# MongoDB Aggregation Pipelines (pt-PT)

## Pipeline 1
**Objetivo:** Encontrar todas as *Bakery* em *Brooklyn* que **não** tenham nenhum `score < 10`, mostrar só campos relevantes e ordenar por nome (Z→A).

```json
[
  {
    "$match": {
      "cuisine": "Bakery",
      "borough": "Brooklyn",
      "grades": { "$not": { "$elemMatch": { "score": { "$lt": 10 } } } }
    }
  },
  { "$project": { "_id": 0, "name": 1, "borough": 1, "cuisine": 1, "grades": 1 } },
  { "$sort": { "name": -1 } }
]
```

---

## Pipeline 2 — Opção A (Agregada por cozinha+bairro)
**Objetivo:** Restaurantes sem `score < 10`, agregados por `cuisine` e `borough` com contagem por grupo.

```json
[
  {
    "$match": {
      "grades": { "$not": { "$elemMatch": { "score": { "$lt": 10 } } } }
    }
  },
  {
    "$group": {
      "_id": { "cuisine": "$cuisine", "borough": "$borough" },
      "restaurants_count": { "$sum": 1 }
    }
  },
  {
    "$project": {
      "_id": 0,
      "cuisine": "$_id.cuisine",
      "borough": "$_id.borough",
      "restaurants_count": 1
    }
  },
  { "$sort": { "cuisine": 1, "borough": 1 } }
]
```

### Pipeline 2 — Opção B (Lista filtrada)
**Objetivo:** Filtrar, mostrar **nome/bairro/cozinha/avaliações** e ordenar por nome (Z→A).

```json
[
  {
    "$match": {
      "grades": { "$not": { "$elemMatch": { "score": { "$lt": 10 } } } }
    }
  },
  { "$project": { "_id": 0, "name": 1, "borough": 1, "cuisine": 1, "grades": 1 } },
  { "$sort": { "name": -1 } }
]
```

### Variante da Pipeline 2
**Objetivo:** A partir da agregação, manter apenas grupos **cozinha-bairro** com **≥ 5** restaurantes.

```json
[
  {
    "$match": {
      "grades": { "$not": { "$elemMatch": { "score": { "$lt": 10 } } } }
    }
  },
  {
    "$group": {
      "_id": { "cozinha": "$cuisine", "bairro": "$borough" },
      "rest_por_cozinha_e_bairro": { "$sum": 1 }
    }
  },
  { "$match": { "rest_por_cozinha_e_bairro": { "$gte": 5 } } },
  {
    "$project": {
      "_id": 0,
      "cozinha": "$_id.cozinha",
      "bairro": "$_id.bairro",
      "rest_por_cozinha_e_bairro": 1
    }
  },
  { "$sort": { "cozinha": 1, "bairro": 1 } }
]
```

---

## Pipeline 3
**Objetivo:** Calcular **média** e **soma** dos `scores` por `restaurant_id` (após “desdobrar” o array `grades`).

```json
[
  { "$unwind": { "path": "$grades", "preserveNullAndEmptyArrays": false } },
  {
    "$group": {
      "_id": "$restaurant_id",
      "avg_grades": { "$avg": "$grades.score" },
      "sum_grades": { "$sum": "$grades.score" },
      "n_scores": { "$sum": 1 }
    }
  },
  {
    "$project": {
      "_id": 0,
      "restaurant_id": "$_id",
      "avg_grades": 1,
      "sum_grades": 1,
      "n_scores": 1
    }
  }
]
```
