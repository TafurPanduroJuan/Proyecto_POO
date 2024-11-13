/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package Modelo;

/**
 *
 * @author Diego_oc
 */
public class Categoria {
    private String ID_Categoria;
    private String NombreCategoria;
    private String Descripcion;

    public Categoria() {
    }
    
    public void ListaProductos(){
        System.out.println("Listado de productos");
    }
    public void ActualizarProductos(){
        System.out.println("Se actualizaran los productos");
    }

    public String getID_Categoria() {
        return ID_Categoria;
    }

    public void setID_Categoria(String ID_Categoria) {
        this.ID_Categoria = ID_Categoria;
    }

    public String getNombreCategoria() {
        return NombreCategoria;
    }

    public void setNombreCategoria(String NombreCategoria) {
        this.NombreCategoria = NombreCategoria;
    }

    public String getDescripcion() {
        return Descripcion;
    }

    public void setDescripcion(String Descripcion) {
        this.Descripcion = Descripcion;
    }
    
}
