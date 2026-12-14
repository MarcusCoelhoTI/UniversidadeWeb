
package br.edu.universidade.dao;

import br.edu.universidade.model.Aptidao;
import br.edu.universidade.model.Professor;
import br.edu.universidade.model.Disciplina;
import br.edu.universidade.util.Conexao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class AptidaoDAO {

    public List<Professor> listarProfessores() throws SQLException {
        List<Professor> lista = new ArrayList<>();

        String sql = """
            SELECT matricula, nome, email, telefone
            FROM professores
            ORDER BY nome
            """;

        try (Connection con = Conexao.conectar();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                Professor p = new Professor();
                p.setMatricula(rs.getString("matricula"));
                p.setNome(rs.getString("nome"));
                p.setEmail(rs.getString("email"));
                p.setTelefone(rs.getString("telefone"));
                lista.add(p);
            }
        }

        return lista;
    }

    public List<Disciplina> listarDisciplinas() throws SQLException {
        List<Disciplina> lista = new ArrayList<>();

        String sql = """
            SELECT codigo_disciplina, disciplina, carga_horaria
            FROM disciplinas
            ORDER BY disciplina
            """;

        try (Connection con = Conexao.conectar();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                Disciplina d = new Disciplina();
                d.setCodigoDisciplina(
                    rs.getString("codigo_disciplina"));
                d.setDisciplina(rs.getString("disciplina"));
                d.setCargaHoraria(rs.getInt("carga_horaria"));
                lista.add(d);
            }
        }

        return lista;
    }

    public List<Aptidao> listarTodas() throws SQLException {
        List<Aptidao> lista = new ArrayList<>();

        String sql = """
            SELECT
                p.matricula,
                p.nome AS nome_professor,
                d.codigo_disciplina,
                d.disciplina AS nome_disciplina
            FROM professor_disciplina pd
            INNER JOIN professores p
                ON p.matricula = pd.matricula
            INNER JOIN disciplinas d
                ON d.codigo_disciplina = pd.codigo_disciplina
            ORDER BY p.nome, d.disciplina
            """;

        try (Connection con = Conexao.conectar();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                Aptidao a = new Aptidao();
                a.setMatricula(rs.getString("matricula"));
                a.setNomeProfessor(rs.getString("nome_professor"));
                a.setCodigoDisciplina(
                    rs.getString("codigo_disciplina"));
                a.setNomeDisciplina(rs.getString("nome_disciplina"));
                lista.add(a);
            }
        }

        return lista;
    }

    public void cadastrar(String matricula, String codigoDisciplina)
            throws SQLException {

        String sql = """
            INSERT INTO professor_disciplina
                (matricula, codigo_disciplina)
            VALUES (?, ?)
            """;

        try (Connection con = Conexao.conectar();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, matricula);
            ps.setString(2, codigoDisciplina);
            ps.executeUpdate();
        }
    }

    public void excluir(String matricula, String codigoDisciplina)
            throws SQLException {

        String sql = """
            DELETE FROM professor_disciplina
            WHERE matricula = ? AND codigo_disciplina = ?
            """;

        try (Connection con = Conexao.conectar();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, matricula);
            ps.setString(2, codigoDisciplina);
            ps.executeUpdate();
        }
    }

public Aptidao buscarPorChave(String matricula, String codigoDisciplina)
        throws SQLException {

    String sql = """
        SELECT
            pd.matricula,
            p.nome AS nome_professor,
            pd.codigo_disciplina,
            d.disciplina AS nome_disciplina
        FROM professor_disciplina pd
        INNER JOIN professores p ON p.matricula = pd.matricula
        INNER JOIN disciplinas d
            ON d.codigo_disciplina = pd.codigo_disciplina
        WHERE pd.matricula = ? AND pd.codigo_disciplina = ?
        """;

    try (Connection con = Conexao.conectar();
         PreparedStatement ps = con.prepareStatement(sql)) {

        ps.setString(1, matricula);
        ps.setString(2, codigoDisciplina);

        try (ResultSet rs = ps.executeQuery()) {
            if (rs.next()) {
                Aptidao a = new Aptidao();
                a.setMatricula(rs.getString("matricula"));
                a.setNomeProfessor(rs.getString("nome_professor"));
                a.setCodigoDisciplina(
                    rs.getString("codigo_disciplina"));
                a.setNomeDisciplina(rs.getString("nome_disciplina"));
                return a;
            }
        }
    }

    return null;
}

public void editar(String matriculaOriginal, String codigoOriginal,
                   String novaMatricula, String novoCodigo)
        throws SQLException {

    String sql = """
        UPDATE professor_disciplina
        SET matricula = ?, codigo_disciplina = ?
        WHERE matricula = ? AND codigo_disciplina = ?
        """;

    try (Connection con = Conexao.conectar();
         PreparedStatement ps = con.prepareStatement(sql)) {

        ps.setString(1, novaMatricula);
        ps.setString(2, novoCodigo);
        ps.setString(3, matriculaOriginal);
        ps.setString(4, codigoOriginal);

        ps.executeUpdate();
    }
}

}
