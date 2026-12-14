
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.util.List" %>
<%@ page import="br.edu.universidade.model.Aptidao" %>
<%@ page import="br.edu.universidade.model.Professor" %>
<%@ page import="br.edu.universidade.model.Disciplina" %>

<%!
    public String escapar(String texto) {
        if (texto == null) return "";

        return texto.replace("&", "&amp;")
                    .replace("<", "&lt;")
                    .replace(">", "&gt;")
                    .replace("\"", "&quot;")
                    .replace("'", "&#39;");
    }
%>

<%
    List<Professor> professores =
        (List<Professor>) request.getAttribute("professores");

    List<Disciplina> disciplinas =
        (List<Disciplina>) request.getAttribute("disciplinas");

    List<Aptidao> aptidoes =
        (List<Aptidao>) request.getAttribute("aptidoes");

    Aptidao aptidaoEdicao =
        (Aptidao) request.getAttribute("aptidaoEdicao");

    String sucesso = request.getParameter("sucesso");
    String erro = request.getParameter("erro");

    String ctx = request.getContextPath();

    boolean editando = aptidaoEdicao != null;
%>

<!DOCTYPE html>
<html lang="pt-BR">

<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Aptidões | Universidade</title>

<style>

* {
    box-sizing: border-box;
}

body {
    margin: 0;
    font-family: Arial, sans-serif;
    background: #f4f8f5;
    color: #24372b;
}

.sidebar {
    position: fixed;
    top: 0;
    left: 0;
    width: 245px;
    height: 100vh;
    padding: 25px 16px;
    background: #174d35;
    color: white;
    overflow-y: auto;
}

.logo {
    margin-bottom: 32px;
    font-size: 20px;
    font-weight: bold;
    line-height: 1.5;
}

.logo small {
    display: block;
    font-size: 12px;
    font-weight: normal;
}

.menu a {
    display: block;
    padding: 13px 14px;
    margin: 5px 0;
    color: white;
    text-decoration: none;
    border-radius: 8px;
}

.menu a:hover,
.menu a.ativo {
    background: #28784f;
}

.conteudo {
    margin-left: 245px;
    padding: 35px;
}

h1 {
    margin-top: 0;
    color: #174d35;
}

.subtitulo {
    color: #617367;
    margin-bottom: 25px;
}

.painel {
    background: white;
    padding: 24px;
    margin-bottom: 25px;
    border-radius: 14px;
    box-shadow: 0 3px 12px #163d2510;
}

.painel h2 {
    margin-top: 0;
    color: #205b3b;
    font-size: 20px;
}

.formulario {
    display: grid;
    grid-template-columns: 1fr 1fr auto;
    gap: 16px;
    align-items: end;
}

.campo label {
    display: block;
    margin-bottom: 8px;
    font-weight: bold;
    font-size: 14px;
}

.campo select {
    width: 100%;
    padding: 12px;
    border: 1px solid #cbd8ce;
    border-radius: 8px;
    background: white;
    color: #24372b;
}

button {
    padding: 12px 17px;
    border: none;
    border-radius: 8px;
    cursor: pointer;
    font-weight: bold;
}

.botao-principal {
    background: #237849;
    color: white;
}

.botao-principal:hover {
    background: #195d37;
}

.botao-cancelar {
    background: #e9efeb;
    color: #344b3b;
    text-decoration: none;
    padding: 12px 17px;
    border-radius: 8px;
    text-align: center;
    font-weight: bold;
}

.botao-excluir {
    background: #fff0f0;
    color: #b42318;
    border: 1px solid #f1c4c0;
}

.botao-excluir:hover {
    background: #ffe0dd;
}

.link-editar {
    color: #174d35;
    font-weight: bold;
}

.tabela-container {
    width: 100%;
    overflow-x: auto;
}

table {
    width: 100%;
    border-collapse: collapse;
    min-width: 650px;
}

th, td {
    padding: 14px 12px;
    text-align: left;
    border-bottom: 1px solid #e5ece7;
}

th {
    background: #edf5ef;
    color: #205b3b;
    font-size: 13px;
}

tr:hover td {
    background: #f9fcfa;
}

.mensagem {
    padding: 13px 16px;
    margin-bottom: 20px;
    border-radius: 8px;
}

