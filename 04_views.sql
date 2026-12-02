/*
### PARTE 4 — Views (10 pontos): `04_views.sql`
**4.1** Criem a view `vwProdutosAtivos` com código, descrição, nome da categoria, preço de venda e estoque, incluindo apenas produtos ativos.
 */
 create or replace view vwProdutosAtivos as
	 select
		p.codigo,
		p.descricao,
		ca.nome,
        v.valorvenda,
        v.estoque

	from vendas as v
	inner join produtos as p on p.codigo = v.produto
    inner join categoria as ca on ca.codigo = p.categoria
    where ativo = 1;

select * from vwProdutosAtivos;
    
 /*
**4.2** Criem a view `vwResumoClientes` com código, nome, quantidade de vendas, total gasto, data da última compra e perfil conforme a regra do item 2.6. Clientes sem compras devem aparecer com total gasto igual a zero.

**2.6 (CASE)** Classifiquem todos os clientes, inclusive quem nunca comprou, conforme o total gasto (soma de `Quantidade × ValorVenda`):

| Total gasto | Perfil |
|---|---|
| R$ 0, sem compras | Sem Compras |
| Até R$ 249,99 | Bronze |
| De R$ 250,00 a R$ 599,99 | Prata |
| R$ 600,00 ou mais | Ouro |
 */
 create or replace view vwResumoClientes as
	 select
		c.codigo,
		c.nome,
        count(v.codigo),
        ifnull(sum(v.valorvenda * v.quantidade), 0) as gasto_total,
        max(v.datavenda),
        case
			when (sum(v.valorvenda * v.quantidade) <= 249.99) then 
				return 'Bronze',
			when (sum(v.valorvenda * v.quantidade) >= 250.00 and (sum(v.valorvenda * v.quantidade) <= 599.99) then 
				return 'Prata',
			when (sum(v.valorvenda * v.quantidade) >= 600.00) then 
				return 'Ouro',
			else
				return 'sem gasto';
	
		end as Perfil;

	from vendas as v
    inner join clientes as c on c.codigo = v.cliente;
 
select * from vwResumoClientes;
 