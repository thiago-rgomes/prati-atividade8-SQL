# ☕ Banco de Dados da Cafeteria **BomGosto**

Este projeto corresponde à **Lista de Tarefas 8** do curso **Desenvolvimento Full Stack Jr. (+praTi & Codifica)**.  
O objetivo é modelar, construir e consultar um **banco de dados SQL** para uma cafeteria **BomGosto**, que deseja controlar suas **vendas de café** por meio de **comandas**.

---

## 📋 Descrição Geral

Cada **comanda** registra:
- Código único  
- Data da venda  
- Número da mesa  
- Nome do cliente  

Os **itens da comanda** representam os cafés vendidos com base no cardápio, e cada item possui:
- Código do produto (referente ao cardápio)  
- Quantidade vendida  

O banco de dados foi desenvolvido utilizando **comandos SQL puros**, organizados em arquivos para **criação da estrutura**, **inserção de dados** e **consultas específicas** solicitadas na atividade.

---

## ▶️ Como clonar os arquivos

1. **Clone o projeto**  
   ```bash
  git clone https://github.com/thiago-rgomes/prati-atividade8-SQL
   ```

---

## 🧱 Estrutura do Banco de Dados

O banco é composto por **três tabelas principais**:

### 1. `cardapio`
Contém os produtos disponíveis na cafeteria.  
**Campos:**
- `id_produto` (PK) — Identificador único do café  
- `nome` — Nome do café  
- `preco` — Valor unitário  

---

### 2. `comanda`
Registra cada venda realizada.  
**Campos:**
- `id_comanda` (PK) — Código único da comanda  
- `data` — Data da venda  
- `mesa` — Número da mesa  
- `cliente` — Nome do cliente  

---

### 3. `itens_comanda`
Relaciona as comandas aos produtos vendidos.  
**Campos:**
- `id_item` (PK) — Identificador único do item  
- `id_comanda` (FK) — Referência à comanda  
- `id_produto` (FK) — Referência ao cardápio  
- `quantidade` — Quantidade de unidades vendidas  

---

## 📂 Organização dos Arquivos


- **_estrutura&dados.sql** → Criação das tabelas (`cardapio`, `comanda`, `itens_comanda`) e inserção de dados iniciais.
- **exercicio01.sql** 
- **exercicio02.sql**
- **exercicio03.sql**
- **exercicio04.sql**
- **exercicio05.sql**
- **README.md**


---


## 🚀 Como Executar

1. Abra seu **SGDB** (por exemplo, PostgreSQL, MySQL ou SQLite).  
2. Execute o script **`00_estrutura_e_dados.sql`** para criar as tabelas e inserir os dados.  
3. Em seguida, rode os scripts **`exercicio01.sql`** até **`exercicio05.sql`** para visualizar as consultas.  
4. Alternativamente, você pode executar o arquivo **`bomgosto.sql`**, que contém todo o conteúdo consolidado.  

---