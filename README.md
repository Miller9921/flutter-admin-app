# Flutter Admin App

Aplicación de administración - App principal para gestión.

## Descripción

Aplicación Flutter que orquesta todas las capas. Aquí se conecta UI, dominio e infraestructura para funcionalidades de administración.

## Reglas de Arquitectura

- Importar ui_components para widgets
- Importar domain para entities y use cases
- Importar infrastructure para implementaciones
- Usar flutter_bloc (Cubit) para state management
- Todos los textos usan i18n

## Estructura

```
lib/
├── core/
│   ├── di/
│   ├── router/
│   └── theme/
├── features/
│   └── products/
│       ├── cubit/
│       └── pages/
├── l10n/
└── main.dart
```

## Funcionalidades Admin

- CRUD de productos
- Gestión de inventario
- Reportes y estadísticas
