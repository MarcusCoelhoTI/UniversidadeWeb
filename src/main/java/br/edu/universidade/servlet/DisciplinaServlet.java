
package br.edu.universidade.servlet;

import java.io.IOException;
import java.sql.SQLException;
import java.util.List;

import br.edu.universidade.dao.DisciplinaDAO;
import br.edu.universidade.model.Disciplina;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/disciplinas")
public class DisciplinaServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private final DisciplinaDAO disciplinaDAO = new DisciplinaDAO();

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        String acao = request.getParameter("acao");

        try {
            if ("editar".equals(acao)) {
                String codigo = request.getParameter("codigo");

                if (codigo == null || codigo.isBlank()) {
                    response.sendRedirect(
                        request.getContextPath() + "/disciplinas");
                    return;
                }

                Disciplina disciplina =
                    disciplinaDAO.buscarPorCodigo(codigo);

                if (disciplina == null) {
                    response.sendRedirect(
                        request.getContextPath()
                        + "/disciplinas?erro=naoEncontrada");
                    return;
                }

                request.setAttribute("disciplina", disciplina);

                request.getRequestDispatcher("/editar-disciplina.jsp")
                       .forward(request, response);
                return;
            }

            List<Disciplina> disciplinas =
                disciplinaDAO.listarTodas();

            request.setAttribute("disciplinas", disciplinas);

            request.getRequestDispatcher("/disciplinas.jsp")
                   .forward(request, response);

        } catch (SQLException e) {
            throw new ServletException(
                "Erro ao consultar disciplinas.", e);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String acao = request.getParameter("acao");
        String contexto = request.getContextPath();

        try {
            if ("excluir".equals(acao)) {
                String codigo = request.getParameter("codigo");

                boolean excluida = disciplinaDAO.excluir(codigo);

                response.sendRedirect(
                    contexto + "/disciplinas?sucesso="
                    + (excluida ? "excluida" : "naoEncontrada"));
                return;
            }

            String codigo = request.getParameter("codigo");
            String nome = request.getParameter("disciplina");
            String cargaTexto = request.getParameter("cargaHoraria");

            if (codigo == null || codigo.isBlank()
                    || nome == null || nome.isBlank()
                    || cargaTexto == null || cargaTexto.isBlank()) {

                response.sendRedirect(
                    contexto + "/disciplinas?erro=campos");
                return;
            }

            int cargaHoraria;

            try {
                cargaHoraria = Integer.parseInt(cargaTexto);
            } catch (NumberFormatException e) {
                response.sendRedirect(
                    contexto + "/disciplinas?erro=carga");
                return;
            }

            if (cargaHoraria <= 0) {
                response.sendRedirect(
                    contexto + "/disciplinas?erro=carga");
                return;
            }

            Disciplina disciplina = new Disciplina();
            disciplina.setCodigoDisciplina(codigo.trim());
            disciplina.setDisciplina(nome.trim());
            disciplina.setCargaHoraria(cargaHoraria);

            if ("editar".equals(acao)) {
                boolean atualizada = disciplinaDAO.editar(disciplina);

                response.sendRedirect(
                    contexto + "/disciplinas?sucesso="
                    + (atualizada ? "editada" : "naoEncontrada"));
            } else {
                disciplinaDAO.cadastrar(disciplina);

                response.sendRedirect(
                    contexto + "/disciplinas?sucesso=cadastrada");
            }

        } catch (SQLException e) {
            if (e.getSQLState() != null
                    && e.getSQLState().startsWith("23")) {
                response.sendRedirect(
                    contexto + "/disciplinas?erro=restricao");
                return;
            }

            throw new ServletException(
                "Erro ao salvar a disciplina.", e);
        }
    }
}