.sucesso {
    background: #e2f5e8;
    color: #176438;
}

.erro {
    background: #fff0ed;
    color: #a12c20;
}

.vazio {
    padding: 25px;
    text-align: center;
    color: #65766a;
}

.acoes {
    display: flex;
    align-items: center;
    gap: 10px;
}

.acoes form {
    margin: 0;
}

.menu-mobile {
    display: none;
}

@media (max-width: 850px) {

    .sidebar {
        width: 220px;
    }

    .conteudo {
        margin-left: 220px;
        padding: 22px;
    }

    .formulario {
        grid-template-columns: 1fr;
    }
}

@media (max-width: 650px) {

    .sidebar {
        display: none;
        z-index: 20;
        width: 260px;
    }

    .sidebar.aberto {
        display: block;
    }

    .conteudo {
        margin-left: 0;
        padding: 18px;
    }

    .menu-mobile {
        display: inline-block;
        margin-bottom: 20px;
        background: #174d35;
        color: white;
        font-size: 20px;
    }

    .painel {
        padding: 17px;
    }
}

</style>
</head>

<body>

<aside class="sidebar" id="sidebar">

    <div class="logo">
        UNIVERSIDADE
        <small>Departamento de Ensino</small>
    </div>

    <nav class="menu" aria-label="Menu principal">

        <a href="<%=ctx%>/index.jsp">⌂ &nbsp; Início</a>

        <a href="<%=ctx%>/professores">♟ &nbsp; Professores</a>

        <a href="<%=ctx%>/disciplinas">▤ &nbsp; Disciplinas</a>

        <a class="ativo" href="<%=ctx%>/aptidoes">◎ &nbsp; Aptidões</a>

        <a href="<%=ctx%>/turmas">♟ &nbsp; Turmas</a>

        <a href="<%=ctx%>/relatorios">▥ &nbsp; Relatórios</a>

    </nav>

</aside>

