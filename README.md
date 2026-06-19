# 🏍️ MotoGP 2025 Analytics Database (MySQL)

## 📖 Descripción

Este proyecto consiste en el diseño, implementación y análisis de una base de datos relacional en **MySQL** basada en información de la temporada **MotoGP 2025**.

La base de datos integra información sobre pilotos, equipos, constructores, Grandes Premios y clasificaciones oficiales del campeonato, permitiendo realizar consultas analíticas y exploratorias mediante SQL.

Además de la creación del esquema relacional, el proyecto incorpora vistas, funciones almacenadas y consultas de análisis de datos (EDA), aplicando conceptos fundamentales y avanzados de bases de datos.

---

## 🎯 Objetivos del Proyecto

* Diseñar una base de datos relacional para MotoGP 2025.
* Aplicar principios de normalización e integridad referencial.
* Importar datos desde archivos CSV.
* Implementar claves primarias y foráneas.
* Crear vistas para simplificar consultas frecuentes.
* Desarrollar funciones almacenadas.
* Realizar análisis exploratorio de datos mediante SQL.
* Aplicar operaciones CRUD sobre los datos almacenados.

---

## 🛠️ Tecnologías Utilizadas

* MySQL 8+
* SQL
* MySQL Workbench
* Git
* GitHub

---

## 📂 Estructura del Proyecto

```text
.
├── 01_calendario.csv
├── 02_pilotos_participantes.csv
├── 03_pilotos_pruebas.csv
├── 04_resultados_gp.csv
├── 05_clasificacion_pilotos.csv
├── 06_bmw_m_award.csv
├── 07_clasificacion_constructores.csv
├── 08_clasificacion_equipos.csv
│
├── schema_mysql.sql
├── eda_mysql.sql
│
├── Diagrama ER motogp25.png
└── README.md
```

---

## 🗄️ Modelo Entidad-Relación

El proyecto está basado en un modelo relacional que representa la estructura competitiva de MotoGP.

### Diagrama ER

![Diagrama ER](Diagrama%20ER%20motogp25.png)

### Principales Entidades

#### 📅 Calendario

Contiene la información de cada Gran Premio:

* Ronda
* Gran Premio
* Circuito
* Ciudad
* Fecha de inicio
* Fecha de finalización

#### 🏁 Resultados GP

Registra los resultados oficiales de cada evento:

* Entrenamientos libres
* Clasificaciones Q1 y Q2
* Pole Position
* Sprint Race
* Ganador
* Podio
* Vuelta rápida

#### 👨‍🏍️ Pilotos Participantes

Información de los pilotos titulares:

* Piloto
* Equipo
* Constructor
* Motocicleta
* Número
* Tipo de equipo

#### 🔧 Pilotos de Pruebas

Información de pilotos de desarrollo y pruebas.

#### 🏆 Clasificación de Pilotos

Clasificación general del campeonato de pilotos.

#### 🏭 Clasificación de Constructores

Clasificación oficial de fabricantes.

#### 👥 Clasificación de Equipos

Clasificación oficial por equipos.

#### ⚡ BMW M Award

Clasificación especial basada en los resultados de clasificación durante la temporada.

---

## 🔗 Relaciones Implementadas

La base de datos incorpora relaciones mediante claves foráneas para garantizar la integridad de los datos:

* Calendario ↔ Resultados GP
* Pilotos Participantes ↔ Resultados GP Pilotos
* Pilotos Participantes ↔ Clasificación de Pilotos
* Pilotos Participantes ↔ Clasificación de Constructores
* Pilotos Participantes ↔ BMW M Award
* Clasificación de Pilotos ↔ Clasificación de Equipos

---

## ✨ Características del Proyecto

* Diseño relacional completo.
* Integridad referencial mediante claves foráneas.
* Optimización de consultas mediante índices.
* Importación de datos desde CSV.
* Creación de vistas para consultas recurrentes.
* Implementación de funciones almacenadas.
* Consultas analíticas y estadísticas.
* Operaciones CRUD.
* Uso de CTEs y expresiones condicionales.

---

