
package br.edu.universidade.servlet;

import java.io.IOException;
import java.sql.SQLException;
import java.util.List;

import br.edu.universidade.dao.ProfessorDAO;
import br.edu.universidade.model.Professor;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/professores")
public class ProfessorServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private final ProfessorDAO professorDAO = new ProfessorDAO();

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        String acao = request.getParameter("acao");

        try {
            if ("editar".equals(acao)) {
                String matricula = request.getParameter("matricula");

                if (matricula == null || matricula.isBlank()) {
                    response.sendRedirect(
                        request.getContextPath() + "/professores");
                    return;
                }

                Professor professor =
                    professorDAO.buscarPorMatricula(matricula);

                if (professor == null) {
                    response.sendRedirect(
                        request.getContextPath()
                        + "/professores?erro=naoEncontrado");
                    return;
                }

                request.setAttribute("professor", professor);

                request.getRequestDispatcher("/editar-professor.jsp")
                       .forward(request, response);
                return;
            }

            List<Professor> professores =
                professorDAO.listarTodos();

            request.setAttribute("professores", professores);

            request.getRequestDispatcher("/professores.jsp")
                   .forward(request, response);

        } catch (SQLException e) {
            throw new ServletException(
                "Erro ao consultar professores.", e);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String acao = request.getParameter("acao");

        try {
            if ("editar".equals(acao)) {
                Professor professor = new Professor();

                professor.setMatricula(
                    request.getParameter("matricula"));
                professor.setNome(
                    request.getParameter("nome"));
                professor.setEmail(
                    request.getParameter("email"));
                professor.setTelefone(
                    request.getParameter("telefone"));

                professorDAO.editar(professor);

                response.sendRedirect(
                    request.getContextPath()
                    + "/professores?sucesso=editado");
                return;
            }

            if ("excluir".equals(acao)) {
                String matricula =
                    request.getParameter("matricula");

                professorDAO.excluir(matricula);

                response.sendRedirect(
                    request.getContextPath()
                    + "/professores?sucesso=excluido");
                return;
            }

            Professor professor = new Professor();

            professor.setMatricula(
                request.getParameter("matricula"));
            professor.setNome(
                request.getParameter("nome"));
            professor.setEmail(
                request.getParameter("email"));
            professor.setTelefone(
                request.getParameter("telefone"));

            professorDAO.cadastrar(professor);

            response.sendRedirect(
                request.getContextPath()
                + "/professores?sucesso=1");

        } catch (SQLException e) {
            throw new ServletException(
                "Erro ao salvar os dados do professor.", e);
        }
    }
}
