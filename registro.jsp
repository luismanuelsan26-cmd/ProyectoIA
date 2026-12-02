<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page language="java" import="java.sql.*" %>
<%
    request.setCharacterEncoding("UTF-8");
    String u = request.getParameter("usuario");
    String c = request.getParameter("correo");
    String p = request.getParameter("password");

    try {
        Class.forName("com.mysql.jdbc.Driver");
        Connection cn = DriverManager.getConnection("jdbc:mysql://localhost/ia_responsable", "root", "");
        PreparedStatement st = cn.prepareStatement("INSERT INTO usuarios (usuario, correo, password) VALUES (?, ?, ?)");
        st.setString(1, u);
        st.setString(2, c);
        st.setString(3, p);
        st.executeUpdate();
        response.sendRedirect("login.html");
    } catch (Exception e) {
        response.sendRedirect("error.html");
    }
%>
