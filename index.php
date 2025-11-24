<?php
session_start();
require 'db.php';
require 'helpers.php';

// Se não for logado nem visitante, redireciona
if (!isset($_SESSION['user_id']) && !isset($_SESSION['visitante'])) {
  header("Location: inicio.php");
  exit();
}

$visitante = isset($_SESSION['visitante']) && $_SESSION['visitante'] === true;

// Lista de tópicos disponíveis
$topicos = [
  "Treinamento",
  "Desmotivação",
  "Problemas com Senhas",
  "Comunicação Interna",
  "Infraestrutura",
  "Gestão de Acesso",
  "Atualizações e Patches",
  "Segurança Física",
  "Entre Outros"
];

// Filtro por tópico
$filtro = '';
if (isset($_GET['topico']) && $_GET['topico'] !== '') {
  $pesquisa = $conn->real_escape_string($_GET['topico']);
  $filtro = "WHERE posts.topico = '$pesquisa'";
}

// Busca posts com filtro
$sql = "SELECT posts.*, users.nome AS autor, COUNT(likes.id) AS like_count
        FROM posts 
        JOIN users ON posts.user_id = users.id 
        LEFT JOIN likes ON posts.id = likes.post_id
        $filtro
        GROUP BY posts.id
        ORDER BY like_count DESC";
$result = $conn->query($sql);
?>
<!DOCTYPE html>
<html lang="pt-br">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Fórum AGRIOT 🌐</title>
  <link rel="stylesheet" href="CSS/style.css">
  <style>
    body {
      font-family: Arial, sans-serif;
      background: #0d1117;
      color: #e6edf3;
      margin: 0;
      padding: 0;
    }
    .botao {
  display: inline-block;
  background-color: #007bff;
  color: white;
  padding: 8px 16px;
  margin: 5px;
  text-decoration: none;
  border-radius: 5px;
  font-weight: bold;
  transition: background-color 0.3s ease;
}

.botao:hover {
  background-color: #3b96f8ff;
}

.botao.sair {
  background-color: #c02f3eff;
}

.botao.sair:hover {
  background-color: #a71d2a;
}
    nav {
      background: #161b22;
      display: flex;
      justify-content: space-between;
      align-items: center;
      padding: 15px 30px;
      border-bottom: 1px solid #30363d;
    }
    nav .logo {
      font-size: 1.4em;
      font-weight: bold;
      color: #58a6ff;
    }
    nav ul {
      list-style: none;
      display: flex;
      gap: 20px;
    }
    nav ul li a {
      color: #e6edf3;
      text-decoration: none;
      transition: 0.3s;
    }
    nav ul li a:hover {
      color: #58a6ff;
    }
    .container {
      max-width: 900px;
      margin: 40px auto;
      background: #161b22;
      padding: 20px;
      border-radius: 10px;
      box-shadow: 0 0 15px rgba(0,0,0,0.3);
    }
    h2 {
      text-align: center;
      color: #58a6ff;
      margin-bottom: 20px;
    }
    .banner-visitante {
      text-align: center;
      background: rgba(255,255,255,0.05);
      color: #c9d1d9;
      padding: 10px;
      border-radius: 8px;
      margin-bottom: 25px;
      border: 1px solid #30363d;
    }
    .search-box {
      text-align: center;
      margin-bottom: 30px;
    }
    .search-box select {
      padding: 10px;
      width: 60%;
      border-radius: 5px;
      border: none;
      outline: none;
      font-size: 1em;
      background: #0d1117;
      color: #e6edf3;
    }
    .search-box button {
      padding: 10px 15px;
      background: #238636;
      color: white;
      border: none;
      border-radius: 5px;
      cursor: pointer;
      margin-left: 5px;
      transition: 0.3s;
    }
    .search-box button:hover {
      background: #2ea043;
    }
    .post {
      background: #0d1117;
      border: 1px solid #30363d;
      border-radius: 8px;
      padding: 15px;
      margin-bottom: 20px;
      transition: 0.3s;
    }
    .post:hover {
      border-color: #58a6ff;
    }
    button {
      background-color: #007bff;
      color: white;
      border: none;
      padding: 6px 12px;
      border-radius: 4px;
      cursor: pointer;
    }
    button:hover {
      background-color: #0056b3;
    }

    .post small {
      display: block;
      color: #8b949e;
      margin-top: 10px;
    }
    
    .resposta {
      margin-left: 20px;
      background: #161b22;
      border-left: 3px solid #58a6ff;
      padding: 10px;
      border-radius: 5px;
      margin-top: 10px;
    }
    .resposta small {
      color: #8b949e;
    }
    form.responder {
      margin-top: 10px;
      display: flex;
      flex-direction: column;
    }
    form.responder textarea {
      resize: none;
      padding: 10px;
      border-radius: 5px;
      border: none;
      margin-bottom: 10px;
      background: #0d1117;
      color: #e6edf3;
    }
    form.responder label {
      display: flex;
      align-items: center;
      gap: 5px;
      font-size: 0.9em;
      color: #c9d1d9;
      margin-bottom: 8px;
    }
    form.responder button {
      align-self: flex-end;
      background: #238636;
      border: none;
      color: white;
      padding: 8px 15px;
      border-radius: 5px;
      cursor: pointer;
      transition: 0.3s;
    }
    form.responder button:hover {
      background: #2ea043;
    }
  </style>
