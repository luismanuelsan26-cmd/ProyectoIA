<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page language="java" import="java.sql.*" %>
<%
    String u = request.getParameter("usuario");
    String p = request.getParameter("password");

    try {
        Class.forName("com.mysql.jdbc.Driver");
        Connection cn = DriverManager.getConnection("jdbc:mysql://localhost/ia_responsable", "root", "");
        PreparedStatement st = cn.prepareStatement("SELECT id_usuario, usuario FROM usuarios WHERE (usuario=? OR correo=?) AND password=?");
        st.setString(1, u);
        st.setString(2, u);
        st.setString(3, p);
        ResultSet rs = st.executeQuery();

        if (rs.next()) {
           session.setAttribute("ia_user", rs.getString("usuario"));
session.setAttribute("ia_id", rs.getInt("id_usuario"));
response.sendRedirect("principal.jsp");
        } else {
            response.sendRedirect("login.html?error=1");
        }
    } catch (Exception e) {
        response.sendRedirect("error.html?error=1");
    }
%>
