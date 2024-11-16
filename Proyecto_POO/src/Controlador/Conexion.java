/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package Controlador;
import Vista.Login;
import java.sql.Connection;
import java.sql.Statement;
import java.sql.ResultSet;
import java.sql.DriverManager;
import java.sql.SQLException;
import javax.swing.JOptionPane;
/**
 *
 * @author Enrrique
 */
public class Conexion {
    public static void main(String[] args) {
                // URL de conexión a la base de datos
        String url = "jdbc:sqlserver://localhost:1433;databaseName=proyecto;encrypt=false;trustServerCertificate=true;";
        String user = "JUAN";
        String password = "75496525";

        Connection connection = null;
        Statement st = null;
        ResultSet res = null;

        try {
            // Establecer la conexión
            connection = DriverManager.getConnection(url, user, password);
            System.out.println("Conexion exitosa a la base de datos");
            JOptionPane.showMessageDialog(null, "Conectado");
            
            Login login = new Login();
            login.setVisible(true);
            
            
            /*// Statement para ejecutar la consulta
            st = connection.createStatement();
            String consulta = "SELECT idCategoria, nombreCategoria, descripcion FROM Categoria";
            
            res = st.executeQuery(consulta);
            
            while (res.next()) {
                String id = res.getString("idCategoria");
                String nombre = res.getString("nombreCategoria");
                String desc = res.getString("descripcion");
                System.out.println(id+" "+nombre + " " + desc);
            }
            */

        } catch (SQLException e) {
            System.out.println("Error de conexión: " + e.getMessage());
        } finally {
            // Cerrar los recursos
            try {
                /*if (res != null) {
                    res.close();
                }
                if (st != null) {
                    st.close();
                }*/
                if (connection != null) {
                    connection.close();
                }
            } catch (SQLException ex) {
                System.out.println("Error al cerrar los recursos: " + ex.getMessage());
            }
        }
    }
}
