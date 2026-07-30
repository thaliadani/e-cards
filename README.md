# Pokémon TCG Database

Este banco de dados foi projetado para armazenar informações sobre cartas do **Pokémon Trading Card Game (TCG)**, organizando coleções, tipos, estágios e detalhes individuais das cartas. Ele segue uma estrutura **normalizada**, garantindo consistência e integridade referencial.

## Objetivo

Este banco de dados serve como base para:
- Catalogar cartas do Pokémon TCG.
- Realizar análises por tipo, estágio ou coleção.
- Simular decks e coleções completas.
- Facilitar consultas para jogadores e colecionadores.

## Estrutura das Tabelas

### tbl_collections
- Armazena os conjuntos (coleções) de cartas lançados.
- Campos:
  - `id`: Identificador único da coleção.
  - `collectionSetName`: Nome da coleção (ex: *Base Set*, *Jungle*).
  - `releaseDate`: Data de lançamento.
  - `totalCardsInCollection`: Número total de cartas na coleção.

### tbl_types
- Define os tipos de Pokémon (ex: Fogo, Água, Elétrico).
- Campos:
  - `id`: Identificador único do tipo.
  - `typeName`: Nome do tipo.

### tbl_stages
- Define os estágios de evolução dos Pokémon.
- Campos:
  - `id`: Identificador único do estágio.
  - `stageName`: Nome do estágio (ex: *Basic*, *Stage 1*, *Stage 2*).

### tbl_cards
- Armazena os detalhes de cada carta Pokémon.
- Campos:
  - `id`: Identificador único da carta.
  - `hp`: Pontos de vida.
  - `name`: Nome do Pokémon.
  - `info`: Informações adicionais (descrição).
  - `attack`: Nome do ataque principal.
  - `damage`: Dano causado pelo ataque.
  - `weak`: Fraqueza.
  - `resis`: Resistência.
  - `retreat`: Custo de recuo.
  - `cardNumberInCollection`: Número da carta dentro da coleção.
  - `collection_id`: FK para `tbl_collections`.
  - `type_id`: FK para `tbl_types`.
  - `stage_id`: FK para `tbl_stages`.

## Relacionamentos

- Cada carta pertence a uma **coleção** (`tbl_collections`).
- Cada carta possui um **tipo** (`tbl_types`).
- Cada carta possui um **estágio de evolução** (`tbl_stages`).
- As chaves estrangeiras garantem integridade e permitem consultas relacionais.

## Exemplos de Consultas

- Listar todas as cartas de um tipo específico:
  ```sql
  SELECT c.name, t.typeName
  FROM tbl_cards c
  JOIN tbl_types t ON c.type_id = t.id
  WHERE t.typeName = 'Fire';
  ```

- Listar todas as cartas de uma coleção:
  ```sql
  SELECT c.name, col.collectionSetName
  FROM tbl_cards c
  JOIN tbl_collections col ON c.collection_id = col.id
  WHERE col.collectionSetName = 'Base Set';
  ```

- Listar todas as cartas de estágio 2:
  ```sql
  SELECT c.name, s.stageName
  FROM tbl_cards c
  JOIN tbl_stages s ON c.stage_id = s.id
  WHERE s.stageName = 'Stage 2';
  ```

## View de Cartas Detalhadas

A view `vw_cards_detalhado` foi criada para reunir todas as informações da tabela `tbl_cards`, substituindo os IDs das chaves estrangeiras pelos respectivos nomes das tabelas relacionadas.

```sql
CREATE VIEW vw_cards_detalhado AS
SELECT 
    c.id,
    c.hp,
    c.name,
    c.info,
    c.attack,
    c.damage,
    c.weak,
    c.resis,
    c.retreat,
    c.cardNumberInCollection,
    col.collectionSetName AS collectionName,
    col.releaseDate,
    col.totalCardsInCollection,
    t.typeName AS typeName,
    s.stageName AS stageName
FROM tbl_cards c
INNER JOIN tbl_collections col ON c.collection_id = col.id
LEFT JOIN tbl_types t ON c.type_id = t.id
LEFT JOIN tbl_stages s ON c.stage_id = s.id;
```

### Consulta à View

Para consultar os dados da view sem utilizar SELECT *, chamando campo por campo:

```sql
SELECT 
    id,
    hp,
    name,
    info,
    attack,
    damage,
    weak,
    resis,
    retreat,
    cardNumberInCollection,
    collectionName,
    releaseDate,
    totalCardsInCollection,
    typeName,
    stageName
FROM vw_cards_detalhado;
```

