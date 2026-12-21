# QA Challenge

Reto técnico de QA con dos partes:

1. **Pruebas de API con Karate**: CRUD completo sobre la API pública [Swagger Petstore](https://petstore.swagger.io/).
2. **Automatización web con Selenium + Python**: flujo de navegación en el portal de RENIEC.

## 1. Pruebas de API (Karate)

### Qué se prueba

El recurso `/pet` de Petstore. Cada escenario es independiente: crea su propia mascota con un id aleatorio, así se puede ejecutar en cualquier orden. Además del código HTTP, se valida el contenido de la respuesta.

| Escenario | Petición | Validaciones |
|---|---|---|
| Crear una mascota | `POST /pet` | status 200, `id`, `name == 'doggie'`, `status == 'available'`, categoría |
| Consultar una mascota por id | `GET /pet/{id}` | status 200, `id` y `name` coinciden con lo creado |
| Editar el nombre y el estado | `PUT /pet` + `GET /pet/{id}` | status 200, `name == 'doggie_modificado'`, `status == 'sold'` |
| Borrar una mascota | `DELETE /pet/{id}` + `GET /pet/{id}` | status 200 al borrar, después 404 con `message == 'Pet not found'` |

Petstore es una API pública compartida y a veces tarda en reflejar los cambios, por eso las consultas usan `retry until` en lugar de pausas fijas.

### Cómo ejecutar

Requisitos: Java 17 o superior y Maven.

```bash
cd mascotas
mvn test
```

Al terminar, el informe HTML queda en `mascotas/target/karate-reports/karate-summary.html` (con request, response y resultado de cada paso). La carpeta `target/` no se sube al repositorio.

También se puede lanzar desde el IDE ejecutando `MascotasRunner.java` como test de JUnit 5.

## 2. Automatización web (Selenium + Python)

El script `selenium/main.py` abre el portal de servicios en línea de RENIEC, entra en *Peruanos en el Extranjero > Consulados en el mundo > Lista de Consulados*, cambia a la pestaña nueva y busca el consulado de "Cuenca".

Usa esperas explícitas (`WebDriverWait` + `expected_conditions`) en lugar de `time.sleep`, y cierra el navegador siempre al terminar.

> Nota: el script se escribió en 2024. RENIEC ha rediseñado su portal desde entonces y los enlaces del flujo ya no existen con ese texto, así que hoy el script termina con un `TimeoutException` en el primer paso. Lo mantengo como ejemplo de la técnica.

### Cómo ejecutar

Requisitos: Python 3.9+ y Google Chrome. Selenium 4 descarga el driver de Chrome automáticamente.

```bash
cd selenium
pip install -r requirements.txt
python main.py
# sin abrir ventana:
HEADLESS=1 python main.py
```

## Estructura

```
.
├── mascotas/                      # Proyecto Maven con Karate
│   ├── pom.xml
│   └── src/test/java/
│       ├── karate-config.js       # URL base y generador de ids
│       └── pe/com/
│           ├── MascotasRunner.java
│           ├── mascotas.feature   # Escenarios CRUD
│           ├── crear-mascota.feature  # Paso reutilizable (@ignore)
│           └── mascota.json       # Body de la mascota
└── selenium/
    ├── main.py
    └── requirements.txt
```

## Tecnologías

Karate 1.5 · JUnit 5 · Maven · Java 17 · Python · Selenium WebDriver 4
