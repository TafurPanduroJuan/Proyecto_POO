/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package Modelo;

/**
 *
 * @author Diego_oc
 */
public class Usuario {
    private String Cod_Usuario;
    private String NombreUsuario;
    private String Email;
    private String edad;

    public Usuario() {
    }
    
    public void GenerarReporte(){
        System.out.println("Generando Reporte");
    }
    public void ConsultarReporte(){
        System.out.println("Consultar Reporte");
    }

    public String getCod_Usuario() {
        return Cod_Usuario;
    }

    public void setCod_Usuario(String Cod_Usuario) {
        this.Cod_Usuario = Cod_Usuario;
    }

    public String getNombreUsuario() {
        return NombreUsuario;
    }

    public void setNombreUsuario(String NombreUsuario) {
        this.NombreUsuario = NombreUsuario;
    }

    public String getEmail() {
        return Email;
    }

    public void setEmail(String Email) {
        this.Email = Email;
    }

    public String getEdad() {
        return edad;
    }

    public void setEdad(String edad) {
        this.edad = edad;
    }
    
}

