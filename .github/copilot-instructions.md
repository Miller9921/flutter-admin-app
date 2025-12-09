# Copilot Instructions - Admin App

## Reglas de Arquitectura

### Imports
- **UI Components**: Importar `ui_components` para todos los widgets reutilizables
- **Domain**: Importar `domain` para entities y use cases
- **Infrastructure**: Importar `infrastructure` para implementaciones de repositorios y servicios

### State Management
- Usar **flutter_bloc** con **Cubit** para gestión de estado
- Evitar StatefulWidget cuando sea posible
- Los Cubits deben ser ligeros y enfocados en una sola funcionalidad

### Internacionalización
- **Todos los textos deben usar i18n**: `context.l10n.texto`
- No usar strings hardcodeados en UI
- Definir textos en archivos `.arb` (español e inglés)

### Contexto de la App
- Esta aplicación es para **ADMINISTRADORES**
- Funcionalidad principal: **CRUD de productos**
- Los usuarios son administradores con permisos completos

### Estructura de Código
- Seguir Clean Architecture
- Separar lógica de negocio de UI
- Usar inyección de dependencias con GetIt
- Estados con Equatable para comparaciones eficientes

### Naming Conventions
- Archivos: snake_case
- Clases: PascalCase
- Variables y métodos: camelCase
- Constantes: lowerCamelCase o UPPER_CASE para valores primitivos

### Buenas Prácticas
- Mantener widgets pequeños y reutilizables
- Extraer widgets complejos a archivos separados
- Usar const constructors cuando sea posible
- Manejar estados de carga y error apropiadamente
