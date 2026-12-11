SELECT e.id, e.name
FROM res_partner AS e
WHERE e.is_company = true
  AND NOT EXISTS (
    SELECT 1
    FROM account_move AS m
    WHERE m.partner_id = e.id
      AND m.move_type IN ('out_invoice', 'in_invoice', 'out_refund', 'in_refund')
);