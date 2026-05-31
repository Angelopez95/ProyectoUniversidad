// ℹ️ ARCHIVO OBSOLETO - Usa src/main/java/BibliotecaServer.java en su lugar
// Este archivo se deja aquí por referencia solamente.
// Maven compilará desde src/main/java/BibliotecaServer.java

/*
import static spark.Spark.*;
import com.google.gson.Gson;
import com.google.gson.JsonObject;
import java.sql.*;
import java.util.*;
import java.time.LocalDate;

public class BibliotecaServer {
    static Gson gson = new Gson();
    static Connection conn;
    static int usuarioActualId = 0;
    static String usuarioActualNombre = "";

    public static void main(String[] args) throws Exception {
        port(4567);

        // CORS headers
        options("/*", (request, response) -> {
            String accessControlRequestHeaders = request.headers("Access-Control-Request-Headers");
            if (accessControlRequestHeaders != null) {
                response.header("Access-Control-Allow-Headers", accessControlRequestHeaders);
            }
            String accessControlRequestMethod = request.headers("Access-Control-Request-Method");
            if (accessControlRequestMethod != null) {
                response.header("Access-Control-Allow-Methods", accessControlRequestMethod);
            }
            return "OK";
        });

        before((req, res) -> {
            res.header("Access-Control-Allow-Origin", "*");
            res.type("application/json");
        });

        // Conexión MySQL
        String url = "jdbc:mysql://localhost:3306/db_biblioteca?useSSL=false&serverTimezone=UTC";
        String user = "root";
        String password = "";
        
        try {
            conn = DriverManager.getConnection(url, user, password);
            System.out.println("✓ Conexión a base de datos exitosa");
        } catch (SQLException ex) {
            System.err.println("✗ Error conectando a base de datos: " + ex.getMessage());
            System.exit(1);
        }

        // GET /books -> lista libros
        get("/books", (req, res) -> {
            List<Map<String,Object>> lista = new ArrayList<>();
            String sql = "SELECT libro_id, titulo, nombre_autor, isbn, editorial, anio_publicacion, ejemplares_disponibles FROM libros ORDER BY titulo";
            try (PreparedStatement st = conn.prepareStatement(sql);
                 ResultSet rs = st.executeQuery()) {
                while (rs.next()) {
                    Map<String,Object> m = new HashMap<>();
                    m.put("libro_id", rs.getInt("libro_id"));
                    m.put("titulo", rs.getString("titulo"));
                    m.put("nombre_autor", rs.getString("nombre_autor"));
                    m.put("isbn", rs.getString("isbn"));
                    m.put("editorial", rs.getString("editorial"));
                    m.put("anio_publicacion", rs.getInt("anio_publicacion"));
                    m.put("ejemplares_disponibles", rs.getInt("ejemplares_disponibles"));
                    lista.add(m);
                }
            } catch (SQLException ex) {
                res.status(500);
                return gson.toJson(Map.of("error", ex.getMessage()));
            }
            return gson.toJson(lista);
        });

        // POST /login -> { "username": "...", "password": "..." }
        post("/login", (req, res) -> {
            try {
                JsonObject body = gson.fromJson(req.body(), JsonObject.class);
                String username = body.has("username") ? body.get("username").getAsString() : "";
                String passwordIn = body.has("password") ? body.get("password").getAsString() : "";

                // Admin hardcoded
                if ("admin".equals(username) && "1234".equals(passwordIn)) {
                    usuarioActualId = 0;
                    usuarioActualNombre = "admin";
                    return gson.toJson(Map.of("ok", true, "usuario_id", 0, "nombre", "admin", "email", "admin@biblioteca.com"));
                }

                // Buscar en tabla usuarios (sin password en BD)
                String sql = "SELECT usuario_id, nombre, email FROM usuarios WHERE nombre = ?";
                try (PreparedStatement st = conn.prepareStatement(sql)) {
                    st.setString(1, username);
                    try (ResultSet rs = st.executeQuery()) {
                        if (rs.next()) {
                            int id = rs.getInt("usuario_id");
                            String nombre = rs.getString("nombre");
                            String email = rs.getString("email");
                            usuarioActualId = id;
                            usuarioActualNombre = nombre;
                            return gson.toJson(Map.of("ok", true, "usuario_id", id, "nombre", nombre, "email", email));
                        } else {
                            res.status(401);
                            return gson.toJson(Map.of("ok", false, "message", "Usuario no encontrado o credenciales inválidas"));
                        }
                    }
                }
            } catch (Exception ex) {
                res.status(500);
                return gson.toJson(Map.of("ok", false, "error", ex.getMessage()));
            }
        });

        // POST /reserve -> { "usuario_id": int, "libro_id": int }
        post("/reserve", (req, res) -> {
            try {
                JsonObject body = gson.fromJson(req.body(), JsonObject.class);
                if (!body.has("usuario_id") || !body.has("libro_id")) {
                    res.status(400);
                    return gson.toJson(Map.of("ok", false, "message", "Faltan usuario_id o libro_id"));
                }
                
                int usuarioId = body.get("usuario_id").getAsInt();
                int libroId = body.get("libro_id").getAsInt();

                conn.setAutoCommit(false);

                // Verificar ejemplares disponibles
                String checkSql = "SELECT ejemplares_disponibles FROM libros WHERE libro_id = ? FOR UPDATE";
                try (PreparedStatement stCheck = conn.prepareStatement(checkSql)) {
                    stCheck.setInt(1, libroId);
                    try (ResultSet rs = stCheck.executeQuery()) {
                        if (!rs.next()) {
                            conn.rollback();
                            conn.setAutoCommit(true);
                            res.status(404);
                            return gson.toJson(Map.of("ok", false, "message", "Libro no encontrado"));
                        }
                        int disponibles = rs.getInt("ejemplares_disponibles");
                        if (disponibles <= 0) {
                            conn.rollback();
                            conn.setAutoCommit(true);
                            res.status(400);
                            return gson.toJson(Map.of("ok", false, "message", "No hay ejemplares disponibles"));
                        }
                    }
                }

                // Obtener nombre usuario
                String nombreUsuario = null;
                try (PreparedStatement stUser = conn.prepareStatement("SELECT nombre FROM usuarios WHERE usuario_id = ?")) {
                    stUser.setInt(1, usuarioId);
                    try (ResultSet rsu = stUser.executeQuery()) {
                        if (rsu.next()) {
                            nombreUsuario = rsu.getString("nombre");
                        } else {
                            conn.rollback();
                            conn.setAutoCommit(true);
                            res.status(404);
                            return gson.toJson(Map.of("ok", false, "message", "Usuario no encontrado"));
                        }
                    }
                }

                // Obtener título libro
                String tituloLibro = null;
                try (PreparedStatement stBook = conn.prepareStatement("SELECT titulo FROM libros WHERE libro_id = ?")) {
                    stBook.setInt(1, libroId);
                    try (ResultSet rsb = stBook.executeQuery()) {
                        if (rsb.next()) {
                            tituloLibro = rsb.getString("titulo");
                        }
                    }
                }

                // Insertar préstamo
                LocalDate hoy = LocalDate.now();
                LocalDate devolucion = hoy.plusDays(14);
                String insertSql = "INSERT INTO prestamos (usuario_id, nombre_usuario, libro_id, fecha_prestamo, fecha_devolucion_pactada, estado) VALUES (?, ?, ?, ?, ?, 'Activo')";
                try (PreparedStatement stIns = conn.prepareStatement(insertSql)) {
                    stIns.setInt(1, usuarioId);
                    stIns.setString(2, nombreUsuario);
                    stIns.setInt(3, libroId);
                    stIns.setDate(4, Date.valueOf(hoy));
                    stIns.setDate(5, Date.valueOf(devolucion));
                    stIns.executeUpdate();
                }

                // Actualizar ejemplares
                try (PreparedStatement stUpd = conn.prepareStatement("UPDATE libros SET ejemplares_disponibles = ejemplares_disponibles - 1 WHERE libro_id = ?")) {
                    stUpd.setInt(1, libroId);
                    stUpd.executeUpdate();
                }

                conn.commit();
                conn.setAutoCommit(true);
                return gson.toJson(Map.of("ok", true, "message", "Reserva realizada", "libro", tituloLibro, "devolucion", devolucion.toString()));
            } catch (SQLException ex) {
                try { conn.rollback(); conn.setAutoCommit(true); } catch (Exception e) {}
                res.status(500);
                return gson.toJson(Map.of("ok", false, "error", ex.getMessage()));
            }
        });

        // GET /mis-prestamos/:usuario_id
        get("/mis-prestamos/:usuario_id", (req, res) -> {
            int usuarioId = Integer.parseInt(req.params(":usuario_id"));
            List<Map<String,Object>> lista = new ArrayList<>();
            String sql = "SELECT p.prestamo_id, p.libro_id, l.titulo, l.nombre_autor, p.fecha_prestamo, p.fecha_devolucion_pactada, p.estado FROM prestamos p JOIN libros l ON p.libro_id = l.libro_id WHERE p.usuario_id = ? ORDER BY p.fecha_prestamo DESC";
            
            try (PreparedStatement st = conn.prepareStatement(sql)) {
                st.setInt(1, usuarioId);
                try (ResultSet rs = st.executeQuery()) {
                    while (rs.next()) {
                        Map<String,Object> m = new HashMap<>();
                        m.put("prestamo_id", rs.getInt("prestamo_id"));
                        m.put("libro_id", rs.getInt("libro_id"));
                        m.put("titulo", rs.getString("titulo"));
                        m.put("autor", rs.getString("nombre_autor"));
                        m.put("fecha_prestamo", rs.getDate("fecha_prestamo").toString());
                        m.put("fecha_devolucion", rs.getDate("fecha_devolucion_pactada").toString());
                        m.put("estado", rs.getString("estado"));
                        lista.add(m);
                    }
                }
            } catch (SQLException ex) {
                res.status(500);
                return gson.toJson(Map.of("error", ex.getMessage()));
            }
            return gson.toJson(lista);
        });

        // GET /ping
        get("/ping", (req, res) -> gson.toJson(Map.of("pong", true, "servidor", "Biblioteca 1.0")));

        System.out.println("╔═════════════════════════════════════════════════════╗");
        System.out.println("║  ✓ Servidor Biblioteca Backend iniciado             ║");
        System.out.println("║  Puerto: 4567                                       ║");
        System.out.println("║  GET  /books                                        ║");
        System.out.println("║  POST /login { username, password }                 ║");
        System.out.println("║  POST /reserve { usuario_id, libro_id }             ║");
        System.out.println("║  GET  /mis-prestamos/:usuario_id                    ║");
        System.out.println("║  GET  /ping                                         ║");
        System.out.println("╚═════════════════════════════════════════════════════╝");
    }
}

