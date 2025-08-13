#!/bin/bash

# Script para ejecutar las pruebas de automatización con Karate DSL
# ServeRest API - Usuarios

echo "=== Suite de Pruebas Automatizadas - API de Usuarios ServeRest ==="
echo "Java Version: $(java -version 2>&1 | head -n 1)"
echo "Maven Version: $(mvn -version 2>&1 | head -n 1)"
echo ""

# Función para mostrar el menú de opciones
show_menu() {
    echo "Selecciona una opción:"
    echo "1) Ejecutar todas las pruebas"
    echo "2) Ejecutar solo pruebas de humo (Smoke Tests)"
    echo "3) Ejecutar solo casos positivos"
    echo "4) Ejecutar solo casos negativos"
    echo "5) Ejecutar solo validaciones de esquema"
    echo "6) Ejecutar solo pruebas de rendimiento"
    echo "7) Ejecutar en entorno específico"
    echo "8) Limpiar y compilar proyecto"
    echo "9) Generar reportes"
    echo "0) Salir"
    echo ""
}

# Función para ejecutar pruebas
run_tests() {
    local profile=$1
    local tags=$2
    local env=$3
    
    echo "Ejecutando pruebas con perfil: $profile"
    if [ ! -z "$tags" ]; then
        echo "Tags: $tags"
    fi
    if [ ! -z "$env" ]; then
        echo "Entorno: $env"
    fi
    echo ""
    
    if [ ! -z "$env" ]; then
        mvn clean test -P$profile -Dkarate.env=$env
    else
        mvn clean test -P$profile
    fi
    
    echo ""
    echo "Pruebas completadas. Revisa los reportes en target/karate-reports/"
}

# Función para ejecutar en entorno específico
run_environment_tests() {
    echo "Selecciona el entorno:"
    echo "1) Desarrollo (dev)"
    echo "2) Staging"
    echo "3) Producción (prod)"
    echo "4) Volver al menú principal"
    echo ""
    read -p "Opción: " env_choice
    
    case $env_choice in
        1) run_tests "dev" "" "dev" ;;
        2) run_tests "staging" "" "staging" ;;
        3) run_tests "prod" "" "prod" ;;
        4) return ;;
        *) echo "Opción inválida"; return ;;
    esac
}

# Función para limpiar y compilar
clean_and_compile() {
    echo "Limpiando y compilando proyecto..."
    mvn clean compile
    echo "Proyecto compilado exitosamente."
}

# Función para generar reportes
generate_reports() {
    echo "Generando reportes..."
    mvn test -Dtest=UsersAPITestRunner
    echo "Reportes generados en target/karate-reports/"
}

# Menú principal
while true; do
    show_menu
    read -p "Opción: " choice
    
    case $choice in
        1) run_tests "dev" "" "" ;;
        2) run_tests "smoke" "@smoke" "" ;;
        3) run_tests "positive" "@positive" "" ;;
        4) run_tests "negative" "@negative" "" ;;
        5) run_tests "schema" "@schema" "" ;;
        6) run_tests "performance" "@performance" "" ;;
        7) run_environment_tests ;;
        8) clean_and_compile ;;
        9) generate_reports ;;
        0) echo "¡Hasta luego!"; exit 0 ;;
        *) echo "Opción inválida. Intenta de nuevo." ;;
    esac
    
    echo ""
    read -p "Presiona Enter para continuar..."
    echo ""
done
