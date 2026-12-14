
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" import="java.util.List,br.edu.universidade.model.Disciplina" %>
<%!
    private String escapar(String texto) {
        if (texto == null) return "";
        return texto.replace("&", "&amp;")
                    .replace("<", "&lt;")
                    .replace(">", "&gt;")
                    .replace("\"", "&quot;")
                    .replace("'", "&#39;");
    }
%>
<%
    List<Disciplina> disciplinas =
        (List<Disciplina>) request.getAttribute("disciplinas");
    String contexto = request.getContextPath();
    String sucesso = request.getParameter("sucesso");
    String erro = request.getParameter("erro");
%>
<!DOCTYPE html>
<html lang="pt-BR">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Disciplinas - Universidade</title>
<style>
* { box-sizing: border-box; }
body {
    margin: 0;
    font-family: Arial, sans-serif;
    background: #f3f7f4;
    color: #1c2921;
}
.sidebar {
    position: fixed;
    inset: 0 auto 0 0;
    width: 218px;
    background: #11663c;
    color: white;
    padding: 24px 16px;
}
.sidebar h2 { margin: 0 10px 28px; font-size: 21px; }
.sidebar a {
    display: block;
    color: white;
    text-decoration: none;
    padding: 13px 12px;
    margin-bottom: 5px;
    border-radius: 8px;
}
.sidebar a:hover, .sidebar a.ativo { background: #218653; }
main { margin-left: 218px; padding: 30px; }
.topo {
    display: flex;
    justify-content: space-between;
    align-items: center;
    gap: 12px;
    flex-wrap: wrap;
}
h1 { margin: 0 0 8px; }
.subtitulo { color: #65766b; margin-top: 0; }
.card {
    background: white;
    padding: 22px;
    border-radius: 13px;
    margin-top: 22px;
    box-shadow: 0 5px 20px #173b2510;
}
.campos {
    display: grid;
    grid-template-columns: repeat(2, minmax(0, 1fr));
    gap: 16px;
}
label { display: block; font-weight: bold; margin-bottom: 7px; }
input {
    width: 100%;
    padding: 11px;
    border: 1px solid #d2dfd6;
    border-radius: 7px;
    font-size: 15px;
}
.btn {
    display: inline-block;
    border: 0;
    border-radius: 7px;
    background: #137743;
    color: white;
    padding: 10px 13px;
    text-decoration: none;
    cursor: pointer;
    font-size: 14px;
    margin: 3px 2px;
}
.btn:hover { filter: brightness(.93); }
.btn-excluir { background: #c93636; }
.btn-claro { color: #11663c; background: #e6f2e9; }
.tabela-wrap { overflow-x: auto; }
table { width: 100%; border-collapse: collapse; margin-top: 15px; }
th, td {
    padding: 12px 10px;
    text-align: left;
    border-bottom: 1px solid #e5ece7;
}
th { background: #f5f8f6; color: #53645a; }
.mensagem { padding: 12px; border-radius: 7px; margin-top: 16px; }
.ok { background: #e2f5e8; color: #176534; }
.erro { background: #fde9e9; color: #a12424; }
.vazio { text-align: center; color: #69786e; }
@media (max-width: 760px) {
    .sidebar { position: static; width: 100%; }
    .sidebar h2 { margin-bottom: 12px; }
    .sidebar nav { display: flex; flex-wrap: wrap; }
    .sidebar a { padding: 10px; }
    main { margin-left: 0; padding: 18px; }
    .campos { grid-template-columns: 1fr; }
}
</style>
</head>
<body>
<aside class="sidebar">
    <h2>Universidade</h2>
    <nav>
        <a href="<%= contexto %>/index.jsp">⌂ Painel inicial</a>
        <a href="<%= contexto %>/professores">♟ Professores</a>
        <a class="ativo" href="<%= contexto %>/disciplinas">▤ Disciplinas</a>
        <a href="<%= contexto %>/aptidoes">✦ Aptidões</a>
        <a href="<%= contexto %>/turmas">▦ Turmas</a>
        <a href="<%= contexto %>/relatorios">▤ Relatórios</a>
        <a href="<%= contexto %>/index.jsp">⏻ Sair</a>
    </nav>
</aside>

<main>
    <div class="topo">
        <div>
            <h1>Disciplinas</h1>
            <p class="subtitulo">Gerencie as disciplinas da universidade.</p>
        </div>
        <a class="btn btn-claro" href="<%= contexto %>/index.jsp">Voltar ao painel</a>
    </div>

    <% if ("cadastrada".equals(sucesso)) { %>
        <div class="mensagem ok">Disciplina cadastrada com sucesso!</div>
    <% } else if ("editada".equals(sucesso)) { %>
        <div class="mensagem ok">Disciplina atualizada com sucesso!</div>
    <% } else if ("excluida".equals(sucesso)) { %>
        <div class="mensagem ok">Disciplina excluída com sucesso!</div>
    <% } else if ("naoEncontrada".equals(sucesso) || "naoEncontrada".equals(erro)) { %>
        <div class="mensagem erro">A disciplina não foi encontrada.</div>
    <% } %>

    <% if ("campos".equals(erro)) { %>
        <div class="mensagem erro">Preencha todos os campos.</div>
    <% } else if ("carga".equals(erro)) { %>
        <div class="mensagem erro">A carga horária deve ser um número maior que zero.</div>
    <% } else if ("restricao".equals(erro)) { %>
        <div class="mensagem erro">
            Não foi possível salvar ou excluir. Verifique se o código já existe
            ou se a disciplina está vinculada a professores ou turmas.
        </div>
    <% } %>

    <section class="card">
        <h2>Nova disciplina</h2>
        <form method="post" action="<%= contexto %>/disciplinas">
            <div class="campos">
                <div>
                    <label for="codigo">Código da disciplina *</label>
                    <input id="codigo" name="codigo" required maxlength="50">
                </div>
                <div>
                    <label for="disciplina">Nome da disciplina *</label>
                    <input id="disciplina" name="disciplina" required maxlength="150">
                </div>
                <div>
                    <label for="cargaHoraria">Carga horária (horas) *</label>
                    <input id="cargaHoraria" name="cargaHoraria"
                           type="number" min="1" required>
                </div>
            </div>
            <p><button class="btn" type="submit">Cadastrar disciplina</button></p>
        </form>
    </section>

    <section class="card">
        <h2>Disciplinas cadastradas</h2>
        <div class="tabela-wrap">
            <table>
                <thead>
                    <tr>
                        <th>Código</th>
                        <th>Disciplina</th>
                        <th>Carga horária</th>
                        <th>Ações</th>
                    </tr>
                </thead>
                <tbody>
                <% if (disciplinas == null || disciplinas.isEmpty()) { %>
                    <tr>
                        <td colspan="4" class="vazio">
                            Nenhuma disciplina cadastrada.
                        </td>
                    </tr>
                <% } else {
                    for (Disciplina d : disciplinas) { %>
                    <tr>
                        <td><%= escapar(d.getCodigoDisciplina()) %></td>
                        <td><%= escapar(d.getDisciplina()) %></td>
                        <td><%= d.getCargaHoraria() %> h</td>
                        <td>
                            <a class="btn"
                               href="<%= contexto %>/disciplinas?acao=editar&codigo=<%= java.net.URLEncoder.encode(d.getCodigoDisciplina(), "UTF-8") %>">
                                Editar
                            </a>
                            <form method="post"
                                  action="<%= contexto %>/disciplinas"
                                  style="display:inline"
                                  onsubmit="return confirm('Deseja realmente excluir esta disciplina?');">
                                <input type="hidden" name="acao" value="excluir">
                                <input type="hidden" name="codigo"
                                       value="<%= escapar(d.getCodigoDisciplina()) %>">
                                <button class="btn btn-excluir" type="submit">
                                    Excluir
                                </button>
                            </form>
                        </td>
                    </tr>
                <%  }
                   } %>
                </tbody>
            </table>
        </div>
    </section>
</main>

<script>
setTimeout(function() {
    document.querySelectorAll('.mensagem').forEach(function(mensagem) {
        mensagem.style.transition = 'opacity .4s';
        mensagem.style.opacity = '0';
        setTimeout(function() { mensagem.remove(); }, 400);
    });
}, 3000);
</script>
</body>
</html>
>