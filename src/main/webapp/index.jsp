<!-- mvsc -->
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="pt-BR">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Sistema de Gestão Universitária</title>

<style>
:root {
	--verde-escuro: #124b36;
	--verde-medio: #176b4d;
	--verde: #21845d;
	--verde-claro: #e7f4ee;
	--fundo: #f3f7f5;
	--texto: #263b34;
	--texto-suave: #71847b;
}

* {
	box-sizing: border-box;
}

body {
	margin: 0;
	font-family: "Segoe UI", Arial, sans-serif;
	background: var(--fundo);
	color: var(--texto);
}

/* =========================
   MENU LATERAL
========================= */
.sidebar {
	position: fixed;
	inset: 0 auto 0 0;
	width: 260px;
	height: 100vh;
	background: linear-gradient(180deg, var(--verde-escuro), #0d392a);
	color: white;
	display: flex;
	flex-direction: column;
	padding: 20px 13px;
	z-index: 1001;
	overflow-y: auto;
	transition: transform 0.28s ease;
}

.logo {
	min-height: 100px;
	display: flex;
	align-items: center;
	justify-content: center;
	gap: 12px;
	border-bottom: 1px solid rgba(255, 255, 255, .15);
	margin-bottom: 25px;
}

.logo-icone {
	font-size: 43px;
}

.logo-texto {
	font-size: 17px;
	font-weight: bold;
	line-height: 1.5;
}

.logo-texto small {
	font-weight: normal;
	font-size: 12px;
}

.menu {
	display: flex;
	flex-direction: column;
	gap: 9px;
}

.menu a {
	display: flex;
	align-items: center;
	gap: 14px;
	padding: 15px 13px;
	color: #edf7f1;
	text-decoration: none;
	font-size: 15px;
	border-radius: 9px;
	transition: background .2s;
}

.menu a:hover, .menu a.ativo {
	background: rgba(151, 222, 184, .23);
	color: #fff;
}

.menu-icone {
	width: 26px;
	flex-shrink: 0;
	text-align: center;
	font-size: 21px;
}

/* BOTÃO SAIR: SOMENTE O SÍMBOLO BRANCO */
.sair {
	margin-top: auto;
	padding-top: 16px;
	border-top: 1px solid rgba(255, 255, 255, .2);
	display: flex;
	justify-content: flex-start;
}

.botao-sair {
	width: 48px;
	height: 48px;
	display: flex;
	align-items: center;
	justify-content: center;
	border: 0;
	border-radius: 10px;
	background: transparent;
	color: #fff;
	text-decoration: none;
	font-size: 29px;
	cursor: pointer;
}

.botao-sair:hover {
	background: rgba(255, 255, 255, .16);
	color: #fff;
}

/* =========================
   FUNDO DO MENU MOBILE
========================= */
.fundo-menu {
	display: none;
}

/* =========================
   ÁREA PRINCIPAL
========================= */
.conteudo {
	margin-left: 260px;
	min-height: 100vh;
	display: flex;
	flex-direction: column;
}

/* CABEÇALHO */
.cabecalho {
	min-height: 110px;
	background: linear-gradient(110deg, var(--verde-medio), #2b805e);
	color: white;
	padding: 24px 35px;
	display: flex;
	align-items: center;
	justify-content: space-between;
	gap: 20px;
}

.cabecalho-titulo {
	display: flex;
	align-items: center;
	gap: 17px;
	min-width: 0;
}

.cabecalho-icone {
	font-size: 42px;
}

.cabecalho h1 {
	font-size: 25px;
	margin: 0 0 6px;
}

.cabecalho p {
	margin: 0;
	opacity: .92;
}

.usuario {
	font-size: 14px;
	white-space: nowrap;
}

/* BOTÃO HAMBÚRGUER */
.botao-menu {
	display: none;
	align-items: center;
	justify-content: center;
	width: 44px;
	height: 44px;
	flex-shrink: 0;
	border: 1px solid rgba(255, 255, 255, .35);
	border-radius: 8px;
	background: rgba(255, 255, 255, .12);
	color: white;
	font-size: 27px;
	cursor: pointer;
}

.botao-menu:hover {
	background: rgba(255, 255, 255, .24);
}

/* =========================
   CONTEÚDO DA HOME
========================= */
.principal {
	flex: 1;
	padding: 35px;
}

.cartao-boas-vindas {
	background: white;
	padding: 32px;
	border-radius: 13px;
	box-shadow: 0 4px 20px rgba(24, 73, 51, .05);
}

.boas-vindas {
	display: flex;
	align-items: center;
	gap: 25px;
	padding-bottom: 28px;
	border-bottom: 1px solid #d5e9df;
}

.boas-vindas-icone {
	width: 105px;
	height: 105px;
	min-width: 105px;
	border-radius: 50%;
	background: var(--verde-claro);
	display: flex;
	align-items: center;
	justify-content: center;
	font-size: 49px;
}

.boas-vindas h2 {
	margin: 0 0 10px;
	color: #216649;
	font-size: 34px;
}

.boas-vindas p {
	margin: 0;
	color: #566c62;
	font-size: 17px;
	line-height: 1.7;
}

.secao-menu {
	margin-top: 26px;
}

.secao-menu h3 {
	color: #21734f;
	font-size: 23px;
	margin: 0 0 20px;
}

/* CARTÕES DE ACESSO */
.atalhos {
	display: grid;
	grid-template-columns: repeat(5, minmax(0, 1fr));
	gap: 14px;
}

.atalho {
	min-height: 125px;
	padding: 18px 8px;
	border-radius: 10px;
	background: #e9f5ef;
	color: #176b4d;
	text-decoration: none;
	display: flex;
	flex-direction: column;
	align-items: center;
	justify-content: center;
	gap: 13px;
	text-align: center;
	transition: transform .2s, background .2s;
}

.atalho:hover {
	background: #d6ecdf;
	transform: translateY(-3px);
}

.atalho-icone {
	font-size: 31px;
}

.atalho strong {
	font-size: 14px;
}

/* RODAPÉ */
.rodape {
	margin: 0 35px;
	padding: 22px 10px;
	border-top: 1px solid #b9dccc;
	color: var(--texto-suave);
	text-align: center;
	font-size: 12px;
}

.rodape p {
	margin: 5px 0;
}

/* =========================
   TELAS INTERMEDIÁRIAS
========================= */
@media ( max-width : 1100px) {
	.atalhos {
		grid-template-columns: repeat(3, minmax(0, 1fr));
	}
	.principal {
		padding: 25px;
	}
	.cartao-boas-vindas {
		padding: 25px;
	}
}

/* =========================
   TABLETS E CELULARES
========================= */
@media ( max-width : 700px) {
	/* Menu escondido até clicar no hambúrguer */
	.sidebar {
		width: 270px;
		max-width: 85vw;
		transform: translateX(-100%);
		box-shadow: 5px 0 25px rgba(0, 0, 0, .18);
	}
	.sidebar.menu-aberto {
		transform: translateX(0);
	}

	/* Fundo escuro atrás do menu */
	.fundo-menu.visivel {
		display: block;
		position: fixed;
		inset: 0;
		background: rgba(8, 28, 20, .55);
		z-index: 1000;
	}
	.conteudo {
		margin-left: 0;
		width: 100%;
	}
	.cabecalho {
		padding: 18px;
		justify-content: flex-start;
		gap: 14px;
		min-height: 85px;
	}
	.botao-menu {
		display: inline-flex;
	}
	.cabecalho-titulo {
		gap: 10px;
	}
	.cabecalho h1 {
		font-size: 18px;
		line-height: 1.3;
	}
	.cabecalho p {
		font-size: 13px;
	}
	.cabecalho-icone, .usuario {
		display: none;
	}
	.principal {
		padding: 16px;
	}
	.cartao-boas-vindas {
		padding: 22px;
	}
	.boas-vindas {
		flex-direction: column;
		align-items: flex-start;
		gap: 18px;
	}
	.boas-vindas h2 {
		font-size: 28px;
	}
	.boas-vindas p {
		font-size: 15px;
	}
	.atalhos {
		grid-template-columns: repeat(2, minmax(0, 1fr));
	}
	.rodape {
		margin: 0 16px;
	}
}

/* CELULARES MUITO ESTREITOS */
@media ( max-width : 360px) {
	.cabecalho h1 {
		font-size: 16px;
	}
	.atalhos {
		grid-template-columns: 1fr;
	}
}
</style>
</head>

<body>

	<!-- MENU LATERAL -->
	<aside class="sidebar" id="menuLateral">

		<div class="logo">
			<span class="logo-icone">🎓</span> <span class="logo-texto">
				UNIVERSIDADE<br> <small>Departamento de Ensino</small>
			</span>
		</div>


		<nav class="menu" aria-label="Menu principal">
			<a class="ativo" href="${pageContext.request.contextPath}/index.jsp">
				<span class="menu-icone">⌂</span> Início
			</a> <a href="${pageContext.request.contextPath}/professores"> <span
				class="menu-icone">♟</span> Professores
			</a> <a href="${pageContext.request.contextPath}/disciplinas"> <span
				class="menu-icone">▤</span> Disciplinas
			</a> <a href="${pageContext.request.contextPath}/aptidoes"> <span
				class="menu-icone">◎</span> Aptidões
			</a> <a href="${pageContext.request.contextPath}/turmas"> <span
				class="menu-icone">♟</span> Turmas
			</a> <a href="${pageContext.request.contextPath}/relatorios"> <span
				class="menu-icone">▥</span> Relatórios
			</a>
		</nav>

		<!-- Somente o símbolo branco de sair -->
		<div class="sair">
			<a href="index.jsp" class="botao-sair" aria-label="Sair" title="Sair">
				&#9211; </a>
		</div>

	</aside>

	<!-- FUNDO ESCURECIDO NO MOBILE -->
	<div class="fundo-menu" id="fundoMenu"></div>

	<!-- ÁREA PRINCIPAL -->
	<div class="conteudo">

		<header class="cabecalho">

			<!-- Botão hambúrguer -->
			<button type="button" class="botao-menu" id="botaoMenu"
				aria-label="Abrir menu" aria-expanded="false"
				aria-controls="menuLateral">

				<span id="iconeMenu">&#9776;</span>
			</button>

			<div class="cabecalho-titulo">
				<span class="cabecalho-icone">🎓</span>

				<div>
					<h1>Sistema de Gestão Universitária</h1>
					<p>Departamento de Ensino</p>
				</div>
			</div>

			<div class="usuario">👤 Administrador</div>

		</header>

		<main class="principal">

			<section class="cartao-boas-vindas">

				<div class="boas-vindas">

					<div class="boas-vindas-icone">🎓</div>

					<div>
						<h2>Bem-vindo!</h2>

						<p>Sistema para gerenciar professores, disciplinas, aptidões e
							histórico de turmas.</p>
					</div>

				</div>

				<div class="secao-menu">

					<h3>Menu principal</h3>


					<div class="atalhos">

						<a class="atalho"
							href="${pageContext.request.contextPath}/professores"> <span
							class="atalho-icone">♟</span> <strong>Professores</strong>
						</a> <a class="atalho"
							href="${pageContext.request.contextPath}/disciplinas"> <span
							class="atalho-icone">▤</span> <strong>Disciplinas</strong>
						</a> <a class="atalho"
							href="${pageContext.request.contextPath}/aptidoes"> <span
							class="atalho-icone">◎</span> <strong>Aptidões</strong>
						</a> <a class="atalho"
							href="${pageContext.request.contextPath}/turmas"> <span
							class="atalho-icone">♟</span> <strong>Turmas</strong>
						</a> <a class="atalho"
							href="${pageContext.request.contextPath}/relatorios"> <span
							class="atalho-icone">▥</span> <strong>Relatórios</strong>
						</a>

					</div>


				</div>

			</section>

		</main>

		<footer class="rodape">
			<p>Universidade &nbsp; | &nbsp; Departamento de Ensino &nbsp; |
				&nbsp; Sistema de Gestão Universitária</p>

			<p>🌿 Juntos pelo conhecimento</p>
		</footer>

	</div>

	<!-- FUNCIONAMENTO DO MENU HAMBÚRGUER -->
	<script>
		(function() {
			const botao = document.getElementById("botaoMenu");
			const menu = document.getElementById("menuLateral");
			const fundo = document.getElementById("fundoMenu");
			const icone = document.getElementById("iconeMenu");

			function abrirMenu() {
				menu.classList.add("menu-aberto");
				fundo.classList.add("visivel");

				botao.setAttribute("aria-expanded", "true");
				botao.setAttribute("aria-label", "Fechar menu");
				icone.innerHTML = "&times;";

				document.body.style.overflow = "hidden";
			}

			function fecharMenu() {
				menu.classList.remove("menu-aberto");
				fundo.classList.remove("visivel");

				botao.setAttribute("aria-expanded", "false");
				botao.setAttribute("aria-label", "Abrir menu");
				icone.innerHTML = "&#9776;";

				document.body.style.overflow = "";
			}

			botao.addEventListener("click", function() {
				if (menu.classList.contains("menu-aberto")) {
					fecharMenu();
				} else {
					abrirMenu();
				}
			});

			fundo.addEventListener("click", fecharMenu);

			menu.querySelectorAll("a").forEach(function(link) {
				link.addEventListener("click", fecharMenu);
			});

			document.addEventListener("keydown", function(evento) {
				if (evento.key === "Escape") {
					fecharMenu();
				}
			});

			window.addEventListener("resize", function() {
				if (window.innerWidth > 700) {
					fecharMenu();
				}
			});
		})();
	</script>

</body>
</html>
