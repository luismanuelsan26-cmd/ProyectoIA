<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    String usuario = (String) session.getAttribute("ia_user");
    Integer idUsuario = (Integer) session.getAttribute("ia_id");
    session.setMaxInactiveInterval(600);
    if (usuario == null) {
        response.sendRedirect("login.html");
     
    } else {
%>
<!DOCTYPE html>
<html lang="es">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>IA Responsable - Guía y Normativas</title>
  <link rel="stylesheet" href="bootstrap.min.css">
  <link rel="stylesheet" href="estilos.css">
</head>
<body oncontextmenu="return false;">
<!-- --------------------------------------------------------------------------------------------------------------------- -->
  <nav class="navbar navbar-expand-lg navbar-dark navbar-ia">
    <div class="container">
      <a class="navbar-brand fw-bold" href="principal.jsp">IA <span class="texto-naranja">RESPONSABLE</span></a>
      <div class="d-flex align-items-center gap-3">
        <a class="nav-link text-white" href="#aprendizaje">Aprendizaje</a>
        <a class="nav-link text-white" href="#tips">Tips</a>
        <a class="nav-link text-white" href="#normatividades">Normatividades</a>
        <span class="texto-naranja fw-bold">Hola, <%= usuario %></span>
       <a href="salir.jsp" class="btn btn-outline-warning btn-sm" onclick="return confirm('¿Seguro que quieres cerrar sesión?');">Salir</a>
      </div>
    </div>
  </nav>
<!-- ------------------------------------------------------------------------------------------------------------------------------ -->
  <header class="hero-ia text-center">
    <div class="container">
      <small class="text-uppercase fw-bold" style="color:#b8824e; letter-spacing:2px;">Plataforma Educativa</small>
      <h1 class="display-5 fw-bold mt-1">IA GENERATIVA Y AGÉNTICA</h1>
      <p class="lead text-light">Guía práctica para usar la IA, consejos de uso y normativas básicas</p>
      <a href="#acceso" class="btn btn-naranja">Aportar un Tip</a>
    </div>
  </header>
<!-- --------------------------------------------------------------------------------------------------------------------- -->
  <div id="buscador" class="container mt-4">

    <!-- Este es el buscador que voy a usar -->
    <form method="get" action="buscar.jsp" class="card p-3 shadow-sm mb-4">
      <div class="row g-2">
        <div class="col-md-7">
          <input type="text" name="q" class="form-control" placeholder="Buscar tema, tip o normativa...">
        </div>
        <div class="col-md-3">
          <select name="mod" class="form-select">
            <option value="todos">Todos los módulos</option>
            <option value="aprendizaje">Aprendizaje</option>
            <option value="tips">Tips</option>
            <option value="normatividades">Normatividades</option>
          </select>
        </div>
        <div class="col-md-2">
          <input type="submit" class="btn btn-naranja w-100" value="Buscar">
        </div>
      </div>
    </form>
<!-- --------------------------------------------------------------------------------------------------------------------- -->
    <section id="acceso" class="mb-5">
      <form class="card card-ia p-4 shadow-sm" method="post" action="guardar.jsp">
        <h4 class="mb-3">Publicar aporte como <span class="texto-naranja"><%= usuario %></span></h4>
        <input type="hidden" name="id_usuario" value="<%= idUsuario %>">
        <div class="row g-2">
          <div class="col-md-3">
            <input type="text" name="texto" class="form-control" placeholder="Título del tip *" required>
          </div>
          <div class="col-md-3">
            <select name="mensaje" class="form-select">
              <option value="tips">Tips</option>
              <option value="aprendizaje">Aprendizaje</option>
              <option value="normatividades">Normatividades</option>
            </select>
          </div>
          <div class="col-md-4">
            <input type="text" name="descripcion" class="form-control" placeholder="Consejo breve... *" maxlength="500" oninput="if(this.value.length>=500) alert('Este campo está limitado a 500 caracteres');" required>
          </div>
          <div class="col-md-2">
            <input type="submit" class="btn btn-naranja w-100" value="Publicar">
          </div>
        </div>
      </form>
    </section>
<!-- --------------------------------------------------------------------------------------------------------------------- Este apartado es para poner algunos aprendizajes nuevos para la gente -->
    <section id="aprendizaje" class="mt-4">
      <h3 class="text-center">Aprendizaje</h3>
      <div class="row g-3">
        <!-- tres consejos para iniciar -->
        <div class="col-md-4"><div class="card card-ia p-3 h-100"><h5>Fundamentos de IA</h5><p>Conceptos clave sobre modelos de lenguaje, generación de contenido y flujos básicos.</p></div></div>
        <div class="col-md-4"><div class="card card-ia p-3 h-100"><h5>Ingeniería de Prompts</h5><p>Cómo estructurar instrucciones claras, dar contexto y obtener respuestas más precisas.</p></div></div>
        <div class="col-md-4"><div class="card card-ia p-3 h-100"><h5>IA Agéntica y Flujos</h5><p>Uso de asistentes y agentes capaces de ejecutar tareas paso a paso con herramientas.</p></div></div>
      </div>
    </section>
<!-- --------------------------------------------------------------------------------------------------------------------- Este es mi apartado para los tops y ayudar a mas gente -->
    <section id="tips" class="mt-5">
      <h3 class="text-center fw-bold mb-3">TIPS Y CONSEJOS</h3>
      <div class="row g-3">
        <div class="col-md-4"><div class="card card-ia p-3 h-100"><h5>Itera y refina</h5><p>Ajusta tus indicaciones en pasos cortos en lugar de pedir todo en un solo mensaje.</p></div></div>
        <div class="col-md-4"><div class="card card-ia p-3 h-100"><h5>Verifica los datos</h5><p>Revisa siempre fechas, fuentes o resultados críticos para evitar alucinaciones.</p></div></div>
        <div class="col-md-4"><div class="card card-ia p-3 h-100"><h5>Define el formato</h5><p>Pide listas, tablas o ejemplos concretos según lo que necesites en cada momento.</p></div></div>
      </div>
    </section>
<!-- --------------------------------------------------------------------------------------------------------------------- Este es mi apartado de las Normatividades que se deben considerar -->
    <section id="normatividades" class="mt-5">
      <h3 class="text-center">Normativas</h3>
      <div class="row g-3">
        <div class="col-md-4">
          <div class="card card-ia p-3 h-100">
            <h5>Privacidad y datos</h5><p>No debes compartir contraseñas, los datos personales sensibles ni información confidencial, ni tuya, ni de los demas.</p>
          </div>
        </div>
        <div class="col-md-4">
          <div class="card card-ia p-3 h-100">
            <h5>Uso responsable y con respeto</h5><p>Respeta derechos de autor, políticas institucionales y declara el apoyo de IA cuando aplique.</p>
          </div>
        </div>
        <div class="col-md-4">
          <div class="card card-ia p-3 h-100">
            <h5>Seguridad y control</h5><p>Evalúa riesgos antes de automatizar decisiones o conectar sistemas externos.</p>
          </div>
        </div>
      </div>
    </section>

<!-- --------------------------------------------------------------------------------------------------------------------- -->
    
    <section class="mt-5 mb-4">
      <div class="card card-ia p-4 shadow-sm">
        <h5>Preguntas Frecuentes y Política de Privacidad</h5>
        <p class="mb-2"><strong>¿Quién puede publicar aportes?</strong> Cualquier usuario registrado puede iniciar sesión y compartir consejos o normativas en la comunidad.</p>
        <p class="mb-0"><strong>Política de Privacidad:</strong> Los datos proporcionados en el registro (nombre y correo electrónico) se utilizan únicamente para el control de acceso dentro de esta plataforma académica y no se comparten con terceros.</p>
      </div>
    </section>

<!-- --------------------------------------------------------------------------------------------------------------------- -->
  </div>

  <footer class="text-center">
    <div class="container">© 2026 Proyecto Final - IA Generativa y Agéntica</div>
  </footer>

</body>
</html>
<% } %>
