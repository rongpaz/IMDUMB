# IMDUMB - iOS Movie Database App

Una aplicación iOS nativa desarrollada en Swift que muestra categorías de películas y detalles de cada película, implementando Clean Architecture + MVP.

## 📱 Características

- ✅ Splash screen con carga de configuración desde Firebase
- ✅ Listado de categorías de películas (Popular, Top Rated, Upcoming, Now Playing)
- ✅ UICollectionView con UITableView anidado para mostrar películas por categoría
- ✅ Pantalla de detalle con:
  - Carrusel de imágenes
  - Información completa de la película
  - Lista de actores
  - Botón de recomendación con modal
- ✅ Arquitectura Clean + MVP
- ✅ Todas las vistas usando .xib (NO SwiftUI, NO vistas programáticas)

## 🏗️ Arquitectura

El proyecto sigue **Clean Architecture** con patrón **MVP** (Model-View-Presenter):

```
IMDUMB/
├── App/                    # Application lifecycle
├── Core/                   # Core utilities
│   ├── Configuration/      # App configuration
│   ├── Firebase/          # Firebase managers
│   └── Network/           # Network layer (Alamofire)
├── Data/                   # Data layer
│   ├── DTOs/              # Data Transfer Objects
│   └── Repositories/      # Repository implementations
├── Domain/                 # Domain layer
│   ├── Entities/          # Business entities
│   ├── Repositories/      # Repository protocols
│   └── UseCases/          # Business logic
├── Presentation/           # Presentation layer (MVP)
│   ├── Splash/            # Splash screen
│   ├── Categories/        # Categories screen
│   └── Details/           # Movie detail screen
└── Resources/             # Assets, XIBs, etc.
```

## 🛠️ Tech Stack

### Dependencias (Swift Package Manager)

- **Alamofire** (5.11.0) - Networking
- **Firebase iOS SDK** (12.7.0)
  - FirebaseCore
  - FirebaseRemoteConfig

### Requisitos

- Xcode 15.0+
- iOS 15.0+
- Swift 5.9+
- macOS 13.0+ (para desarrollo)

## 🚀 Instalación y Configuración

### 1. Clonar el repositorio

```bash
git clone https://github.com/rongpaz/IMDUMB.git
cd IMDUMB
```

### 2. Configurar TMDB API Key

