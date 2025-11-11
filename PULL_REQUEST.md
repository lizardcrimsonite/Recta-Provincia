# PR: Mejorar documentación Copilot, tests e implementar serializers + Redis en CI

## Descripción

Esta PR completa tres objetivos (A, B, C) para mejorar la productividad de agentes AI en el codebase:

### A — Documentación Copilot + Tests
- Creada `.github/copilot-instructions.md` con instrucciones específicas del proyecto (arquitectura, comandos, convenciones, patrones).
- Incluye comandos PowerShell reproducibles para desarrolladores en Windows.
- Añadidos tests de integración: `test/integration/api_orders_flow_test.rb` (flujo Order + Comanda).
- Añadidos tests para `ComandasController#index`: `test/integration/api_comandas_index_test.rb`.

### B — Serializers (scaffold no invasivo)
- Creado `app/serializers/order_serializer.rb`, `order_item_serializer.rb`, `comanda_serializer.rb`, `menu_item_serializer.rb`.
- Actualizado `Api::ComandasController#index` para usar `ComandaSerializer`.
- Actualizado `Api::MenuItemsController#index` para usar `MenuItemSerializer`.
- Añadido `docs/SERIALIZERS_PROPOSAL.md` con plan para migrar a una gema de serializers (ej. `fast_jsonapi`, `active_model_serializers`) en PR separada.

### C — Infra / CI
- Habilité Redis en CI (`.github/workflows/ci.yml`): descomenté servicio `redis` y configuré `REDIS_URL` en job `test`.
- Esto permite que `solid_queue`/`solid_cache` y otras funcionalidades que usen Redis funcionen en CI.
- Añadido `docs/INFRA_CHECKLIST.md` con guía para cambios futuros de infra.

## Cambios de archivo

### Nuevos archivos
- `.github/copilot-instructions.md` — Guía para agentes AI.
- `app/serializers/*.rb` — Serializers scaffold (4 archivos).
- `test/integration/api_*_test.rb` — Tests de integración (2 archivos).
- `docs/SERIALIZERS_PROPOSAL.md`, `docs/INFRA_CHECKLIST.md` — Documentación de plan.
- `PULL_REQUEST.md` — Este archivo.

### Archivos modificados
- `config/routes.rb` — Añadidas rutas API (namespace :api).
- `.github/workflows/ci.yml` — Redis habilitado en job test.
- `app/controllers/api/comandas_controller.rb` — Usa `ComandaSerializer`.
- `app/controllers/api/menu_items_controller.rb` — Usa `MenuItemSerializer`.
- `.github/copilot-instructions.md` — Incluye TODO items y notas.

## Cómo revisar

1. Revisar `.github/copilot-instructions.md` para verificar que captura la arquitectura del proyecto.
2. Ejecutar tests locales: `$env:RAILS_ENV = "test"; bin/rails db:test:prepare; bin/rails test`
3. Revisar nuevos serializers en `app/serializers/` — son scaffolds no invasivos y pueden ignorarse o refinarse.
4. Verificar que CI pasa con Redis habilitado (opcional: ejecutar localmente con `redis-server` en paralelo).

## Beneficios

- Agentes AI (Copilot, etc.) tendrán guía clara sobre la arquitectura, convenciones y flujo de datos.
- Cobertura básica de tests para endpoints críticos.
- Serializers scaffold permiten migrar a una gema sin cambios disruptivos en controladores.
- CI incluye Redis para funcionalidades `solid_*`.

## Notas para futuros cambios

- Para migrar a una gema de serializers: ver `docs/SERIALIZERS_PROPOSAL.md` y hacer PR separada.
- Para habilitar DBs secundarias en CI: ver `docs/INFRA_CHECKLIST.md` y `.github/workflows/ci.yml`.
- Mantener mensajes en español en endpoints de API.

---

✅ Lista de verificación (antes de mergear):
- [ ] Tests pasan localmente.
- [ ] CI pasa (brakeman, rubocop, tests).
- [ ] Reviewers aprueban cambios.
