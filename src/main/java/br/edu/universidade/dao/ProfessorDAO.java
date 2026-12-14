
package br.edu.universidade.dao;

import br.edu.universidade.model.Professor;
import br.edu.universidade.util.Conexao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class ProfessorDAO {

    // Cadastrar um professor
    public boolean cadastrar(Professor professor) throws SQLException {

        String sql = "INSERT INTO professores "
                   + "(matricula, nome, email, telefone) "
                   + "VALUES (?, ?, ?, ?)";

        try (Connection conexao = Conexao.conectar();
             PreparedStatement comando = conexao.prepareStatement(sql)) {

            comando.setString(1, professor.getMatricula());
            comando.setString(2, professor.getNome());
            comando.setString(3, professor.getEmail());
            comando.setString(4, professor.getTelefone());

            return comando.executeUpdate() > 0;
        }
    }

    // Listar todos os professores
    public List<Professor> listarTodos() throws SQLException {

        List<Professor> professores = new ArrayList<>();

        String sql = "SELECT matricula, nome, email, telefone "
                   + "FROM professores ORDER BY nome";

        try (Connection conexao = Conexao.conectar();
             PreparedStatement comando = conexao.prepareStatement(sql);
             ResultSet resultado = comando.executeQuery()) {

            while (resultado.next()) {

                Professor professor = new Professor();

                professor.setMatricula(
                    resultado.getString("matricula")
                );

                professor.setNome(
                    resultado.getString("nome")
                );

                professor.setEmail(
                    resultado.getString("email")
                );

                professor.setTelefone(
                    resultado.getString("telefone")
                );

                professores.add(professor);
            }
        }

        return professores;
    }

    // Excluir um professor pela matrícula
    public boolean excluir(String matricula) throws SQLException {

        String sql = "DELETE FROM professores WHERE matricula = ?";

        try (Connection conexao = Conexao.conectar();
             PreparedStatement comando = conexao.prepareStatement(sql)) {

            comando.setString(1, matricula);

            return comando.executeUpdate() > 0;
        }
    }

    // Editar os dados de um professor
    public boolean editar(Professor professor) throws SQLException {

        String sql = "UPDATE professores "
                   + "SET nome = ?, email = ?, telefone = ? "
                   + "WHERE matricula = ?";

        try (Connection conexao = Conexao.conectar();
             PreparedStatement comando = conexao.prepareStatement(sql)) {

            comando.setString(1, professor.getNome());
            comando.setString(2, professor.getEmail());
            comando.setString(3, professor.getTelefone());
            comando.setString(4, professor.getMatricula());

            return comando.executeUpdate() > 0;
        }
    }

    // Buscar um professor pela matrícula
    public Professor buscarPorMatricula(String matricula)
            throws SQLException {

        String sql = "SELECT matricula, nome, email, telefone "
                   + "FROM professores WHERE matricula = ?";

        try (Connection conexao = Conexao.conectar();
             PreparedStatement comando = conexao.prepareStatement(sql)) {

            comando.setString(1, matricula);

            try (ResultSet resultado = comando.executeQuery()) {

                if (resultado.next()) {
                    Professor professor = new Professor();

                    professor.setMatricula(
                        resultado.getString("matricula")
                    );
                    professor.setNome(
                        resultado.getString("nome")
                    );
                    professor.setEmail(
                        resultado.getString("email")
                    );
                    professor.setTelefone(
                        resultado.getString("telefone")
                    );

                    return professor;
                }
            }
        }

        return null;
    }

}
