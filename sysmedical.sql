-- phpMyAdmin SQL Dump
-- version 4.8.5
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: 24-Out-2020 às 06:05
-- Versão do servidor: 10.1.38-MariaDB
-- versão do PHP: 7.3.4

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
SET AUTOCOMMIT = 0;
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `sysmedical`
--

-- --------------------------------------------------------

--
-- Estrutura da tabela `atendimentos`
--

CREATE TABLE `atendimentos` (
  `id` int(11) NOT NULL,
  `descricao` varchar(60) NOT NULL,
  `valor` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Extraindo dados da tabela `atendimentos`
--

INSERT INTO `atendimentos` (`id`, `descricao`, `valor`) VALUES
(1, 'Cirurgia EstÃ©tica', '8500.00'),
(2, 'Exame de Sangue', '5000.00'),
(3, 'Consulta Ortopedista', '6000.00'),
(4, 'Consulta Pediatra', '3500.00');

-- --------------------------------------------------------

--
-- Estrutura da tabela `cargos`
--

CREATE TABLE `cargos` (
  `id` int(11) NOT NULL,
  `nome` varchar(35) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Extraindo dados da tabela `cargos`
--

INSERT INTO `cargos` (`id`, `nome`) VALUES
(1, 'Medico'),
(2, 'Farmaceutico'),
(3, 'Faxineira'),
(4, 'Tesoureiro'),
(5, 'Enfermeira'),
(6, 'Balconista'),
(7, 'Caixa'),
(8, 'Recepcionista');

-- --------------------------------------------------------

--
-- Estrutura da tabela `chamadas`
--

CREATE TABLE `chamadas` (
  `id` int(11) NOT NULL,
  `paciente` varchar(40) NOT NULL,
  `consultorio` varchar(30) NOT NULL,
  `status` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Extraindo dados da tabela `chamadas`
--

INSERT INTO `chamadas` (`id`, `paciente`, `consultorio`, `status`) VALUES
(1, 'Josemilda  dos Santos', '18', 'Aguardando');

-- --------------------------------------------------------

--
-- Estrutura da tabela `consultas`
--

CREATE TABLE `consultas` (
  `id` int(11) NOT NULL,
  `data` date NOT NULL,
  `hora` time NOT NULL,
  `paciente` int(11) NOT NULL,
  `tipo_atendimento` int(11) NOT NULL,
  `medico` int(11) NOT NULL,
  `valor` decimal(10,2) NOT NULL,
  `pagamento_confirmado` varchar(5) DEFAULT NULL,
  `status` varchar(30) DEFAULT NULL,
  `atestado` int(11) DEFAULT NULL,
  `prescricao` varchar(11) DEFAULT NULL,
  `receita` varchar(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Extraindo dados da tabela `consultas`
--

INSERT INTO `consultas` (`id`, `data`, `hora`, `paciente`, `tipo_atendimento`, `medico`, `valor`, `pagamento_confirmado`, `status`, `atestado`, `prescricao`, `receita`) VALUES
(1, '2020-10-23', '14:00:00', 3, 3, 1, '6000.00', 'Sim', 'Consultando', NULL, NULL, NULL),
(2, '2020-10-23', '19:00:00', 1, 2, 1, '5000.00', 'Sim', 'Aguardando', NULL, NULL, NULL),
(3, '2020-10-23', '13:00:00', 2, 1, 1, '8500.00', 'Sim', 'Finalizada', 15, 'Sim', 'Sim'),
(4, '2020-10-23', '17:00:00', 2, 2, 1, '5000.00', 'Sim', 'Aguardando', NULL, NULL, NULL),
(5, '2020-10-23', '18:00:00', 3, 1, 2, '8500.00', 'Sim', 'Finalizada', NULL, NULL, NULL),
(6, '2020-10-24', '11:00:00', 2, 1, 1, '8500.00', 'Sim', 'Consultando', NULL, NULL, NULL),
(7, '2020-10-24', '19:00:00', 1, 4, 1, '3500.00', 'NÃ£o', NULL, NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Estrutura da tabela `contas_pagar`
--

CREATE TABLE `contas_pagar` (
  `id` int(11) NOT NULL,
  `descricao` varchar(40) NOT NULL,
  `valor` decimal(10,2) NOT NULL,
  `vencimento` date NOT NULL,
  `pagamento` date DEFAULT NULL,
  `pago` varchar(5) NOT NULL,
  `funcionario` varchar(20) NOT NULL,
  `foto` varchar(150) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Extraindo dados da tabela `contas_pagar`
--

INSERT INTO `contas_pagar` (`id`, `descricao`, `valor`, `vencimento`, `pagamento`, `pago`, `funcionario`, `foto`) VALUES
(1, 'Compra de RemÃ©dios', '9000.00', '2020-10-23', '2020-10-23', 'Sim', '300.0', 'sem-foto.png'),
(2, 'Compra de RemÃ©dios', '30600.00', '2020-10-23', '2020-10-23', 'Sim', '300.0', 'sem-foto.png'),
(3, 'Compra de RemÃ©dios', '360.00', '2020-10-23', '2020-10-23', 'Sim', '300.0', 'sem-foto.png'),
(4, 'Compras MatÃ©rias', '20.88', '2020-10-23', '2020-10-23', 'Sim', '300.0', 'sem-foto.png'),
(5, 'Compra de RemÃ©dios', '14.40', '2020-10-23', '2020-10-23', 'Sim', '300.0', 'sem-foto.png'),
(6, 'Compra de RemÃ©dios', '10000.00', '2020-10-24', NULL, 'NÃ£o', '200.0', 'sem-foto.png');

-- --------------------------------------------------------

--
-- Estrutura da tabela `contas_receber`
--

CREATE TABLE `contas_receber` (
  `id` int(11) NOT NULL,
  `descricao` varchar(50) NOT NULL,
  `valor` decimal(10,2) NOT NULL,
  `vencimento` date NOT NULL,
  `data_baixa` date DEFAULT NULL,
  `forma_pgto` varchar(25) DEFAULT NULL,
  `tipo_pgto` varchar(30) DEFAULT NULL,
  `tesoureiro` varchar(30) DEFAULT NULL,
  `id_consulta` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Extraindo dados da tabela `contas_receber`
--

INSERT INTO `contas_receber` (`id`, `descricao`, `valor`, `vencimento`, `data_baixa`, `forma_pgto`, `tipo_pgto`, `tesoureiro`, `id_consulta`) VALUES
(1, '3', '6000.00', '2020-10-23', '2020-10-23', 'Dinheiro', 'A vista', '300.0', 1),
(2, '2', '5000.00', '2020-10-23', '2020-10-23', 'Dinheiro', 'A vista', '300.0', 2),
(3, '1', '8500.00', '2020-10-23', '2020-10-23', 'Dinheiro', '', '300.0', 3),
(4, '2', '5000.00', '2020-10-23', '2020-10-23', 'Dinheiro', 'A vista', '300.0', 4),
(5, '1', '8500.00', '2020-10-23', '2020-10-23', 'Dinheiro', 'A vista', '300.0', 5),
(6, '1', '8500.00', '2020-10-24', '2020-10-24', 'Dinheiro', 'A vista', '300.0', 6),
(7, '4', '3500.00', '2020-10-24', NULL, NULL, NULL, NULL, 7);

-- --------------------------------------------------------

--
-- Estrutura da tabela `entradas_remedios`
--

CREATE TABLE `entradas_remedios` (
  `id` int(11) NOT NULL,
  `remedio` int(11) NOT NULL,
  `quantidade` int(11) NOT NULL,
  `valor` decimal(10,2) NOT NULL,
  `fornecedor` int(11) NOT NULL,
  `farmaceutico` varchar(30) NOT NULL,
  `nome_remedio` varchar(100) NOT NULL,
  `data` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Extraindo dados da tabela `entradas_remedios`
--

INSERT INTO `entradas_remedios` (`id`, `remedio`, `quantidade`, `valor`, `fornecedor`, `farmaceutico`, `nome_remedio`, `data`) VALUES
(1, 3, 6, '1500.00', 1, '200.0', 'Asperina Comprimido', '2020-10-23'),
(2, 1, 17, '1800.00', 1, '200.0', 'Dipirorana LÃ­quida ', '2020-10-23'),
(3, 2, 3, '120.00', 1, '200.0', 'Dipirorana Comprimido', '2020-10-23'),
(4, 3, 5, '2.88', 1, '200.0', 'Asperina Comprimido', '2020-10-23'),
(5, 3, 20, '500.00', 1, '200.0', 'Asperina Comprimido', '2020-10-24');

-- --------------------------------------------------------

--
-- Estrutura da tabela `especializacoes`
--

CREATE TABLE `especializacoes` (
  `id` int(11) NOT NULL,
  `nome` varchar(40) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Extraindo dados da tabela `especializacoes`
--

INSERT INTO `especializacoes` (`id`, `nome`) VALUES
(1, 'Pediatra'),
(2, 'Ortopedista');

-- --------------------------------------------------------

--
-- Estrutura da tabela `fornecedores`
--

CREATE TABLE `fornecedores` (
  `id` int(11) NOT NULL,
  `nome` varchar(30) NOT NULL,
  `telefone` varchar(20) NOT NULL,
  `email` varchar(35) NOT NULL,
  `remedios` varchar(350) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Extraindo dados da tabela `fornecedores`
--

INSERT INTO `fornecedores` (`id`, `nome`, `telefone`, `email`, `remedios`) VALUES
(1, 'Holga', '912-222-888', 'holga@gmail.com', 'Aspirina, Dipirona');

-- --------------------------------------------------------

--
-- Estrutura da tabela `funcionarios`
--

CREATE TABLE `funcionarios` (
  `id` int(11) NOT NULL,
  `nome` varchar(35) NOT NULL,
  `cpf` varchar(20) NOT NULL,
  `telefone` varchar(15) NOT NULL,
  `email` varchar(30) NOT NULL,
  `cargo` varchar(30) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Extraindo dados da tabela `funcionarios`
--

INSERT INTO `funcionarios` (`id`, `nome`, `cpf`, `telefone`, `email`, `cargo`) VALUES
(1, 'Irina Neto', '000.0', '988-888-888', 'irina@gmail.com', 'Medico'),
(2, 'Margarida Correia', '000.1', '942-111-222', 'margarida@gmail.com', 'Medico'),
(3, 'Paula Manuel', '100.0', '932-442-211', 'paula@gmail.com', 'Recepcionista'),
(4, 'Filomena AdÃ£o', '100.1', '988-877-333', 'filomena@gmail.com', 'Recepcionista'),
(5, 'Luzia Ambriz Agostinho', '300.0', '912-112-222', 'luzia@gmail.com', 'Tesoureiro'),
(6, 'Euclides Orlando', '300.1', '921-334-445', 'euclides@gmail.com', 'Tesoureiro'),
(7, 'Fatinha Neto', '200.0', '911-222-333', 'fatinha@gmail.com', 'Farmaceutico'),
(8, 'Marcia Rodrigues', '200.1', '912-244-555', 'marcia@gmail.com', 'Farmaceutico'),
(9, 'Bonifacio Candudo', '400.0', '956-666-666', 'boni@gmail.com', 'Balconista'),
(10, 'Caterina', '500.0', '922-333-111', 'caterina@gmail.com', 'Enfermeira'),
(11, 'Teresa', '700.0', '912-333-344', 'teresa@gmail.com', 'Faxineira');

-- --------------------------------------------------------

--
-- Estrutura da tabela `medicos`
--

CREATE TABLE `medicos` (
  `id` int(11) NOT NULL,
  `nome` varchar(30) NOT NULL,
  `especialidade` int(11) NOT NULL,
  `crm` varchar(20) NOT NULL,
  `cpf` varchar(20) NOT NULL,
  `telefone` varchar(20) NOT NULL,
  `email` varchar(25) NOT NULL,
  `turno` varchar(25) NOT NULL,
  `consultorio` varchar(30) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Extraindo dados da tabela `medicos`
--

INSERT INTO `medicos` (`id`, `nome`, `especialidade`, `crm`, `cpf`, `telefone`, `email`, `turno`, `consultorio`) VALUES
(1, 'Irina Neto', 2, '677', '000.0', '988-888-888', 'irina@gmail.com', 'Tarde', '18'),
(2, 'Margarida Correia', 1, '111', '000.1', '942-111-222', 'margarida@gmail.com', 'Noite', '12');

-- --------------------------------------------------------

--
-- Estrutura da tabela `movimentacoes`
--

CREATE TABLE `movimentacoes` (
  `id` int(11) NOT NULL,
  `tipo` varchar(15) NOT NULL,
  `movimento` varchar(30) NOT NULL,
  `valor` decimal(10,2) NOT NULL,
  `tesoureiro` varchar(20) NOT NULL,
  `data` date NOT NULL,
  `id_movimento` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Extraindo dados da tabela `movimentacoes`
--

INSERT INTO `movimentacoes` (`id`, `tipo`, `movimento`, `valor`, `tesoureiro`, `data`, `id_movimento`) VALUES
(1, 'Entrada', 'Consulta', '6000.00', '300.0', '2020-10-23', 1),
(2, 'Entrada', 'Consulta', '6000.00', '300.0', '2020-10-23', 1),
(3, 'Saida', 'Pagamento Conta', '9000.00', '300.0', '2020-10-23', 1),
(4, 'Saida', 'Pagamento Conta', '30600.00', '300.0', '2020-10-23', 2),
(5, 'SÃ¡ida', 'Pagamento FuncionÃ¡rio', '120.00', '300.0', '2020-10-23', 1),
(6, 'Entrada', 'Consulta', '8500.00', '300.0', '2020-10-23', 3),
(7, 'Entrada', 'Consulta', '8500.00', '300.0', '2020-10-23', 5),
(8, 'Saida', 'Pagamento Conta', '20.88', '300.0', '2020-10-23', 4),
(9, 'Entrada', 'Consulta', '5000.00', '300.0', '2020-10-23', 2),
(10, 'Saida', 'Pagamento Conta', '360.00', '300.0', '2020-10-23', 3),
(11, 'Entrada', 'Consulta', '5000.00', '300.0', '2020-10-23', 4),
(12, 'Saida', 'Pagamento Conta', '14.40', '300.0', '2020-10-23', 5),
(13, 'Entrada', 'Consulta', '8500.00', '300.0', '2020-10-24', 6),
(14, 'SÃ¡ida', 'Pagamento FuncionÃ¡rio', '120.00', '300.0', '2020-10-24', 2);

-- --------------------------------------------------------

--
-- Estrutura da tabela `pacientes`
--

CREATE TABLE `pacientes` (
  `id` int(11) NOT NULL,
  `nome` varchar(35) NOT NULL,
  `cpf` varchar(20) NOT NULL,
  `rg` varchar(20) NOT NULL,
  `telefone` varchar(18) NOT NULL,
  `email` varchar(35) NOT NULL,
  `data_nasc` date NOT NULL,
  `idade` int(11) NOT NULL,
  `estado_civil` varchar(15) NOT NULL,
  `sexo` varchar(20) NOT NULL,
  `endereco` varchar(120) DEFAULT NULL,
  `obs` varchar(350) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Extraindo dados da tabela `pacientes`
--

INSERT INTO `pacientes` (`id`, `nome`, `cpf`, `rg`, `telefone`, `email`, `data_nasc`, `idade`, `estado_civil`, `sexo`, `endereco`, `obs`) VALUES
(1, 'Ariclenes JosÃ©', '111.1', '11122', '923-112-233', 'ariclenes@gmail.com', '1996-06-11', 24, 'Solteiro', 'Masculino', 'Panguila', 'DiÃ¡beetico'),
(2, 'Josemilda  dos Santos', '111.2', '988', '933-222-111', 'jose@gmail.com', '2010-06-10', 10, 'Solteiro', 'Feminino', 'Panguila', 'Asma'),
(3, 'Zinha', '111.3', '887', '911-222-22', 'zinha@gmail.com', '2008-06-17', 12, 'Casado', 'Feminino', 'Panguila', 'Dor de CabeÃ§a');

-- --------------------------------------------------------

--
-- Estrutura da tabela `pagamentos`
--

CREATE TABLE `pagamentos` (
  `id` int(11) NOT NULL,
  `funcionario` varchar(35) NOT NULL,
  `valor` decimal(10,2) NOT NULL,
  `tesoureiro` varchar(35) NOT NULL,
  `data` date NOT NULL,
  `nome_funcionario` varchar(35) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Extraindo dados da tabela `pagamentos`
--

INSERT INTO `pagamentos` (`id`, `funcionario`, `valor`, `tesoureiro`, `data`, `nome_funcionario`) VALUES
(1, '400.0', '120.00', '300.0', '2020-10-23', 'Bonifacio Candudo'),
(2, '500.0', '120.00', '300.0', '2020-10-24', 'Caterina');

-- --------------------------------------------------------

--
-- Estrutura da tabela `prescricao`
--

CREATE TABLE `prescricao` (
  `id` int(11) NOT NULL,
  `id_consulta` int(11) NOT NULL,
  `item` int(11) NOT NULL,
  `remedio` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Extraindo dados da tabela `prescricao`
--

INSERT INTO `prescricao` (`id`, `id_consulta`, `item`, `remedio`) VALUES
(1, 3, 1, 'Soro na veia com xxx'),
(2, 3, 2, 'RÃ©medio com x');

-- --------------------------------------------------------

--
-- Estrutura da tabela `receitas`
--

CREATE TABLE `receitas` (
  `id` int(11) NOT NULL,
  `id_consulta` int(11) NOT NULL,
  `item` int(11) NOT NULL,
  `remedio` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Extraindo dados da tabela `receitas`
--

INSERT INTO `receitas` (`id`, `id_consulta`, `item`, `remedio`) VALUES
(1, 3, 1, 'Dipirona LÃ­quida 3 vezes'),
(2, 3, 2, 'soro na veia duas vezes');

-- --------------------------------------------------------

--
-- Estrutura da tabela `recepcionistas`
--

CREATE TABLE `recepcionistas` (
  `id` int(11) NOT NULL,
  `nome` varchar(35) NOT NULL,
  `cpf` varchar(20) NOT NULL,
  `telefone` varchar(20) NOT NULL,
  `email` varchar(30) NOT NULL,
  `turno` varchar(15) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Extraindo dados da tabela `recepcionistas`
--

INSERT INTO `recepcionistas` (`id`, `nome`, `cpf`, `telefone`, `email`, `turno`) VALUES
(1, 'Paula Manuel', '100.0', '932-442-211', 'paula@gmail.com', 'ManhÃ£'),
(2, 'Filomena AdÃ£o', '100.1', '988-877-333', 'filomena@gmail.com', 'Noite');

-- --------------------------------------------------------

--
-- Estrutura da tabela `remedios`
--

CREATE TABLE `remedios` (
  `id` int(11) NOT NULL,
  `nome` varchar(100) NOT NULL,
  `descricao` varchar(100) NOT NULL,
  `estoque` int(11) NOT NULL DEFAULT '0'
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Extraindo dados da tabela `remedios`
--

INSERT INTO `remedios` (`id`, `nome`, `descricao`, `estoque`) VALUES
(1, 'Dipirorana LÃ­quida ', '200 ML', 12),
(2, 'Dipirorana Comprimido', 'Cartela com 20', 3),
(3, 'Asperina Comprimido', 'Cartela com 20', 31);

-- --------------------------------------------------------

--
-- Estrutura da tabela `saidas_remedios`
--

CREATE TABLE `saidas_remedios` (
  `id` int(11) NOT NULL,
  `remedio` int(11) NOT NULL,
  `quantidade` int(11) NOT NULL,
  `funcionario` int(11) NOT NULL,
  `farmaceutico` varchar(20) NOT NULL,
  `nome_remedio` varchar(100) NOT NULL,
  `data` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Extraindo dados da tabela `saidas_remedios`
--

INSERT INTO `saidas_remedios` (`id`, `remedio`, `quantidade`, `funcionario`, `farmaceutico`, `nome_remedio`, `data`) VALUES
(1, 1, 5, 10, '200.0', 'Dipirorana LÃ­quida ', '2020-10-23');

-- --------------------------------------------------------

--
-- Estrutura da tabela `tesoureiros`
--

CREATE TABLE `tesoureiros` (
  `id` int(11) NOT NULL,
  `nome` varchar(35) NOT NULL,
  `cpf` varchar(35) NOT NULL,
  `telefone` varchar(40) NOT NULL,
  `email` varchar(30) NOT NULL,
  `turno` varchar(15) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Extraindo dados da tabela `tesoureiros`
--

INSERT INTO `tesoureiros` (`id`, `nome`, `cpf`, `telefone`, `email`, `turno`) VALUES
(1, 'Luzia Ambriz Agostinho', '300.0', '912-112-222', 'luzia@gmail.com', 'Tarde'),
(2, 'Euclides Orlando', '300.1', '921-334-445', 'euclides@gmail.com', 'Noite');

-- --------------------------------------------------------

--
-- Estrutura da tabela `utilizadores`
--

CREATE TABLE `utilizadores` (
  `id` int(11) NOT NULL,
  `nome` varchar(30) NOT NULL,
  `utilizador` varchar(40) NOT NULL,
  `senha` varchar(200) NOT NULL,
  `senha_original` varchar(25) NOT NULL,
  `nivel` varchar(25) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Extraindo dados da tabela `utilizadores`
--

INSERT INTO `utilizadores` (`id`, `nome`, `utilizador`, `senha`, `senha_original`, `nivel`) VALUES
(8, 'Carlos neto', 'carlosneto@neto.gmail.com', '81dc9bdb52d04dc20036dbd8313ed055', '1234', 'admin'),
(64, 'Tela', 'tela@tela', 'c6f057b86584942e415435ffb1fa93d4', '000', 'Tela'),
(65, 'Irina Neto', 'irina@gmail.com', 'cf79ae6addba60ad018347359bd144d2', '8888', 'Medico'),
(66, 'Margarida Correia', 'margarida@gmail.com', '25bbdcd06c32d477f7fa1c3e4a91b032', '0001', 'Medico'),
(67, 'Paula Manuel', 'paula@gmail.com', 'b59c67bf196a4758191e42f76670ceba', '1111', 'Recepcionista'),
(68, 'Filomena AdÃ£o', 'filomena@gmail.com', 'b8c37e33defde51cf91e1e03e51657da', '1001', 'Recepcionista'),
(69, 'Luzia Ambriz Agostinho', 'luzia@gmail.com', '2be9bd7a3434f7038ca27d1918de58bd', '3333', 'Tesoureiro'),
(70, 'Euclides Orlando', 'euclides@gmail.com', '908c9a564a86426585b29f5335b619bc', '3001', 'Tesoureiro'),
(71, 'Fatinha Neto', 'fatinha@gmail.com', 'fa246d0262c3925617b0c72bb20eeb1d', '9999', 'Farmaceutico'),
(72, 'Marcia Rodrigues', 'marcia@gmail.com', 'd0fb963ff976f9c37fc81fe03c21ea7b', '2001', 'Farmaceutico');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `atendimentos`
--
ALTER TABLE `atendimentos`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `cargos`
--
ALTER TABLE `cargos`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `chamadas`
--
ALTER TABLE `chamadas`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `consultas`
--
ALTER TABLE `consultas`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `contas_pagar`
--
ALTER TABLE `contas_pagar`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `contas_receber`
--
ALTER TABLE `contas_receber`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `entradas_remedios`
--
ALTER TABLE `entradas_remedios`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `especializacoes`
--
ALTER TABLE `especializacoes`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `fornecedores`
--
ALTER TABLE `fornecedores`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `funcionarios`
--
ALTER TABLE `funcionarios`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `medicos`
--
ALTER TABLE `medicos`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `movimentacoes`
--
ALTER TABLE `movimentacoes`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `pacientes`
--
ALTER TABLE `pacientes`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `pagamentos`
--
ALTER TABLE `pagamentos`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `prescricao`
--
ALTER TABLE `prescricao`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `receitas`
--
ALTER TABLE `receitas`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `recepcionistas`
--
ALTER TABLE `recepcionistas`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `remedios`
--
ALTER TABLE `remedios`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `saidas_remedios`
--
ALTER TABLE `saidas_remedios`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tesoureiros`
--
ALTER TABLE `tesoureiros`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `utilizadores`
--
ALTER TABLE `utilizadores`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `atendimentos`
--
ALTER TABLE `atendimentos`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `cargos`
--
ALTER TABLE `cargos`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `consultas`
--
ALTER TABLE `consultas`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `contas_pagar`
--
ALTER TABLE `contas_pagar`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `contas_receber`
--
ALTER TABLE `contas_receber`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `entradas_remedios`
--
ALTER TABLE `entradas_remedios`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `especializacoes`
--
ALTER TABLE `especializacoes`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `fornecedores`
--
ALTER TABLE `fornecedores`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `funcionarios`
--
ALTER TABLE `funcionarios`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `medicos`
--
ALTER TABLE `medicos`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `movimentacoes`
--
ALTER TABLE `movimentacoes`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `pacientes`
--
ALTER TABLE `pacientes`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `pagamentos`
--
ALTER TABLE `pagamentos`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `prescricao`
--
ALTER TABLE `prescricao`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `receitas`
--
ALTER TABLE `receitas`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `recepcionistas`
--
ALTER TABLE `recepcionistas`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `remedios`
--
ALTER TABLE `remedios`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `saidas_remedios`
--
ALTER TABLE `saidas_remedios`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `tesoureiros`
--
ALTER TABLE `tesoureiros`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `utilizadores`
--
ALTER TABLE `utilizadores`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=73;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
