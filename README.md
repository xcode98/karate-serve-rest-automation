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

**Verificar Git:**
```bash
git --version
# Ejemplo: git version 2.34.1
```

### 3. **Instalar dependencias:**
```bash
mvn clean install
```

### 4. **Verificar instalación:**
```bash
mvn clean test
```

Si todo está configurado correctamente, deberías ver todos los tests ejecutándose exitosamente.

## 🏃‍♂️ Ejecución de Tests

### Ejecutar todos los tests
```bash
mvn test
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
├── run-tests.sh                       # Script para ejecutar tests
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

## 🚨 Troubleshooting

### ❌ Error: "JAVA_HOME not set"
```bash
# En Windows
set JAVA_HOME=C:\Program Files\Java\jdk-15
set PATH=%JAVA_HOME%\bin;%PATH%

# En macOS/Linux
export JAVA_HOME=/Library/Java/JavaVirtualMachines/jdk-15.jdk/Contents/Home
export PATH=$JAVA_HOME/bin:$PATH
```

### ❌ Error de compatibilidad de Java
Si obtienes errores de versión, verifica:
```bash
java -version
javac -version
# Ambos deben mostrar Java 15 o superior
```

### ❌ Tests fallando por timeout
Verifica conectividad a la API:
```bash
curl -I https://serverest.dev/usuarios
# Debe devolver: HTTP/2 200
```

### ❌ Problemas de dependencias Maven
```bash
# Limpiar caché de Maven
mvn dependency:purge-local-repository

# Reinstalar dependencias
mvn clean install -U

# Verificar dependencias
mvn dependency:tree
```

### ❌ Permisos en run-tests.sh (macOS/Linux)
```bash
chmod +x run-tests.sh
./run-tests.sh
```

### ❌ Problemas con caracteres especiales
Asegúrate de que el terminal use codificación UTF-8:
```bash
# Windows
chcp 65001

# Linux/macOS (agregar a .bashrc o .zshrc)
export LANG=en_US.UTF-8
export LC_ALL=en_US.UTF-8
```

## 📝 Notas Adicionales

- Los tests incluyen validación de esquemas JSON
- Se manejan casos positivos y negativos
- Se incluyen utilidades para generación de datos de prueba
- Los reportes se generan en formato HTML para fácil visualización

## 🚀 Configuración Inicial del Repositorio

### Primera configuración (solo una vez):

```bash
# Inicializar Git (si es un proyecto nuevo)
git init

# Agregar archivos al repositorio
git add .

# Hacer el primer commit
git commit -m "feat: initial commit - Karate ServeRest API automation suite"

# Conectar con repositorio remoto
git remote add origin https://github.com/tu-usuario/karate-serve-rest-automation.git

# Subir al repositorio
git push -u origin main
```

## 🤝 Contribución

Para contribuir al proyecto:

1. **Fork el proyecto** en GitHub
2. **Clonar tu fork**:
   ```bash
   git clone https://github.com/tu-usuario/karate-serve-rest-automation.git
   ```
3. **Crear una rama para tu feature**:
   ```bash
   git checkout -b feature/nueva-funcionalidad
   ```
4. **Hacer tus cambios y commit**:
   ```bash
   git add .
   git commit -m "feat: agregar nueva funcionalidad"
   ```
5. **Push a tu rama**:
   ```bash
   git push origin feature/nueva-funcionalidad
   ```
6. **Abrir un Pull Request** en GitHub

### 📝 Convenciones de Commit
- `feat:` - Nueva funcionalidad
- `fix:` - Corrección de errores
- `docs:` - Cambios en documentación
- `test:` - Agregar o modificar tests
- `refactor:` - Refactorización de código

## 📄 Licencia

Este proyecto está bajo la Licencia MIT.
