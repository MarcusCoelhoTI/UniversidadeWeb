
package br.edu.universidade.model;

public class Disciplina {

    private String codigoDisciplina;
    private String disciplina;
    private int cargaHoraria;

    public Disciplina() {
    }

    public Disciplina(String codigoDisciplina,
                      String disciplina,
                      int cargaHoraria) {
        this.codigoDisciplina = codigoDisciplina;
        this.disciplina = disciplina;
        this.cargaHoraria = cargaHoraria;
    }

    public String getCodigoDisciplina() {
        return codigoDisciplina;
    }

    public void setCodigoDisciplina(String codigoDisciplina) {
        this.codigoDisciplina = codigoDisciplina;
    }

    public String getDisciplina() {
        return disciplina;
    }

    public void setDisciplina(String disciplina) {
        this.disciplina = disciplina;
    }

    public int getCargaHoraria() {
        return cargaHoraria;
    }

    public void setCargaHoraria(int cargaHoraria) {
        this.cargaHoraria = cargaHoraria;
    }
}
