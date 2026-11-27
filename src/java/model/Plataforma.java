package model;

public class Plataforma {

    private int id;
    private String nome;
    private String fabricante;
    private String sigla;

    public Plataforma(int id) {
        setId(id);
    }

    public int getId() {
        return id;
    }

    private void setId(int id) {
        if (id < 0) {
            throw new IllegalArgumentException("id não pode ser < 0");
        }
        this.id = id;
    }

    public String getNome() {
        return nome;
    }

    public void setNome(String nome) {
        if (nome == null || nome.isBlank()) {
            throw new IllegalArgumentException("nome não pode ser vazio");
        }
        this.nome = nome;
    }

    public String getFabricante() {
        return fabricante;
    }

    public void setFabricante(String fabricante) {
        if (fabricante == null || fabricante.isBlank()) {
            throw new IllegalArgumentException("fabricante não pode ser vazio");
        }
        this.fabricante = fabricante;
    }

    public String getSigla() {
        return sigla;
    }

    public void setSigla(String sigla) {
        if (sigla == null || sigla.isBlank()) {
            throw new IllegalArgumentException("sigla não pode ser vazia");
        }
        this.sigla = sigla;
    }
}