<main class="conteudo">

    <button type="button"
        class="menu-mobile"
        onclick="document.getElementById('sidebar').classList.toggle('aberto')">
        ☰ Menu
    </button>

    <h1>Aptidões dos Professores</h1>

    <p class="subtitulo">
        Gerencie as disciplinas que cada professor está apto a ministrar.
    </p>

    <% if ("cadastrada".equals(sucesso)) { %>

        <div class="mensagem sucesso">
            Aptidão cadastrada com sucesso!
        </div>

    <% } else if ("excluida".equals(sucesso)) { %>

        <div class="mensagem sucesso">
            Associação excluída com sucesso!
        </div>

    <% } else if ("editada".equals(sucesso)) { %>

        <div class="mensagem sucesso">
            Aptidão atualizada com sucesso!
        </div>

    <% } %>

    <% if ("duplicada".equals(erro)) { %>

        <div class="mensagem erro">
            Não foi possível concluir a operação.
            A associação já existe ou os dados não são válidos.
        </div>

    <% } else if ("dados".equals(erro)) { %>

        <div class="mensagem erro">
            Selecione um professor e uma disciplina válidos.
        </div>

    <% } %>


    <!-- FORMULÁRIO DE CADASTRO OU EDIÇÃO -->

    <section class="painel">

        <h2>
            <%= editando ? "Editar aptidão" : "Nova aptidão" %>
        </h2>

        <% if (professores == null || professores.isEmpty()) { %>

            <div class="mensagem erro">
                Cadastre pelo menos um professor antes de registrar aptidões.
            </div>

        <% } else if (disciplinas == null || disciplinas.isEmpty()) { %>

            <div class="mensagem erro">
                Cadastre pelo menos uma disciplina antes de registrar aptidões.
            </div>

        <% } else { %>

            <form class="formulario"
                  method="post"
                  action="<%=ctx%>/aptidoes">

                <% if (editando) { %>

                    <input type="hidden"
                           name="acao"
                           value="editar">

                    <input type="hidden"
                           name="matriculaOriginal"
                           value="<%=escapar(aptidaoEdicao.getMatricula())%>">

                    <input type="hidden"
                           name="codigoOriginal"
                           value="<%=escapar(aptidaoEdicao.getCodigoDisciplina())%>">

                <% } %>


                <div class="campo">

                    <label for="matricula">Professor</label>

                    <select id="matricula"
                            name="matricula"
                            required>

                        <option value="">
                            Selecione um professor
                        </option>

                        <% for (Professor p : professores) { %>

                            <option
                                value="<%=escapar(p.getMatricula())%>"
                                <%= editando
                                    && aptidaoEdicao.getMatricula() != null
                                    && aptidaoEdicao.getMatricula().equals(p.getMatricula())
                                    ? "selected" : "" %>>

                                <%=escapar(p.getNome())%> —
                                <%=escapar(p.getMatricula())%>

                            </option>

                        <% } %>

                    </select>

                </div>


                <div class="campo">

                    <label for="codigoDisciplina">Disciplina</label>

                    <select id="codigoDisciplina"
                            name="codigoDisciplina"
                            required>

                        <option value="">
                            Selecione uma disciplina
                        </option>

                        <% for (Disciplina d : disciplinas) { %>

                            <option
                                value="<%=escapar(d.getCodigoDisciplina())%>"
                                <%= editando
                                    && aptidaoEdicao.getCodigoDisciplina() != null
                                    && aptidaoEdicao.getCodigoDisciplina().equals(d.getCodigoDisciplina())
                                    ? "selected" : "" %>>

                                <%=escapar(d.getDisciplina())%> —
                                <%=escapar(d.getCodigoDisciplina())%>

                            </option>

                        <% } %>

                    </select>

                </div>


                <button type="submit" class="botao-principal">

                    <%= editando
                        ? "Salvar alterações"
                        : "+ Cadastrar aptidão" %>

                </button>


                <% if (editando) { %>

                    <a href="<%=ctx%>/aptidoes"
                       class="botao-cancelar">
                        Cancelar edição
                    </a>

                <% } %>

            </form>

        <% } %>

    </section>


    <!-- LISTAGEM DE APTIDÕES -->

    <section class="painel">

        <h2>Aptidões cadastradas</h2>

        <div class="tabela-container">

            <table>

                <thead>

                    <tr>
                        <th>Matrícula</th>
                        <th>Professor</th>
                        <th>Código</th>
                        <th>Disciplina</th>
                        <th>Ações</th>
                    </tr>

                </thead>

                <tbody>

                    <% if (aptidoes == null || aptidoes.isEmpty()) { %>

                        <tr>
                            <td colspan="5" class="vazio">
                                Nenhuma aptidão cadastrada.
                            </td>
                        </tr>

                    <% } else { %>

                        <% for (Aptidao a : aptidoes) { %>

                            <tr>

                                <td>
                                    <%=escapar(a.getMatricula())%>
                                </td>

                                <td>
                                    <%=escapar(a.getNomeProfessor())%>
                                </td>

                                <td>
                                    <%=escapar(a.getCodigoDisciplina())%>
                                </td>

                                <td>
                                    <%=escapar(a.getNomeDisciplina())%>
                                </td>

                                <td>

                                    <div class="acoes">

                                        <a class="link-editar"
                                           href="<%=ctx%>/aptidoes?acao=editar&amp;matriculaOriginal=<%=java.net.URLEncoder.encode(a.getMatricula(), "UTF-8")%>&amp;codigoOriginal=<%=java.net.URLEncoder.encode(a.getCodigoDisciplina(), "UTF-8")%>">

                                            Editar

                                        </a>


                                        <form action="<%=ctx%>/aptidoes"
                                              method="post">

                                            <input type="hidden"
                                                   name="acao"
                                                   value="excluir">

                                            <input type="hidden"
                                                   name="matricula"
                                                   value="<%=escapar(a.getMatricula())%>">

                                            <input type="hidden"
                                                   name="codigoDisciplina"
                                                   value="<%=escapar(a.getCodigoDisciplina())%>">

                                            <button type="submit"
                                                    class="botao-excluir">

                                                Excluir

                                            </button>

                                        </form>

                                    </div>

                                </td>

                            </tr>

                        <% } %>

                    <% } %>

                </tbody>

            </table>

        </div>

    </section>

</main>


<script>

    document.querySelectorAll(".mensagem").forEach(function(mensagem) {

        setTimeout(function() {

            mensagem.style.transition = "opacity 0.4s";
            mensagem.style.opacity = "0";

            setTimeout(function() {
                mensagem.remove();
            }, 400);

        }, 3000);

    });

</script>

</body>
</html>
