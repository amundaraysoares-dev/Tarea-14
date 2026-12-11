
-- Crear
CREATE TABLE visitas_comerciales (
         id SERIAL PRIMARY KEY,
         cliente_id INTEGER NOT NULL REFERENCES res_partner(id),
         fecha_visita DATE NOT NULL,
         resumen VARCHAR(200),
         pedido_conseguido BOOLEAN DEFAULT FALSE
);

-- Buscar IDS
SELECT id, name
FROM res_partner
WHERE is_company = TRUE
    LIMIT 5;


--Insertar
INSERT INTO visitas_comerciales (cliente_id, fecha_visita, resumen) VALUES
(43, '2026-12-01', 'pedido de portatil'),
(44, '2026-12-05', 'pedido teclado'),
(45, '2026-12-10', 'pedido lapiz');

UPDATE visitas_comerciales
SET pedido_conseguido = TRUE
WHERE id = 2;

SELECT * FROM visitas_comerciales;


--  Borrar
DELETE FROM visitas_comerciales
WHERE id = 3;

-- cliente inexistente
INSERT INTO visitas_comerciales (cliente_id, fecha_visita, resumen)
VALUES (676767, '2026-12-11', 'holi');


-- actualizar correo
SELECT id, name, is_company, parent_id, email
FROM res_partner
WHERE name = 'Azure Interior'
   OR parent_id = (
    SELECT id
    FROM res_partner
    WHERE name = 'Azure Interior' AND is_company = TRUE
    LIMIT 1
    );

UPDATE res_partner
SET email = REPLACE(email, '@example.com', '@actualizado.es')
WHERE (name = 'Azure Interior' AND is_company = TRUE)
   OR parent_id = (
    SELECT id
    FROM res_partner
    WHERE name = 'Azure Interior' AND is_company = TRUE
    LIMIT 1
    );
