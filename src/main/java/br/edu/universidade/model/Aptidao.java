
package br.edu.universidade.model;

public class Aptidao {

    private String matricula;
    private String nomeProfessor;
    private String codigoDisciplina;
    private String nomeDisciplina;

    public Aptidao() {
    }

    public Aptidao(String matricula, String nomeProfessor,
                   String codigoDisciplina, String nomeDisciplina) {
        this.matricula = matricula;
        this.nomeProfessor = nomeProfessor;
        this.codigoDisciplina = codigoDisciplina;
        this.nomeDisciplina = nomeDisciplina;
    }

    public String getMatricula() {
        return matricula;
    }

    public void setMatricula(String matricula) {
        this.matricula = matricula;
    }

    public String getNomeProfessor() {
        return nomeProfessor;
    }

    public void setNomeProfessor(String nomeProfessor) {
        this.nomeProfessor = nomeProfessor;
    }

    public String getCodigoDisciplina() {
        return codigoDisciplina;
    }

    public void setCodigoDisciplina(String codigoDisciplina) {
        this.codigoDisciplina = codigoDisciplina;
    }

    public String getNomeDisciplina() {
        return nomeDisciplina;
    }

    public void setNomeDisciplina(String nomeDisciplina) {
        this.nomeDisciplina = nomeDisciplina;
    }
}
