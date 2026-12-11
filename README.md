# Práctica PostgreSQL y Odoo

la palabra comando esta entre comillas ya que no estoy muy seguro si se le llama asi.

## Declaración de uso de IA

He recurrido a la IA, ya que no recordaba muy bien cómo era el funcionamiento de las consultas más complejas. Esto no quiere decir que no haya llegado a recurrir también a la documentación aportada en el trabajo; más bien la he usado como apoyo, ya que me han saltado muchos errores por poner ciertas cosas en orden equivocado, estructura incorrecta o cosas de las que no me daba cuenta, como que me faltaba una coma (suceso verídico que me tomó más tiempo en darme cuenta de lo que me gustaría). También he llegado a recurrir a compañeros de clase en caso de dudas.

## Incidencias

| Síntoma | Causa | Solución |
| :--- | :--- | :--- |
| Error de sintaxis al ejecutar las consultas  | Faltaba una coma entre columnas o había algún signo de puntuación mal colocado | Revisar línea por línea la consulta, apoyar la revisión con la IA y añadir la coma que faltaba |
| Fallo de ejecución en consultas más complejas (`JOIN`, `GROUP BY`, `HAVING`) | "Comandos" escritos en orden equivocado o estructura SQL incorrecta mal hecha| Consultar la documentación  y reordenar la estructura del "comando" |
| Dudas al plantear ciertas condiciones o filtros de la tarea | No recordar la sintaxis exacta de algunas funciones | preguntar y comparar la consulta con compañeros(isaac, adrian) de clase |


---

## EJERCICIO 1. COPIA Y RESTAURACIÓN

> Captura del gestor con `demo` y `demo_rest` en la lista, y captura del recuento en las dos bases. Las copias no se suben al repositorio.

captura de las bases de datos en odoo (demo y demo_res)

![Captura desde 2026-12-11 12-40-59.png](fotos/Captura%20desde%202026-12-11%2012-40-59.png)

captura de las bases de datos en pgadmin (demo y demo_res)

![Captura desde 2026-12-11 12-42-10.png](fotos/Captura%20desde%202026-12-11%2012-42-10.png)

Para el recuento usaremos la consulta pasada por el profesor en cada una de las bases de datos:

```sql
SELECT 'contactos' AS que, count(*) FROM res_partner
UNION ALL SELECT 'facturas', count(*) FROM account_move WHERE move_type <> 'entry'
UNION ALL SELECT 'adjuntos', count(*) FROM ir_attachment;
```

recuento de demo

![Captura desde 2026-12-11 13-15-19.png](fotos/Captura%20desde%202026-12-11%2013-15-19.png)

recuento de demo_res

![Captura desde 2026-12-11 13-15-23.png](fotos/Captura%20desde%202026-12-11%2013-15-23.png)

---

## EJERCICIO 2. CONSULTAS

> Las capturas de la ejecución en pgAdmin donde se vea la consulta y el resultado de la misma, además de cada consulta y de la vista. La captura de la lista agrupada de Odoo junto al resultado de C2. Nombra tres tablas con las que se relaciona `account_move` (míralo en la pestaña SQL de la tabla en pgAdmin) e indica qué columna enlaza una persona con su empresa.

### C1

Con el siguiente comando obtenemos las personas de contacto (no empresas) con el nombre de su empresa y el país de la empresa, ordenadas por empresa.

![Captura desde 2026-12-11 13-03-46.png](fotos/Captura%20desde%202026-12-11%2013-03-46.png)

### C2

Con el siguiente comando obtenemos los clientes con más de dos facturas de venta confirmadas: nombre, número de facturas, total sin IVA, total con IVA y días transcurridos desde su última factura.

![Captura desde 2026-12-11 13-05-04.png](fotos/Captura%20desde%202026-12-11%2013-05-04.png)

### C3

Con el siguiente comando obtenemos las empresas que no tienen ninguna factura, ni de cliente ni de proveedor.

![Captura desde 2026-12-11 13-08-07.png](fotos/Captura%20desde%202026-12-11%2013-08-07.png)

### C4

Con el siguiente comando obtenemos los productos con su referencia, su nombre en español y su precio de venta, del más caro al más barato.

![Captura desde 2026-12-11 13-11-11.png](fotos/Captura%20desde%202026-12-11%2013-11-11.png)

C2 como vista

![Captura desde 2026-12-11 13-26-05.png](fotos/Captura%20desde%202026-12-11%2013-26-05.png)

Captura de comprobación en Odoo de la C2

![Captura desde 2026-12-11 13-23-26.png](fotos/Captura%20desde%202026-12-11%2013-23-26.png)

### Relaciones de tablas

**Tres tablas con las que se relaciona `account_move`:**
* `res_partner`
* `account_journal`
* `res_currency`

**Relación:**

La columna `parent_id` dentro de la propia tabla `res_partner`. Esto funciona ya que una empresa no necesita el `parent_id`, porque ellas mismas son el padre; en cambio, los que son parte de esa empresa sí que tienen asignado un `parent_id` que los relaciona.

