<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Cambiar contraseña</title>
  <style>
    /* Estilos generales de la página y del cuerpo */
    * { box-sizing: border-box; margin: 0; padding: 0; font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; }
    body {
      background: linear-gradient(135deg, #ff9a9e, #fad0c4, #fbc2eb, #a1c4fd, #c2e9fb);
      background-size: 500% 500%;
      animation: moverFondo 12s ease infinite;
      color: #333;
      min-height: 100vh;
      display: flex;
      justify-content: center;
      align-items: center;
      flex-direction: column;
    }

    @keyframes moverFondo {
      0% { background-position:0% 50%; }
      50% { background-position:100% 50%; }
      100% { background-position:0% 50%; }
    }

    /* Contenedor principal de formulario */
    .main-container {
      background: #f0d2d2;
      border-radius: 12px;
      display: flex;
      width: 400px;
      max-width: 95%;
      box-shadow: 0 8px 24px rgba(0,0,0,0.15);
      overflow: hidden;
      flex-direction: column;
      padding: 40px 30px;
    }

    .main-container h1 {
      font-family: 'Brush Script MT', cursive;
      font-size: 42px;
      color: #eb95a9;
      text-align: center;
      margin-bottom: 25px;
    }

    .input-box { margin-bottom: 15px; }
    .input-box input {
      width: 100%;
      padding: 12px;
      border: 1px solid #bb404034;
      border-radius: 8px;
      font-size: 14px;
    }

    .submit-button {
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

    .submit-button:hover { background-color: #e2d6e2; }

    /* Barra de navegación fija */
    nav {
      width: 100%;
      background-color: rgba(255, 255, 255, 0.9);
      box-shadow: 0 2px 6px rgba(0,0,0,0.1);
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

    nav a { text-decoration: none; color: #d695d8; cursor: pointer; transition: color 0.3s ease; }
    nav a:hover { color: #fff; background-color: #ffaca5; padding: 0.5rem 1.2rem; border-radius: 20px; box-shadow: 0 4px 10px rgba(255,111,97,0.3); }

    @media (max-width: 768px) { .main-container { width: 90%; } nav { justify-content: center; } }
  </style>
</head>
<body>
  <!-- Navegación superior -->
  <nav>
    <a href="<%= request.getContextPath() %>/vistas/index.jsp">Inicio</a>
  </nav>

  <%
    // Recupera los datos del usuario que envió el servlet
    String dni = (String) request.getAttribute("dni");
    String usuario = (String) request.getAttribute("usuario");
    String contrasena = (String) request.getAttribute("contraseña"); 
  %>

  <div class="main-container">
    <h1>Cambiar contraseña</h1>

    <% if (usuario != null) { %>
      <!-- Muestra la información del usuario -->
      <p><strong>DNI:</strong> <%= dni %></p>
      <p><strong>Usuario:</strong> <%= usuario %></p>
      <p><strong>Contraseña actual:</strong> <%= contrasena %></p>
    <% } else { %>
      <!-- Mensaje si no se encontraron datos -->
      <p style="color:red; text-align:center;">No se encontraron datos del usuario.</p>
    <% } %>
  

    <form action="${pageContext.request.contextPath}/Modificacion" method="post">
    
      <input type="hidden" name="dni" value="<%= dni %>">

      <div class="input-box">
        <input type="password" name="nuevaContrasena"  required />
      </div>
      <button type="submit" class="submit-button">Actualizar contraseña</button>
    </form>
    
  </div>
</body>
</html>
