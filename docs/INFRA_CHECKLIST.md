# Infra / CI checklist

Pequeña lista de comprobación para cambios infra (Redis, DBs secundarias, CI):

- [ ] Añadir Redis en CI (`.github/workflows/ci.yml`) si vas a usar `solid_queue`/`solid_cache` en tests.
- [ ] Añadir `REDIS_URL` en `env` de los jobs de CI.
- [ ] Crear migraciones en `db/cache_migrate`, `db/queue_migrate`, `db/cable_migrate` si activas DBs secundarias en tests.
- [ ] Asegurar `RAILS_MASTER_KEY` en secrets para despliegues y en el job de build si necesitas precompilar assets o bootsnap.
- [ ] Probar despliegue local de Dockerfile con `RAILS_MASTER_KEY` y variables de base de datos para verificar `ENTRYPOINT` y `CMD`.
