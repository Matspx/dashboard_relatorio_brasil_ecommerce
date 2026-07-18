select * from clientes limit 2;
-- select * from produtos limit 2;
select * from pedidos limit 2;
-- select * from pedidos_itens limit 2;

-- Panorama Geral

-- Retorne em uma única consulta:

-- Receita total.
-- Número de pedidos.
-- Número de clientes únicos.
-- Ticket médio por pedido.

-- select
-- round(sum(pf.valor_total),2) as receita_total,
-- count(pf.order_id) as numero_pedidos,
-- count(distinct c.customer_unique_id) as numero_clientes_unicos,
-- round(sum(pf.valor_total)/count(pf.order_id),2) as ticket_medio_pedido
-- from
-- pedidos pf 
-- join
-- clientes c on pf.customer_id = c.customer_id;

-- Evolução das vendas

-- A gerência quer saber como a receita evoluiu ao longo do tempo.

-- Retorne:

-- Ano.
-- Mês.
-- Receita.
-- Quantidade de pedidos.

-- select
--     strftime('%m', pf.order_delivered_customer_date) as mes,
--     strftime('%Y', pf.order_delivered_customer_date) as ano,
--     round(sum(pf.valor_total),2) as receita,
--     count(pf.order_id) as qtd_pedidos
-- from
--     pedidos pf
-- group by
--     ano,
--     mes
-- order by
--     ano asc,
--     mes asc;

-- Produtos

-- A equipe de compras quer saber:

-- Os 10 produtos com maior faturamento.
-- Os 10 produtos com maior quantidade vendida.

-- select 
--     pi.product_id as produto,
--     round(sum(pf.valor_produtos),2) as faturamento,
--     count(pi.product_id) as qtd_vendida
-- from 
--     pedidos pf
-- join
--     pedidos_itens pi on pi.order_id = pf.order_id
-- group by
--     produto
-- order by
--     faturamento desc
-- limit 10;

-- select 
--     pi.product_id as produto,
--     round(sum(pf.valor_produtos),2) as faturamento,
--     count(pi.product_id) as qtd_vendida
-- from 
--     pedidos pf
-- join
--     pedidos_itens pi on pi.order_id = pf.order_id
-- group by
--     produto
-- order by
--     qtd_vendida desc
-- limit 10;

-- Categorias

-- A diretoria quer entender quais categorias sustentam o negócio.

-- Retorne:

-- Categoria.
-- Receita.
-- Quantidade vendida.
-- Participação (%) na receita total.

-- select
--     p.product_category_name as categoria,
--     round(sum(pi.price),2) as receita,
--     count(pi.product_id) as qtd_vendida,
--     round(
--         (sum(pi.price) *100) / (select sum(price) from pedidos_itens)
--     ,2) as part_receita_total
-- from 
--     produtos p
-- join 
--     pedidos_itens pi on pi.product_id = p.product_id
-- group by
--     categoria
-- order BY
--     part_receita_total desc;

-- Clientes

-- Descubra:

-- Top 10 clientes por receita.
-- Top 10 clientes por número de pedidos.

-- select 
--     c.customer_unique_id as cliente,
--     round(sum(pf.valor_produtos),2) as receita,
--     count(pf.order_id) as qtd_pedidos
-- from
--     clientes c
-- join
--     pedidos pf on pf.customer_id = c.customer_id
-- group by
--     cliente
-- order by
--     receita desc
-- limit 10;


-- select 
--     c.customer_unique_id as cliente,
--     round(sum(pf.valor_produtos),2) as receita,
--     count(pf.order_id) as qtd_pedidos
-- from
--     clientes c
-- join
--     pedidos pf on pf.customer_id = c.customer_id
-- group by
--     cliente
-- order by
--     qtd_pedidos desc
-- limit 10;

-- Localização

-- Responder:

-- Estados com maior faturamento.
-- Cidades com maior faturamento.

-- select 
--     c.customer_state as estado,
--     round(sum(pf.valor_produtos),2) as faturamento
-- from 
--     clientes c
-- join
--     pedidos pf on pf.customer_id = c.customer_id
-- group by
--     estado
-- order by 
--     faturamento desc
-- limit 10;

-- select 
--     c.customer_city as cidade,
--     c.customer_state as estado,
--     round(sum(pf.valor_produtos),2) as faturamento
-- from 
--     clientes c
-- join
--     pedidos pf on pf.customer_id = c.customer_id
-- group by
--     cidade,
--     estado
-- order by 
--     faturamento desc   
-- limit 10;

-- Entrega

-- Utilizando as datas do pedido e da entrega:

-- Calcule:

-- Tempo médio de entrega.
-- Maior tempo.
-- Menor tempo.

-- Depois identifique:

-- Os 10 pedidos com maior atraso.

-- SELECT 
--     ROUND(AVG(julianday(pf.order_delivered_carrier_date) - julianday(pf.order_approved_at)), 2) AS tempo_medio_entrega,
--     ROUND(MAX(julianday(pf.order_delivered_carrier_date) - julianday(pf.order_approved_at)), 2) AS maior_tempo,
--     ROUND(MIN(julianday(pf.order_delivered_carrier_date) - julianday(pf.order_approved_at)), 4) AS menor_tempo
-- FROM
--     pedidos pf;

-- Cancelamentos

-- Se o dataset possuir status do pedido:

-- Responder:

-- Quantos pedidos foram cancelados?
-- Qual percentual representam?
-- Em quais estados ocorreram mais cancelamentos?

-- select
--     sum(case when order_status = 'canceled' then 1 else 0 end) as qtd_cancelados,
--     count(order_id) as qtd_pedidos,
--     sum(case when order_status = 'canceled' then 1 else 0 end) / count(order_id) as perc_cancelado
-- from pedidos;

-- select 
--     c.customer_state as estado,
--     sum(case when p.order_status = 'canceled' then 1 else 0 end) as qtd_cancelados
-- from
--     pedidos p
-- join
--     clientes c on c.customer_id = p.customer_id
-- group by
--     estado
-- having
--     qtd_cancelados > 1
-- order by
--     qtd_cancelados desc;



-- dias da semana com mais vendas;
-- select
--     strftime('%w', pf.order_purchase_timestamp) as dia_semana,
--     count(pf.order_id) as qtd_pedidos
-- from 
--     pedidos pf
-- group by
--     dia_semana
-- order by
--     qtd_pedidos desc;



-- horário com maior volume de pedidos;
-- select
--     strftime('%H', pf.order_purchase_timestamp) as hora,
--     count(pf.order_id) as qtd_pedidos
-- from 
--     pedidos pf
-- group by
--     hora
-- order by
--     qtd_pedidos desc;


-- -- evolução mensal por categoria.
-- SELECT
--     strftime('%m', pf.order_purchase_timestamp) as mes,
--     strftime('%Y', pf.order_purchase_timestamp) as ano,
--     p.product_category_name as categoria,
--     round(sum(pf.valor_produtos),2) as faturamento
-- from
--     pedidos pf
-- join
--     pedidos_itens pi on pi.order_id = pf.order_id
-- join
--     produtos p on p.product_id = pi.product_id
-- group by
--     categoria,
--     mes,
--     ano
-- order by
--     ano asc,
--     mes asc,
--     faturamento desc;

