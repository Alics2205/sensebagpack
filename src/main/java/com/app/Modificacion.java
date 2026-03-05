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

/**
 * Servlet implementation class Modificacion
 */
@WebServlet("/Modificacion")
public class Modificacion extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
    	 String dni = request.getParameter("dni");
         String nuevaContrasena = request.getParameter("nuevaContrasena");

         System.out.println("entro al servlet Modificacion(cambiar contraseña) ");
         System.out.println("DNI: "+ dni);
         System.out.println("Nueva contraseña: " +nuevaContrasena);

         // valido
         if (dni == null || dni.isEmpty() ||
             nuevaContrasena == null || nuevaContrasena.isEmpty()) {

             request.setAttribute("error", "Debe ingresar una nueva contraseña.");
             request.getRequestDispatcher("/vistas/cambiarContrasena.jsp").forward(request, response);
             return;
         }

        try (Connection conexion = ConexionBD.obtenerConexion()) {

            //  Verifica si el DNI ya existe en la tabla
            String consultaD = "SELECT * FROM usuariosr WHERE dni = ?";
            PreparedStatement consultaDN = conexion.prepareStatement(consultaD);
            consultaDN.setString(1, dni);
            ResultSet resultado = consultaDN.executeQuery();

            if (resultado.next()) {
            	
            	String sql = "UPDATE usuariosr SET contraseña = ? WHERE dni = ?";
                PreparedStatement cambio = conexion.prepareStatement(sql);
                cambio.setString(1, nuevaContrasena);
                cambio.setString(2, dni);

                int filas = cambio.executeUpdate();

                if (filas > 0) {
                    System.out.println("Contraseña actualizada correctamente.");

                    response.sendRedirect(request.getContextPath() + "/vistas/usuario.jsp");
                } else {
                    request.setAttribute("error", "No se pudo actualizar la contraseña.");
                    request.getRequestDispatcher("/vistas/cambiarContrasena.jsp").forward(request, response);
                }
                
            } else {
                // Si no existe, inserta un nuevo registro en la base
            	 request.setAttribute("error", "DNI no encontrado en el sistema.");
                 request.getRequestDispatcher("/vistas/olvidocontrasena.jsp").forward(request, response);
            }

        } catch (SQLException e) {
            //  Manejo de errores de SQL
            System.err.println("❌ Error SQL: " + e.getMessage());
            e.printStackTrace();
            response.getWriter().println("<h3>Error SQL: " + e.getMessage() + "</h3>");
        }
     
        		 }
      }  		 
