# Flutter Admin App

Aplicación de administración Flutter para el módulo LMS de Gestión de Preguntas.

## Descripción

Aplicación Flutter que implementa un sistema completo de administración de preguntas educativas. Incluye gestión de bancos de preguntas, diferentes tipos de preguntas, y carga masiva de contenido.

## Arquitectura

La aplicación sigue Clean Architecture con las siguientes capas:

- **Domain**: Entidades y repositorios abstractos
- **Data**: Implementaciones de repositorios y fuentes de datos
- **Features**: Presentación (Cubits, Pages, Widgets)
- **Core**: Configuración (DI, Router, Theme)

## Estado de Gestión

- **flutter_bloc (Cubit)**: Para state management
- **get_it**: Para dependency injection
- **auto_route**: Para navegación

## Estructura del Proyecto

```
lib/
├── core/
│   ├── di/
│   │   └── injection_container.dart    # Configuración GetIt
│   ├── router/
│   │   ├── app_router.dart             # Definición de rutas
│   │   └── app_router.gr.dart          # Rutas generadas
│   └── theme/
│       └── app_theme.dart              # Tema CLAP
├── domain/
│   ├── entities/
│   │   ├── question.dart               # Entidad pregunta
│   │   ├── question_bank.dart          # Entidad banco
│   │   └── bulk_upload_result.dart     # Resultado importación
│   └── repositories/
│       └── question_repository.dart    # Repositorio abstracto
├── data/
│   ├── datasources/
│   │   ├── question_datasource.dart    # Datasource abstracto
│   │   └── question_local_datasource.dart  # Implementación local
│   └── repositories/
│       └── question_repository_impl.dart   # Implementación repositorio
├── features/
│   └── questions/
│       ├── cubit/
│       │   ├── questions_list_cubit.dart      # Lista de preguntas
│       │   ├── questions_list_state.dart
│       │   ├── question_editor_cubit.dart     # Editor de pregunta
│       │   ├── question_editor_state.dart
│       │   ├── question_banks_cubit.dart      # Gestión de bancos
│       │   └── question_banks_state.dart
│       ├── pages/
│       │   ├── questions_dashboard_page.dart      # Dashboard principal
│       │   ├── question_type_selection_page.dart  # Selección de tipo
│       │   ├── question_editor_page.dart          # Editor dinámico
│       │   ├── create_bank_page.dart              # Crear/editar banco
│       │   └── bulk_upload_results_page.dart      # Resultados de importación
│       └── widgets/
│           ├── questions_table.dart           # Tabla de preguntas
│           ├── banks_table.dart               # Tabla de bancos
│           ├── answer_options_editor.dart     # Editor de opciones
│           ├── matching_pairs_editor.dart     # Editor de pares
│           └── bulk_upload_modal.dart         # Modal carga masiva
├── l10n/
│   ├── app_es.arb                      # Español (default)
│   └── app_en.arb                      # Inglés
└── main.dart                           # Entry point
```

## Tipos de Pregunta Soportados

1. **Selección**: Pregunta con opciones múltiples (una o varias respuestas correctas)
2. **Falso/Verdadero**: Dos opciones fijas
3. **Imagen**: Pregunta con imagen adjunta y opciones
4. **Emparejamiento**: Pares de elementos de dos columnas
5. **Completado**: Espacios en blanco con formato `@@texto@@`
6. **Multimedia**: Carga de archivo o URL embebida

## Rutas de Navegación

- `/` - QuestionsDashboardPage (Dashboard principal)
- `/type-selection` - QuestionTypeSelectionPage (Seleccionar tipo)
- `/editor` - QuestionEditorPage (Editor de pregunta)
- `/create-bank` - CreateBankPage (Crear/editar banco)
- `/bulk-results` - BulkUploadResultsPage (Resultados de importación)

## Tema CLAP

Colores definidos en `app_theme.dart`:

- **Dark**: #002437
- **Main**: #006EED
- **Success**: #03C1B6
- **Danger**: #EF4444
- **Background**: #F9FAFB

## Dependencias

### Producción
- `flutter_bloc: ^8.1.3` - State management
- `get_it: ^7.6.0` - Dependency injection
- `auto_route: ^7.8.4` - Navegación
- `dartz: ^0.10.1` - Functional programming
- `equatable: ^2.0.5` - Value equality
- `intl: ^0.18.1` - Internacionalización

### Desarrollo
- `auto_route_generator: ^7.3.2` - Generación de rutas
- `build_runner: ^2.4.0` - Generación de código

## Instalación

```bash
# Instalar dependencias
flutter pub get

# Generar código (router)
flutter pub run build_runner build --delete-conflicting-outputs

# Ejecutar aplicación
flutter run
```

## Uso

### Dashboard Principal
- Vista con tabs: Preguntas y Bancos
- Buscador de preguntas
- Botones para crear pregunta, crear banco, carga masiva

### Crear Pregunta
1. Seleccionar tipo de pregunta (grid de 6 cards)
2. Editor dinámico según el tipo:
   - Enunciado
   - Opciones de respuesta (para tipos aplicables)
   - Pares de emparejamiento (para tipo Matching)
   - Configuración (dificultad, puntos, tiempo límite, etiquetas)

### Crear Banco
- Nombre y descripción del banco
- Selección de preguntas existentes
- Listado de preguntas incluidas

### Carga Masiva
- Modal para seleccionar archivo
- Opción de asignar a banco existente
- Página de resultados con estadísticas

## Funcionalidades Principales

### CRUD de Preguntas
- Crear preguntas de diferentes tipos
- Editar preguntas existentes
- Eliminar preguntas
- Previsualizar preguntas
- Búsqueda y filtrado

### CRUD de Bancos
- Crear bancos de preguntas
- Editar bancos
- Eliminar bancos
- Ver detalles y preguntas asociadas

### Importación Masiva
- Carga de archivo con múltiples preguntas
- Reporte de importación exitosa/fallida
- Listado de errores

## Internacionalización (i18n)

La aplicación soporta:
- Español (es) - Idioma por defecto
- Inglés (en)

Todos los textos están externalizados en archivos `.arb` en `lib/l10n/`.

## Estado del Proyecto

✅ Implementación completa de la arquitectura  
✅ Todas las páginas y widgets creados  
✅ Cubits para gestión de estado  
✅ Sistema de rutas configurado  
✅ Tema CLAP aplicado  
✅ Internacionalización configurada  
✅ Datasource local para demo

## Próximos Pasos

Para un entorno de producción:
1. Implementar datasource remoto (API REST)
2. Agregar autenticación y autorización
3. Implementar carga real de archivos
4. Agregar validaciones más robustas
5. Implementar tests unitarios y de integración
6. Agregar manejo de imágenes y multimedia real
