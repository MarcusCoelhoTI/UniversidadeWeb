
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="br.edu.universidade.model.Professor" %>
<%
    Professor professor = (Professor) request.getAttribute("professor");

    if (professor == null) {
        response.sendRedirect(request.getContextPath() + "/professores");
        return;
    }

    String contexto = request.getContextPath();
%>
<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Editar professor | Universidade</title>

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

        h1 {
            margin-top: 0;
            font-size: 29px;
        }

        .subtitle {
            color: #718078;
            margin-bottom: 28px;
        }

        .card {
            max-width: 850px;
            background: white;
            border-radius: 13px;
            padding: 25px;
            box-shadow: 0 3px 15px #183d2510;
        }

        .card h2 {
            font-size: 19px;
            margin-top: 0;
            margin-bottom: 22px;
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

        .full {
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

        input[readonly] {
            background: #f0f3f1;
            color: #66746b;
        }

        .required {
            color: #d33b3b;
        }

        .actions {
            display: flex;
            gap: 10px;
            flex-wrap: wrap;
            margin-top: 24px;
        }

        .btn {
            display: inline-block;
            border: 0;
            border-radius: 7px;
            padding: 12px 18px;
            background: #167541;
            color: white;
            font-weight: bold;
            cursor: pointer;
            text-decoration: none;
            font-size: 14px;
        }

        .btn:hover {
            background: #105c32;
        }

        .btn-secondary {
            background: #e9efeb;
            color: #25332b;
        }

        .btn-secondary:hover {
            background: #dce5df;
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

            .full {
                grid-column: auto;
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
        <a href="<%= contexto %>/index.jsp">⌂ &nbsp; Painel inicial</a>
        <a class="active" href="<%= contexto %>/professores">♙ &nbsp; Professores</a>
        <a href="<%= contexto %>/disciplinas.jsp">▤ &nbsp; Disciplinas</a>
        <a href="<%= contexto %>/aptidoes.jsp">✦ &nbsp; Aptidões</a>
        <a href="<%= contexto %>/turmas.jsp">▦ &nbsp; Turmas</a>
        <a href="<%= contexto %>/relatorios.jsp">▥ &nbsp; Relatórios</a>
        <a href="<%= contexto %>/index.jsp">⏻ &nbsp; Sair</a>
    </nav>
</aside>

<main class="main">
    <div style="display:flex;align-items:flex-start;gap:12px;">
        <button class="hamburger" type="button"
                onclick="document.getElementById('sidebar').classList.toggle('open')">
            ☰
        </button>

        <div>
            <h1>Editar professor</h1>
            <p class="subtitle">
                Atualize os dados do professor selecionado.
            </p>
        </div>
    </div>

    <section class="card">
        <h2>Dados do professor</h2>

        <form action="<%= contexto %>/professores" method="post">
            <input type="hidden" name="acao" value="editar">

            <div class="form-grid">
                <div class="field">
                    <label for="matricula">Matrícula</label>
                    <input id="matricula" name="matricula"
                           value="<%= escapar(professor.getMatricula()) %>"
                           maxlength="20" readonly>
                </div>

                <div class="field">
                    <label for="nome">
                        Nome completo <span class="required">*</span>
                    </label>
                    <input id="nome" name="nome"
                           value="<%= escapar(professor.getNome()) %>"
                           maxlength="120" required>
                </div>

                <div class="field">
                    <label for="email">
                        E-mail <span class="required">*</span>
                    </label>
                    <input id="email" name="email" type="email"
                           value="<%= escapar(professor.getEmail()) %>"
                           maxlength="150" required>
                </div>

                <div class="field">
                    <label for="telefone">Telefone</label>
                    <input id="telefone" name="telefone"
                           value="<%= escapar(professor.getTelefone()) %>"
                           maxlength="25">
                </div>
            </div>

            <div class="actions">
                <button class="btn" type="submit">Salvar alterações</button>
                <a class="btn btn-secondary"
                   href="<%= contexto %>/professores">Cancelar</a>
            </div>
        </form>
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

</body>
</html>
