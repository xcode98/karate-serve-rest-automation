# Guía de Contribución

¡Gracias por tu interés en contribuir a este proyecto! Esta guía te ayudará a entender cómo puedes participar.

## 🚀 Primeros Pasos

### 1. Fork y Clone
```bash
# 1. Haz fork del repositorio en GitHub
# 2. Clona tu fork
git clone https://github.com/tu-usuario/karate-serve-rest-automation.git
cd karate-serve-rest-automation

# 3. Añade el repositorio original como upstream
git remote add upstream https://github.com/usuario-original/karate-serve-rest-automation.git
```

### 2. Configurar el Entorno
```bash
# Instalar dependencias
mvn clean install

# Verificar que todo funciona
mvn clean test
```

## 📝 Convenciones de Código

### Naming Conventions
- **Feature files**: `NombreDescriptivo.feature`
- **Scenarios**: Descripciones claras en español
- **Variables**: camelCase para JavaScript, snake_case para Karate

### Estructura de Feature Files
```gherkin
Feature: Descripción clara de la funcionalidad

  Background:
    * url baseUrl
    * def utils = read('classpath:utils/TestDataGenerator.js')

  @smoke @positive
  Scenario: Descripción del escenario
    Given I have valid test data
    When I make a request
    Then response status == 200
```

### Tags Obligatorios
Cada escenario debe tener al menos:
- **Tipo**: `@smoke`, `@regression`, `@integration`
- **Resultado**: `@positive`, `@negative`

## 🧪 Estándares de Testing

### 1. Casos de Prueba
- **Casos positivos**: Flujos exitosos
- **Casos negativos**: Manejo de errores
- **Casos límite**: Validaciones de límites

### 2. Validaciones Requeridas
```gherkin
# Status code
* status 200

# Schema validation
* match response == schemas.userSchema

# Data validation
* match response.email == testData.email
```

### 3. Cleanup de Datos
Todos los tests deben limpiar los datos creados:
```javascript
// En Background o después del test
* def cleanup = read('classpath:utils/TestDataCleanup.js')
* call cleanup { userId: createdUserId }
```

## 🎯 Proceso de Contribución

### 1. Crear Branch
```bash
# Para nuevas funcionalidades
git checkout -b feature/nombre-funcionalidad

# Para correcciones
git checkout -b fix/descripcion-problema

# Para documentación
git checkout -b docs/actualización-documentacion
```

### 2. Hacer Cambios
- Sigue las convenciones de código
- Añade tests para nuevas funcionalidades
- Actualiza documentación si es necesario

### 3. Testing
```bash
# Ejecutar todos los tests
mvn clean test

# Ejecutar tests específicos
mvn test -Psmoke
mvn test -Ppositive
mvn test -Pnegative
```

### 4. Commit
```bash
# Añadir cambios
git add .

# Commit con mensaje descriptivo
git commit -m "feat: agregar validación de email duplicado"
```

#### Convenciones de Commit
- `feat:` - Nueva funcionalidad
- `fix:` - Corrección de bug
- `docs:` - Cambios en documentación
- `test:` - Añadir/modificar tests
- `refactor:` - Refactorización
- `style:` - Cambios de formato
- `chore:` - Tareas de mantenimiento

### 5. Push y Pull Request
```bash
# Push a tu fork
git push origin nombre-de-tu-branch

# Crear Pull Request en GitHub
```

## 📋 Checklist para Pull Requests

Antes de crear un PR, verifica:

- [ ] ✅ Todos los tests pasan (`mvn clean test`)
- [ ] ✅ Código sigue las convenciones establecidas
- [ ] ✅ Se añadieron tests para nueva funcionalidad
- [ ] ✅ Documentación actualizada si es necesario
- [ ] ✅ Commit messages siguen las convenciones
- [ ] ✅ Branch está actualizado con main

## 🔍 Revisión de Código

### Criterios de Aceptación
- **Funcionalidad**: El código hace lo que dice
- **Tests**: Cobertura adecuada con casos positivos y negativos
- **Legibilidad**: Código fácil de entender
- **Documentación**: Cambios documentados apropiadamente

### Proceso de Review
1. Automated checks pasan
2. Al menos una persona revisa el código
3. Feedback se resuelve
4. Aprobación y merge

## 🐛 Reportar Bugs

### Template para Issues
```markdown
## Descripción
Descripción clara del problema

## Pasos para Reproducir
1. Paso 1
2. Paso 2
3. Ver error

## Comportamiento Esperado
Lo que debería pasar

## Comportamiento Actual
Lo que está pasando

## Entorno
- OS: [macOS/Windows/Linux]
- Java Version: [15/17/etc]
- Maven Version: [3.8.6]
```

## 💡 Sugerir Mejoras

### Template para Feature Requests
```markdown
## Problema
¿Qué problema resuelve esta funcionalidad?

## Solución Propuesta
Descripción de la mejora sugerida

## Alternativas Consideradas
Otras opciones evaluadas

## Contexto Adicional
Screenshots, ejemplos, etc.
```

## 🆘 Obtener Ayuda

### Canales de Comunicación
- **Issues**: Para bugs y feature requests
- **Discussions**: Para preguntas generales
- **Email**: [maintainer@email.com] para consultas específicas

### Recursos Útiles
- [Documentación de Karate](https://github.com/karatelabs/karate)
- [ServeRest API Docs](https://serverest.dev/)
- [Maven Documentation](https://maven.apache.org/guides/)

## 🏆 Reconocimiento

Los contribuidores serán reconocidos en:
- README.md del proyecto
- Release notes
- Hall of Fame (si se implementa)

---

¡Gracias por contribuir al proyecto! 🎉