## 🧩 Objetos de Base de Datos

### Vistas

#### `vw_resumen_pilotos`

Vista que resume la información principal de los pilotos:

* Piloto
* Moto
* Equipo
* Puntos obtenidos

#### `vw_ganadores_gp`

Vista para consultar rápidamente:

* Ganador del Gran Premio
* Ganador Sprint Race
* Vuelta rápida
* Tiempo de vuelta rápida

### Funciones

#### `fn_categoria_puntos()`

Función que clasifica a los pilotos según la cantidad de puntos obtenidos.

| Puntos    | Categoría   |
| --------- | ----------- |
| ≥ 400     | Elite       |
| 200 - 399 | Competitivo |
| < 200     | Desarrollo  |

---

## 🚀 Instalación

### 1. Clonar el repositorio

```bash
git clone https://github.com/JuanBa2005/Juan-Bautista.-SQL-M-dulo-Proyecto.git
```

### 2. Acceder al proyecto

```bash
cd Juan-Bautista.-SQL-M-dulo-Proyecto
```

### 3. Crear la base de datos

Ejecutar:

```sql
SOURCE schema_mysql.sql;
```

Este script crea:

* Base de datos `motogp_2025`
* Tablas
* Índices
* Relaciones
* Vistas
* Funciones

### 4. Importar los datos

Importar los archivos CSV en las tablas correspondientes mediante:

* MySQL Workbench
* LOAD DATA INFILE
* Herramientas ETL compatibles

### 5. Ejecutar el análisis

```sql
SOURCE eda_mysql.sql;
```

---

## 📊 Análisis Exploratorio de Datos (EDA)

El archivo `eda_mysql.sql` contiene consultas para analizar el rendimiento de pilotos, equipos y constructores.

Entre los análisis realizados se encuentran:

* Conteo de registros.
* Distribución de pilotos por constructor.
* Ranking de pilotos por puntos.
* Ranking de constructores.
* Ranking de equipos.
* Ganadores de Grandes Premios.
* Estadísticas descriptivas.
* Clasificaciones por categorías.
* Análisis mediante CTEs.
* Consultas con CASE y CAST.

---

## 📚 Conceptos SQL Aplicados

### DDL

* CREATE DATABASE
* CREATE TABLE
* CREATE INDEX
* CREATE VIEW
* CREATE FUNCTION

### DML

* INSERT
* UPDATE
* DELETE

### Consultas

* SELECT
* WHERE
* ORDER BY
* GROUP BY
* HAVING
* JOIN
* CASE
* CAST
* CTE (WITH)

### Modelado

* Claves Primarias (PK)
* Claves Foráneas (FK)
* Integridad Referencial
* Normalización

---

## 📈 Ejemplos de Consultas

### Top 10 pilotos del campeonato

```sql
SELECT pos, piloto, puntos_totales
FROM clasificacion_pilotos
ORDER BY pos
LIMIT 10;
```

### Constructor con mayor puntuación

```sql
SELECT constructor, puntos_totales
FROM clasificacion_constructores
ORDER BY puntos_totales DESC;
```

### Clasificación de equipos

```sql
SELECT equipo, puntos_totales
FROM clasificacion_equipos
ORDER BY puntos_totales DESC;
```

---

## 🎓 Competencias Desarrolladas

* Diseño de bases de datos relacionales.
* Modelado entidad-relación.
* Integridad referencial.
* Gestión e importación de datos.
* Optimización de consultas SQL.
* Creación de vistas y funciones.
* Análisis exploratorio de datos (EDA).
* Documentación técnica de proyectos.

---

## 👨‍💻 Autor

**Juan Bautista**

Proyecto desarrollado como parte del módulo de SQL con el objetivo de aplicar conocimientos de modelado, implementación y análisis de bases de datos utilizando información de la temporada MotoGP 2025.

GitHub: https://github.com/JuanBa2005

---

## 📄 Licencia

Este proyecto tiene fines exclusivamente educativos y académicos. Los datos utilizados pertenecen a sus respectivos propietarios y se emplean únicamente con fines de aprendizaje y análisis.
