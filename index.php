<?php 

require_once("conexao.php");
require_once("config.php");


//VERIFICAR SE EXISTE REGISTRO NA TABELA CHAMADAS E SE NÃO EXISTIR CRIAR

	$res_chamadas = $pdo->query("SELECT * from chamadas");
	$dados_chamadas = $res_chamadas->fetchAll(PDO::FETCH_ASSOC);
	$total_chamadas = count($dados_chamadas);
	if($total_chamadas == 0){
		$res_insert = $pdo->query("INSERT into chamadas (id, paciente, consultorio, status) values ('1', 'Sem Paciente', '0', 'Aguardando')");
	}



//VERIFICAR SE EXISTE REGISTRO NA TABELA USUARIOS E SE NÃO EXISTIR CRIAR
	$senha = '123';
	$senha_cript = md5($senha);
	$res_usuarios = $pdo->query("SELECT * from utilizadores");
	$dados_usuarios = $res_usuarios->fetchAll(PDO::FETCH_ASSOC);
	$total_usuarios = count($dados_usuarios);

	if($total_usuarios == 0){
		$res_insert = $pdo->query("INSERT into utilizadores (nome, utilizador, senha, senha_original, nivel) values ('Administrador', '$email_adm', '$senha_cript', '$senha', 'admin')");
	}

?>


<!DOCTYPE html>
<html lang="pt-br">
<head>
	<title>SYS MEDICAL LOGIN</title>

	<meta charset="utf-8">

	 <!--PARA SER RESPONSIVO -->
	<meta name="viewport" content="width=device-width, initial-scale=1">


	 <!--Aula# 03- Ligando o Bootstrap, essa forma só funciona com a internet, quando hospedamos o site  -->
	 <!--
	<link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.4.1/css/bootstrap.min.css" integrity="sha384-Vkoo8x4CGsO3+Hhxv8T/Q5PaXtkKtu6ug5TOeNV6gBiFeWPGFN9MuhOf23Q9Ifjh" crossorigin="anonymous">
    -->

    <!--Usando um arquivo do bootstrap que eu baixei-->
    <link rel="stylesheet" href="bootstrap/bootstrap.min.css">

    <link rel="stylesheet" href="css/login.css">

    <!--REFERENCIA PARA O FAVICON -->
	<link rel="shortcut icon" href="img/favicon/favicon.ico" type="image/x-icon">
	<link rel="icon" href="img/favicon/favicon2.ico" type="image/x-icon">

	 <script src="js/jquery-3.2.1.min.js"></script>
     <script src="js/popper.min.js"></script>
     <script src="bootstrap/bootstrap.min.js"></script>
    

</head>
<body>
    
	<div class="login-form">
		<form action="autenticar.php" method="post">
			<div class="logo">
				<img src="img/logo.jpg" alt="Sys Medical">
			</div>

			<!--RECURSOS DO FORMULARIO: AREA DE TEXTO, ETC...  -->
			<h2 class="text-center">
				Entre no Sistema
			</h2>
			<!--FORM-GROUP: classe do bootstrap em formulário -->
			 <div class="form-group">
				<input class="form-control" type="email" name="utilizador" placeholder="Insira seu Email!" required>
			</div>

			<div class="form-group">
				<input class="form-control" type="password" name="senha" placeholder="Insira a sua senha!" required>
			</div>

			<div class="form-group">
				<button type="submit" class="btn btn-primary btn-lg btn-block" name="btn-login">LOGIN</button>
			</div>


			<div class="clearfix">
				<label class="float-left checkbox-inline">
					<input type="checkbox">
					Lembrar-me
				</label>
				<a data-toggle="modal" data-target="#modal-senha" class="float-right">Recuperar Senha</a>
			</div>


		</form>
	</div> 

</body>
</html>


<!-- Modal -->
<div class="modal fade" id="modal-senha" tabindex="-1" role="dialog" aria-labelledby="exampleModalLabel"
  aria-hidden="true">
  <div class="modal-dialog" role="document">
    <div class="modal-content">
      <div class="modal-header">
        <h5 class="modal-title text-dark" id="exampleModalLabel">Recuperar senha</h5>
        <button type="button" class="close" data-dismiss="modal" aria-label="Close">
          <span aria-hidden="true">&times;</span>
        </button>
      </div>

   	   <form method="post">

      <div class="modal-body">

     
      	<div class="form-group">
      		<label class="text-dark" for="email">Seu Email:</label>
      		<input type="email" class="form-control" id="email" name="txtEmail">
      	</div>
      	
      </div>
      <div class="modal-footer">
        <button type="button" class="btn btn-secondary" data-dismiss="modal">Fechar</button>
        <button name="recuperar-senha" type="submit" class="btn btn-primary">Recuperar</button>
      </div>
      </form>
    </div>
  </div>
</div>



 <!--CÓDIGO DO BOTÃO EXCLUIR -->
 <?php 
 if (isset($_POST['recuperar-senha'])) {
 	$email_utilizador = $_POST['txtEmail']; 

 	$res = $pdo->prepare("SELECT *from utilizadores where utilizador= :utilizador");

 	$res->bindValue(":utilizador",$email_utilizador);
 	$res->execute();

 	$dados = $res->fetchAll(PDO::FETCH_ASSOC);
 	$linhas = count($dados);

 	if($linhas > 0){
 		$nome_usu = $dados[0]['nome'];
 		$senha_usu = $dados[0]['senha_original'];
 		$nivel_usu = $dados[0]['nivel'];
 	}else{
 		echo "<script language='javascript'> window.alert('Este Email não está cadastrado no sistema!');</script>";
 	}


 	//AQUI VAI O CÓDIGO DO ENVIO DO EMAIL 
 	$to = $email_utilizador;
 	$subject = 'Recuperação de Senha SysMedical';

 	$message = "

 	Olá $nome_usu!! 
 	<br><br> Sua senha é <b>$$senha_usu </b>

 	<br><br> Ir Para o Sistema -> <a href='$url_site' target='_blank'> Clique Aqui </a>
 	";

 	$remetente = $email_adm;
 	$headers = 'MIME-Version: 1.0' . "\r\n";
 	$headers .= 'Content-type: text/html; charset=utf-8;' . "\r\n";
 	$headers .= "From: " .$remetente;
 	mail($to, $subject, $message, $headers);


 	echo "<script language='javascript'>window.alert('Sua senha foi enviada no seu email, verifique no spam ou lixo eletrônico!!'); </script>";

 	echo "<script language='javascript'>window.location='index.php'; </script>";


 }
 ?>