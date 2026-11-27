package model;

import framework.util.Hash;
import java.io.UnsupportedEncodingException;
import java.security.NoSuchAlgorithmException;

public class Usuario {

    private int id;
    private String nome;
    private String email;
    private String senha;
    private int tipoUsuarioId;
    private String nascimento;
    private String telefone;
    private String cep;
    private String uf;

    public Usuario(int id) {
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

    public String getEmail() {
        return email;
    }

    public void setEmail(String email) {
        if (email == null || email.isBlank()) {
            throw new IllegalArgumentException("email não pode ser vazio");
        }
        this.email = email;
    }

    public String getSenha() {
        return senha;
    }

    /**
     * Computes SHA-512 hash from concatenated id + raw password.
     */
    public void setSenha(String senha) throws NoSuchAlgorithmException, UnsupportedEncodingException {
        if (senha == null || senha.isEmpty()) {
            throw new IllegalArgumentException("senha não pode ser vazia");
        }
        String aux = Integer.toString(getId()) + senha;
        this.senha = Hash.stringToHash(aux, "SHA-512");
    }

    public void setSenhaHash(String senha) {
        if (senha == null || senha.isEmpty()) {
            throw new IllegalArgumentException("senha não pode ser vazia");
        }
        this.senha = senha;
    }

    public int getTipoUsuarioId() {
        return tipoUsuarioId;
    }

    public void setTipoUsuarioId(int tipoUsuarioId) {
        if (tipoUsuarioId < 0) {
            throw new IllegalArgumentException("tipoUsuarioId não pode ser < 0");
        }
        this.tipoUsuarioId = tipoUsuarioId;
    }

    public String getNascimento() {
        return nascimento;
    }

    public void setNascimento(String nascimento) {
        this.nascimento = nascimento;
    }

    public String getTelefone() {
        return telefone;
    }

    public void setTelefone(String telefone) {
        this.telefone = telefone;
    }

    public String getCep() {
        return cep;
    }

    public void setCep(String cep) {
        this.cep = cep;
    }

    public String getUf() {
        return uf;
    }

    public void setUf(String uf) {
        this.uf = uf;
    }

    @Override
    public String toString() {
        return "(" + getId() + ", " + getNome() + ")";
    }
}
