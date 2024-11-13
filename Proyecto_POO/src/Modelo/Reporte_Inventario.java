/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package Modelo;

/**
 *
 * @author Diego_oc
 */
public class Reporte_Inventario extends Item implements IReporte{
    private String ID_Reporte;
    private String FechaReporte;
    private int TotalProductos;
    private double ValorTotal;

    public Reporte_Inventario() {
    }
    public void CalcularInventario(){
        System.out.println("Se calcula datos de inventario");
    }

    public String getID_Reporte() {
        return ID_Reporte;
    }

    public void setID_Reporte(String ID_Reporte) {
        this.ID_Reporte = ID_Reporte;
    }

    public String getFechaReporte() {
        return FechaReporte;
    }

    public void setFechaReporte(String FechaReporte) {
        this.FechaReporte = FechaReporte;
    }

    public int getTotalProductos() {
        return TotalProductos;
    }

    public void setTotalProductos(int TotalProductos) {
        this.TotalProductos = TotalProductos;
    }

    public double getValorTotal() {
        return ValorTotal;
    }

    public void setValorTotal(double ValorTotal) {
        this.ValorTotal = ValorTotal;
    }

    @Override
    void ActualizarInventario() {
        System.out.println("Se actualizaran los datos del inventario");
    }

    @Override
    void Detalles() {
        System.out.println("Se mostraran los detalles del invetario");
    }

    @Override
    public void generar_Reporte() {
        System.out.println("Se genero un Reporte");
    }

    @Override
    public void Exportar_Reporte() {
        System.out.println("Se esta exportando el Reporte");
    }
    
}

