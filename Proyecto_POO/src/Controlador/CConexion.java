/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package Controlador;

import Vista.Login;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import javax.swing.JOptionPane;

/**
 *
 * @author Enrrique
 */
public class CConexion {
    public Connection crearConexion(){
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
            System.out.println("Error de conexión: " + e.getMessage());
        } /*finally {
            // Cerrar los recursos
            try {
                if (connection != null) {
                    connection.close();
                }
            } catch (SQLException ex) {
                System.out.println("Error al cerrar los recursos: " + ex.getMessage());
            }*/
        return connection;
    }
}      
