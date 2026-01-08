<!DOCTYPE html>
<html lang="pt-BR">
<head>
<meta charset="UTF-8">
<title>A.T.M.S – Arquivo Restrito</title>
<style>
    body {
        background-color: #2b2b2b;
        color: #dcdcdc;
        font-family: monospace;
        padding: 20px;
    }

    .hidden { display: none; }
    .center { text-align: center; margin-top: 100px; }

    button {
        padding: 10px 20px;
        background: #1f1f1f;
        color: #dcdcdc;
        border: 1px solid #0e3c47; 
        cursor: pointer;
        margin: 5px;
    }
    button:hover { background: #0e3c47; }

    .code-box {
        background: #1b1b1b;
        padding: 15px;
        border: 1px solid #0e3c47;
        width: 300px;
        margin: auto;
    }

    h2 {
        border-bottom: 1px solid #0e3c47;
        padding-bottom: 5px;
        color: #79c7d9;
    }

    h3 { color: #5aaaba; }
    
    pre {
        background: #1a1a1a;
        padding: 10px;
        border-left: 3px solid #0e3c47;
        overflow-x: auto;
    }
</style>
</head>
<body>

<!-- ============ BLOQUEIO DE ACESSO AO SITE ============== -->
<div id="acessoSite" class="center">
    <h1 style="color:#79c7d9;">A.T.M.S – ACESSO RESTRITO</h1>
    <p>Insira o código de autorização do funcionário:</p>
    <div class="code-box">
        <input id="codigoSite" type="password" placeholder="Código..." style="width: 100%; padding: 5px;">
        <button onclick="validarAcessoSite()">Entrar</button>
    </div>
    <p style="color: #777; font-size: 12px;">Código requerido: Nível 4</p>
</div>

<!-- =================== MENU PRINCIPAL =================== -->
<div id="menuPrincipal" class="hidden">
    <h1 style="color:#79c7d9;">A.T.M.S — Arquivo Técnico de Mutação Sintética</h1>
    <p style="color:red">ACESSO RESTRITO — APENAS FUNCIONÁRIOS</p>

    <button onclick="abrirRelatorios()">Relatórios</button>
    <button onclick="abrirEvidencias()">Evidências</button>

    <div id="conteudo"></div>
</div>

<!-- ================ PÁGINA DE RELATÓRIOS ================ -->
<div id="paginaRelatorios" class="hidden">
    <button onclick="voltarMenu()">← Voltar</button>
    <h2>Relatórios Oficiais — Dezembro 2024</h2>

    <h3>Experimento ######</h3>
    <pre>
02/12 — Primeiro teste de estabilidade muscular. ###### apresentou crescimento anormal das
fibras, porém sem perda de controle motor.

05/12 — ###### começou a demonstrar comportamento agressivo ao reflexo de luz.

11/12 — Falha no tranquilizante. ###### quebrou 2 portas internas antes de ser contido.

18/12 — Mutação gerou bolsas de ar sob a pele.

26/12 — Entrou em estado hiperativo. Ordem de isolamento total.

28/12 — ###### desapareceu após queda completa de energia na Seção B.
    </pre>

    <h3>Experimento ######</h3>
    <pre>
02/12 — ###### apresentou comportamento dócil e resposta cognitiva avançada.

07/12 — Começou a imitar fala humana com 70% de precisão.

12/12 — Escapou do recinto usando ferramentas improvisadas.

19/12 — Observou câmeras desligadas por mais de 40 minutos.

23/12 — Recusou alimentação por 48h.

28/12 — Último registro: “###### disse que já entendeu como sair daqui.”
    </pre>

    <h3>Experimento ######</h3>
    <pre>
02/12 — Substância experimental aplicada. Resultados visuais intensos.

06/12 — Técnicos relatam sombras surgindo mesmo sem exposição direta.

10/12 — Induz perda de noção temporal após 3 minutos.

17/12 — Funcionário ouviu sua própria voz chamando por ele.

22/12 — Parecia se propagar pelo som.

28/12 — Arquivos encontrados “que não deveriam existir”.
    </pre>
</div>

<script>
//=========== ACESSO AO SITE ===========
function validarAcessoSite() {
    let codigo = document.getElementById("codigoSite").value;
    if (codigo === "B662") {
        document.getElementById("acessoSite").style.display = "none";
        document.getElementById("menuPrincipal").style.display = "block";
    } else {
        alert("Código inválido.");
    }
}

//=========== RELATÓRIOS ===========
function abrirRelatorios() {
    let c = prompt("Código de acesso aos relatórios:");
    if (c !== "L729") {
        alert("Código incorreto.");
        return;
    }

    document.getElementById("menuPrincipal").style.display = "none";
    document.getElementById("paginaRelatorios").style.display = "block";
}

function voltarMenu() {
    document.getElementById("paginaRelatorios").style.display = "none";
    document.getElementById("menuPrincipal").style.display = "block";
}

//=========== EVIDÊNCIAS ===========
function abrirEvidencias() {
    document.getElementById("conteudo").innerHTML = `
        <h2>Evidências</h2>
        <p>Nenhuma evidência carregada ainda.</p>
    `;
}
</script>

</body>
</html>
