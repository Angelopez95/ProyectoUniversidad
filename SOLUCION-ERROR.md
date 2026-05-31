# ✅ SOLUCIÓN DEL ERROR - ClassNotFoundException

## El problema
Maven no encontraba la clase `BibliotecaServer` porque estaba en la raíz del proyecto.

## La solución ✓
He movido el archivo Java a la carpeta correcta:
```
ProyectoUniversidad/
└── src/
    └── main/
        └── java/
            └── BibliotecaServer.java    ← AQUÍ está ahora
```

## Ahora ejecuta esto (en la terminal):

```powershell
cd "C:\Users\MIGUEL-PC\Desktop\Programacion\ProyectoUniversidad"
mvn clean install
mvn exec:java
```

## ¿Qué hace cada comando?

1. **mvn clean install**
   - Limpia build anterior
   - Descarga dependencias (primera vez)
   - Compila el código Java en `src/main/java/`
   - Genera JAR en carpeta `target/`

2. **mvn exec:java**
   - Ejecuta el servidor directamente
   - Busca la clase `BibliotecaServer`
   - Inicia puerto 4567

## Si sigue sin funcionar:

Intenta limpiar más agresivamente:
```powershell
mvn clean -U install exec:java
```

O verifica que Java está compilado:
```powershell
mvn compile
```

## Lo que verás cuando funcione ✓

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
✓ Conexión a base de datos exitosa
```

Si ves esto, el backend está corriendo correctamente en `http://localhost:4567` ✓

