const loginForm = document.getElementById('loginBiblioteca');
const loginContainer = document.querySelector('.loginCont');
const dashboard = document.getElementById('dashboard');
const searchInput = document.getElementById('search-input');
const booksContainer = document.getElementById('books-container');

const inventarioLibros = [
    { titulo: "Álgebra Lineal y sus Aplicaciones", autor: "David C. Lay", categoria: "Matemáticas" },
    { titulo: "Probabilidad y Estadística", autor: "Walpole", categoria: "Matemáticas" },
    { titulo: "Redes de Computadoras", autor: "Andrew S. Tanenbaum", categoria: "Tecnología" },
    { titulo: "Desarrollo Web FullStack", autor: "John Doe", categoria: "Programación" },
    { titulo: "Cien años de soledad", autor: "Gabriel García Márquez", categoria: "Literatura" },
    { titulo: "Aprende React desde Cero", autor: "Goku", categoria: "Programación" },
    { titulo: "Don Quijote de la Mancha", autor: "Miguel de Cervantes", categoria: "Literatura" },
    { titulo: "Fundamentos de Bases de Datos", autor: "Silberschatz", categoria: "Tecnología" },
    { titulo: "Redes de Computadoras", autor: "Andrew S. Tanenbaum", categoria: "Tecnología" },
    { titulo: "Desarrollo Web FullStack", autor: "John Doe", categoria: "Programación" },
    { titulo: "Cien años de soledad", autor: "Gabriel García Márquez", categoria: "Literatura" },
    { titulo: "Aprende React desde Cero", autor: "Goku", categoria: "Programación" },
    { titulo: "Don Quijote de la Mancha", autor: "Miguel de Cervantes", categoria: "Literatura" },
    { titulo: "Fundamentos de Bases de Datos", autor: "Silberschatz", categoria: "Tecnología" }
];

function mostrarLibros(libros) {
    booksContainer.innerHTML = '';

    if (libros.length === 0) {
        booksContainer.innerHTML = '<p style="grid-column: 1 / -1; text-align: center; color: #666;">No se encontraron libros con esa búsqueda.</p>';
        return;
    }

    libros.forEach(libro => {
        const tarjeta = document.createElement('div');
        tarjeta.className = 'book-card';
        
        tarjeta.innerHTML = `
            <div>
                <h3>${libro.titulo}</h3>
                <p><strong>Autor:</strong> ${libro.autor}</p>
                <p><em>${libro.categoria}</em></p>
            </div>
            <button class="btn-reservar">Reservar Libro</button>
        `;
        
        booksContainer.appendChild(tarjeta);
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

    if (username === 'admin' && password === '1234') {
        loginContainer.style.display = 'none';
        dashboard.style.display = 'block';
        
        loginForm.reset();
        
        mostrarLibros(inventarioLibros); 
    } else {
        alert('Usuario o contraseña incorrectos. Intenta con admin y 1234.');
    }
});

const logoutBtn = document.getElementById('logout-btn');
if (logoutBtn) {
    logoutBtn.addEventListener('click', function() {
        dashboard.style.display = 'none';
        loginContainer.style.display = 'flex';
    });
}