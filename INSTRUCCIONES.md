# 📚 Guía de Ejecución - Biblioteca Prototipo

## ✅ Requisitos previos

1. **Java JDK 11+** instalado
   - Verificar: `java -version` en PowerShell

2. **Maven** instalado
   - Verificar: `mvn -version` en PowerShell
   - Si no lo tienes: descargar de https://maven.apache.org/download.cgi

3. **MySQL Server 8.0+** corriendo localmente
   - Puerto: 3306
   - Usuario: `root`
   - (Sin contraseña o ajusta en BibliotecaServer.java línea 37)

---

## 🗄️ Paso 1: Importar la Base de Datos

### Opción A: Con MySQL Workbench
1. Abre MySQL Workbench
2. Crea una nueva conexión (localhost:3306, usuario `root`)
3. En el menú: **Server** → **Data Import** → selecciona `BASE DE DATOS BIBLIOTECA.sql`
4. Haz clic en "Start Import"

### Opción B: Con línea de comandos (PowerShell)
```powershell
# Navega a la carpeta del proyecto
cd "C:\Users\MIGUEL-PC\Desktop\Programacion\ProyectoUniversidad"

# Importa el SQL
mysql -u root < "BASE DE DATOS BIBLIOTECA.sql"
```

### Verificar que se importó correctamente:
```powershell
mysql -u root
# Dentro de MySQL:
SHOW DATABASES;
USE db_biblioteca;
SHOW TABLES;
SELECT COUNT(*) FROM libros;
EXIT;
```

Deberías ver 20 libros en la tabla.

---

## 🔧 Paso 2: Compilar el Backend

```powershell
# Navega a la carpeta del proyecto
cd "C:\Users\MIGUEL-PC\Desktop\Programacion\ProyectoUniversidad"

# Descargar dependencias y compilar
mvn clean install
```

Espera a que termine. Verás: `[INFO] BUILD SUCCESS` al final.

---

## ▶️ Paso 3: Ejecutar el Servidor Backend

```powershell
# Desde la carpeta del proyecto
mvn exec:java
```

**Deberías ver en la consola:**
```
╔═════════════════════════════════════════════════════╗
║  ✓ Servidor Biblioteca Backend iniciado             ║
║  Puerto: 4567                                       ║
║  GET  /books                                        ║
║  POST /login { username, password }                 ║
║  POST /reserve { usuario_id, libro_id }             ║
║  GET  /mis-prestamos/:usuario_id                    ║
║  GET  /ping                                         ║
╚═════════════════════════════════════════════════════╝
```

**MANTÉN ESTA TERMINAL ABIERTA** (el servidor debe estar corriendo todo el tiempo).

---

## 🌐 Paso 4: Abrir el Frontend

En una **NUEVA ventana de PowerShell**:

```powershell
# Navega a la carpeta del proyecto
cd "C:\Users\MIGUEL-PC\Desktop\Programacion\ProyectoUniversidad"

# Inicia un servidor HTTP simple
npx http-server .
```

Si no tienes `npx`, usa una alternativa como:
```powershell
python -m http.server 8000
```

O simplemente **abre el archivo `index.html`** en tu navegador (pero puede que haya problemas de CORS).

---

## 🔐 Paso 5: Usar la Aplicación

### Credenciales para Login:

**Admin:**
- Usuario: `admin`
- Contraseña: `1234`

**Usuarios existentes en BD** (sin contraseña, solo el nombre):
- `Carlos Mendoza`
- `Ana María Gómez`
- `Juan Fernando Reyes`
- ...y 17 más (ver tabla `usuarios` en SQL)

### Funcionalidades:
1. ✓ Login seguro (valida contra servidor)
2. ✓ Ver todos los libros desde la BD
3. ✓ Buscar libros por título o autor (tiempo real)
4. ✓ Ver ejemplares disponibles
5. ✓ Reservar un libro (crea préstamo automáticamente con devuelto en 14 días)
6. ✓ Logout

---

## 🧪 Testing: Verificar que todo funcione

### En el navegador (Console - F12):
```javascript
// Test 1: Verificar conexión
fetch('http://localhost:4567/ping').then(r => r.json()).then(console.log)

// Test 2: Obtener libros
fetch('http://localhost:4567/books').then(r => r.json()).then(console.log)

// Test 3: Simular login
fetch('http://localhost:4567/login', {
  method: 'POST',
  headers: {'Content-Type': 'application/json'},
  body: JSON.stringify({username: 'admin', password: '1234'})
}).then(r => r.json()).then(console.log)
```

---

## 🐛 Solución de Problemas

### "No se puede conectar a la BD"
- ✓ Verifica que MySQL esté corriendo: `mysql -u root`
- ✓ Verifica que la BD existe: `SHOW DATABASES;`
- ✓ Cambia usuario/password en `BibliotecaServer.java` línea 37

### "Error de CORS" en consola del navegador
- ✓ El servidor Java ya maneja CORS (ver `before(...)` en BibliotecaServer.java)
- ✓ Asegúrate de acceder via `http://localhost` (no `file://`)

### "Libros no cargan"
- ✓ Abre la consola del navegador (F12)
- ✓ Verifica si hay errores de red
- ✓ Verifica que BibliotecaServer esté en ejecución (terminal abierta)

### "Maven no found"
- ✓ Instala Maven: https://maven.apache.org/download.cgi
- ✓ Añade `C:\...\apache-maven-3.x.x\bin` a PATH

---

## 📊 Estructura de API REST

| Método | Endpoint | Parámetros | Respuesta |
|--------|----------|-----------|----------|
| GET | `/books` | - | `[{libro_id, titulo, nombre_autor, ..., ejemplares_disponibles}]` |
| POST | `/login` | `{username, password}` | `{ok, usuario_id, nombre}` |
| POST | `/reserve` | `{usuario_id, libro_id}` | `{ok, message, devolucion}` |
| GET | `/mis-prestamos/:id` | - | `[{prestamo_id, titulo, fecha_prestamo, estado, ...}]` |
| GET | `/ping` | - | `{pong: true}` |

---

## 📝 Notas Importantes

1. **Sin contraseñas reales**: La tabla `usuarios` no tiene columna de contraseña. Es un prototipo.
   - Para producción: agregar `PASSWORD` y usar bcrypt/argon2.

2. **CORS abierto**: El servidor permite requests desde cualquier origen.
   - Para producción: restringir a tu dominio específico.

3. **Transacciones**: Las reservas usan transacciones para evitar condiciones de carrera.

4. **Base de datos limpia**: Cada vez que reinicies, se mantiene el estado (no hay rollback automático).

---

## 🎯 Próximos pasos (opcional)

- Agregar autenticación JWT con tokens
- Hashear contraseñas con BCrypt
- Agregar endpoint para devolver libros
- Crear interfaz admin para gestionar libros
- Desplegar en servidor real (Heroku, AWS, Azure)
- Cambiar a Spring Boot o Quarkus (frameworks más robustos)

---

**¡Listo! Disfruta tu prototipo de biblioteca. 📚**

