package com.app;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

@WebServlet("/Alta") // Ruta para acceder al servlet (desde el formulario)
public class Alta extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String usuario = request.getParameter("usuario");
        String contraseña = request.getParameter("contraseña");
        String dni = request.getParameter("dni");

        System.out.println("Entró al servlet Alta");
        System.out.println("Usuario: " + usuario);
        System.out.println("Contraseña: " + contraseña);
        System.out.println("DNI: " + dni);

        if (usuario == null || contraseña == null || dni == null ||
            usuario.isEmpty() || contraseña.isEmpty() || dni.isEmpty()) {
            // Si hay algún campo vacío, no hace nada (podrías redirigir a una página de error)
            return;
        }
        
        //Controlar DNI (digitos y negatividad)
        // Controlar cantidad caracteres contraseña
        // Agregar contraseña repetida,  y validarla con la ingresada

        try (Connection conexion = ConexionBD.obtenerConexion()) {

            String consultaDNI = "SELECT * FROM usuariosr WHERE dni = ?";
            PreparedStatement consulta = conexion.prepareStatement(consultaDNI);
            consulta.setString(1, dni);
            ResultSet resultado = consulta.executeQuery();

            if (resultado.next()) {
                System.out.println("El usuario con DNI " + dni + " ya existe.");
                response.sendRedirect("vistas/usuario.jsp"); // Redirige a otra página
            } else {
                String insertarUsuario = "INSERT INTO usuariosr (usuario, contraseña, dni) VALUES (?, ?, ?)";
                PreparedStatement insertar = conexion.prepareStatement(insertarUsuario);
                insertar.setString(1, usuario);
                insertar.setString(2, contraseña);
                insertar.setString(3, dni);

                int filas = insertar.executeUpdate(); // Ejecuta el INSERT
                System.out.println("✅ Filas insertadas: " + filas);

                // Si se insertó correctamente, redirige al usuario.jsp
                if (filas > 0) {
                    response.sendRedirect("vistas/usuario.jsp");
                } else {
                    // Si no se insertó, muestra un mensaje de error
                    response.getWriter().println(" No se pudo registrar el usuario.");
                }
            }

        } catch (SQLException e) {
            //  Manejo de errores de SQL
            System.err.println("❌ Error SQL: " + e.getMessage());
            e.printStackTrace();
            response.getWriter().println("<h3>Error SQL: " + e.getMessage() + "</h3>");
        }
    }
}
