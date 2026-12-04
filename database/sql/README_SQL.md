# Scripts SQL de SWGP-ECOLIMP

## Origen

- Repositorio: NightArrow450/Software_Gestion_Web_Microempresa.
- Rama fuente: `main`.
- SHA: `220af7173979ed0f726b3dfd7ee0b37fae3a227a` (PR #59).
- Generación/verificación: 3 de diciembre de 2026, America/Lima.
- MySQL Community Server y mysqldump: **8.4.3**.
- Dependencias del proyecto: Laravel 13.43.0 / PHP CLI 8.3.36; no se cambiaron.
- Fuente: base realmente vacía tras aplicar las **50 migraciones ordinarias** del commit, sin seeders.
- Motor de todas las tablas: InnoDB; charset utf8mb4; collation utf8mb4_unicode_ci.
- No se consultaron ni exportaron las bases operativas, respaldos o Railway.

Son instantáneas **solo de estructura**, no un respaldo de datos ni un inicializador de cuentas. La tabla `users` se incluye en ambos archivos; no contiene registros, claves ni contraseñas de personas.

## Archivos y conteos reales

| Archivo | Tablas | Columnas | Índices | FKs | CHECKs | Triggers |
|---|---:|---:|---:|---:|---:|---:|
| SWGP_ECOLIMP_ESTRUCTURA_COMPLETA.sql | 46 | 397 | 158 | 85 | 5 | 26 |
| SWGP_ECOLIMP_TABLAS_NEGOCIO.sql | 38 | 355 | 143 | 85 | 5 | 26 |

Índices: se cuentan PRIMARY, UNIQUE y no únicos por tabla/nombre, no por columna. Las 85 FKs del esquema son de una columna.

## Tablas de negocio incluidas

Incluye cuentas, roles, permisos, auditoría, idempotencia, maestros, inventario, pedidos, versiones, agrupaciones, preparación, despachos, entrega, retornos y envasados. Una función restringida por permisos no deja de pertenecer al esquema.

- `categorias`
- `clientes`
- `insumos`
- `permisos`
- `roles`
- `productos`
- `rol_permiso`
- `users`
- `auditoria`
- `pedidos`
- `solicitudes_idempotentes`
- `variantes_producto`
- `incidencias_entrega`
- `pedido_estados_historial`
- `pedido_versiones`
- `presentaciones_producto`
- `configuraciones_envasado`
- `entregas_pedido`
- `incidencia_entrega_eventos`
- `inventarios`
- `pedido_agrupaciones`
- `pedido_despachos`
- `pedido_detalles`
- `retornos_pedido`
- `envasados`
- `materiales_envasado`
- `movimientos_inventario`
- `pedido_agrupacion_detalles`
- `pedido_despacho_agrupaciones`
- `pedido_despacho_lineas`
- `pedido_preparaciones`
- `pedido_referencias_fisicas`
- `entrega_pedido_detalles`
- `envasado_consumos`
- `envasado_correcciones`
- `envasado_reportes`
- `retorno_pedido_detalles`
- `envasado_correccion_materiales`

## Auxiliares excluidas solo del archivo de negocio

| Tabla | Finalidad técnica |
|---|---|
| `migrations` | Registro del migrador. |
| `cache` | Almacén de caché. |
| `cache_locks` | Bloqueos de caché. |
| `jobs` | Cola. |
| `job_batches` | Metadatos de lotes de trabajos. |
| `failed_jobs` | Trabajos fallidos. |
| `sessions` | Sesiones Laravel. |
| `password_reset_tokens` | Tokens auxiliares de recuperación; no cuentas de usuario. |

**8 auxiliares**, todas incluidas en el SQL completo. `users`, `roles`, `permisos`, `rol_permiso`, `auditoria`, `solicitudes_idempotentes` y los historiales propios permanecen en negocio. No hay FK de las 38 tablas de negocio hacia una auxiliar excluida.

## Relaciones principales

- Usuarios pertenecen a roles; rol_permiso enlaza roles y permisos.
- Categoría → producto → variantes/presentaciones; el SKU identifica la presentación física.
- Cliente/responsables → pedido → detalles, historial, versiones y agrupaciones.
- Preparaciones y despachos conservan cantidades físicas; sus líneas/agrupaciones enlazan el acuerdo comercial con el hecho enviado.
- Entregas, incidencias, eventos y retornos documentan aceptación, rechazo, recepción y reincorporaciones.
- Inventario por presentación y movimientos con saldos/origen conservan trazabilidad.
- Configuraciones, materiales, envasados, consumos, correcciones y reportes preservan producción/compensaciones.

Las acciones de FKs, índices únicos, columnas generadas y restricciones se conservan en los SQL; no se añadieron relaciones deducidas de nombres.

## Migraciones históricas y surtidos

Se revisaron 50 archivos ordinarios y 2 procedimientos en `database/migrations/retiro_controlado/`. Los procedimientos controlados **no se ejecutaron**, porque no forman parte de la instalación nueva mediante migrate ordinario.

La migración ordinaria `2026_11_03_031045_cerrar_esquema_surtidos_obsoletos.php` retiró las estructuras vacías creadas por migraciones históricas. El resultado no contiene:

- `formatos_surtidos`
- `formato_surtido_skus`
- `pedido_paquetes_surtidos`
- `paquete_surtido_composiciones`
- `paquete_surtido_componentes`
- `pedido_despacho_componentes`
- Columna `pedido_detalles.formato_surtido_id`

Se conservaron `tipo_linea`, `retirado_en`, `pedido_referencias_fisicas`, referencias de entregas/retornos, versiones, agrupaciones y despachos actuales.

Una base histórica puede tener otro conteo de migraciones por procedimientos aplicados antes. Este SQL representa **instalación nueva**, no una actualización destructiva de una base existente. El cierre ordinario puede conservar estructuras históricas cuando detecta datos; no usar estos archivos para forzar su retiro.

## Verificaciones ejecutadas

1. MySQL 8.4.3 nuevo, datadir exclusivo fuera de Laragon, escucha loopback y puerto 3317. Se comprobaron ejecutable/configuración, versión, puerto, datadir y UUID. Las bases protegidas no existían en el servidor temporal.
2. Bases nuevas: origen migrado y destinos independientes para cada ensayo de importación completa y de negocio. No se borró/reutilizó ninguna base existente.
3. Cuenta de migración limitada a la base origen. Credenciales temporales privadas, fuera del repositorio.
4. Artisan con conexión/cachés aisladas; no se modificó `.env` ni se usó su conexión operativa.
5. `php artisan migrate --database=mysql --force --no-interaction`: **50 migraciones correctas**.
6. Segunda ejecución en el origen: **Nothing to migrate**.
7. Exportación por mysqldump --no-data --triggers --result-file.
8. Importación independiente de cada SQL, verificando antes destino vacío e identidad: **código 0 en ambos**.
9. Comparación efectiva de motor/collation/opciones, todas las columnas y su orden, tipos, nulabilidad, defaults, charset/collation, generadas/expresiones, comentarios, PK, índices compuestos, UNIQUE, FKs/acciones y CHECKs.
10. Comparación de triggers: cuerpo, evento, tabla, momento, orden, orientación, SQL mode y contexto charset/collation.
11. Igualdad completa del esquema de 46 tablas y del subconjunto de 38. Se conservaron 85 FKs y 26 triggers en cada importación.
12. SHOW CREATE solo difiere por CHARACTER SET utf8mb4 explícito/implícito con la misma collation. Se verificaron primero los valores efectivos de cada columna y luego se normalizó **solo** esa representación; no se ignoraron todas las diferencias.
13. Cero filas en todas las tablas de las bases importadas, incluida migrations. Sin datos personales ni comerciales.
14. UTF-8 estricto; sin secretos, CREATE DATABASE, USE, DROP TABLE ni instrucciones de datos INSERT/REPLACE. No se desactivaron globalmente FKs.

Las migraciones insertan en el origen 50 filas del migrador y un permiso base. **Ninguna de esas 51 filas se exporta**. No se ejecutaron seeders.

No se ejecutaron suites comerciales locales, Selenium, estrés o pruebas en la base operativa. Estas verificaciones son específicas de reconstrucción estructural.

## Ajustes de portabilidad

- Creación en orden topológico de FKs, con las comprobaciones de claves activas.
- Sin DROP TABLE ni DROP TRIGGER: no reemplaza objetos existentes.
- Se retiraron únicamente cláusulas DEFINER del entorno temporal. Los triggers pasan a pertenecer a quien los importe; no cambian sus cuerpos/eventos.
- Se retiraron los cambios de FOREIGN_KEY_CHECKS del dump porque el orden permite mantenerlos activados.
- Se mantienen/restauran los ajustes de sesión del dump para charset, SQL mode y contexto.
- Sin CREATE DATABASE ni USE: seleccionar destino explícitamente.
- No hay rutinas, vistas ni eventos adicionales generados por estas migraciones.

## Importación segura

Importar **uno solo** de los archivos en una base **nueva y vacía**. No usar software_gestion_web_microempresa, ecolimp_respaldo_prueba, Railway o una base histórica. No importar las dos alternativas en la misma base.

1. Crear una base nueva autorizada con utf8mb4/utf8mb4_unicode_ci.
2. Verificar servidor/puerto, SELECT DATABASE(), VERSION() y ausencia de tablas.
3. Usar cuenta con privilegios de DDL y TRIGGER necesarios. Con binlog, MySQL puede exigir privilegios/configuración administrativa adicional para triggers; no debilitar un servidor compartido.
4. Importar sin --force y detenerse en el primer error.
5. Comprobar 46 o 38 tablas, según archivo, y 26 triggers con sus índices/FKs.

### Windows PowerShell

Reemplazar PUERTO, USUARIO, BASE_NUEVA_VACIA y ruta. --password solicita la clave sin escribirla en el comando.

```powershell
mysql --protocol=TCP --host=127.0.0.1 --port=PUERTO --user=USUARIO --password --default-character-set=utf8mb4 --database=BASE_NUEVA_VACIA --execute="SOURCE C:/ruta/Software_Gestion_Web_Microempresa/database/sql/SWGP_ECOLIMP_ESTRUCTURA_COMPLETA.sql"
```

Para negocio, usar en otra base vacía `SWGP_ECOLIMP_TABLAS_NEGOCIO.sql`.

### Linux

```sh
mysql --host=SERVIDOR --port=PUERTO --user=USUARIO --password   --default-character-set=utf8mb4 BASE_NUEVA_VACIA   < database/sql/SWGP_ECOLIMP_ESTRUCTURA_COMPLETA.sql
```

### phpMyAdmin

Conectarse al servidor aislado; crear/seleccionar base vacía con charset/collation correctos; Importar → seleccionar **un** SQL → UTF-8 → ejecutar. Si falla por tiempo, tamaño o privilegios, detenerse y usar cliente MySQL o configuración autorizada, sin omitir restricciones.

La importación se probó con el cliente MySQL 8.4.3, **no con la interfaz phpMyAdmin**. Sus instrucciones son procedimiento, no una prueba ejecutada.

## Advertencia para Laravel

El SQL completo crea la estructura de migrations, **no su historial**. No llamar luego a migrate sobre ese esquema sin establecer una línea base controlada: Laravel podría intentar recrear tablas existentes.

Para instalar Laravel desde cero y mantener su historial, sigue siendo preferible usar las migraciones originales sobre una base nueva verificada. Estos SQL sirven para revisión, reconstrucción estructural y modelo ER. No sustituyen seeders, cuentas o permisos. La alternativa de negocio no tiene la infraestructura necesaria para todos los controladores de sesión/caché/colas.

## Regeneración al cambiar migraciones

1. Registrar SHA de main y revisar Git. Instalar desde composer.lock con scripts/plugins revisados; no actualizar dependencias a ciegas.
2. Preparar MySQL 8.4 independiente, datadir nuevo, loopback, puerto sin conflicto, cuentas temporales y base vacía.
3. Antes de DDL verificar puerto, UUID, datadir, cuenta, base permitida, ausencia de tablas y de las bases protegidas.
4. Configurar solo el proceso de generación: MySQL aislado, DB_URL vacío, caché/sesión array, cola sync y correo array. Aislar cachés del framework; **no sobrescribir .env**.
5. Ejecutar migrate ordinario, sin seed, fresh, refresh o rollback. Repetir migrate para comprobar ausencia de pendientes.
6. Inspeccionar el esquema y ordenar tablas por dependencias FK. Exportar una lista explícita en ese orden.
7. Negocio: excluir solo las 8 auxiliares listadas y verificar que no haya FKs hacia ellas.
8. Retirar solo DEFINER y cambios de FOREIGN_KEY_CHECKS cuando el orden permita conservarlos activos. No reescribir columnas ni triggers.
9. Crear otras dos bases vacías, importar por separado y comparar propiedades efectivas completas y triggers. Contar tablas no basta.
10. Verificar cero filas, UTF-8, ausencia de datos/secretos y de las estructuras retiradas; actualizar README y hashes. Detener el servidor temporal al terminar.

Comando de exportación usado: OPCIONES_PRIVADAS es un archivo protegido **no versionado**; TABLAS_ORDENADAS es una lista calculada desde FKs, no un argumento literal.

```sh
mysqldump --defaults-file=OPCIONES_PRIVADAS --protocol=TCP   --host=127.0.0.1 --port=PUERTO_AISLADO --user=USUARIO_TEMPORAL   --no-data --triggers --skip-add-drop-table --skip-add-drop-trigger   --no-tablespaces --set-gtid-purged=OFF --column-statistics=0   --default-character-set=utf8mb4 --skip-lock-tables   --skip-comments --skip-dump-date --result-file=SALIDA.sql   BASE_ORIGEN_NUEVA TABLAS_ORDENADAS
```

Los SQL no se regeneran automáticamente al cambiar migraciones; repetir estas comprobaciones antes de sustituirlos.

## SHA-256 de los SQL verificados

- `SWGP_ECOLIMP_ESTRUCTURA_COMPLETA.sql`: `a5ecf19011ccd84cb2e6ec4dbf424b1e9ebf242d59fd915dfab4b822f40f55fa`.
- `SWGP_ECOLIMP_TABLAS_NEGOCIO.sql`: `a5271914340cc6ffadf18e9968512682ae516eebfa337cff6a0d8c818d82daa7`.

## Referencias oficiales

- [MySQL 8.4: inicialización de directorios de datos](https://dev.mysql.com/doc/refman/8.4/en/data-directory-initialization.html).
- [MySQL 8.4: mysqldump](https://dev.mysql.com/doc/refman/8.4/en/mysqldump.html).
- Fuente local: database/migrations del SHA indicado, incluidas modificaciones de índices, columnas, FKs, triggers y cierre de surtidos.
