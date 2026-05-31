# Sistema de Gestión de Biblioteca - Prototipo Funcional

## 🏗️ Arquitectura del Proyecto

```
ProyectoUniversidad/
├── Frontend (HTML/CSS/JS)
│   ├── index.html          → Estructura HTML
│   ├── style.css           → Estilos CSS
│   └── app.js              → Lógica JavaScript (conecta con API)
│
├── Backend (Java)
│   ├── BibliotecaServer.java    → Servidor REST (Spark.java)
│   └── pom.xml                  → Dependencias Maven
│
├── Base de Datos
│   └── BASE DE DATOS BIBLIOTECA.sql → Datos MySQL
│
└── Documentación
    ├── INSTRUCCIONES.md    → Guía paso a paso
    └── README.md           → Este archivo
```

---

## 🔄 Flujo de Comunicación

```
┌─────────────────┐
│  NAVEGADOR      │
│ (index.html)    │
│   + app.js      │
└────────┬────────┘
         │
         │ fetch() JSON
         │ puerto 4567
         ▼
┌─────────────────────────────────┐
│   BibliotecaServer (Java)       │
│   ├─ GET /books                 │
│   ├─ POST /login                │
│   ├─ POST /reserve              │
│   ├─ GET /mis-prestamos/:id     │
│   └─ GET /ping                  │
└────────┬────────────────────────┘
         │
         │ JDBC
         │ puerto 3306
         ▼
┌─────────────────────────────────┐
│   MySQL Database                │
│   └─ db_biblioteca              │
│      ├─ usuarios                │
│      ├─ libros                  │
│      ├─ prestamos               │
│      ├─ devoluciones            │
│      └─ autores                 │
└─────────────────────────────────┘
```

---

## 📦 Dependencias

### Frontend
- HTML5 (estructura semántica)
- CSS3 (responsive, flexbox, grid)
- JavaScript vanilla (ES6+, Fetch API)

### Backend
- **Java 11+**
- **Spark Java 2.9.4** - Microframework web
- **MySQL Driver 8.0.33** - Conector JDBC
- **Gson 2.10.1** - Serialización JSON
- **SLF4J 2.0.5** - Logging

---

## ✨ Características Implementadas

### ✅ Frontend (HTML/CSS/JavaScript)
- [x] Interfaz de login responsiva
- [x] Búsqueda en tiempo real de libros
- [x] Visualización de disponibilidad de ejemplares
- [x] Botón reservar funcional (integrado con API)
- [x] Logout con limpieza de sesión
- [x] Manejo de errores de conexión
- [x] Estilos modernos con validación visual

### ✅ Backend (Java)
- [x] API REST en puerto 4567
- [x] Endpoints CRUD básicos
- [x] Manejo de CORS (permite frontend local)
- [x] Conexión MySQL robusta
- [x] Transacciones para reservas (ACID)
- [x] Validación de disponibilidad
- [x] Gestión de sesiones básica
- [x] Mensajes de error descriptivos

### ✅ Base de Datos (MySQL)
- [x] 5 tablas relacionales normalizadas
- [x] 20 libros precargados
- [x] 20 usuarios de prueba
- [x] Integridad referencial (Foreign Keys)
- [x] Datos de ejemplo realistas

---

## 🔐 Autenticación y Seguridad

### Métodos de login:
1. **Admin hardcoded**: `admin` / `1234`
2. **Usuarios de BD**: Cualquier nombre en tabla `usuarios` (sin validar contraseña en prototipo)

### ⚠️ Notas de seguridad:
- **NO usar en producción** - credenciales sin encriptar
- **Falta**: Hashing de contraseñas (bcrypt/argon2)
- **Falta**: JWT/tokens para sesiones
- **Falta**: Rate limiting (prevenir brute force)
- **Falta**: Validación de entrada sanitizada

---

## 🎯 Funcionalidades Clave

### 1. Listar Libros
```javascript
GET /books
Respuesta: [
  {
    "libro_id": 1,
    "titulo": "Cien años de soledad",
    "nombre_autor": "Gabriel García Márquez",
    "editorial": "Editorial Sudamericana",
    "anio_publicacion": 1967,
    "ejemplares_disponibles": 5
  }
]
```