---

## EJERCICIO 3. MODIFICACIÓN

> Las sentencias necesarias para llevar a cabo este apartado, con capturas del resultado, del error de clave foránea y de la ficha modificada en Odoo. Explica en el README, en dos o tres líneas, por qué PostgreSQL rechaza la inserción y por qué no conviene modificar facturas por SQL.

### 1. Creación de la tabla

Crea la tabla `visitas_comerciales` con un identificador autonumérico como clave primaria, el cliente como clave foránea a `res_partner(id)`, la fecha de la visita, un resumen de hasta 200 caracteres y un booleano `pedido_conseguido` que por defecto sea falso.

![Captura desde 2026-12-11 13-41-11.png](fotos/Captura%20desde%202026-12-11%2013-41-11.png)

### 2. Inserción y actualización

Inserta tres visitas a empresas de la demo (busca antes sus `id`):

![Captura desde 2026-12-11 13-48-24.png](fotos/Captura%20desde%202026-12-11%2013-48-24.png)

Marca una como pedido conseguido con un `UPDATE`:

![Captura desde 2026-12-11 13-49-33.png](fotos/Captura%20desde%202026-12-11%2013-49-33.png)

### 3. Borrado y error de clave foránea

Borra una de las visitas con un `DELETE`:

![Captura desde 2026-12-11 13-51-22.png](fotos/Captura%20desde%202026-12-11%2013-51-22.png)

Después intenta insertar una visita con un `id` de cliente que no exista y copia el error:

Este error sucede ya que, al crear `visitas_comerciales`, ponemos una regla que hace que solo acepte a clientes que ya existan en la lista de clientes. Entonces, al yo inventarme uno cualquiera e intentar subirlo, Postgres hace la comprobación y, al no pasarla, salta el error.

![Captura desde 2026-12-11 13-53-12.png](fotos/Captura%20desde%202026-12-11%2013-53-12.png)

### 4. Actualización de dominio con `REPLACE`

empresa de la demo con personas de contacto

![Captura desde 2026-12-11 14-01-49.png](fotos/Captura%20desde%202026-12-11%2014-01-49.png)

Cambia con un solo `UPDATE`, usando `replace`, el dominio del correo de la empresa y de sus personas. Comprueba en Odoo, entrando en `demo_rest`, que el cambio se ve en las fichas.

en mi caso le cambié el dominio del correo a actualizado.es

![Captura desde 2026-12-11 14-07-32.png](fotos/Captura%20desde%202026-12-11%2014-07-32.png)

demostración en odoo

![Captura desde 2026-12-11 14-07-39.png](fotos/Captura%20desde%202026-12-11%2014-07-39.png)

### ¿Por qué no conviene modificar facturas por SQL?

Es un peligro ya que, al hacer esto, solo modificas la base de datos pero no el programa que se encarga de las facturas; por lo tanto, no se alteran los valores y lo único que causa es que la empresa luego tenga un error y las cuentas dejen de cuadrar.

---

## EJERCICIO 4. RENDIMIENTO

> Captura de `docker stats` mientras se crea la tabla y de los dos `EXPLAIN ANALYZE`.

creación de la tabla

![Captura desde 2026-12-11 14-15-37.png](fotos/Captura%20desde%202026-12-11%2014-15-37.png)

acabado

![Captura desde 2026-12-11 14-14-48.png](fotos/Captura%20desde%202026-12-11%2014-14-48.png)

EXPLAIN ANALYZE antes del index

![Captura desde 2026-12-11 14-16-58.png](fotos/Captura%20desde%202026-12-11%2014-16-58.png)

index

![Captura desde 2026-12-11 14-17-24.png](fotos/Captura%20desde%202026-12-11%2014-17-24.png)

EXPLAIN ANALYZE después del index

![Captura desde 2026-12-11 14-17-56.png](fotos/Captura%20desde%202026-12-11%2014-17-56.png)

### Comparativa de ejecución (`EXPLAIN ANALYZE`)

| Index | Tipo de recorrido | Execution Time |
| :--- | :--- | :--- |
| **Sin** | `Parallel Seq Scan` | `85.096 ms` |
| **Con** | `Bitmap Heap Scan` | `1.088 ms` |

### Tiempos de carga e indexación

* **Creación de tabla y carga de 5M de filas:** ~`6 s`
* **Creación del índice:** `2 s`

### Conclusión

En la carga el contenedor de `odoo19-db-1` fue el que consumió más recursos según se puede ver en la foto de la terminal, llegando a un **105.07 % de CPU** y **528.4 MiB de RAM**. Tener el índice acelera las lecturas (bajando de 85 ms a 1 ms) una caída de tiempo significativa, pero tiene como desventaja que ocupa espacio adicional en disco y ralentiza las escrituras (`INSERT`, `UPDATE`, `DELETE`) al tener que actualizarse con cada cambio."# Tarea-14" 
