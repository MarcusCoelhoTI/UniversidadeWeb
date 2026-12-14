
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="br.edu.universidade.model.Professor" %>
<%
    List<Professor> professores =
        (List<Professor>) request.getAttribute("professores");

    String contexto = request.getContextPath();
%>
<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Professores | Universidade</title>

    <style>
        * {
            box-sizing: border-box;
        }

        body {
            margin: 0;
            font-family: Arial, Helvetica, sans-serif;
            background: #f4f7f5;
            color: #25332b;
        }

        .sidebar {
            position: fixed;
            inset: 0 auto 0 0;
            width: 245px;
            background: #116b3a;
            color: white;
            padding: 28px 18px;
        }

        .brand {
            font-size: 22px;
            font-weight: bold;
            padding: 0 12px 28px;
        }

        .menu a {
            display: block;
            color: #e8f5ec;
            text-decoration: none;
            padding: 13px 14px;
            margin: 5px 0;
            border-radius: 8px;
        }

        .menu a:hover,
        .menu a.active {
            background: #21864f;
            color: white;
        }

        .main {
            margin-left: 245px;
            padding: 35px;
        }

        .topbar {
            display: flex;
            justify-content: space-between;
            align-items: center;
            gap: 16px;
            margin-bottom: 28px;
        }

        h1 {
            margin: 0 0 8px;
            font-size: 29px;
        }

        .subtitle {
            color: #718078;
            margin: 0;
        }

        .back {
            color: #116b3a;
            text-decoration: none;
            font-weight: bold;
        }

        .card {
            background: white;
            border-radius: 13px;
            padding: 25px;
            margin-bottom: 24px;
            box-shadow: 0 3px 15px #183d2510;
        }

        .card h2 {
            font-size: 19px;
            margin: 0 0 22px;
        }

        .form-grid {
            display: grid;
            grid-template-columns: repeat(2, minmax(0, 1fr));
            gap: 18px;
        }

        .field {
            display: flex;
            flex-direction: column;
            gap: 8px;
        }

        .field.full {
            grid-column: 1 / -1;
        }

        label {
            font-size: 14px;
            font-weight: bold;
        }

        input {
            width: 100%;
            padding: 12px;
            border: 1px solid #d6e0d9;
            border-radius: 7px;
            font-size: 14px;
        }

        input:focus {
            outline: 2px solid #b8e2c7;
            border-color: #21864f;
        }

        .required {
            color: #d33b3b;
        }

        .btn {
            border: 0;
            border-radius: 7px;
            padding: 12px 18px;
            background: #167541;
            color: white;
            font-weight: bold;
            cursor: pointer;
            margin-top: 20px;
        }

        .btn:hover {
            background: #105c32;
        }

        .table-wrap {
            overflow-x: auto;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            min-width: 600px;
        }

        th, td {
            padding: 14px 12px;
            text-align: left;
            border-bottom: 1px solid #edf1ee;
            font-size: 14px;
        }

        th {
            color: #68776e;
            background: #f8faf8;
        }

        .empty {
            padding: 28px;
            text-align: center;
            color: #718078;
        }

        .notice {
            padding: 14px 16px;
            border-radius: 8px;
            margin-bottom: 20px;
            background: #e4f6e9;
            color: #176536;
        }

        .error {
            background: #fff0ef;
            color: #a42b26;
        }

        .hamburger {
            display: none;
            border: 0;
            border-radius: 7px;
            padding: 10px 13px;
            background: #116b3a;
            color: white;
            font-size: 20px;
        }

        @media (max-width: 700px) {
            .sidebar {
                display: none;
                z-index: 10;
                width: 245px;
            }

            .sidebar.open {
                display: block;
            }

            .main {
                margin-left: 0;
                padding: 20px 14px;
            }

            .hamburger {
                display: block;
            }

            .form-grid {
                grid-template-columns: 1fr;
            }

            .field.full {
                grid-column: auto;
            }

            .topbar {
                align-items: flex-start;
            }

            h1 {
                font-size: 24px;
            }

            .card {
                padding: 18px;
            }
        }
    </style>
</head>
<body>


