# 🎮 Pokémon App - Flutter Technical Test

<div align="center">

![Flutter](https://img.shields.io/badge/Flutter-3.x-02569B?style=for-the-badge&logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-3.x-0175C2?style=for-the-badge&logo=dart&logoColor=white)
![Firebase](https://img.shields.io/badge/Firebase-Auth-FFCA28?style=for-the-badge&logo=firebase&logoColor=black)
![GetX](https://img.shields.io/badge/GetX-State%20Management-8A2BE2?style=for-the-badge)

Una aplicación móvil moderna desarrollada en Flutter que integra autenticación, consumo de API REST, almacenamiento local y gestión de estado reactiva.

[Características](#-características-principales) •
[Instalación](#-instalación) •
[Tecnologías](#-tecnologías-utilizadas) •
[Arquitectura](#-arquitectura)

</div>

---

## Tabla de Contenidos

- [Descripción General](#-descripción-general)
- [Características Principales](#-características-principales)
- [Tecnologías Utilizadas](#-tecnologías-utilizadas)
- [Requisitos Previos](#-requisitos-previos)
- [Instalación](#-instalación)
- [Configuración de Firebase](#-configuración-de-firebase)
- [Estructura del Proyecto](#-estructura-del-proyecto)
- [Arquitectura](#-arquitectura)
- [Funcionalidades Detalladas](#-funcionalidades-detalladas)
- [Capturas de Pantalla](#-capturas-de-pantalla)
- [Pruebas](#-pruebas)
- [Troubleshooting](#-troubleshooting)
- [Contribución](#-contribución)
- [Licencia](#-licencia)

---

## Descripción General

**Pokémon App** es una aplicación móvil multiplataforma desarrollada como prueba técnica que demuestra la implementación de las mejores prácticas en desarrollo Flutter. La aplicación permite a los usuarios autenticarse, explorar un catálogo de Pokémon consumido desde la PokéAPI, y acceder a la información incluso sin conexión a internet gracias al almacenamiento local.

### Objetivo del Proyecto

Desarrollar una aplicación funcional que integre:
- ✅ Autenticación de usuarios con Firebase
- ✅ Consumo de API REST (PokéAPI)
- ✅ Persistencia local con Hive
- ✅ Gestión de estado con GetX
- ✅ Modo offline completo
- ✅ UI/UX moderna y responsiva

---

## Características Principales

### Autenticación Completa
- **Registro de usuarios** con validación de email y contraseña
- **Inicio de sesión** seguro con Firebase Authentication
- **Persistencia de sesión** - no requiere login en cada apertura
- **Cierre de sesión** con confirmación
- **Validaciones robustas**:
  - Email con formato válido
  - Contraseña mínima de 6 caracteres
  - Campos requeridos
  - Mensajes de error descriptivos

### Pantalla Principal (Home)
- **Grid responsive** de Pokémon con diseño adaptativo
- **Consumo de PokéAPI** (https://pokeapi.co/)
- **Cache inteligente**: datos guardados localmente en primera carga
- **Pull-to-refresh** para actualizar datos
- **Modo offline**: visualización de datos almacenados sin conexión
- **Indicador visual** de modo offline
- **Tarjetas informativas** con:
  - Imagen del Pokémon
  - Número de Pokédex
  - Nombre
  - Tipos (con colores personalizados)

### Pantalla de Detalle
- **Navegación fluida** con animación Hero
- **Información completa**:
  - Imagen en alta resolución
  - Número de Pokédex
  - Tipos con códigos de color
  - Altura y peso
  - Lista de habilidades
- **Diseño adaptativo** según el tipo del Pokémon
- **Scroll suave** con SliverAppBar

### Experiencia de Usuario
- **Interfaz moderna** con Material Design
- **Colores dinámicos** basados en tipos de Pokémon
- **Animaciones fluidas** (Hero transitions)
- **Feedback visual** (loading, errores, éxito)
- **Responsive design** para diferentes tamaños de pantalla

---

## Tecnologías Utilizadas

### Core Framework
| Tecnología | Versión | Propósito |
|-----------|---------|-----------|
| **Flutter** | 3.x | Framework multiplataforma |
| **Dart** | 3.x | Lenguaje de programación |

### Gestión de Estado y Navegación
| Paquete | Versión | Uso |
|---------|---------|-----|
| **GetX** | ^4.6.6 | State management, routing, dependency injection |

### Backend y Autenticación
| Servicio | Paquete | Versión |
|----------|---------|---------|
| **Firebase Core** | firebase_core | ^2.24.2 |
| **Firebase Auth** | firebase_auth | ^4.16.0 |

### Persistencia de Datos
| Paquete | Versión | Propósito |
|---------|---------|-----------|
| **Hive** | ^2.2.3 | Base de datos NoSQL local |
| **Hive Flutter** | ^1.1.0 | Integración con Flutter |

### Networking
| Paquete | Versión | Uso |
|---------|---------|-----|
| **HTTP** | ^1.1.2 | Consumo de API REST |

### Utilidades
| Paquete | Versión | Propósito |
|---------|---------|-----------|
| **Email Validator** | ^2.1.17 | Validación de emails |

### Dev Dependencies
| Paquete | Versión | Uso |
|---------|---------|-----|
| **Hive Generator** | ^2.0.1 | Generación de código Hive |
| **Build Runner** | ^2.4.7 | Code generation |

---

## Requisitos Previos

Antes de comenzar, asegúrate de tener instalado:

### Software Requerido

1. **Flutter SDK** (versión 3.0 o superior)
   ```bash
   # Verificar instalación
   flutter --version
   ```
    [Instalar Flutter](https://docs.flutter.dev/get-started/install)

2. **Dart SDK** (incluido con Flutter)
   ```bash
   # Verificar instalación
   dart --version
   ```

3. **Android Studio** (para desarrollo Android)
   - Android SDK
   - Android Emulator
    [Descargar Android Studio](https://developer.android.com/studio)

4. **Xcode** (solo para desarrollo iOS - macOS requerido)
    [Descargar Xcode](https://developer.apple.com/xcode/)

5. **Git**
   ```bash
   # Verificar instalación
   git --version
   ```

### Cuentas Necesarias

- **Firebase Account** (gratuita)
   [Crear cuenta en Firebase](https://firebase.google.com/)

---

## 🚀 Instalación

### 1. Clonar el Repositorio

```bash
# Clonar el proyecto
git clone https://github.com/Godie84/app_bodytech.git

# Navegar al directorio
cd app_bodytech
```

### 2. Instalar Dependencias

```bash
# Instalar paquetes de Flutter
flutter pub get
```

### 3. Generar Archivos de Hive

```bash
# Generar adaptadores de Hive
flutter pub run build_runner build --delete-conflicting-outputs
```

### 4. Verificar Instalación de Flutter

```bash
# Verificar que Flutter esté correctamente configurado
flutter doctor
```

**Solucionar problemas si aparecen**  en la verificación:
- Android toolchain: Instalar Android SDK
- Xcode (macOS): Instalar desde App Store
- Android Studio: Descargar e instalar
- VS Code plugins: Instalar extensiones de Flutter y Dart

---

##  Configuración de Firebase

### Paso 1: Crear Proyecto en Firebase

1. Ve a [Firebase Console](https://console.firebase.google.com/)
2. Click en "Agregar proyecto"
3. Ingresa el nombre: `pokemon-app` (o el que prefieras)
4. Desactiva Google Analytics (opcional para esta app)
5. Click en "Crear proyecto"

### Paso 2: Configurar Firebase para Android

#### 2.1 Registrar la App Android

1. En Firebase Console, click en el ícono de Android
2. Ingresa el package name: `com.example.pokemon_app`
   - Puedes verificarlo en `android/app/build.gradle` → `applicationId`
3. Click en "Registrar app"

#### 2.2 Descargar google-services.json

1. Descarga el archivo `google-services.json`
2. Colócalo en: `android/app/google-services.json`

#### 2.3 Configurar gradle

**Archivo:** `android/build.gradle`
```gradle
buildscript {
    dependencies {
        // Agregar esta línea
        classpath 'com.google.gms:google-services:4.4.0'
    }
}
```

**Archivo:** `android/app/build.gradle`
```gradle
// Al final del archivo
apply plugin: 'com.google.gms.google-services'

android {
    defaultConfig {
        // Asegurar que minSdkVersion sea al menos 21
        minSdkVersion 21
    }
}
```

### Paso 3: Configurar Firebase para iOS (macOS)

#### 3.1 Registrar la App iOS

1. En Firebase Console, click en el ícono de iOS
2. Ingresa el Bundle ID: `com.example.pokemonApp`
   - Verifica en `ios/Runner.xcodeproj/project.pbxproj`
3. Click en "Registrar app"

#### 3.2 Descargar GoogleService-Info.plist

1. Descarga el archivo `GoogleService-Info.plist`
2. Abre `ios/Runner.xcworkspace` en Xcode
3. Arrastra el archivo a `Runner/Runner` en Xcode
4. Marca "Copy items if needed"

### Paso 4: Habilitar Firebase Authentication

1. En Firebase Console, ve a **Build** → **Authentication**
2. Click en "Get Started"
3. Selecciona "Email/Password"
4. Activa "Email/Password"
5. Click en "Save"

### Verificar Configuración de Firebase

```bash
# Verificar que Firebase esté correctamente configurado
flutter pub run firebase_core:check
```

---

## Estructura del Proyecto

```
pokemon_app/
├── android/                    # Configuración Android
│   └── app/
│       └── google-services.json
├── ios/                        # Configuración iOS
│   └── Runner/
│       └── GoogleService-Info.plist
├── lib/
│   ├── main.dart              # Punto de entrada
│   └── app/
│       ├── core/              # Utilidades y constantes
│       │   ├── utils/
│       │   │   └── validators.dart
│       │   └── values/
│       │       └── constants.dart
│       ├── data/              # Capa de datos
│       │   ├── models/        # Modelos de datos
│       │   │   ├── pokemon_model.dart
│       │   │   ├── pokemon_model.g.dart
│       │   │   ├── user_session_model.dart
│       │   │   └── user_session_model.g.dart
│       │   ├── providers/     # Proveedores de datos
│       │   │   ├── auth_provider.dart
│       │   │   └── pokemon_provider.dart
│       │   └── repositories/  # Repositorios
│       │       ├── auth_repository.dart
│       │       └── pokemon_repository.dart
│       ├── modules/           # Módulos de la app
│       │   ├── auth/
│       │   │   ├── controllers/
│       │   │   │   └── auth_controller.dart
│       │   │   └── views/
│       │   │       ├── login_view.dart
│       │   │       └── register_view.dart
│       │   ├── home/
│       │   │   ├── controllers/
│       │   │   │   └── home_controller.dart
│       │   │   └── views/
│       │   │       └── home_view.dart
│       │   └── detail/
│       │       ├── controllers/
│       │       │   └── detail_controller.dart
│       │       └── views/
│       │           └── detail_view.dart
│       └── routes/            # Configuración de rutas
│           ├── app_pages.dart
│           └── app_routes.dart
├── pubspec.yaml               # Dependencias del proyecto
└── README.md                  # Este archivo
```

### Explicación de Carpetas

| Carpeta | Responsabilidad |
|---------|----------------|
| **core/** | Utilidades compartidas, validadores, constantes |
| **data/models/** | Definición de modelos de datos con Hive |
| **data/providers/** | Comunicación con APIs y servicios externos |
| **data/repositories/** | Lógica de negocio y caché de datos |
| **modules/** | Características de la app (auth, home, detail) |
| **routes/** | Configuración de navegación con GetX |

---

## 🏗 Arquitectura

### Patrón de Arquitectura

La aplicación utiliza una **arquitectura en capas** con separación de responsabilidades:

```
┌─────────────────────────────────────┐
│         PRESENTATION LAYER          │
│    (Views + Controllers GetX)       │
├─────────────────────────────────────┤
│         DOMAIN LAYER                │
│        (Repositories)               │
├─────────────────────────────────────┤
│         DATA LAYER                  │
│   (Providers + Models + Hive)       │
└─────────────────────────────────────┘
```

### Flujo de Datos

```
User Interaction
      ↓
  Controller (GetX)
      ↓
  Repository
      ↓
  Provider → API/Firebase
      ↓
  Model (Hive)
      ↓
  Controller Updates State
      ↓
  View Rebuilds (Reactive)
```

### Componentes Principales

#### 1. **Models (Modelos de Datos)**
- Definición de estructuras de datos
- Adaptadores Hive para persistencia
- Serialización JSON

#### 2. **Providers (Proveedores)**
- Comunicación con APIs externas
- Manejo de Firebase Authentication
- Gestión de errores de red

#### 3. **Repositories (Repositorios)**
- Lógica de negocio
- Estrategia de caché (API → Hive)
- Decisión entre datos online/offline

#### 4. **Controllers (Controladores GetX)**
- Gestión de estado reactivo
- Lógica de presentación
- Manejo de eventos de usuario

#### 5. **Views (Vistas)**
- UI/UX
- Widgets reactivos con Obx
- Navegación

---

## Funcionalidades Detalladas

### 1. Sistema de Autenticación

#### Registro de Usuario
```dart
// Validaciones implementadas:
- Email válido (formato correo@dominio.com)
- Contraseña mínimo 6 caracteres
- Campos no vacíos
- Manejo de errores Firebase
```

**Casos de error manejados:**
- Email ya registrado
- Email inválido
- Contraseña débil
- Problemas de conexión

#### Inicio de Sesión
```dart
// Características:
- Validación de credenciales
- Persistencia de sesión en Hive
- Auto-login en siguientes aperturas
- Toggle de visibilidad de contraseña
```

#### Persistencia de Sesión
```dart
// Flujo:
1. Usuario inicia sesión
2. Datos guardados en Hive (uid, email, isLoggedIn)
3. App se cierra
4. App se abre → checkSession()
5. Si existe sesión válida → Home directo
6. Si no existe → Login
```

### 2. Listado de Pokémon

#### Consumo de API
```dart
API: https://pokeapi.co/api/v2/pokemon?limit=20

// Proceso:
1. Fetch lista de URLs
2. Por cada URL, fetch detalle completo
3. Crear modelo PokemonModel
4. Guardar en Hive (si es primera carga)
5. Mostrar en UI
```

#### Estrategia de Caché
```dart
// Lógica de cache inteligente:

if (Hive tiene datos && !forceRefresh) {
    return datos_locales;
}

try {
    datos = await API.fetch();
    if (Hive.isEmpty) {
        Hive.save(datos);
    }
    return datos;
} catch (error) {
    if (Hive.isNotEmpty) {
        return datos_locales; // Fallback
    }
    throw error;
}
```

#### Modo Offline
- **Banner naranja** cuando se usan datos locales
- **Pull-to-refresh** intenta conexión
- **Datos completos** disponibles sin internet
- **Sin duplicación** de datos en Hive

### 3. Detalle de Pokémon

#### Información Mostrada
- **Header:** Imagen grande con fondo del color del tipo
- **Número:** Pokédex number (#001 - #151...)
- **Tipos:** Chips de colores personalizados
- **Estadísticas:**
  - Altura (metros)
  - Peso (kilogramos)
- **Habilidades:** Lista completa con iconos

#### Hero Animation
```dart
Hero(
  tag: 'pokemon-${pokemon.id}',
  child: Image.network(pokemon.imageUrl),
)
```
Transición suave entre lista y detalle.

### 4. Gestión de Estado con GetX

#### Reactive State
```dart
// Variables reactivas (.obs)
final isLoading = false.obs;
final pokemonList = <PokemonModel>[].obs;

// Auto-rebuild de UI
Obx(() => isLoading.value 
    ? CircularProgressIndicator() 
    : ListView()
)
```

#### Dependency Injection
```dart
// Lazy loading de controladores
Get.lazyPut<AuthController>(() => AuthController());
```

#### Navegación
```dart
// Navegación simple
Get.toNamed(Routes.DETAIL, arguments: pokemon);

// Navegación sin retorno (login → home)
Get.offAllNamed(Routes.HOME);
```

---

## 🖼 Capturas de Pantalla

### Login & Registro
| Login | Registro |
|-------|----------|
| ![Login](docs/screenshots/login.png) | ![Register](docs/screenshots/register.png) |

### Home & Detalle
| Listado | Detalle |
|---------|---------|
| ![Home](docs/screenshots/home.png) | ![Detail](docs/screenshots/detail.png) |

### Estados Especiales
| Loading | Offline Mode |
|---------|--------------|
| ![Loading](docs/screenshots/loading.png) | ![Offline](docs/screenshots/offline.png) |

---

## 🧪 Pruebas

### Checklist de Pruebas Funcionales

#### ✅ Autenticación
- [ ] Registrar nuevo usuario con email válido
- [ ] Intentar registro con email inválido
- [ ] Intentar registro con contraseña < 6 caracteres
- [ ] Login con credenciales correctas
- [ ] Login con credenciales incorrectas
- [ ] Cerrar app y verificar auto-login
- [ ] Cerrar sesión

#### ✅ Home
- [ ] Cargar datos desde API (primera vez)
- [ ] Verificar datos guardados en Hive
- [ ] Activar modo avión y reabrir app
- [ ] Pull-to-refresh con conexión
- [ ] Pull-to-refresh sin conexión
- [ ] Tap en tarjeta de Pokémon

#### ✅ Detalle
- [ ] Verificar Hero animation
- [ ] Visualizar información completa
- [ ] Scroll en contenido largo
- [ ] Botón back

### Ejecutar Tests Unitarios

```bash
# Ejecutar tests
flutter test

# Con coverage
flutter test --coverage
```

### Ejecutar en Dispositivo

```bash
# Listar dispositivos disponibles
flutter devices

# Ejecutar en dispositivo específico
flutter run -d <device-id>

# Modo release (optimizado)
flutter run --release
```

---

## Troubleshooting

### Problemas Comunes

#### 1. Error: "google-services.json not found"
**Solución:**
```bash
# Verificar ubicación del archivo
android/app/google-services.json

# Si no existe, descargarlo de Firebase Console
```

#### 2. Error: "Minimum SDK version"
**Solución:**
```gradle
// android/app/build.gradle
android {
    defaultConfig {
        minSdkVersion 21  // Cambiar a 21 o superior
    }
}
```

#### 3. Error: "Hive adapter not registered"
**Solución:**
```bash
# Regenerar archivos
flutter pub run build_runner build --delete-conflicting-outputs
```

#### 4. Error de Firebase Auth en iOS
**Solución:**
```bash
# Instalar pods
cd ios
pod install
cd ..
```

#### 5. "PokemonModel.g.dart not found"
**Solución:**
```bash
# Generar archivos faltantes
flutter pub run build_runner build
```

### Limpiar Proyecto

```bash
# Limpiar cache
flutter clean

# Reinstalar dependencias
flutter pub get

# Regenerar código
flutter pub run build_runner build --delete-conflicting-outputs
```

---

## Deployment

### Android APK

```bash
# Generar APK de release
flutter build apk --release

# APK generado en:
# build/app/outputs/flutter-apk/app-release.apk
```

### Android App Bundle (Google Play)

```bash
# Generar AAB
flutter build appbundle --release

# AAB generado en:
# build/app/outputs/bundle/release/app-release.aab
```

## Recursos Adicionales

### Documentación Oficial
- [Flutter Documentation](https://docs.flutter.dev/)
- [GetX Documentation](https://github.com/jonataslaw/getx)
- [Firebase Flutter Setup](https://firebase.google.com/docs/flutter/setup)
- [Hive Documentation](https://docs.hivedb.dev/)
- [PokéAPI Documentation](https://pokeapi.co/docs/v2)

### Tutoriales Recomendados
- [Flutter & Firebase Auth](https://firebase.google.com/docs/auth/flutter/start)
- [GetX State Management](https://www.youtube.com/watch?v=CNpXbeI_slw)
- [Hive Database Flutter](https://www.youtube.com/watch?v=R1GSrrItqUs)

---

## Contribución

¡Las contribuciones son bienvenidas! Si deseas mejorar este proyecto:

1. Fork el proyecto
2. Crea una rama para tu feature (`git checkout -b feature/AmazingFeature`)
3. Commit tus cambios (`git commit -m 'Add some AmazingFeature'`)
4. Push a la rama (`git push origin feature/AmazingFeature`)
5. Abre un Pull Request

### Guía de Estilo
- Usar nomenclatura en inglés para código
- Comentarios en español
- Seguir [Effective Dart](https://dart.dev/guides/language/effective-dart)
- Mantener arquitectura limpia

---

