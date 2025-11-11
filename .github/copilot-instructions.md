## Contexto rápido

- Proyecto: API-only Rails app (Rails 8.1, Ruby ~3.4). Ver `config/application.rb` (config.api_only = true).
- Base de datos: PostgreSQL. `config/database.yml` define varias conexiones en producción: `primary`, `cache`, `queue`, `cable` con `migrations_paths` separados.
- Carpetas importantes: `app/controllers/api/` (endpoints), `app/models/`, `db/migrate/`.
- Deployment: Docker + Kamal. Dockerfile usa `bootsnap precompile -j 1` y arranca con `bin/thrust` + `bin/rails server`. See `Dockerfile`.

## Gran idea / Arquitectura

- API REST JSON sin vistas (API-only). Controladores del API usan namespace `Api::` (ej.: `app/controllers/api/orders_controller.rb`).
- Modelo principal: `Order` con `order_items` anidados; `Comanda` se crea cuando se crea un `Order` (ver `Api::OrdersController#create`).
- Respuesta JSON simple usando `as_json` en controladores (no hay serializer dedicado en el repo). Ej.: `ComandasController#index` incluye `order` -> `order_items` -> `menu_item`.
- En producción hay varias DB lógicas (cache/queue/cable) con rutas de migraciones separadas. Respeta `migrations_paths` si trabajas con esas DBs.

## Flujo de datos y patrones concretos (ejemplos)

- Crear pedido: `POST /api/orders` -> `Api::OrdersController#create` usa `order_params` que permite `order_items_attributes` (nested attributes). Ver `app/models/order.rb` (accepts_nested_attributes_for :order_items).
- Listar comandas: `GET /api/comandas` -> `Api::ComandasController#index` usa `Comanda.includes(order: :order_items).order(created_at: :desc)` y `render json: comandas.as_json(include: { order: { include: { order_items: { include: :menu_item } } } })`.
- Actualizar estado: `PATCH /api/comandas/:id` -> `ComandasController#update` espera `status` en params y devuelve mensajes en español.

## Dependencias y comandos clave

- Gems destacadas: `pg`, `bootsnap`, `kamal` (deploy), `thruster` (server), `solid_cache`, `solid_queue`, `solid_cable`.
- CI usa binarios en `bin/`:
  - Seguridad: `bin/brakeman`, `bin/bundler-audit`
  - Lint: `bin/rubocop -f github`
  - Tests: `bin/rails db:test:prepare test` (ver `.github/workflows/ci.yml`) — requiere Postgres disponible.

## Cómo correr localmente (descubrible desde los archivos)

1. Instalar dependencias: `bundle install`
2. Preparar DB: `bin/rails db:create db:migrate`
3. Levantar servidor (dev): `bin/rails server` o crear imagen Docker (ver `Dockerfile`) y ejecutar.
4. Tests: en CI usan un servicio Postgres y ejecutan `bin/rails db:test:prepare test`. Localmente puedes usar:
   - `RAILS_ENV=test bin/rails db:create db:migrate`
   - `bin/rails test`

Notas Docker/CI:
- Dockerfile espera `RAILS_MASTER_KEY` para producción y usa `ENTRYPOINT /rails/bin/docker-entrypoint`.
- Bootsnap precompile se ejecuta con `-j 1` (evitar errores en QEMU). Mantener este flag si reproduces la imagen.

## Convenciones de estilo y mensajes del proyecto

- Mensajes de respuesta en APIs están en español (ej.: 'Pedido creado correctamente', 'Estado actualizado'). Mantener idioma en endpoints nuevos.
- Evita añadir view templates; este repo es API-only — devuelve JSON desde controladores.
- Preferir `includes` para evitar N+1 (ver `ComandasController#index`).

## Integraciones y puntos externos

- Postgres es la dependencia DB obligatoria para tests y desarrollo.
- CI incluye Redis como servicio (ver `.github/workflows/ci.yml`) y `REDIS_URL` está configurado en el job de `test`. Esto permite ejecutar pruebas que usen `solid_queue`/`solid_cache` en CI.
- Deploy: `kamal` y `Dockerfile` están preparados para despliegue. Revisar `config/master.key` / variable `RAILS_MASTER_KEY` para producción.

## Recomendaciones para el agente (prompting/edits)

- Cuando añadas endpoints: colocar controlador bajo `app/controllers/api/`, respetar `Api::` namespace y devolver JSON.
- Seguir los patrones existentes: nested attributes para `order_items`, creación de `Comanda` tras crear un `Order`, y mensajes en español.
- Si quieres cambiar la forma de serializar, menciona explícitamente mover a serializers (no se encuentra ninguno hoy).
- Para cambios que toquen infra (Docker, DBs múltiples, `migrations_paths`), documenta y actualiza `config/database.yml` y scripts de despliegue.

Si algo está incompleto o quieres que incluya ejemplos de tests o comandos concretos para tu entorno Windows/PowerShell, dime qué prefieres y actualizo este archivo.

## Try it (PowerShell)

Copiar/pegar en PowerShell (Windows):

```powershell
# Instalar gems
bundle install

# Preparar DB de desarrollo
bin/rails db:create; bin/rails db:migrate

# Preparar DB de test y ejecutar tests
$env:RAILS_ENV = "test"; bin/rails db:create; bin/rails db:migrate; bin/rails test

# Alternativa CI-like (usa db:test:prepare)
$env:RAILS_ENV = "test"; bin/rails db:test:prepare; bin/rails test
```

## Plan corto para migrar a serializers

- Hacerlo en una PR separada. Pasos recomendados:
  1. Añadir la gema de serializers (ej. `fast_jsonapi` o `active_model_serializers`).
  2. Crear serializers para Order, OrderItem, Comanda y MenuItem y adaptar la acción index de ComandasController para usar el serializer en lugar de `as_json`.
  3. Añadir tests que comprueben la paridad JSON (usar fixtures o factories).
  4. Desplegar en staging y verificar que consumidores no rompen.

## Infra / CI pequeñas mejoras (opcional)

- Habilitar Redis en CI si vas a usar `solid_queue` / `solid_cache` en tests: añadir servicio `redis` en `.github/workflows/ci.yml` y usar `REDIS_URL` en `env`.
- Si activas DBs secundarias en tests, crea migraciones en los paths adecuados (`db/cache_migrate`, `db/queue_migrate`, `db/cable_migrate`) y ajusta `DATABASE_URL`/secrets para CI.
