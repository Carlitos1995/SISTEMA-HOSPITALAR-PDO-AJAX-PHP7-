<?php 

require_once("config.php");

date_default_timezone_set('America/Sao_Paulo');


try {
	$pdo = new PDO("mysql:dbname=$base_dados;host=$host","$utilizador","$senha");
	//conexao mysql para o backyp
	$conn = mysqli_connect($host, $utilizador, $senha, $base_dados);
	
} catch (Exception $e) {
	echo "Erro ao conectar a base de dados!".$e;
}

 ?>