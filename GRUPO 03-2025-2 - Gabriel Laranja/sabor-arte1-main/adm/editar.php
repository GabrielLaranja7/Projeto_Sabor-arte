<?php
session_start();
include(__DIR__ . '/../conexao.php');

// ======================= VERIFICAÇÃO DE ADMIN =======================

if (!isset($_SESSION['admin'])) {
    header("Location: ../login.php");
    exit;
}

// ======================= VERIFICA ID =======================

if (!isset($_GET['id']) || !is_numeric($_GET['id'])) {
    die("ID inválido ou não informado. <a href='usuario.php'>Voltar</a>");
}
$id = intval($_GET['id']);

// ======================= BUSCA CLIENTE =======================

$sql_cliente = "SELECT * FROM clientes WHERE id = ?";
$stmt = $mysqli->prepare($sql_cliente);
$stmt->bind_param("i", $id);
$stmt->execute();
$query_cliente = $stmt->get_result();

if ($query_cliente->num_rows == 0) {
    die("Cliente não encontrado. <a href='usuario.php'>Voltar</a>");
}

$cliente = $query_cliente->fetch_assoc();

$mensagem = "";
$sucesso  = false;

// ======================= FUNÇÕES AUXILIARES =======================

function limpar_texto($str, $allow_plus = false) {
    if ($allow_plus) {
        return preg_replace("/[^0-9+() -]/", "", $str);
    } else {
        return preg_replace("/[^0-9]/", "", $str);
    }
}

function validar_cpf($cpf) {
    $cpf = preg_replace('/[^0-9]/', '', $cpf);
    if (strlen($cpf) != 11) return false;
    if (preg_match('/(\d)\1{10}/', $cpf)) return false;

    for ($t = 9; $t < 11; $t++) {
        $d = 0;
        for ($c = 0; $c < $t; $c++) {
            $d += $cpf[$c] * (($t + 1) - $c);
        }
        $d = ((10 * $d) % 11) % 10;
        if ($cpf[$c] != $d) return false;
    }
    return true;
}

// ======================= PROCESSAMENTO DO FORM =======================

