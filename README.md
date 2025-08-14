# Karate ServeRest API Automation

Suite de pruebas automatizadas para la API de Usuarios de ServeRest (https://serverest.dev/) utilizando Karate DSL.

## 🎯 Objetivo

Crear una suite de pruebas automatizadas para la API de Usuarios de ServeRest que permita gestionar la base de datos de usuarios a través de operaciones CRUD.

## 🚀 Funcionalidades

- ✅ **GET /usuarios** - Listar todos los usuarios (`ListUsers.feature`)
- ✅ **POST /usuarios** - Registrar nuevo usuario (`CreateUser.feature`)
- ✅ **GET /usuarios/{_id}** - Buscar usuario por ID (`GetUserById.feature`)
- ✅ **PUT /usuarios/{_id}** - Actualizar usuario existente (`UpdateUser.feature`)
- ✅ **DELETE /usuarios/{_id}** - Eliminar usuario (`DeleteUser.feature`)

## 📋 Prerrequisitos

- **Java 15 o superior** - [Descargar aquí](https://www.oracle.com/java/technologies/javase-downloads.html)
- **Maven 3.6 o superior** - [Descargar aquí](https://maven.apache.org/download.cgi)
- **Git** - [Descargar aquí](https://git-scm.com/downloads)
- **Conexión a internet** para acceder a https://serverest.dev/

## 🛠️ Configuración e Instalación

### 1. **Clonar el repositorio:**
```bash
git clone https://github.com/tu-usuario/karate-serve-rest-automation.git
cd karate-serve-rest-automation
```

### 2. **Verificar prerrequisitos:**

**Verificar Java:**
```bash
java -version
# Debe mostrar Java 15 o superior
# Ejemplo: openjdk version "15.0.1" 2020-10-20
```

**Verificar Maven:**
```bash
mvn -version
# Debe mostrar Maven 3.6 o superior
# Ejemplo: Apache Maven 3.8.6
```

### 3. **Instalar dependencias:**
```bash
mvn clean install
```

## 🏃‍♂️ Ejecución de Tests

### Ejecutar todos los tests
```bash
mvn test -Dtest=UsersAPITestRunner#testAllFeatures
```

### Abrir Reporte Karate en macOS
```bash
open target/karate-reports/karate-summary.html  
```

### Abrir Reporte Karate en Windows
```bash
start target/karate-reports/karate-summary.html
```

### Ejecutar tests específicos por tags

**Tests de humo (smoke):**
```bash
mvn test -Psmoke
```

**Casos positivos:**
```bash
mvn test -Ppositive
```

**Casos negativos:**
```bash
mvn test -Pnegative
```

### Ejecutar test runner específico
```bash
mvn test -Dtest=UsersAPITestRunner
```

### Ejecutar con ambiente específico
```bash
mvn test -Dkarate.env=dev
```



## 📁 Estructura del Proyecto

```
karate-serve-rest-automation/
├── .gitignore                          # Archivos a ignorar por Git
├── pom.xml                            # Configuración de Maven
├── README.md                          # Documentación principal
├── ESTRATEGIA_AUTOMATIZACION.md       # Estrategia detallada
├── LICENSE                            # Licencia MIT
├── src/
│   ├── main/java/                     # Código fuente principal
│   │   └── com/qa/automation/utils/   # Utilidades reutilizables
│   └── test/
│       ├── java/
│       │   └── com/qa/automation/
│       │       ├── karate/             # Feature files y Test Runner
│       │       │   ├── CreateUser.feature
│       │       │   ├── DeleteUser.feature
│       │       │   ├── GetUserById.feature
│       │       │   ├── ListUsers.feature
│       │       │   ├── UpdateUser.feature
│       │       │   └── UsersAPITestRunner.java
│       │       └── utils/              # Utilidades JavaScript
│       │           ├── TestDataCleanup.js
│       │           └── TestDataGenerator.js
│       ├── resources/
│       │   ├── application.properties   # Configuración de aplicación
│       │   └── schemas/
│       │       └── user-schemas.json   # Esquemas JSON para validación
│       └── karate-config.js            # Configuración principal de Karate
└── target/                            # Directorio de build (ignorado por Git)
    ├── karate-reports/                # Reportes generados automáticamente
    └── surefire-reports/              # Reportes de Maven Surefire
```

## 🧪 Feature Files

Los tests están organizados por funcionalidad en archivos separados:

### 📝 CreateUser.feature
- **POST /usuarios** - Registrar nuevo usuario
- Validación de datos obligatorios
- Manejo de usuarios duplicados
- Validación de esquema de respuesta

### 📖 ListUsers.feature  
- **GET /usuarios** - Listar todos los usuarios
- Paginación y filtros
- Validación de estructura de respuesta
- Casos con y sin datos

### 🔍 GetUserById.feature
- **GET /usuarios/{_id}** - Buscar usuario por ID
- Casos de usuario existente
- Manejo de IDs inexistentes
- Validación de estructura de datos

### ✏️ UpdateUser.feature
- **PUT /usuarios/{_id}** - Actualizar usuario existente  
- Actualización completa de datos
- Validación de campos requeridos
- Manejo de usuarios inexistentes

### 🗑️ DeleteUser.feature
- **DELETE /usuarios/{_id}** - Eliminar usuario
- Eliminación exitosa
- Manejo de usuarios inexistentes
- Verificación de eliminación

## 🏷️ Tags Disponibles

- `@smoke` - Tests críticos para verificación rápida
- `@positive` - Casos de uso exitosos
- `@negative` - Casos de error y validación
- `@ignore` - Tests que no se ejecutan

## 📊 Reportes

Los reportes se generan automáticamente en:
```
target/karate-reports/
├── karate-summary.html
├── karate-tags.html
└── karate-timeline.html
```

## 🔧 Configuración

### karate-config.js
Configuración principal de Karate:
- URL base de la API
- Timeouts
- Configuración de respuesta

### pom.xml
Configuración de Maven con:
- Dependencias de Karate
- Perfiles para diferentes tipos de tests
- Configuración de plugins
