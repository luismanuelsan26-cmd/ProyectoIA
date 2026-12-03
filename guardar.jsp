<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page language="java" import="java.sql.*" %>
<%
    request.setCharacterEncoding("UTF-8");
    String t = request.getParameter("texto");
    String m = request.getParameter("mensaje");
    String d = request.getParameter("descripcion");
    String idU = request.getParameter("id_usuario");

    try {
        Class.forName("com.mysql.jdbc.Driver");
        Connection cn = DriverManager.getConnection("jdbc:mysql://localhost/ia_responsable", "root", "");
        PreparedStatement st = cn.prepareStatement("INSERT INTO instrucciones (texto, mensaje, descripcion, id_usuario) VALUES (?, ?, ?, ?)");
        st.setString(1, t);
        st.setString(2, m);
        st.setString(3, d);
        if (idU != null && !idU.isEmpty()) st.setInt(4, Integer.parseInt(idU));
        else st.setNull(4, java.sql.Types.INTEGER);
        st.executeUpdate();
        response.sendRedirect("principal.jsp");
    } catch (Exception e) {
        response.sendRedirect("error.html");
    }
%>
