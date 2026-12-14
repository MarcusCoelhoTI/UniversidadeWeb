
package br.edu.universidade.servlet;

import br.edu.universidade.dao.AptidaoDAO;
import br.edu.universidade.model.Aptidao;
import br.edu.universidade.model.Professor;
import br.edu.universidade.model.Disciplina;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.sql.SQLException;
import java.util.List;

@WebServlet("/aptidoes")
public class AptidaoServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;
    private final AptidaoDAO dao = new AptidaoDAO();

    private void carregarPagina(HttpServletRequest request)
            throws SQLException {

        request.setAttribute("professores", dao.listarProfessores());
        request.setAttribute("disciplinas", dao.listarDisciplinas());
        request.setAttribute("aptidoes", dao.listarTodas());

        String matricula = request.getParameter("matriculaOriginal");
        String codigo = request.getParameter("codigoOriginal");

        if ("editar".equals(request.getParameter("acao"))
                && matricula != null && codigo != null) {
            request.setAttribute(
                "aptidaoEdicao", dao.buscarPorChave(matricula, codigo));
        }
    }

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        try {
            carregarPagina(request);
            request.getRequestDispatcher("/aptidoes.jsp")
                   .forward(request, response);
        } catch (SQLException e) {
            throw new ServletException("Erro ao carregar aptidões.", e);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String contexto = request.getContextPath();
        String acao = request.getParameter("acao");

        try {
            if ("excluir".equals(acao)) {
                String matricula = request.getParameter("matricula");
                String codigo = request.getParameter("codigoDisciplina");

                if (vazio(matricula) || vazio(codigo)) {
                    response.sendRedirect(contexto + "/aptidoes?erro=dados");
                    return;
                }

                dao.excluir(matricula, codigo);
                response.sendRedirect(contexto
                    + "/aptidoes?sucesso=excluida");
                return;
            }

            if ("editar".equals(acao)) {
                String matriculaOriginal =
                    request.getParameter("matriculaOriginal");
                String codigoOriginal =
                    request.getParameter("codigoOriginal");
                String novaMatricula = request.getParameter("matricula");
                String novoCodigo = request.getParameter("codigoDisciplina");

                if (vazio(matriculaOriginal) || vazio(codigoOriginal)
                        || vazio(novaMatricula) || vazio(novoCodigo)) {
                    response.sendRedirect(contexto + "/aptidoes?erro=dados");
                    return;
                }

                dao.editar(matriculaOriginal, codigoOriginal,
                           novaMatricula, novoCodigo);

                response.sendRedirect(contexto
                    + "/aptidoes?sucesso=editada");
                return;
            }

            String matricula = request.getParameter("matricula");
            String codigo = request.getParameter("codigoDisciplina");

            if (vazio(matricula) || vazio(codigo)) {
                response.sendRedirect(contexto + "/aptidoes?erro=dados");
                return;
            }

            dao.cadastrar(matricula, codigo);
            response.sendRedirect(contexto + "/aptidoes?sucesso=cadastrada");

        } catch (SQLException e) {
            if (e.getSQLState() != null
                    && e.getSQLState().startsWith("23")) {
                response.sendRedirect(contexto + "/aptidoes?erro=duplicada");
                return;
            }

            throw new ServletException("Erro ao salvar aptidão.", e);
        }
    }

    private boolean vazio(String valor) {
        return valor == null || valor.isBlank();
    }
}
