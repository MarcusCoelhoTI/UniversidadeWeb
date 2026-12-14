
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" import="br.edu.universidade.model.Disciplina" %>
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
    Disciplina disciplina =
        (Disciplina) request.getAttribute("disciplina");

    if (disciplina == null) {
        response.sendRedirect(
            request.getContextPath() + "/disciplinas");
        return;
    }

    String contexto = request.getContextPath();
%>
<!DOCTYPE html>
<html lang="pt-BR">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Editar disciplina - Universidade</title>
<style>
* { box-sizing: border-box; }
body {
    margin: 0;
    padding: 25px;
    font-family: Arial, sans-serif;
    background: #f3f7f4;
    color: #1c2921;
}
.card {
    max-width: 700px;
    margin: 35px auto;
    background: white;
    padding: 28px;
    border-radius: 13px;
    box-shadow: 0 5px 20px #173b2510;
}
label { display: block; font-weight: bold; margin: 17px 0 7px; }
input {
    width: 100%;
    padding: 12px;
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
    padding: 11px 15px;
    text-decoration: none;
    cursor: pointer;
    margin: 18px 5px 0 0;
}
.btn-voltar { background: #e6f2e9; color: #11663c; }
</style>
</head>
<body>
<section class="card">
    <h1>Editar disciplina</h1>
    <p>Altere os dados da disciplina e salve as mudanças.</p>

    <form method="post" action="<%= contexto %>/disciplinas">
        <input type="hidden" name="acao" value="editar">

        <label for="codigo">Código da disciplina</label>
        <input id="codigo" name="codigo"
               value="<%= escapar(disciplina.getCodigoDisciplina()) %>"
               readonly>

        <label for="disciplina">Nome da disciplina *</label>
        <input id="disciplina" name="disciplina"
               value="<%= escapar(disciplina.getDisciplina()) %>"
               maxlength="150" required>

        <label for="cargaHoraria">Carga horária (horas) *</label>
        <input id="cargaHoraria" name="cargaHoraria"
               type="number" min="1"
               value="<%= disciplina.getCargaHoraria() %>" required>

        <button class="btn" type="submit">Salvar alterações</button>
        <a class="btn btn-voltar"
           href="<%= contexto %>/disciplinas">Cancelar</a>
    </form>
</section>
</body>
</html>
