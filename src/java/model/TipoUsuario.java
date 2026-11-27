package model;

public class TipoUsuario {

    private int id;
    private String moduloAdministrativo;
    private String moduloCatalogo;

    public TipoUsuario(int id) {
        setId(id);
    }

    public int getId() {
        return id;
    }

    public void setId(int id) {
        if (id < 0) {
            throw new IllegalArgumentException("id não pode ser < 0");
        }
        this.id = id;
    }

    public String getModuloAdministrativo() {
        return moduloAdministrativo;
    }

    public void setModuloAdministrativo(String moduloAdministrativo) {
        if (moduloAdministrativo == null) {
            throw new IllegalArgumentException("moduloAdministrativo não pode ser null");
        }
        this.moduloAdministrativo = moduloAdministrativo;
    }

    public String getModuloCatalogo() {
        return moduloCatalogo;
    }

    public void setModuloCatalogo(String moduloCatalogo) {
        if (moduloCatalogo == null) {
            throw new IllegalArgumentException("moduloCatalogo não pode ser null");
        }
        this.moduloCatalogo = moduloCatalogo;
    }
}