if ($_SERVER["REQUEST_METHOD"] === "POST") {

    // --- Coleta ---
    $nome        = trim($_POST['nome'] ?? '');
    $materno     = trim($_POST['materno'] ?? '');
    $genero      = trim($_POST['genero'] ?? '');
    $nascimento  = trim($_POST['nascimento'] ?? '');
    $cpf         = trim($_POST['cpf'] ?? '');
    $email       = trim($_POST['email'] ?? '');
    $telefone    = trim($_POST['telefone'] ?? '');
    $telefonefixo= trim($_POST['telefonefixo'] ?? '');
    $cep         = trim($_POST['cep'] ?? '');
    $endereco    = trim($_POST['endereco'] ?? '');
    $num_casa    = trim($_POST['numerocasa'] ?? '');
    $complemento = trim($_POST['complemento'] ?? '');
    $login       = trim($_POST['login'] ?? '');

    $senha       = $_POST['senha'] ?? '';
    $confirmar   = $_POST['confirmarSenha'] ?? '';

    // Limpa campos numéricos
    $telefone     = limpar_texto($telefone);
    $telefonefixo = limpar_texto($telefonefixo);
    $cpf          = limpar_texto($cpf);
    $cep          = limpar_texto($cep);

    $erros = [];
    $mensagem = "";

    // ======================= VALIDAÇÕES CAMPO A CAMPO =======================

    // Nome
    if (empty($nome) || strlen($nome) < 7 || strlen($nome) > 61) {
        $erros[] = "Preencha o nome completo.";
    }

    // Email
    if (empty($email) || !filter_var($email, FILTER_VALIDATE_EMAIL)) {
        $erros[] = "Preencha um e-mail válido.";
    }

    // Celular (11 dígitos com DDD + 9)
    if (!preg_match('/^[1-9]{2}9[0-9]{8}$/', $telefone)) {
        $erros[] = "O celular deve conter DDD + número no formato (DD) 9XXXX-XXXX (11 dígitos).";
    }

    // Telefone fixo (opcional – 10 dígitos com DDD)
    if (!empty($telefonefixo) && !preg_match('/^[1-9]{2}[0-9]{8}$/', $telefonefixo)) {
        $erros[] = "O telefone fixo deve conter DDD + número no formato (DD) XXXX-XXXX (10 dígitos).";
    }

    // CPF
    if (!validar_cpf($cpf)) {
        $erros[] = "CPF inválido.";
    }

    // Nome materno
    if (empty($materno) || strlen($materno) < 8 || strlen($materno) > 60) {
        $erros[] = "O nome materno deve ter entre 8 e 60 caracteres.";
    }

    // Gênero
    if (empty($genero)) {
        $erros[] = "Selecione o gênero.";
    }

    // Data de nascimento
    if (!empty($nascimento)) {
        $anoNascimento = (int)date('Y', strtotime($nascimento));
        if ($anoNascimento < 1920 || $anoNascimento > date('Y')) {
            $erros[] = "Ano de nascimento inválido.";
        }
    }

    // CEP
    if (strlen($cep) != 8) {
        $erros[] = "CEP deve conter 8 dígitos.";
    }

    // Login (6 letras exatas)
    if (!preg_match('/^[A-Za-z]{6}$/', $login)) {
        $erros[] = "O login deve conter exatamente 6 letras (A–Z).";
    }

    // ======================= SENHA OPCIONAL =======================

    // Por padrão, mantém a senha antiga
    $senhaFinal = $cliente['Senha'];

    if ($senha !== '' || $confirmar !== '') {
        if ($senha !== $confirmar) {
            $erros[] = "As senhas não coincidem.";
        } elseif (strlen($senha) !== 8) {
            $erros[] = "A senha deve ter exatamente 8 caracteres.";
        } elseif (preg_match('/[0-9]/', $senha)) {
            $erros[] = "A senha não pode conter números.";
        } else {
            $senhaFinal = password_hash($senha, PASSWORD_DEFAULT);
        }
    }

    // ======================= LOGIN DUPLICADO =======================

    if (empty($erros)) {
        $sqlLogin = "SELECT id FROM clientes WHERE login = ? AND id != ?";
        $stmtLogin = $mysqli->prepare($sqlLogin);
        $stmtLogin->bind_param("si", $login, $id);
        $stmtLogin->execute();
        $stmtLogin->store_result();

        if ($stmtLogin->num_rows > 0) {
            $erros[] = "Login já existe. Escolha outro.";
        }

        $stmtLogin->close();
    }

    // ======================= SE HÁ ERROS =======================

    if (!empty($erros)) {
        $mensagem = "<p style='color:red;'><b>ERROS:<br>" . implode("<br>", $erros) . "</b></p>";
    } else {
        // ======================= UPDATE FINAL =======================

        $sqlUpdate = "UPDATE clientes SET 
            nome=?, email=?, telefone=?, telefonefixo=?, nascimento=?, CPF=?, CEP=?, 
            Senha=?, num_casa=?, complemento=?, endereco=?, materno=?, genero=?, login=?
            WHERE id=?";

        $stmtUpdate = $mysqli->prepare($sqlUpdate);
        $stmtUpdate->bind_param(
            "ssssssssssssssi",
            $nome, $email, $telefone, $telefonefixo, $nascimento, $cpf, $cep,
            $senhaFinal, $num_casa, $complemento, $endereco, $materno, $genero, $login, $id
        );

        if ($stmtUpdate->execute()) {
            $sucesso = true;

            // Atualiza os dados em $cliente para refletir na tela
            $cliente['nome']         = $nome;
            $cliente['materno']      = $materno;
            $cliente['genero']       = $genero;
            $cliente['nascimento']   = $nascimento;
            $cliente['CPF']          = $cpf;
            $cliente['email']        = $email;
            $cliente['telefone']     = $telefone;
            $cliente['telefonefixo'] = $telefonefixo;
            $cliente['CEP']          = $cep;
            $cliente['endereco']     = $endereco;
            $cliente['num_casa']     = $num_casa;
            $cliente['complemento']  = $complemento;
            $cliente['login']        = $login;

        } else {
            $mensagem = "Erro ao atualizar: " . $stmtUpdate->error;
        }

        $stmtUpdate->close();
    }
}
?>
<!DOCTYPE html>
<html lang="pt-BR">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Editar Cliente</title>
<link rel="stylesheet" href="css/editar.css">
<script src="../js/dark.js" defer></script>
<script src="../js/login.js" defer></script>
<script src="../js/navbar.js" defer></script>
</head>
<body>

<header class="opcoes">
    <nav class="container-navbar">
        <div class="nav-esquerda">
            <a href="home-adm.php" class="text">Home</a>
            <a href="usuario.php" class="text">Usuários</a>
            <a href="usuariologado" class="text">Log</a>
            <a href="historico.php" class="text">Vendas</a>
        </div>
        <div class="usuario-box">
        <?php if (isset($_SESSION['admin']) && !empty($_SESSION['admin'])): ?>
            <span id="nome-usuario" class="text">
              <?= htmlspecialchars($_SESSION['nome_admin']) ?>
            </span>
            <img 
              id="usuario-icone" 
              src="https://img.icons8.com/ios-filled/50/FFFFFF/user-male-circle.png"
              alt="Usuário"
              onclick="toggleMenu()"
            >
            <div class="submenu-usuario" id="submenu-usuario">
              <a href="editar-produtos.php">Editar produtos</a>
              <a href="../logout.php">Sair</a>
            </div>
        <?php else: ?>
            <a href="../login.php" class="text">Login</a>
        <?php endif; ?>
        </div>
    </nav>
