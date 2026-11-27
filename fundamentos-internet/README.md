# Fundamentos de Internet

## 1. Del Cliente al Servidor

1. El usuario escribe `www.youtube.com`.
2. **Revisión de caché local:** El navegador revisa primero su propia caché (DNS, HSTS y recursos estáticos), la caché del sistema operativo y la del router/ISP. Si ya tiene una IP válida y no expirada, omite la consulta DNS externa.
3. **Resolución DNS:** Si no hay caché válida, un *resolver* DNS consulta servidores raíz, TLD (`.com`) y autoritativos para obtener la dirección IP del dominio.
4. **Conexión TCP y cifrado HTTPS (TLS):** Con la IP, el cliente abre una conexión TCP (`SYN`, `SYN-ACK`, `ACK`) en el puerto `443` y ejecuta el *TLS handshake* (verifica el certificado digital del servidor y negocia claves de sesión). El cifrado HTTPS entra aquí, antes de enviar la petición HTTP, para que nadie en la red lea cabeceras, rutas ni datos.
5. **HTTP Request:** Una vez cifrado el canal, el navegador envía el método (`GET`, `POST`, etc.), la ruta/recurso (por ejemplo, `/watch?v=...`), las cabeceras (`Host`, `User-Agent`, `Accept`, `Authorization` o `Cookie`) y el *body* si aplica.
6. El servidor procesa la solicitud.
7. **HTTP Response:** El servidor procesa la solicitud y responde con un código de estado (`200`, `404`, etc.), cabeceras (`Content-Type`, `Cache-Control`, `Set-Cookie`) y el cuerpo de respuesta (HTML, JSON o flujo de datos).
8. El navegador muestra la página y el video llega por streaming para reproducirse en pantalla.

![Diagrama del flujo del cliente al servidor](image.png)

---

## 2. Frontend y Backend en acción

### 2.1 Roles en una aplicación de citas médicas

* **Frontend (lo que ve el usuario):** Es la parte visual de la aplicación con la que interactúan los pacientes y médicos.
  * Formulario para registrarse o iniciar sesión.
  * Calendario para seleccionar una fecha.
  * Lista de médicos disponibles.
  * Pantalla de confirmación de la cita.
  * Historial de citas.

* **Backend (lo que ocurre detrás de escena):** Es la parte que procesa la información y administra la lógica del sistema.
  * Validar usuarios.
  * Guardar citas en la base de datos.
  * Verificar disponibilidad de horarios.
  * Enviar correos de confirmación.
  * Gestionar información de pacientes y médicos.

### 2.2 Tecnologías habituales

* **Frontend:**
  * **HTML:** Estructura de las páginas.
  * **CSS:** Diseño y estilos visuales.
  * **Angular / React:** Frameworks e interfaz interactiva y dinámica.

* **Backend:**
  * **ASP.NET Core (.NET):** Creación de APIs y lógica de negocio.
  * **Node.js con Express:** Servidor JavaScript.
  * **Python con Django o Flask:** Desarrollo backend.

### 2.3 Flujo de una solicitud (`Request` y `Response`)

1. El usuario selecciona una fecha y hace clic en el botón **Agendar cita**.
2. El navegador envía una solicitud (`request`) mediante HTTPS a una API del backend usando `POST /api/citas` con datos como nombre, fecha y hora.
3. El backend valida los datos, consulta la base de datos, verifica la disponibilidad del horario y guarda la cita.
4. En una API REST moderna, la respuesta (`response`) viaja en formato **JSON** (`Content-Type: application/json`) con un código de estado HTTP semántico:
   * **Cita agendada correctamente:** Código `201 Created` (o `200 OK`) con un cuerpo JSON confirmando el registro y devolviendo el `id` de la cita, fecha, hora y estado.
   * **Horario ya ocupado:** Código `409 Conflict` (o `400 Bad Request` / `422 Unprocessable Entity`) con un cuerpo JSON indicando el motivo del rechazo (por ejemplo, que el profesional ya tiene una cita en ese horario).
5. El navegador recibe la respuesta y muestra el mensaje correspondiente al usuario.

---

## 3. REST vs SOAP vs GraphQL

