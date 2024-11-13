/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package Modelo;

/**
 *
 * @author Diego_oc
 */
public class Producto extends Item {
    private String ID_Producto;
    private String Nombre;
    private String Fecha_Vencimiento;
    private int Cantidad;

    public Producto() {
    }
    public void Verificar_Cantidad(){
        System.out.println("Se verifica la cantidad");
    }
    public void Tipo_Producto(){
        System.out.println("Se verifica el tipo de producto");
    }

    public String getID_Producto() {
        return ID_Producto;
    }

    public void setID_Producto(String ID_Producto) {
        this.ID_Producto = ID_Producto;
    }

    public String getNombre() {
        return Nombre;
    }

    public void setNombre(String Nombre) {
        this.Nombre = Nombre;
    }

    public String getFecha_Vencimiento() {
        return Fecha_Vencimiento;
    }

    public void setFecha_Vencimiento(String Fecha_Vencimiento) {
        this.Fecha_Vencimiento = Fecha_Vencimiento;
    }

    public int getCantidad() {
        return Cantidad;
    }

    public void setCantidad(int Cantidad) {
        this.Cantidad = Cantidad;
    }

    @Override
    void ActualizarInventario() {
        System.out.println("Se actualizara el Inventario");
    }

    @Override
    void Detalles() {
        System.out.println("Detalles de producto");
    }
    
}

