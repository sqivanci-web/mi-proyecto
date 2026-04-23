package models;

public class Reserva {
    private int idReserva;
    private int idUsuario; 
    private String fecha;
    private String hora;
    private int personas;
    private String estado; 

    public Reserva() {}

    // Getters y Setters
    
    public int getIdReserva() { return idReserva; }
    public void setIdReserva(int idReserva) { this.idReserva = idReserva; }

    public int getIdUsuario() { return idUsuario; }
    public void setIdUsuario(int idUsuario) { this.idUsuario = idUsuario; }

    public String getFecha() { return fecha; }
    public void setFecha(String fecha) { this.fecha = fecha; }

    public String getHora() { return hora; }
    public void setHora(String hora) { this.hora = hora; }

    public int getPersonas() { return personas; }
    public void setPersonas(int personas) { this.personas = personas; }

    public String getEstado() { return estado; }
    public void setEstado(String estado) { this.estado = estado; }
}