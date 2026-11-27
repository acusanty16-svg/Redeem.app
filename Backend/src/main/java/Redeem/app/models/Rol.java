package Redeem.app.models;

public enum Rol {
    PASTOR_GENERAL("Pastor General de la iglesia"),
    LIDER("Líder de la iglesia"),
    MIEMBRO("Miembro de la iglesia");

    private final String descripcion;


    Rol(String descripcion) {
        this.descripcion = descripcion;
    }


    public String getDescripcion() {
        return descripcion;
    }
}