<aside class="sidebar" id="sidebar">
    <div class="brand">Universidade</div>

    <nav class="menu">
        <a href="<%= contexto %>/index.jsp">
            ⌂ &nbsp; Painel inicial
        </a>

        <a class="active" href="<%= contexto %>/professores">
            ♙ &nbsp; Professores
        </a>

        <a href="<%= contexto %>/disciplinas">
            ▤ &nbsp; Disciplinas
        </a>

        <a href="<%= contexto %>/aptidoes">
            ✦ &nbsp; Aptidões
        </a>

        <a href="<%= contexto %>/turmas">
            ▦ &nbsp; Turmas
        </a>

        <a href="<%= contexto %>/relatorios">
            ▥ &nbsp; Relatórios
        </a>

        <a href="<%= contexto %>/index.jsp">
            ⏻ &nbsp; Sair
        </a>
    </nav>
</aside>


<main class="main">
    <div class="topbar">
        <div style="display:flex;align-items:flex-start;gap:12px;">
            <button class="hamburger" type="button"
                    onclick="document.getElementById('sidebar').classList.toggle('open')">
                ☰
            </button>

            <div>
                <h1>Professores</h1>
                <p class="subtitle">Gerencie os professores da universidade.</p>
            </div>
        </div>

        <a class="back" href="<%= contexto %>/index.jsp">Voltar ao painel</a>
    </div>
    
<% if ("1".equals(request.getParameter("sucesso"))) { %>
    <div class="notice" id="mensagemSucesso">
        Professor cadastrado com sucesso!
    </div>
<% } %>

    <% if ("duplicado".equals(request.getParameter("erro"))) { %>
        <div class="notice error">
            Já existe um professor com essa matrícula ou e-mail.
        </div>
    <% } %>

    <section class="card">
        <h2>Novo professor</h2>

        <form action="<%= contexto %>/professores" method="post">
            <div class="form-grid">
                <div class="field">
                    <label for="matricula">Matrícula <span class="required">*</span></label>
                    <input id="matricula" name="matricula"
                           maxlength="20" required>
                </div>

                <div class="field">
                    <label for="nome">Nome completo <span class="required">*</span></label>
                    <input id="nome" name="nome"
                           maxlength="120" required>
                </div>

                <div class="field">
                    <label for="email">E-mail <span class="required">*</span></label>
                    <input id="email" name="email" type="email"
                           maxlength="150" required>
                </div>

                <div class="field">
                    <label for="telefone">Telefone</label>
                    <input id="telefone" name="telefone"
                           maxlength="25">
                </div>
            </div>

            <button class="btn" type="submit">Cadastrar professor</button>
        </form>
    </section>

    <section class="card">
        <h2>Professores cadastrados</h2>

        <div class="table-wrap">

<table>
    <thead>
        <tr>
            <th>Matrícula</th>
            <th>Nome</th>
            <th>E-mail</th>
            <th>Telefone</th>
            <th>Ações</th>
        </tr>
    </thead>

    <tbody>
        <% if (professores == null || professores.isEmpty()) { %>
            <tr>
                <td colspan="5" class="empty">
                    Nenhum professor cadastrado.
                </td>
            </tr>
        <% } else {
            for (Professor p : professores) { %>
                <tr>
                    <td><%= escapar(p.getMatricula()) %></td>
                    <td><%= escapar(p.getNome()) %></td>
                    <td><%= escapar(p.getEmail()) %></td>
                    <td><%= escapar(p.getTelefone()) %></td>
                    
<td>
    <a class="btn"
       href="${pageContext.request.contextPath}/professores?acao=editar&matricula=<%= java.net.URLEncoder.encode(p.getMatricula(), "UTF-8") %>">
        Editar
    </a>

    <form method="post"
          action="${pageContext.request.contextPath}/professores"
          style="display: inline;"
          onsubmit="return confirm('Tem certeza de que deseja excluir este professor?');">

        <input type="hidden" name="acao" value="excluir">

        <input type="hidden"
               name="matricula"
               value="<%= escapar(p.getMatricula()) %>">

        <button class="btn"
                type="submit"
                style="background-color: #dc3545;">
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

<%!
    private String escapar(String texto) {
        if (texto == null) {
            return "";
        }

        return texto.replace("&", "&amp;")
                    .replace("<", "&lt;")
                    .replace(">", "&gt;")
                    .replace("\"", "&quot;")
                    .replace("'", "&#39;");
    }
%>
<script>
    document.addEventListener("DOMContentLoaded", function () {
        const mensagem = document.getElementById("mensagemSucesso");

        if (mensagem) {
            setTimeout(function () {
                mensagem.style.transition = "opacity 0.4s ease";
                mensagem.style.opacity = "0";

                setTimeout(function () {
                    mensagem.remove();
                }, 400);
            }, 3000);
        }
    });
</script>
</body>
</html>
