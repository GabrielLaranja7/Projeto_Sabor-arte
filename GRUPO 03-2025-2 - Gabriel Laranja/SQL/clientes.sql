-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Tempo de geração: 19/11/2025 às 23:05
-- Versão do servidor: 10.4.32-MariaDB
-- Versão do PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Banco de dados: `crud_clientes`
--

-- --------------------------------------------------------

--
-- Estrutura para tabela `clientes`
--

CREATE TABLE `clientes` (
  `id` int(11) NOT NULL,
  `nome` varchar(100) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `telefone` varchar(16) NOT NULL,
  `telefonefixo` varchar(16) NOT NULL,
  `nascimento` date NOT NULL,
  `data` datetime NOT NULL DEFAULT current_timestamp(),
  `CPF` varchar(11) NOT NULL,
  `CEP` varchar(8) NOT NULL,
  `Senha` varchar(255) NOT NULL,
  `num_casa` varchar(10) NOT NULL,
  `complemento` varchar(255) NOT NULL,
  `endereco` varchar(255) DEFAULT NULL,
  `materno` varchar(255) NOT NULL,
  `genero` varchar(255) NOT NULL,
  `login` varchar(16) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `clientes`
--

INSERT INTO `clientes` (`id`, `nome`, `email`, `telefone`, `telefonefixo`, `nascimento`, `data`, `CPF`, `CEP`, `Senha`, `num_casa`, `complemento`, `endereco`, `materno`, `genero`, `login`) VALUES
(18, 'Nelson Mandela', 'joseAlmeida@gmail.com', '(55) 21777-7777', '(21) 8989-5656', '2000-02-11', '2025-11-06 15:28:06', '21012006786', '23012080', '$2y$10$9HNo12Wewfh5RYpeC0MP6eLm/FpYi2BKnky.2BNP4ONcVtJNmSh0e', '9', 'Casa A', 'Rua Santo Odran', 'cleber josé', 'Feminino', 'Brioco'),
(19, 'Giulia rodrigues dos santos', 'Giulia@gmail.com', '(21) 98700-6767', '(21) 9870-6767', '2005-04-14', '2025-11-09 17:58:58', '21012006786', '21870380', '$2y$10$iEr8PED2J2isNuFIHNCxa.1a3w2tuDufzPCokdcWvGKQtTLVJUpcS', '279', 'Casa A', 'Estrada Porto Nacional', 'Ana claudia', 'Feminino', 'Giulia'),
(20, 'Lucas piru lito camargo', 'Lucas@gmail.com', '21987006767', '(21) 9870-6767', '2005-09-12', '2025-11-10 00:08:12', '21012006786', '23012080', '$2y$10$CxIwwMpUIs7G7vOBuKEb5u4R/IQOv4R5sUY6HIqNgHEzLwzdCORre', '5', 'casa do jean', 'Rua Santo Odran', 'senhora Carla', 'Outro', 'piruli'),
(21, 'DUDA LARANJA DOS SANTOS', 'Gabriel@gmail.com', '(21) 98700-6767', '(21) 9870-6767', '2000-05-25', '2025-11-10 14:00:35', '21012006786', '23012080', '$2y$10$xiDyiHXy5HOFqz3SO6tJBeuiY8A9e5Frfk6vTuzPe1FLVQ9PTAoae', '9', 'Casa A', 'Rua Santo Odran', 'Cleber bambam', 'Feminino', 'Duda11'),
(23, 'GABRIEL GONCALVES LARANJA DOS SANTOS', 'Gabriel@gmail.com', '(21) 98700-6767', '(21) 9870-6767', '2005-02-25', '2025-11-10 15:18:38', '21012006786', '21870380', '$2y$10$GtqqlUPeHnhPUnf3drTZhOhe.HyesYvsVy2z9YcowNrPKAqbaMbxO', '9', 'Casa A', 'Estrada Porto Nacional', 'Cristiane Gonçalves Laranja dos Santos', 'Masculino', 'duda12');

--
-- Índices para tabelas despejadas
--

--
-- Índices de tabela `clientes`
--
ALTER TABLE `clientes`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT para tabelas despejadas
--

--
-- AUTO_INCREMENT de tabela `clientes`
--
ALTER TABLE `clientes`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=26;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
