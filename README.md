Reto Karate - Automatización de APIs
Descripción
Proyecto de automatización de pruebas API desarrollado con Karate Framework. Su objetivo es validar las operaciones CRUD (Create, Read, Update y Delete) del recurso Products mediante la ejecución de escenarios automatizados y validaciones sobre las respuestas de los servicios REST.

Tecnologías Utilizadas
Java 21
Karate Framework
Maven
JUnit 5
REST API Testing
Git
GitHub
Jenkins (Integración Continua)
Funcionalidades Cubiertas
Las pruebas automatizadas contemplan los siguientes escenarios:

Operación	Descripción
Create Product	Crear un nuevo producto
Search Product	Consultar un producto existente
Update Product	Actualizar información de un producto
Delete Product	Eliminar un producto
Estructura del Proyecto
myprojectkarate
│
├── src
│   └── test
│       └── java
│           └── examples
│               └── products
│                   ├── createNewProduct.feature
│                   ├── CreateNewProductRunner.java
│                   ├── searchProduct.feature
│                   ├── SearchProductRunner.java
│                   ├── updateProduct.feature
│                   ├── UpdateProductRunner.java
│                   ├── deleteProduct.feature
│                   └── DeleteProductRunner.java
│
├── karate-config.js
├── logback-test.xml
├── pom.xml
├── .gitignore
└── target
Prerrequisitos
Antes de ejecutar el proyecto debe contar con:

JDK 21 o superior
Apache Maven 3.9+
Git
IDE de desarrollo (IntelliJ IDEA recomendado)
Conexión a internet para consumir los servicios API
Instalación
Clonar el repositorio:

git clone https://github.com/dflorezb/Reto_Karate_DanyF.git
Ingresar al proyecto:

cd myprojectkarate
Instalar dependencias:

mvn clean install
Ejecución de Pruebas
Ejecutar todas las pruebas
mvn test
Ejecutar una clase Runner específica
mvn -Dtest=CreateNewProductRunner test
mvn -Dtest=SearchProductRunner test
mvn -Dtest=UpdateProductRunner test
mvn -Dtest=DeleteProductRunner test
Ejecución desde IntelliJ
Abrir el proyecto.
Ubicar la clase Runner correspondiente.
Clic derecho sobre la clase.
Seleccionar Run.
Configuración
Las variables globales del proyecto se encuentran en:

karate-config.js
Desde este archivo se configuran elementos como:

URL base de la API
Tokens de autenticación
Variables de entorno
Configuración global de pruebas
Reportes
Karate genera reportes automáticos después de cada ejecución.

Ubicación:

target/karate-reports
Reporte principal:

target/karate-reports/karate-summary.html
Integración con Jenkins
Ejemplo de Pipeline:

pipeline {
agent any

    stages {
        stage('Clean Workspace') {
            steps {
                deleteDir()
            }
        }
        stage('Checkout') {
            steps {
                git 'https://github.com/dflorezb/Reto_Karate_DanyF.git'
            }
        }

        stage('Test') {
            steps {
                bat 'mvn clean test'
            }
        }
    }
}

Valida:

Código HTTP esperado.
Creación exitosa del recurso.
Estructura de la respuesta.
Consultar Producto
Valida:

Existencia del producto.
Datos retornados por la API.
Código de respuesta.
Actualizar Producto
Valida:

Modificación correcta de atributos.
Persistencia de cambios.
Código HTTP esperado.
Eliminar Producto
Valida:

Eliminación exitosa.
Confirmación de borrado.
Código HTTP esperado.
Autor
Dany Yesid Florez Blanco

Analista de Pruebas QA 

Objetivo del Proyecto
Proyecto desarrollado con fines de práctica en automatización de pruebas de APIs utilizando Karate Framework.