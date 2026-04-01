# SQL: Análisis de Comportamiento de Clientes en E-commerce

## Overview
Este proyecto desarrolla un análisis exploratorio y analítico de datos utilizando **SQL**, con el objetivo de comprender el comportamiento de clientes, productos y ventas en un entorno de e-commerce.

A través de una base de datos relacional simulada, se busca responder preguntas clave de negocio relacionadas con:
- rendimiento de productos
- patrones de compra
- valor de clientes
- dinámica de ventas

El enfoque del proyecto es demostrar habilidades prácticas en SQL aplicadas a problemas reales de negocio, combinando una perspectiva **analítica, técnica y orientada a la toma de decisiones**.

---

## Objetivo del Proyecto

Analizar el comportamiento de clientes y el desempeño comercial de una tienda online para identificar:

- qué productos y categorías generan mayores ingresos  
- qué clientes aportan mayor valor al negocio  
- cómo evolucionan las ventas en el tiempo  
- oportunidades de mejora en la estrategia comercial  

---

## Principales Hallazgos

- La categoría **Tecnología** concentra la mayor proporción de ingresos (~34%), evidenciando una fuerte dependencia del negocio en este segmento.  
- La generación de ingresos está impulsada principalmente por productos de mayor precio unitario, lo que sugiere una estrategia basada en valor más que en volumen.  
- Existe un grupo reducido de clientes que concentra el mayor gasto, lo que sugiere oportunidades de segmentación y fidelización.  
- El ticket promedio es de aproximadamente **58.190 CLP**, consistente con un mix de productos de valor medio-alto.  
- No se identificaron productos sin ventas, lo que indica rotación en todo el catálogo.  

---

## Estructura de la Base de Datos

El análisis se construye sobre un modelo relacional compuesto por cuatro tablas principales:

- **clientes**: información demográfica y de registro de usuarios  
- **productos**: catálogo de productos y categorías  
- **ordenes**: transacciones realizadas por los clientes  
- **detalle_orden**: detalle de productos por cada orden  

```mermaid
erDiagram
    CLIENTES {
        INT cliente_id PK
        VARCHAR nombre
        VARCHAR ciudad
        DATE fecha_registro
    }

    PRODUCTOS {
        INT producto_id PK
        VARCHAR nombre_producto
        VARCHAR categoria
        DECIMAL precio
    }

    ORDENES {
        INT orden_id PK
        INT cliente_id FK
        DATE fecha_orden
        VARCHAR canal
        VARCHAR estado
    }

    DETALLE_ORDEN {
        INT detalle_id PK
        INT orden_id FK
        INT producto_id FK
        INT cantidad
    }

    CLIENTES ||--o{ ORDENES : realiza
    ORDENES ||--o{ DETALLE_ORDEN : contiene
    PRODUCTOS ||--o{ DETALLE_ORDEN : incluye
```

---

## Preguntas de Negocio

El proyecto busca responder preguntas como:

- ¿Qué categorías generan mayor volumen de ventas?  
- ¿Cuáles son los productos más rentables?  
- ¿Quiénes son los clientes con mayor gasto acumulado?  
- ¿Cuál es el ticket promedio por orden?  
- ¿Cómo evolucionan las ventas a lo largo del tiempo?  
- ¿Existen productos que no se están vendiendo?  
- ¿Qué canal de compra tiene mayor participación?  

---

## Habilidades SQL Demostradas

Este proyecto incluye el uso de:

- `SELECT`, `WHERE`, `GROUP BY`, `ORDER BY`  
- `JOIN` entre múltiples tablas  
- `CASE WHEN` para lógica condicional  
- **CTEs (Common Table Expressions)**  
- **Funciones de ventana** (`ROW_NUMBER`, `RANK`)  
- Cálculo de métricas de negocio  
- Agregaciones y análisis temporal  

---

## Estructura del Proyecto

```
sql-analisis-comportamiento-clientes/
│
├── README.md
├── 01_creacion_tablas.sql
├── 02_insert_datos.sql
├── 03_consultas_negocio.sql
└── 04_insights.md
```

---

## Tecnologías Utilizadas

| Herramienta | Uso |
|------------|-----|
| SQL (PostgreSQL / MySQL / SQLite) | Análisis de datos |
| GitHub | Documentación y portafolio |

---

## Autor

**Cristián Andrés Galleguillos Vega**  
Biólogo · MSc en Ingeniería en Recursos Naturales · MSc en Data Science & Big Data  
**Ubicación:** Chile  

---

## Conclusión

Este proyecto demuestra cómo SQL puede ser utilizado no solo como herramienta técnica, sino como un medio para transformar datos en **insights accionables**, alineando el análisis con la toma de decisiones comerciales.

El enfoque aplicado permite identificar patrones de comportamiento, oportunidades de optimización y posibles riesgos, posicionando el análisis de datos como un componente clave en la estrategia de negocio.