### 2. Login
```javascript
POST /login
Body: { "username": "admin", "password": "1234" }
Respuesta: { "ok": true, "usuario_id": 0, "nombre": "admin" }
```

### 3. Reservar Libro
```javascript
POST /reserve
Body: { "usuario_id": 1, "libro_id": 5 }
Respuesta: {
  "ok": true,
  "message": "Reserva realizada",
  "libro": "Rayuela",
  "devolucion": "2026-06-13"
}
```

### 4. Mis Préstamos
```javascript
GET /mis-prestamos/1
Respuesta: [
  {
    "prestamo_id": 1,
    "titulo": "Rayuela",
    "autor": "Julio Cortázar",
    "fecha_prestamo": "2026-05-30",
    "fecha_devolucion": "2026-06-13",
    "estado": "Activo"
  }
]
```

---

## 📊 Modelo de Datos

### Tabla: usuarios
```
usuario_id (PK) | nombre | email | telefono | direccion | fecha_registro
1              | Carlos Mendoza | carlos@email.com | ...
2              | Ana María Gómez | ana@email.com | ...
...
```

### Tabla: libros
```
libro_id (PK) | titulo | nombre_autor (FK) | isbn | editorial | año | ejemplares_disponibles
1            | Cien años de soledad | Gabriel García Márquez | ... | ... | 1967 | 5
...
```

### Tabla: prestamos
```
prestamo_id (PK) | usuario_id (FK) | libro_id (FK) | fecha_prestamo | fecha_devolucion | estado
1               | 1             | 3           | 2026-05-30    | 2026-06-13      | Activo
...
```

### Tabla: devoluciones
```
devolucion_id (PK) | prestamo_id (FK) | fecha_entrega_real | observaciones
1                 | 1              | 2026-06-10        | ...
```

### Tabla: autores
```
autor_id (PK) | nombre | nacionalidad | fecha_nacimiento
1            | Gabriel García Márquez | Colombiana | 1927-03-06
...
```

---

## 🚀 Cómo Ejecutar

### Requisitos:
- Java JDK 11+
- Maven 3.6+
- MySQL 8.0+
- npm (opcional, para http-server)

### Pasos:
```bash
# 1. Importar BD
mysql -u root < "BASE DE DATOS BIBLIOTECA.sql"

# 2. Compilar
mvn clean install

# 3. Ejecutar servidor (terminal 1)
mvn exec:java

# 4. Servir frontend (terminal 2)
npx http-server .

# 5. Abrir navegador
http://localhost:8080
```

Ver **INSTRUCCIONES.md** para guía detallada.

---

## 🧪 Testing

### Endpoints de verificación:
```bash
# Test de conectividad
curl http://localhost:4567/ping

# Listar todos los libros
curl http://localhost:4567/books

# Realizar login
curl -X POST http://localhost:4567/login \
  -H "Content-Type: application/json" \
  -d '{"username":"admin","password":"1234"}'
```

---

## 🔮 Mejoras Futuras

- [ ] Autenticación JWT con token refresh
- [ ] Contraseñas hasheadas con bcrypt
- [ ] Devolución de libros (endpoint POST /devolver)
- [ ] Multas por atrasos
- [ ] Dashboard admin (gestionar libros, usuarios)
- [ ] Notificaciones por email
- [ ] Reportes de préstamos
- [ ] Sistema de reserva por cola
- [ ] Búsqueda avanzada (filtros por autor, año, categoría)
- [ ] Integración con Swagger (documentación API automática)
- [ ] Persistencia de sesión (HTTP sessions/JWT)
- [ ] Despliegue en Docker
- [ ] Testing unitario (JUnit) e integración
- [ ] Migración a Spring Boot para estructura más robusta

---

## 💾 Archivos Generados

```
✅ BibliotecaServer.java     (294 líneas)
✅ pom.xml                    (XML Maven)
✅ INSTRUCCIONES.md           (Guía de ejecución)
✅ README.md                  (Este archivo)

✏️ app.js (modificado)        (Ahora usa API)
```

---

## 📞 Contacto / Soporte

Para problemas de conexión, ver sección "🐛 Solución de Problemas" en **INSTRUCCIONES.md**.

---

**Prototipo funcional de Biblioteca - Versión 1.0**  
*Creado: 2026-05-30*  
*Estado: Operacional ✓*

