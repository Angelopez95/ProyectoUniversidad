# 🚀 INICIO RÁPIDO - Biblioteca Prototipo

## ⚡ En 3 pasos

### Paso 1️⃣: Importar Base de Datos (una sola vez)
```powershell
mysql -u root < "BASE DE DATOS BIBLIOTECA.sql"
```

### Paso 2️⃣: Compilar el Backend (terminal 1)
```powershell
cd "C:\Users\MIGUEL-PC\Desktop\Programacion\ProyectoUniversidad"
mvn clean install
mvn exec:java
```

**Espera a ver:**
```
╔═════════════════════════════════════════════════════╗
║  ✓ Servidor Biblioteca Backend iniciado             ║
║  Puerto: 4567                                       ║
╚═════════════════════════════════════════════════════╝
```

### Paso 3️⃣: Servir Frontend (terminal 2)
```powershell
cd "C:\Users\MIGUEL-PC\Desktop\Programacion\ProyectoUniversidad"
npx http-server .
# O si no tienes npx:
python -m http.server 8000
```

Luego abre tu navegador:
- Con http-server: **http://localhost:8080**
- Con Python: **http://localhost:8000**

---

## 🔐 Credenciales de Prueba

| Usuario | Contraseña | Rol |
|---------|-----------|-----|
| `admin` | `1234` | Administrador |
| `Carlos Mendoza` | (cualquiera) | Usuario |
| `Ana María Gómez` | (cualquiera) | Usuario |
| Ver más en tabla `usuarios` de la BD | - | Usuario |

---

## ✨ Lo que Puedes Hacer

✅ Ver todos los libros de la BD  
✅ Buscar por título o autor (en tiempo real)  
✅ Ver cuántos ejemplares hay disponibles  
✅ Reservar un libro (se crea un préstamo de 14 días)  
✅ Cerrar sesión  

---

## 📁 Archivos Generados

```
BibliotecaServer.java   ← Backend en Java (Spark)
pom.xml                 ← Dependencias Maven
app.js (modificado)     ← Frontend actualizado con API
INSTRUCCIONES.md        ← Guía detallada
README-TECNICO.md       ← Documentación técnica
start.ps1               ← Script de arranque (opcional)
QUICKSTART.md           ← Este archivo
```

---

## 🐛 Si algo no funciona

### "Error de conexión con servidor"
→ Verifica que la terminal 1 esté en ejecución (mvn exec:java)

### "Error con la BD"
→ Verifica que MySQL esté corriendo: `mysql -u root`

### "CORS error en consola"
→ Normal durante desarrollo, el backend lo maneja

### "Port 4567 already in use"
→ Algo ya está usando ese puerto. Mata el proceso o cambia puerto en BibliotecaServer.java (línea 15)

---

## 📊 Arquitectura en una Imagen

```
[NAVEGADOR HTML/JS]
        ↕
  [JAVA REST API]
   Puerto 4567
        ↕
   [MYSQL BD]
  Puerto 3306
```

---

## 🎯 Próximos Pasos (Opcional)

- Ver archivos **INSTRUCCIONES.md** y **README-TECNICO.md** para más detalles
- Agregar contraseñas hasheadas a usuarios
- Crear endpoint para devolver libros
- Desplegar en servidor real

---

**¡Listo! Tu aplicación está funcional y lista para probar.** 🎉

