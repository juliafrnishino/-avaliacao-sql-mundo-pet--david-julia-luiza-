/*
### PARTE 3 — Agregações para a gerência (20 pontos): `03_agregacoes.sql`

**3.1** Para cada cliente, mostrem nome, número de vendas registradas, quantidade total de itens, faturamento (soma de `Quantidade × ValorVenda`) e ticket médio por venda. 
Incluam clientes sem vendas e ordenem do maior para o menor faturamento. 
Considerem “número de vendas” como a contagem de registros da tabela `Vendas`.
 */
 select
	c.nome,
    ifnull(count(v.Codigo), 'sem vendas') as 'número de vendas', -- Blob?????
    sum(v.quantidade),
    sum(v.quantidade * v.valorvenda) as faturamento,
    avg(v.quantidade * v.valorvenda) as ticket_medio
from vendas as v
right join clientes as c on c.codigo = v.Cliente
group by c.codigo, c.nome
order by faturamento desc;
    
 /*
**3.2** Para cada cliente que comprou, mostrem o menor e o maior valor unitário pago (`MIN` e `MAX`).
 */

 select
	c.nome,
    min(v.valorvenda) as menor_valor,
    max(v.valorvenda) as maior_valor
from vendas as v
inner join clientes as c on c.codigo = v.Cliente
group by c.codigo, c.nome;
 
 
 /*
**3.4** Para cada produto vendido, mostrem descrição, preço de tabela atual, valor médio praticado nas vendas e desconto total concedido. 
Calculem o desconto total por item como `Quantidade × (preço atual do produto − ValorVenda praticado)`.
 */

 select
    p.descricao,
    p.valorvenda as valor_atual,
    v.valorvenda as valor_venda,
    sum(v.Quantidade * (p.valorvenda - v.ValorVenda)) as desconto
from vendas as v
inner join produtos as p on p.codigo = v.Produto
group by p.codigo;
 
 
 /*
***3.5** Apresentem o faturamento por mês no ano de **2026**, no formato `AAAA-MM`, em ordem cronológica.
CREATE TABLE Produtos (
    Codigo     INT AUTO_INCREMENT PRIMARY KEY,
    Descricao  VARCHAR(150) NOT NULL,
    ValorVenda DECIMAL(9,2) NOT NULL,
    Ativo      TINYINT(1) NOT NULL DEFAULT 1
CREATE TABLE Vendas (
    Codigo     INT AUTO_INCREMENT PRIMARY KEY,
    Cliente    INT NOT NULL,
    Produto    INT NOT NULL,
    DataVenda  DATE,
    Quantidade INT,
    ValorVenda DECIMAL(18,2), -- valor unitário efetivamente praticado
    CONSTRAINT fkVendasClientes FOREIGN KEY (Cliente) REFERENCES Clientes (Codigo),
    CONSTRAINT fkVendasProdutos FOREIGN KEY (Produto) REFERENCES Produtos (Codigo)
 */

select
	Datavenda date_format('Y%' - 'm%'),
    sum(v.quantidade * v.valorvenda) as faturamento,
    avg(v.quantidade * v.valorvenda) as ticket_medio
from vendas as v
right join clientes as c on c.codigo = v.Cliente
group by c.codigo, c.nome
order by faturamento desc;

/*
**3.6** Mostrem os três produtos mais vendidos por quantidade, usando `LIMIT`.
 */
 select
	p.codigo,
    p.descricao,
    sum(v.quantidade)
from vendas as v
inner join produtos as p on p.codigo = v.produto
group by p.codigo, p.descricao
order by sum(v.quantidade) desc limit 3;