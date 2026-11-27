package model;

public class Jogo {

    private int id;
    private String titulo;
    private String codigoSku;
    private int anoLancamento;
    private double preco;
    private String classificacao;
    private String status;
    private int generoId;
    private int plataformaId;
    private int usuarioId;

    public Jogo(int id) {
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

    public String getTitulo() {
        return titulo;
    }

    public void setTitulo(String titulo) {
        if (titulo == null || titulo.isBlank()) {
            throw new IllegalArgumentException("titulo não pode ser vazio");
        }
        this.titulo = titulo;
    }

    public String getCodigoSku() {
        return codigoSku;
    }

    public void setCodigoSku(String codigoSku) {
        if (codigoSku == null || codigoSku.isBlank()) {
            throw new IllegalArgumentException("codigoSku não pode ser vazio");
        }
        this.codigoSku = codigoSku;
    }

    public int getAnoLancamento() {
        return anoLancamento;
    }

    public void setAnoLancamento(int anoLancamento) {
        if (anoLancamento < 1970 || anoLancamento > 2100) {
            throw new IllegalArgumentException("anoLancamento inválido");
        }
        this.anoLancamento = anoLancamento;
    }

    public double getPreco() {
        return preco;
    }

    public void setPreco(double preco) {
        if (preco < 0.0) {
            throw new IllegalArgumentException("preco não pode ser < 0");
        }
        this.preco = preco;
    }

    public String getClassificacao() {
        return classificacao;
    }

    public void setClassificacao(String classificacao) {
        if (classificacao == null || classificacao.isBlank()) {
            throw new IllegalArgumentException("classificacao não pode ser vazia");
        }
        this.classificacao = classificacao;
    }

    public String getStatus() {
        return status;
    }

    public void setStatus(String status) {
        if (status == null || status.isBlank()) {
            throw new IllegalArgumentException("status não pode ser vazio");
        }
        this.status = status;
    }

    public int getGeneroId() {
        return generoId;
    }

    public void setGeneroId(int generoId) {
        if (generoId < 0) {
            throw new IllegalArgumentException("generoId não pode ser < 0");
        }
        this.generoId = generoId;
    }

    public int getPlataformaId() {
        return plataformaId;
    }

    public void setPlataformaId(int plataformaId) {
        if (plataformaId < 0) {
            throw new IllegalArgumentException("plataformaId não pode ser < 0");
        }
        this.plataformaId = plataformaId;
    }

    public int getUsuarioId() {
        return usuarioId;
    }

    public void setUsuarioId(int usuarioId) {
        if (usuarioId < 0) {
            throw new IllegalArgumentException("usuarioId não pode ser < 0");
        }
        this.usuarioId = usuarioId;
    }
}
