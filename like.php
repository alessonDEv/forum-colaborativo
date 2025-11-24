<?php
include 'db.php';
session_start();

$post_id = $_POST['post_id'];
$user_id = $_SESSION['user_id'];

//verifica se o usuário já curti o post
$check = $conn -> prepare("SELECT * FROM LIKES WHERE post_id = ? AND user_id = ?");
$check -> bind_param("ii", $post_id, $user_id);
$check -> execute();
$result = $check -> get_result();

if($result -> num_rows == 0){
      $stmt = $conn->prepare("INSERT INTO likes (post_id, user_id) VALUES (?, ?)");
    $stmt -> bind_param("ii", $post_id, $user_id);
    $stmt ->execute();
}

header("Location: index.php");
exit;
?>