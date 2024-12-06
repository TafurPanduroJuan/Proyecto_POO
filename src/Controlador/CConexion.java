/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package Controlador;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;
import javax.swing.JOptionPane;

/**
 *
 * @author Enrrique
 */
public class CConexion {

    public Connection crearConexion() {
        //Configuración de la conexión a la base de datos.
        String url = "jdbc:sqlserver://localhost:1433;databaseName=proyecto;encrypt=false;trustServerCertificate=true;";
        String user = "JUAN";
        String password = "75496525";

        Connection connection = null;

        try {
            // Establecer la conexión
            connection = DriverManager.getConnection(url, user, password);
            System.out.println("Conexion exitosa a la base de datos");
            JOptionPane.showMessageDialog(null, "Conectado");

        } catch (SQLException e) {
            //Manejo de errores
            System.out.println("Error de conexión: " + e.getMessage());
        }
        return connection;
    }
}
