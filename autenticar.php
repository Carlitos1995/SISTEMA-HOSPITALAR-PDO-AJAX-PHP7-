<?php 

require_once("conexao.php");
@session_start();

if (empty($_POST['utilizador']) || empty($_POST['senha'])) {
	header("location:index.php");
}


$utilizador = $_POST['utilizador'];
$senha = md5($_POST['senha']);

/*
$senhamd5 = md5($senha);

echo "<script language='javascript'> window.alert('$senhamd5');</script>";
*/

$res = $pdo->prepare("SELECT *from utilizadores where utilizador= :utilizador and senha = :senha ");

$res->bindValue(":utilizador",$utilizador);
$res->bindValue(":senha",$senha);
$res->execute();

$dados = $res->fetchAll(PDO::FETCH_ASSOC);
$linhas = count($dados);

//echo $linhas;

if($linhas > 0){
	$_SESSION['nome_utilizador'] = $dados[0]['nome'];
	$_SESSION['email_utilizador'] = $dados[0]['utilizador'];
	$_SESSION['nivel_utilizador'] = $dados[0]['nivel'];
	
	if($_SESSION['nivel_utilizador'] == 'admin'){
		header("location:painel-adm/index.php");
		exit();
	}

	if($_SESSION['nivel_utilizador'] == 'Medico'){
		header("location:painel-medico/index.php");
		exit();
	}

	if($_SESSION['nivel_utilizador'] == 'Recepcionista'){
		header("location:painel-atend/index.php");
		exit();
	}

	if($_SESSION['nivel_utilizador'] == 'Tesoureiro'){
		header("location:painel-tesouraria/index.php");
		exit();
	}


	if($_SESSION['nivel_utilizador'] == 'Farmaceutico'){
		header("location:painel-farmacia/index.php");
		exit();
	}


	if($_SESSION['nivel_utilizador'] == 'Tela'){
		header("location:tela.php");
		exit();
	}



}else{
	echo "<script language='javascript'> window.alert('Dados Incorretos!');</script>";
	echo "<script language='javascript'> window.location='index.php';</script>";
	//header("location:index.php");
}
 
    
 ?>