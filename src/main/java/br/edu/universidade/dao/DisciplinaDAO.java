
package br.edu.universidade.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import br.edu.universidade.model.Disciplina;
import br.edu.universidade.util.Conexao;

public class DisciplinaDAO {

    public boolean cadastrar(Disciplina disciplina)
            throws SQLException {

        String sql = "INSERT INTO disciplinas "
                   + "(codigo_disciplina, disciplina, carga_horaria) "
                   + "VALUES (?, ?, ?)";

        try (Connection conexao = Conexao.conectar();
             PreparedStatement comando =
                     conexao.prepareStatement(sql)) {

            comando.setString(1, disciplina.getCodigoDisciplina());
            comando.setString(2, disciplina.getDisciplina());
            comando.setInt(3, disciplina.getCargaHoraria());

            return comando.executeUpdate() > 0;
        }
    }

    public List<Disciplina> listarTodas() throws SQLException {

        List<Disciplina> disciplinas = new ArrayList<>();

        String sql = "SELECT codigo_disciplina, disciplina, carga_horaria "
                   + "FROM disciplinas ORDER BY disciplina";

        try (Connection conexao = Conexao.conectar();
             PreparedStatement comando =
                     conexao.prepareStatement(sql);
             ResultSet resultado = comando.executeQuery()) {

            while (resultado.next()) {
                Disciplina disciplina = new Disciplina();

                disciplina.setCodigoDisciplina(
                    resultado.getString("codigo_disciplina"));

                disciplina.setDisciplina(
                    resultado.getString("disciplina"));

                disciplina.setCargaHoraria(
                    resultado.getInt("carga_horaria"));

                disciplinas.add(disciplina);
            }
        }

        return disciplinas;
    }

    public Disciplina buscarPorCodigo(String codigo)
            throws SQLException {

        String sql = "SELECT codigo_disciplina, disciplina, carga_horaria "
                   + "FROM disciplinas WHERE codigo_disciplina = ?";

        try (Connection conexao = Conexao.conectar();
             PreparedStatement comando =
                     conexao.prepareStatement(sql)) {

            comando.setString(1, codigo);

            try (ResultSet resultado = comando.executeQuery()) {
                if (resultado.next()) {
                    Disciplina disciplina = new Disciplina();

                    disciplina.setCodigoDisciplina(
                        resultado.getString("codigo_disciplina"));

                    disciplina.setDisciplina(
                        resultado.getString("disciplina"));

                    disciplina.setCargaHoraria(
                        resultado.getInt("carga_horaria"));

                    return disciplina;
                }
            }
        }

        return null;
    }

    public boolean editar(Disciplina disciplina)
            throws SQLException {

        String sql = "UPDATE disciplinas "
                   + "SET disciplina = ?, carga_horaria = ? "
                   + "WHERE codigo_disciplina = ?";

        try (Connection conexao = Conexao.conectar();
             PreparedStatement comando =
                     conexao.prepareStatement(sql)) {

            comando.setString(1, disciplina.getDisciplina());
            comando.setInt(2, disciplina.getCargaHoraria());
            comando.setString(3, disciplina.getCodigoDisciplina());

            return comando.executeUpdate() > 0;
        }
    }

    public boolean excluir(String codigo) throws SQLException {

        String sql = "DELETE FROM disciplinas "
                   + "WHERE codigo_disciplina = ?";

        try (Connection conexao = Conexao.conectar();
             PreparedStatement comando =
                     conexao.prepareStatement(sql)) {

            comando.setString(1, codigo);

            return comando.executeUpdate() > 0;
        }
    }
}
