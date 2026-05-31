const loginForm = document.getElementById('loginBiblioteca');
const loginContainer = document.querySelector('.loginCont');
const dashboard = document.getElementById('dashboard');
const searchInput = document.getElementById('search-input');
const booksContainer = document.getElementById('books-container');

const API_URL = 'http://localhost:4567';
let inventarioLibros = [];
let usuarioActual = { usuario_id: 0, nombre: '' };

// Cargar libros desde el backend
function loadBooksFromServer() {
    fetch(`${API_URL}/books`)
        .then(res => {
            if (!res.ok) throw new Error('Error cargando libros');
            return res.json();
        })
        .then(data => {
            if (Array.isArray(data)) {
                inventarioLibros = data.map(b => ({
                    libro_id: b.libro_id,
                    titulo: b.titulo,
                    autor: b.nombre_autor,
                    categoria: b.editorial || 'Edición',
                    ejemplares_disponibles: b.ejemplares_disponibles,
                    anio_publicacion: b.anio_publicacion
                }));
                mostrarLibros(inventarioLibros);
                console.log(`✓ ${inventarioLibros.length} libros cargados desde el servidor`);
            }
        })
        .catch(err => {
            console.error('✗ Error al cargar libros:', err);
            booksContainer.innerHTML = '<p style="grid-column: 1 / -1; text-align: center; color: red;">Error al conectar con el servidor. Asegúrate de que BibliotecaServer esté ejecutándose en puerto 4567.</p>';
        });
}

function mostrarLibros(libros) {
    booksContainer.innerHTML = '';

    if (libros.length === 0) {
        booksContainer.innerHTML = '<p style="grid-column: 1 / -1; text-align: center; color: #666;">No se encontraron libros con esa búsqueda.</p>';
        return;
    }

    libros.forEach(libro => {
        const tarjeta = document.createElement('div');
        tarjeta.className = 'book-card';
        
        const estadoDisponible = libro.ejemplares_disponibles > 0 ? 'Disponible' : 'Agotado';
        const colorEstado = libro.ejemplares_disponibles > 0 ? '#27ae60' : '#e74c3c';

        tarjeta.innerHTML = `
            <div>
                <h3>${libro.titulo}</h3>
                <p><strong>Autor:</strong> ${libro.autor}</p>
                <p><em>${libro.categoria}</em></p>
                <p style="font-size: 0.85em; color: ${colorEstado}; font-weight: bold;">
                    Ejemplares: ${libro.ejemplares_disponibles}
                </p>
            </div>
            <button class="btn-reservar" ${libro.ejemplares_disponibles <= 0 ? 'disabled' : ''} style="${libro.ejemplares_disponibles <= 0 ? 'opacity: 0.6; cursor: not-allowed;' : ''}">
                ${libro.ejemplares_disponibles > 0 ? 'Reservar Libro' : 'No Disponible'}
            </button>
        `;

        const btnReservar = tarjeta.querySelector('.btn-reservar');
        btnReservar.addEventListener('click', () => reservarLibro(libro.libro_id, libro.titulo));

        booksContainer.appendChild(tarjeta);
    });
}

function reservarLibro(libroId, titulo) {
    if (!usuarioActual.nombre || usuarioActual.nombre === '') {
        alert('Por favor inicia sesión primero');
        return;
    }

    fetch(`${API_URL}/reserve`, {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify({
            usuario_id: usuarioActual.usuario_id,
            libro_id: libroId
        })
    })
    .then(res => res.json())
    .then(resp => {
        if (resp.ok) {
            alert(`✓ Reserva realizada: "${titulo}"\n\nFecha de devolución: ${resp.devolucion}`);
            loadBooksFromServer(); // Recargar lista de libros
        } else {
            alert(`✗ Error: ${resp.message || resp.error}`);
        }
    })
    .catch(err => {
        console.error('Error al reservar:', err);
        alert('Error al conectar con el servidor');
    });
}

searchInput.addEventListener('keyup', function(evento) {
    const textoBusqueda = evento.target.value.toLowerCase();

    const librosFiltrados = inventarioLibros.filter(libro => {
        const tituloCoincide = libro.titulo.toLowerCase().includes(textoBusqueda);
        const autorCoincide = libro.autor.toLowerCase().includes(textoBusqueda);
        
        return tituloCoincide || autorCoincide;
    });

    mostrarLibros(librosFiltrados);
});

loginForm.addEventListener('submit', function(evento) {
    evento.preventDefault(); 

    const username = document.getElementById('username').value;
    const password = document.getElementById('password').value;

    // Intentar login en el backend
    fetch(`${API_URL}/login`, {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify({ username, password })
    })
    .then(res => res.json())
    .then(resp => {
        if (resp.ok) {
            // Login exitoso
            usuarioActual = {
                usuario_id: resp.usuario_id,
                nombre: resp.nombre
            };

            // Mostrar dashboard
            loginContainer.style.display = 'none';
            dashboard.style.display = 'block';
            document.querySelector('.dashboard-header h2').textContent = `Biblioteca - Bienvenido ${resp.nombre}`;

            // Limpiar form y cargar libros
            loginForm.reset();
            loadBooksFromServer();
            console.log(`✓ Login exitoso: ${resp.nombre}`);
        } else {
            alert(`✗ ${resp.message || 'Usuario o contraseña incorrectos'}`);
        }
    })
    .catch(err => {
        console.error('Error en login:', err);
        alert('✗ Error conectando con el servidor (¿está BibliotecaServer en ejecución?)');
    });
});

const logoutBtn = document.getElementById('logout-btn');
if (logoutBtn) {
    logoutBtn.addEventListener('click', function() {
        usuarioActual = { usuario_id: 0, nombre: '' };
        inventarioLibros = [];
        dashboard.style.display = 'none';
        loginContainer.style.display = 'flex';
        document.querySelector('.dashboard-header h2').textContent = 'Biblioteca Índice';
        console.log('✓ Sesión cerrada');
    });
}