</head>
<body>
  <nav>
    <div class="logo">Fórum AGRIOT 🌐</div>
    <ul>
      <li><a href="inicio.php" class="botao">🏠Início</a></li>
      <?php if (!$visitante): ?>
        <li><a href="new_post.php" class="botao">➕Novo Tópico</a></li>
        <?php if ($_SESSION['nivel'] == 'admin'): ?>
          <li><a href="admin.php">Painel Admin</a></li>
        <?php endif; ?>
        <li><a href="logout.php" class="botao sair">🔓Sair</a></li>
      <?php else: ?>
        <li><a href="logout_visitante.php">🔓Sair</a></li>
      <?php endif; ?>
    </ul>
  </nav>

  <div class="container">
    <h2>Discussões sobre IoT e Segurança</h2>

    <?php if ($visitante): ?>
      <div class="banner-visitante">
        ⚠️ Você está acessando como <strong>visitante</strong>. Faça login para criar ou responder tópicos.
      </div>
    <?php endif; ?>

    <div class="search-box">
      <form method="GET" action="">
        <select name="topico">
          <option value="">Todos os Tópicos</option>
          <?php foreach ($topicos as $t): ?>
            <option value="<?= $t ?>" <?= (isset($_GET['topico']) && $_GET['topico'] == $t) ? 'selected' : '' ?>>
              <?= $t ?>
            </option>
          <?php endforeach; ?>
        </select>
        <button type="submit">Filtrar</button>
      </form>
    </div>

    <?php while($row = $result->fetch_assoc()): ?>
      <div class="post">
        <h3>
          <?= htmlspecialchars($row['titulo']); ?> 
          <small>(<?= !empty($row['topico']) ? htmlspecialchars($row['topico']) : 'Entre Outros'; ?>)</small>
        </h3>
        <p><?= nl2br(htmlspecialchars($row['conteudo'])); ?></p>
        <small>Autor: <?= $row['anonimo'] ? 'Anônimo' : htmlspecialchars($row['autor']); ?></small>
        
        <?php if (!$visitante && isset($_SESSION['user_id'])): ?>
          <form method="post" action="like.php">
            <input type="hidden" name="post_id" value="<?= $row['id']; ?>">
            <button type= "submit"> 👍 Curtir (<?= $row['like_count']; ?>)</button>
          </form>
        <?php else: ?>
          <p>👍 Curtidas: <?= $row['like_count']; ?></p>
        <?php endif; ?>
        
            <!-- Respostas -->
        <?php
          $post_id = $row['id'];
          $sql_respostas = "SELECT respostas.*, users.nome AS autor FROM respostas 
                            JOIN users ON respostas.user_id = users.id 
                            WHERE respostas.post_id = $post_id 
                            ORDER BY respostas.id ASC";
          $res = $conn->query($sql_respostas);
          while($r = $res->fetch_assoc()):
        ?>
          <div class="resposta">
            <p><?= nl2br(htmlspecialchars($r['conteudo'])); ?></p>
            <small><?= $r['anonimo'] ? 'Anônimo' : htmlspecialchars($r['autor']); ?> - <?= $r['data']; ?></small>
          </div>
        <?php endwhile; ?>

        <!-- Formulário de resposta -->
        <?php if (!$visitante): ?>
          <form class="responder" method="POST" action="responder.php">
            <textarea name="conteudo" rows="3" placeholder="Escreva sua resposta..." required></textarea>
            <label><input type="checkbox" name="anonimo"> Responder anonimamente</label>
            <input type="hidden" name="post_id" value="<?= $post_id; ?>">
            <button type="submit">Responder</button>
          </form>
        <?php else: ?>
          <p style="color:#8b949e; margin-top:10px;">🔒 Login necessário para responder.</p>
        <?php endif; ?>
      </div>
    <?php endwhile; ?>
  </div>
</body>
</html>
