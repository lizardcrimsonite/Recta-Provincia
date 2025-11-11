# Propuesta de migración a serializers

Objetivo: mover la serialización de `as_json` en controladores a un sistema de serializers (por ejemplo `active_model_serializers` o `fast_jsonapi`) para controlar mejor la salida JSON.

Pasos recomendados:

1. Añadir la gema preferida al `Gemfile` en una branch separada.
2. Crear serializers para `Order`, `OrderItem`, `Comanda`, `MenuItem`. Como referencia práctica se han añadido serializadores ligeros en `app/serializers/` que pueden usarse como guía.
3. Sustituir las llamadas a `as_json` en `Api::ComandasController#index` por el serializer (o por un render json: serializer.new(collection)).
4. Añadir tests que garanticen que la nueva representación mantiene la paridad con la salida previa.
5. Revisar performance (N+1) y añadir `includes` donde haga falta.

Ejemplo mínimo (usando los serializers de ejemplo ya añadidos):

```ruby
comandas = Comanda.includes(order: :order_items).order(created_at: :desc)
render json: comandas.map { |c| ComandaSerializer.new(c).as_json }
```

Notas:
- Hacerlo en una PR separada y pequeña para facilitar revisión.
- Mantener mensajes y claves en español donde aplique.
