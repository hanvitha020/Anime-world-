<%@ page import="java.sql.*" %>
<%
    String dbURL = "jdbc:mysql://localhost:3306/AnimeWorld"; 
    String dbUser  = "root";
    String dbPassword = "hani@12345"; 
    Connection conn = null;

    try {
        Class.forName("com.mysql.cj.jdbc.Driver");

        conn = DriverManager.getConnection(dbURL, dbUser , dbPassword);

        if (conn != null) {
            out.println("Connected to the database successfully!");
        }
    } catch (SQLException e) {
        out.println("SQL Exception: " + e.getMessage());
    } catch (ClassNotFoundException e) {
        out.println("Class Not Found Exception: " + e.getMessage());
    } finally {
        if (conn != null) {
            try {
                conn.close();
            } catch (SQLException e) {
                out.println("Error closing connection: " + e.getMessage());
            }
        }
    }
%>