/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package Controlador;
import Vista.menuPrincipal;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.CallableStatement;
import java.sql.SQLException;
import javax.swing.JOptionPane;
import java.sql.ResultSet;
/**
 *
 * @author Enrrique
 */
public class CCuentas {
    public void validarCuentas(String usuario, String contra){
        CConexion con = new CConexion();
        Connection connec = con.crearConexion();
        PreparedStatement st = null;
        ResultSet res = null;
        
        String consulta = "SELECT * FROM Usuario WHERE nombre = ? AND contrasena = ?";
        try{
            if (connec == null) {
                JOptionPane.showMessageDialog(null, "No se pudo establecer la conexión");
                return; 
            }

            st = connec.prepareStatement(consulta);
            
            
            st.setString(1, usuario);  // Primer parámetro (nombre)
            st.setString(2, contra);    // Segundo parámetro (contraseña)

          
            res = st.executeQuery();
            
            if(res.next()){
                JOptionPane.showMessageDialog(null, "Bienvenido, "+usuario);
                
                int idAlerta = registrarAlertaDB("Inicio de sesión", "Activo");
                
                menuPrincipal menu = new menuPrincipal();
                menu.setVisible(true);
            }else{
                JOptionPane.showMessageDialog(null, "Usuario / Contraseña incrorrectos");
                
            }
        }catch(SQLException e){
            JOptionPane.showMessageDialog(null, "Error al validar" + e.getMessage());
            
        } finally{
            try{
                if (res != null) res.close();
                if (st != null) st.close();
                if (connec != null) connec.close();
            } catch(SQLException e){
                e.printStackTrace();
            }

        }

        

    }
    private int registrarAlertaDB(String tipoAlerta, String estado) {
    CConexion con = new CConexion();
    Connection connec = con.crearConexion();
    CallableStatement cs = null;
    int idAlerta = -1;

    try {
        String procedimiento = "{CALL RegistrarAlerta(?, ?, ?, ?)}";
        cs = connec.prepareCall(procedimiento);
        cs.setString(1, tipoAlerta);
        cs.setTimestamp(2, new java.sql.Timestamp(System.currentTimeMillis())); // Fecha actual
        cs.setString(3, estado);
        cs.registerOutParameter(4, java.sql.Types.INTEGER); 

        cs.execute();
        idAlerta = cs.getInt(4); 
    } catch (SQLException e) {
        JOptionPane.showMessageDialog(null, "Error al registrar alerta: " + e.getMessage());
    } finally {
        try {
            if (cs != null) cs.close();
            if (connec != null) connec.close();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }
    return idAlerta;
}

}