| Tipo de API | Formato de datos usado | Nivel de flexibilidad | Dificultad de implementación | Uso actual |
| :--- | :--- | :--- | :--- | :--- |
| **REST** | JSON (principalmente), XML | Media | Baja | Alta |
| **SOAP** | XML | Baja | Alta | Media/Baja |
| **GraphQL** | JSON | Alta | Media/Alta | Alta |

### ¿Cuál es más apropiada para una startup moderna? ¿Por qué?

**REST** resulta una opción muy apropiada por su implementación más rápida, menor complejidad, buena integración, buen rendimiento y amplia adopción, lo que facilita encontrar documentación y apoyo cuando se necesita.

---

## 4. Explorando APIs con Postman

### 4.1 Selección de la API

* **Nombre de la API:** Studio Ghibli API
* **Descripción:** API REST pública y gratuita que cataloga información sobre películas, personajes, locaciones, especies y vehículos del universo de Studio Ghibli.

### 4.2 Configuración en Postman

* **Nombre de la colección:** Studio Ghibli API
* **Solicitudes agregadas:**
  * `GET` — Obtener detalle de la película (único método soportado en este endpoint público).
  * `POST` — No permitido en este endpoint de solo lectura.
  * `PUT` / `PATCH` / `DELETE` — No permitidos en los registros de esta API.

### 4.3 Ejecución y análisis

| Solicitud | Método | Endpoint | Código de estado | Notas / Body |
| :--- | :--- | :--- | :--- | :--- |
| Obtener película por ID | `GET` | `https://ghibliapi.vercel.app/films/58611129-2dbc-4a81-a72f-77ddfc1b1b49` | `200 OK` | Devuelve el JSON de *My Neighbor Totoro* con `Content-Type: application/json; charset=utf-8`. |
| Intentar crear película en Ghibli | `POST` | `https://ghibliapi.vercel.app/films` | `404 Not Found` / `405 Method Not Allowed` | Body de error o HTML/JSON indicando ruta inexistente o método no permitido en API de solo lectura. |
| Crear recurso de prueba (API externa) | `POST` | `https://jsonplaceholder.typicode.com/posts` | `201 Created` | JSON con el recurso creado y su `id` asignado (simulado en API de prueba). |
| Eliminar recurso de prueba (API externa) | `DELETE` | `https://jsonplaceholder.typicode.com/posts/1` | `200 OK` | JSON vacío `{}` confirmando la operación de borrado. |

### 4.4 Explicación técnica

#### Obtener película por ID

* **Método HTTP:** `GET`
* **Endpoint:** `https://ghibliapi.vercel.app/films/58611129-2dbc-4a81-a72f-77ddfc1b1b49`
* **Parámetros / body:** Ninguno (el UUID va directo en la ruta y no requiere *body*).
* **Descripción de la respuesta:** Retorna un objeto JSON con los metadatos de la película (`id`, `title`, `original_title`, `description`, `director`, `producer`, `release_date`, `running_time`, `rt_score` y arreglos de relaciones como `people`, `species`, `locations` y `vehicles`).

#### ¿Qué aprendiste del proceso?

Aprendí a verificar qué métodos HTTP soporta realmente una API antes de asumir que todos los verbos (`GET`, `POST`, `PUT`, `PATCH`, `DELETE`) estarán disponibles. También entendí que las APIs públicas gratuitas suelen restringirse a modo lectura (*read-only*) para proteger los datos compartidos, y que interpretar códigos de estado y cabeceras (`Content-Type`) ayuda a diagnosticar cómo responde un servidor.

### 4.5 Reflexión final

A lo largo de este ejercicio comprendí que una API funciona como un puente estandarizado mediante peticiones HTTP donde el cliente solicita o intenta operar sobre recursos y el servidor responde con un código de estado, cabeceras y un cuerpo de datos (habitualmente en JSON). Que Studio Ghibli API responda con éxito a `GET` y rechace escrituras o eliminaciones muestra que los permisos y rutas disponibles dependen de cómo el servidor esté diseñado y protegido.

Postman hace que esa comunicación cliente-servidor sea más tangible al permitir armar la petición, cambiar el verbo HTTP o el *endpoint* y observar de inmediato qué devuelve el servidor. Como detalle práctico adicional, conocer códigos como `200` o `404` orienta rápido al momento de depurar errores.