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

@WebServlet("/Leer")
public class Lectura extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String dni = request.getParameter("dni");

        if (dni == null || dni.isEmpty()) {
            request.setAttribute("error", "Debe ingresar un DNI válido");
            request.getRequestDispatcher("/vistas/errorDNI.jsp").forward(request, response);
            return;
        }

        try (Connection conexion = ConexionBD.obtenerConexion()) {

            String consulta = "SELECT * FROM usuariosr WHERE dni = ?";
            PreparedStatement consultas = conexion.prepareStatement(consulta);
            consultas.setString(1, dni);
            ResultSet res = consultas.executeQuery();

            if (res.next()) {
                // Guardamos los datos en atributos
                request.setAttribute("dni", res.getString("dni"));
                request.setAttribute("usuario", res.getString("usuario"));
                request.setAttribute("contraseña", res.getString("contraseña"));
                
                System.out.println( res.getString("dni"));
                System.out.println(res.getString("usuario"));
                System.out.println( res.getString("contraseña"));
                // (agregá los campos que quieras usar)

                //                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                         En lugar de sendRedirect, usamos forward
                request.getRequestDispatcher("/vistas/cambiarContrasena.jsp").forward(request, response);

            } else {
                // DNI no existe
                request.setAttribute("error", "DNI no registrado");
                request.getRequestDispatcher("/vistas/errorDNI.jsp").forward(request, response);

            }

        } catch (SQLException e) {
            e.printStackTrace();
            request.setAttribute("error", "Error en la base de datos");
            request.getRequestDispatcher("/vistas/errorDNI.jsp").forward(request, response);
        }
    }
}