</header>

<main>
<section class="container">
<h2>Editar Dados do Cliente</h2>

<?= $mensagem ?>

<form method="POST">

<fieldset>
<legend>Dados pessoais</legend>

<label>NOME COMPLETO</label>
<input type="text" name="nome" class="input" value="<?= htmlspecialchars($cliente['nome']) ?>" required>

<label>NOME MATERNO</label>
<input type="text" name="materno" class="input" value="<?= htmlspecialchars($cliente['materno']) ?>" required>

<label>GÊNERO</label>
<select name="genero" class="input" required>
  <option value="">Selecione...</option>
  <option value="Masculino" <?= ($cliente['genero'] == "Masculino") ? "selected" : "" ?>>Masculino</option>
  <option value="Feminino" <?= ($cliente['genero'] == "Feminino") ? "selected" : "" ?>>Feminino</option>
  <option value="Outro" <?= ($cliente['genero'] == "Outro") ? "selected" : "" ?>>Outro</option>
</select>

<label>DATA DE NASCIMENTO</label>
<input type="date" name="nascimento" class="input" value="<?= htmlspecialchars($cliente['nascimento']) ?>">

<label>CPF</label>
<input type="text" name="cpf" class="input" value="<?= htmlspecialchars($cliente['CPF']) ?>" required>
</fieldset>

<fieldset>
<legend>Contato</legend>

<label>E-MAIL</label>
<input type="email" name="email" class="input" value="<?= htmlspecialchars($cliente['email']) ?>" required>

<label>TELEFONE CELULAR</label>
<input type="text" name="telefone" class="input" value="<?= htmlspecialchars($cliente['telefone']) ?>" required>

<label>TELEFONE FIXO</label>
<input type="text" name="telefonefixo" class="input" value="<?= htmlspecialchars($cliente['telefonefixo']) ?>">
</fieldset>

<fieldset>
<legend>Endereço</legend>

<label>CEP</label>
<input type="text" id="cep" name="cep" class="input" value="<?= htmlspecialchars($cliente['CEP']) ?>" required>

<label>ENDEREÇO</label>
<input type="text" id="endereco" name="endereco" class="input" value="<?= htmlspecialchars($cliente['endereco']) ?>">

<label>NÚMERO</label>
<input type="text" name="numerocasa" class="input" value="<?= htmlspecialchars($cliente['num_casa']) ?>">

<label>COMPLEMENTO</label>
<input type="text" name="complemento" class="input" value="<?= htmlspecialchars($cliente['complemento']) ?>">
</fieldset>

<fieldset>
<legend>Acesso ao sistema</legend>

<label>LOGIN</label>
<input type="text" name="login" class="input" value="<?= htmlspecialchars($cliente['login']) ?>" required>


</fieldset>

<button type="submit" class="btn">SALVAR ALTERAÇÕES</button>
<a href="usuario.php" class="btn">VOLTAR</a>

</form>

<img id="dark-btn" src="https://cdn-icons-png.flaticon.com/128/6077/6077517.png" alt="Ativar tema escuro">
<img id="light-btn" src="https://cdn-icons-png.flaticon.com/128/6077/6077095.png" alt="Ativar tema claro" style="display:none;">

<!-- Modal de sucesso -->
<div id="modal-sucesso" class="modal" style="display: none;">
    <div class="modal-conteudo">
        <span class="fechar" id="fechar-modal">&times;</span>
        <p>✅ Cadastro editado com sucesso!</p>
    </div>
</div>

</section>
</main>

<script>
// ViaCEP no admin editar
document.getElementById('cep').addEventListener('blur', async function () {
    const cep = this.value.replace(/\D/g, '');
    if (cep.length !== 8) {
        alert('CEP inválido. Deve conter 8 dígitos.');
        return;
    }

    try {
        const response = await fetch(`https://viacep.com.br/ws/${cep}/json/`);
        if (!response.ok) throw new Error('Erro ao consultar ViaCEP.');

        const data = await response.json();
        if (data.erro) {
            alert('CEP não encontrado.');
            return;
        }

        document.getElementById('endereco').value = data.logradouro || '';
    } catch (e) {
        console.error(e);
        alert('Erro ao buscar CEP. Verifique sua conexão.');
    }
});

<?php if ($sucesso): ?>
// Modal + redirecionamento
(function() {
    const modal = document.getElementById("modal-sucesso");
    modal.style.display = "flex";

    const irParaUsuarios = () => window.location.href = "usuario.php";

    document.getElementById("fechar-modal").onclick = irParaUsuarios;
    modal.onclick = (e) => { if (e.target === modal) irParaUsuarios(); };

    setTimeout(irParaUsuarios, 3000);
})();
<?php endif; ?>
</script>

</body>
</html>
