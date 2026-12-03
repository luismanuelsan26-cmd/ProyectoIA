<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@include file="conexion.jsp"%>
<%
    String q = request.getParameter("q") != null ? request.getParameter("q").trim() : "";
    String mod = request.getParameter("mod") != null ? request.getParameter("mod") : "todos";
    String rutaInicio = (session.getAttribute("ia_user") !=null) ? "principal.jsp" : "index.html";
%>
<!DOCTYPE html>
<html lang="es">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Resultados - IA Responsable</title>
  <link href="https://jsdelivr.net" rel="stylesheet">
  <link rel="stylesheet" href="estilos.css">
</head>
<body>

  <nav class="navbar navbar-expand-lg navbar-dark navbar-ia">
    <div class="container">
      <a class="navbar-brand fw-bold" href="<%= rutaInicio %>">IA <span class="texto-naranja">Responsable</span></a>
      <div class="d-flex align-items-center gap-3">
        <a href="<%= rutaInicio %>" class="btn btn-naranja btn-sm">← Volver al Inicio</a>
      </div>
    </div>
  </nav>

  <div id="buscador" class="container mt-4">
    <form method="get" action="buscar.jsp" class="card p-3 shadow-sm mb-4">
      <div class="row g-2">
        <div class="col-md-7">
          <input type="text" name="q" class="form-control" placeholder="Buscar tema, tip o normativa..." value="<%= q %>">
        </div>
        <div class="col-md-3">
          <select name="mod" class="form-select">
            <option value="todos" <%= "todos".equals(mod) ? "selected" : "" %>>Todos los módulos</option>
            <option value="aprendizaje" <%= "aprendizaje".equals(mod) ? "selected" : "" %>>Aprendizaje</option>
            <option value="tips" <%= "tips".equals(mod) ? "selected" : "" %>>Tips</option>
            <option value="normatividades" <%= "normatividades".equals(mod) ? "selected" : "" %>>Normatividades</option>
          </select>
        </div>
        <div class="col-md-2">
          <input type="submit" class="btn btn-naranja w-100" value="Buscar">
        </div>
      </div>
    </form>

    <h4 class="mb-3">Resultados encontrados</h4>
    <div class="row g-3">
      <%
        String sql = "SELECT i.texto, i.mensaje, i.descripcion, IFNULL(u.usuario, 'Sistema') AS autor FROM instrucciones i LEFT JOIN usuarios u ON i.id_usuario = u.id_usuario WHERE (i.texto LIKE ? OR i.descripcion LIKE ?)";
        if (!"todos".equals(mod)) sql += " AND i.mensaje = ?";
        PreparedStatement st = cn.prepareStatement(sql);
        st.setString(1, "%" + q + "%");
        st.setString(2, "%" + q + "%");
        if (!"todos".equals(mod)) st.setString(3, mod);
        ResultSet rs = st.executeQuery();
        boolean hay = false;
        while (rs.next()) {
          hay = true;
      %>
        <div class="col-md-4">
          <div class="card card-ia p-3 h-100">
            <h5><%= rs.getString("texto") %></h5>
            <p><%= rs.getString("descripcion") %></p>
            <small class="text-muted">Módulo: <b><%= rs.getString("mensaje") %></b> | Autor: <b><%= rs.getString("autor") %></b></small>
          </div>
        </div>
      <% } if (!hay) { %>
        <div class="col-12"><div class="alert alert-warning">Sin resultados para tu búsqueda.</div></div>
      <% } %>
    </div>
  </div>

  <footer class="text-center">
    <div class="container">© 2026 Proyecto Final - IA Generativa y Agéntica</div>
  </footer>

</body>
</html>