La aplicación utiliza [The Movie Database (TMDB) API](https://www.themoviedb.org/documentation/api) para obtener información de películas.

#### Pasos para obtener tu API Key:

1. Ve a [https://www.themoviedb.org/](https://www.themoviedb.org/)
2. Crea una cuenta gratuita
3. Ve a **Settings** → **API**
4. Solicita una API Key (elige "Developer" si te preguntan)
5. Copia tu **API Key (v3 auth)**

#### Configurar la API Key en el proyecto:

Abre el archivo `IMDUMB/Core/Configuration/AppConfiguration.swift` y reemplaza:

```swift
var tmdbAPIKey: String {
    return "YOUR_TMDB_API_KEY_HERE"  // ← Reemplaza con tu API Key
}
```

### 3. Configurar Firebase (Opcional)

Si deseas usar Firebase Remote Config para el splash screen:

1. Ve a [Firebase Console](https://console.firebase.google.com/)
2. Crea un nuevo proyecto
3. Agrega una app iOS con el bundle ID: `com.rongpaz.IMDUMB`
4. Descarga el archivo `GoogleService-Info.plist`
5. Reemplaza el archivo existente en `IMDUMB/GoogleService-Info.plist`

### 4. Abrir el proyecto

```bash
open IMDUMB.xcodeproj
```

### 5. Compilar y ejecutar

1. Selecciona un simulador o dispositivo físico
2. Presiona `Cmd + R` o haz clic en el botón ▶️ Run

## 📐 Principios SOLID Implementados

El proyecto implementa los 5 principios SOLID:

### 1. **Single Responsibility Principle (SRP)**
- **Ubicación**: `NetworkManager.swift`, `MovieRepositoryImpl.swift`
- Cada clase tiene una única responsabilidad bien definida

### 2. **Open/Closed Principle (OCP)**
- **Ubicación**: `MovieCategory.swift` (extensiones)
- Las entidades están abiertas para extensión pero cerradas para modificación

### 3. **Liskov Substitution Principle (LSP)**
- **Ubicación**: `NetworkManagerProtocol`, `MockNetworkManager`
- Las implementaciones pueden sustituirse sin romper el código

### 4. **Interface Segregation Principle (ISP)**
- **Ubicación**: `MovieRepository.swift`
- Interfaces específicas en lugar de una interfaz general

### 5. **Dependency Inversion Principle (DIP)**
- **Ubicación**: `MovieRepositoryImpl.swift` (constructor injection)
- Las dependencias se inyectan a través de abstracciones (protocolos)

Ver comentarios en el código para ejemplos específicos.

## 🎯 Endpoints Utilizados

### TMDB API Base URL
```
https://api.themoviedb.org/3
```

### Endpoints principales:

- **Películas por categoría**:
  - `GET /movie/popular`
  - `GET /movie/top_rated`
  - `GET /movie/upcoming`
  - `GET /movie/now_playing`

- **Detalle de película**:
  - `GET /movie/{movie_id}`
  - `GET /movie/{movie_id}/images`
  - `GET /movie/{movie_id}/credits`

## 📸 Capturas de Pantalla
<img width="1320" height="2868" alt="Simulator Screenshot - iPhone 17 Pro Max - 2026-01-05 at 14 04 53" src="https://github.com/user-attachments/assets/1ff844a8-2a4a-4b9a-b452-c41b86ae66a8" />
<img width="1320" height="2868" alt="Simulator Screenshot - iPhone 17 Pro Max - 2026-01-05 at 14 05 00" src="https://github.com/user-attachments/assets/593a9c40-7a6b-4e06-9a66-9f63d1107fbb" />
<img width="1320" height="2868" alt="Simulator Screenshot - iPhone 17 Pro Max - 2026-01-05 at 14 05 22" src="https://github.com/user-attachments/assets/63e78522-62b3-4ffa-aada-0b1d90c1a927" />


## 🧪 Testing

El proyecto incluye mocks para facilitar el testing:

- `MockNetworkManager` - Para simular respuestas de red
- `MockDataStore` - Para testing sin dependencias externas

## 📝 Configuración de Schemes/Targets

_(Por implementar)_

El proyecto utilizará Schemes para diferentes configuraciones:
- **Debug** - Desarrollo local
- **Staging** - Ambiente de pruebas
- **Production** - Producción

## 🤝 Contribución

Este es un proyecto de reto técnico. Para contribuir:

1. Fork el proyecto
2. Crea una rama (`git checkout -b feature/AmazingFeature`)
3. Commit tus cambios (`git commit -m 'Add some AmazingFeature'`)
4. Push a la rama (`git push origin feature/AmazingFeature`)
5. Abre un Pull Request

## 📄 Licencia

Este proyecto es de código abierto y está disponible bajo la licencia MIT.

## 👤 Autor

**Ronald Paz Aguilar**

---

## 🔧 Troubleshooting

### Error: "No such module 'Alamofire'"
- Asegúrate de que las dependencias de SPM se hayan descargado
- Ve a **File** → **Packages** → **Reset Package Caches**

### Error: "Invalid API Key"
- Verifica que hayas configurado correctamente tu TMDB API Key
- Asegúrate de usar la API Key v3 (no v4)

### Firebase no funciona
- Verifica que el `GoogleService-Info.plist` esté correctamente configurado
- Asegúrate de que el Bundle ID coincida: `com.rongpaz.IMDUMB`

---

**¿Preguntas?** Abre un issue en el repositorio.
