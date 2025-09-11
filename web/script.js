document.addEventListener('DOMContentLoaded', function() {
    const loginForm = document.getElementById('login');
    const welcomeMessage = document.getElementById('welcome-message');
    const welcomeText = document.getElementById('welcome-text');
    const errorMessage = document.getElementById('error-message');
    const logoutButton = document.getElementById('logout');
    const loginContainer = document.getElementById('login-form');

    loginForm.addEventListener('submit', async function(e) {
        e.preventDefault();
        
        const username = document.getElementById('username').value;
        const password = document.getElementById('password').value;
        
        try {
            const response = await fetch('http://localhost:8082/login', {
                method: 'POST',
                headers: {
                    'Content-Type': 'application/json',
                },
                body: JSON.stringify({ username, password })
            });
            
            if (response.ok) {
                const user = await response.json();
                // Hide login form and show welcome message
                loginContainer.style.display = 'none';
                welcomeText.textContent = `Hola ${user.name} eres ${user.role}`;
                welcomeMessage.style.display = 'block';
                errorMessage.textContent = '';
            } else {
                const errorText = await response.text();
                errorMessage.textContent = errorText || 'Credenciales inválidas';
            }
        } catch (error) {
            errorMessage.textContent = 'Error de conexión con el servidor';
        }
    });
    
    logoutButton.addEventListener('click', function() {
        // Hide welcome message and show login form
        welcomeMessage.style.display = 'none';
        loginContainer.style.display = 'block';
        // Clear form
        loginForm.reset();
    });
});