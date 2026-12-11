CREATE OR REPLACE VIEW v_mejores_clientes AS
SELECT p.name AS cliente,
       count(m.id) AS num_facturas,
       sum(m.amount_untaxed) AS total_sin_iva,
       sum(m.amount_total) AS total_con_iva,
       CURRENT_DATE - max(m.invoice_date) AS dias_desde_ultima
FROM account_move AS m
         JOIN res_partner AS p ON m.partner_id = p.id
WHERE m.move_type = 'out_invoice'
  AND m.state = 'posted'
GROUP BY p.id, p.name
HAVING count(m.id) > 2;

SELECT * FROM v_mejores_clientes WHERE num_facturas >= 4;