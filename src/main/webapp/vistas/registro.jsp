<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="es">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1" />
  <title>Registro de Usuario</title>
  <style>
    * {
      box-sizing: border-box;
      margin: 0;
      padding: 0;
      font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
    }

    body {
      background: linear-gradient(135deg, #ff9a9e, #fad0c4, #fbc2eb, #a1c4fd, #c2e9fb);
      background-size: 500% 500%;
      animation: moverFondo 12s ease infinite;
      color: #333;
      line-height: 1.7;
      min-height: 100vh;
      display: flex;
      justify-content: center;
      align-items: center;
      flex-direction: column;
    }

    @keyframes moverFondo {
      0% { background-position: 0% 50%; }
      50% { background-position: 100% 50%; }
      100% { background-position: 0% 50%; }
    }

    nav {
      width: 100%;
      background-color: rgba(255, 255, 255, 0.9);
      box-shadow: 0 2px 6px rgba(0, 0, 0, 0.1);
      padding: 15px 30px;
      display: flex;
      justify-content: flex-start;
      gap: 20px;
      position: fixed;
      top: 0;
      left: 0;
      z-index: 100;
      align-items: center;
      font-weight: 600;
      font-size: 16px;
    }

    nav a {
      text-decoration: none;
      color: #be24c4;
      cursor: pointer;
      transition: color 0.3s ease;
    }

    nav a:hover {
      color: #fff;
      background-color: #af4d44;
      padding: 0.5rem 1.2rem;
      border-radius: 20px;
      box-shadow: 0 4px 10px rgba(255, 111, 97, 0.3);
    }

    .main-container {
      background: #f0d2d2;
      border-radius: 12px;
      display: flex;
      width: 900px;
      max-width: 95%;
      box-shadow: 0 8px 24px rgba(0, 0, 0, 0.15);
      overflow: hidden;
      margin-top: 80px;
    }

    .left-section {
      flex: 1;
      background-color: #f8a5a5;
      min-height: 500px;
      display: flex;
      justify-content: center;
      align-items: center;
    }

    .left-section img {
      width: 80%;
      max-width: 300px;
      height: auto;
    }

    .right-section {
      flex: 1;
      padding: 40px 30px;
      display: flex;
      flex-direction: column;
      justify-content: center;
    }

    .right-section h1 {
      font-family: 'Brush Script MT', cursive;
      font-size: 48px;
      color: #eb95a9;
      text-align: center;
      margin-bottom: 30px;
    }

    .input-box {
      margin-bottom: 15px;
    }

    .input-box label {
      font-weight: bold;
      color: #555;
      display: block;
      margin-bottom: 5px;
    }

    .input-box input {
      width: 100%;
      padding: 12px;
      border: 1px solid #bb404034;
      border-radius: 8px;
      font-size: 14px;
    }

    .login-button {
      width: 100%;
      padding: 12px;
      background-color: #f3a6d0;
      color: white;
      border: none;
      border-radius: 8px;
      font-size: 16px;
      margin-top: 10px;
      cursor: pointer;
      transition: background-color 0.3s ease;
    }

    .login-button:hover {
      background-color: #e2d6e2;
    }

    .register {
      text-align: center;
      font-size: 14px;
      margin-top: 25px;
    }

    .register a {
      color: #ca8bc2;
      text-decoration: none;
      font-weight: bold;
    }

    @media (max-width: 768px) {
      .main-container {
        flex-direction: column;
        height: auto;
      }
      .left-section {
        height: 250px;
      }
      nav {
        justify-content: center;
        gap: 15px;
      }
    }
  </style>
</head>
<body>

  <nav>
<a href="${pageContext.request.contextPath}/vistas/index.jsp">Inicio</a>
  </nav>

  <div class="main-container">
    <div class="left-section">
     <img src="${pageContext.request.contextPath}/imagenes/logo-removebg-preview.png" alt="Logo del sistema" />

    </div>

    <div class="right-section">
      <h1> Sense Bag Pack</h1>

      <!-- FORMULARIO DE REGISTRO -->
      <form action="${pageContext.request.contextPath}/Alta" method="post">
        <div class="input-box">
          <label>Usuario</label>
          <input type="text" name="usuario" required>
        </div>

        <div class="input-box">
          <label>Contraseña</label>
          <input type="password" name="contraseña"  required>
        </div>

        <div class="input-box">
          <label>DNI</label>
          <input type="text" name="dni"  required>
        </div>

        <button type="submit" class="login-button">Registrarse</button>
      </form>

      <div class="register">
           ¿Ya tenes cuenta?
        <a href="${pageContext.request.contextPath}/vistas/usuario.jsp">Iniciar sesión</a>
      </div>
    </div>
  </div>

</body>
</html>
