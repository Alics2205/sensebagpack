<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="es">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>SenseBagPack</title>

  <link href="https://fonts.googleapis.com/css2?family=Potta+One&family=Pacifico&family=Poppins:wght@300;400;600;700&display=swap" rel="stylesheet" />
  <style>
  
    * {
      margin: 0;
      padding: 0;
      box-sizing: border-box;
      font-family: "Poppins", sans-serif;
    }
    body {
      background: linear-gradient(135deg, #ff9a9e, #fad0c4, #fbc2eb, #a1c4fd, #c2e9fb);
      background-size: 500% 500%;
      animation: moverFondo 12s ease infinite;
      color: #333;
      line-height: 1.7;
    }
    @keyframes moverFondo {
      0% { background-position: 0% 50%; }
      50% { background-position: 100% 50%; }
      100% { background-position: 0% 50%; }
    }
    header {
      background-color: rgba(255, 255, 255, 0.75);
      backdrop-filter: blur(14px);
      display: flex;
      justify-content: space-between;
      align-items: center;
      padding: 1.5rem 4rem;
      box-shadow: 0 6px 20px rgba(0,0,0,0.1);
      position: sticky;
      top: 0;
      z-index: 1000;
    }
    .logo-container {
      display: flex;
      align-items: center;
      gap: 15px;
    }
    .logo-container img {
      height: 80px;
      width: auto;
      transition: transform 0.3s ease;
    }
    .logo-container img:hover {
      transform: scale(1.08);
    }
    .logo-text {
      font-family: 'Potta One', cursive;
      font-size: 2rem;
      color: #b84c65;
      letter-spacing: 1px;
    }
    nav a {
      margin-left: 2rem;
      text-decoration: none;
      color: #333;
      font-weight: 600;
      font-size: 1.1rem;
      letter-spacing: 0.5px;
      transition: all 0.3s;
    }
    nav a:hover {
      color: #fff;
      background-color: #ff6f61;
      padding: 0.5rem 1.2rem;
      border-radius: 20px;
      box-shadow: 0 4px 10px rgba(255, 111, 97, 0.3);
    }
    section {
      padding: 6rem 2rem;
      text-align: center;
    }
    section:nth-child(even) {
      background-color: rgba(255, 255, 255, 0.5);
    }
    h2 {
      font-size: 2.4rem;
      margin-bottom: 1.2rem;
      color: #222;
      font-weight: 700;
    }
    p {
      max-width: 750px;
      margin: 0 auto;
      font-size: 1.15rem;
      color: #444;
    }
    .btn {
      display: inline-block;
      margin-top: 1.8rem;
      background-color: #ff6f61;
      color: #fff;
      padding: 0.9rem 1.8rem;
      border-radius: 30px;
      text-decoration: none;
      font-weight: 600;
      font-size: 1rem;
      letter-spacing: 0.5px;
      box-shadow: 0 4px 10px rgba(255, 111, 97, 0.4);
      transition: 0.3s;
    }
    .btn:hover {
      background-color: #fff;
      color: #ff6f61;
      box-shadow: 0 0 15px rgba(255, 111, 97, 0.6);
      transform: scale(1.07);
    }
    footer {
      background-color: rgba(0, 0, 0, 0.7);
      color: #fff;
      text-align: center;
      padding: 1.5rem;
      font-size: 0.95rem;
      letter-spacing: 0.5px;
    }
    .icono-usuario {
      height: 35px;
      width: auto;
      vertical-align: middle;
      border-radius: 50%;
      transition: transform 0.3s ease, box-shadow 0.3s ease;
    }
    .icono-usuario:hover {
      transform: scale(1.15);
      box-shadow: 0 0 8px rgba(255, 111, 97, 0.4);
    }
</style>
</head>
<body>

  <!-- Encabezado del sitio: muestra el logo y el acceso al perfil del usuario -->
  <header>
    <div class="logo-container">
      <!-- Logo y nombre de la aplicación -->
      <img src="${pageContext.request.contextPath}/imagenes/logo-removebg-preview.png" alt="Logo del sistema" />
      <span class="logo-text">SenseBagPack</span>
    </div>

    <!-- Navegación principal: icono que lleva a la página del usuario -->
    <nav>
      <a href="${pageContext.request.contextPath}/vistas/usuario.jsp">
        <img src="${pageContext.request.contextPath}/imagenes/logorosa.jpg" alt="Usuario" class="icono-usuario" />
      </a>
    </nav>
  </header>

  <!-- Sección de bienvenida: introduce el propósito del proyecto -->
  <section>
    <h2>Bienvenido a SenseBagPack</h2>
    <p>
      Un proyecto innovador que busca mejorar la movilidad y seguridad de las personas no videntes.  
      Combinamos tecnología, empatía y diseño inteligente en una mochila que detecta obstáculos y mantiene a las familias conectadas.
    </p>
    <a href="#" class="btn">Conocer más</a>
  </section>

  <!-- Sección informativa: explica cómo funciona el sistema -->
  <section>
    <h2>¿Cómo funciona?</h2>
    <p>
      SenseBagPack integra sensores ultrasónicos que identifican objetos cercanos y emiten señales de vibración para alertar al usuario.  
      Además, cuenta con una app que permite a los padres monitorear en tiempo real la ubicación del portador.
    </p>
    <a href="#" class="btn">Ver detalles</a>
  </section>

  <!-- Sección de registro: invita a nuevos usuarios a crear una cuenta -->
  <section>
    <h2>Registrate</h2>
    <p>
      Si todavía no sos parte de SenseBagPack, podés registrarte, crear una cuenta para configurar alertas, ver recorridos y conectar tu dispositivo.  
      La seguridad y tranquilidad, al alcance de un clic.
    </p>
    <a href="${pageContext.request.contextPath}/vistas/registro.jsp" class="btn">Ir al registro</a>
  </section>

  <!-- Pie de página: muestra los derechos y el año del proyecto -->
  <footer>
    © 2025 SenseBagPack — Innovación con propósito.
  </footer>

</body>
</html>
