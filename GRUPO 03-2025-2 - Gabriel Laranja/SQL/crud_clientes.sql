-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Tempo de geração: 19/11/2025 às 23:04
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
-- Estrutura para tabela `acessos`
--

CREATE TABLE `acessos` (
  `id` int(11) NOT NULL,
  `usuario` varchar(100) NOT NULL,
  `ip` varchar(45) DEFAULT NULL,
  `navegador` text DEFAULT NULL,
  `data_acesso` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `acessos`
--

INSERT INTO `acessos` (`id`, `usuario`, `ip`, `navegador`, `data_acesso`) VALUES
(29, 'Giulia', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', '2025-11-17 16:22:18'),
(30, 'Giulia', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', '2025-11-17 16:26:06'),
(31, 'brioco', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', '2025-11-17 16:32:43'),
(32, 'gestor', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', '2025-11-18 12:00:38'),
(33, 'Giulia', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', '2025-11-18 12:01:15'),
(34, 'Giulia', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', '2025-11-18 15:21:16'),
(35, 'Giulia', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', '2025-11-19 11:46:26'),
(36, 'Giulia', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', '2025-11-19 14:32:17'),
(37, 'Giulia', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', '2025-11-19 14:40:19'),
(38, 'Giulia', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', '2025-11-19 14:44:43'),
(39, 'Giulia', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', '2025-11-19 14:49:38'),
(40, 'Giulia', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', '2025-11-19 14:55:47'),
(41, 'Giulia', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', '2025-11-19 15:16:55'),
(42, 'Giulia', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', '2025-11-19 15:27:38'),
(43, 'brioco', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', '2025-11-19 18:11:20'),
(44, 'Giulia', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', '2025-11-19 18:12:55'),
(45, 'Brioco', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', '2025-11-19 18:35:37'),
(46, 'gestor', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', '2025-11-19 18:41:06');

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

-- --------------------------------------------------------

--
-- Estrutura para tabela `pedidos`
--

CREATE TABLE `pedidos` (
  `id` int(11) NOT NULL,
  `id_usuario` int(11) NOT NULL,
  `sabor` varchar(255) DEFAULT NULL,
  `tamanho` varchar(100) DEFAULT NULL,
  `valor` decimal(10,2) DEFAULT NULL,
  `total` decimal(10,2) DEFAULT NULL,
  `data_pedido` datetime DEFAULT NULL,
  `id_pedido` int(11) NOT NULL,
  `login` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `pedidos`
--

INSERT INTO `pedidos` (`id`, `id_usuario`, `sabor`, `tamanho`, `valor`, `total`, `data_pedido`, `id_pedido`, `login`) VALUES
(39, 19, 'Calabresa', 'P', 20.00, 87.00, '2025-11-19 18:34:25', 1763588065, ''),
(40, 19, 'Portuguesa', 'G', 50.00, 87.00, '2025-11-19 18:34:25', 1763588065, ''),
(41, 19, 'Guaracamp', NULL, 3.50, 87.00, '2025-11-19 18:34:25', 1763588065, ''),
(42, 19, 'Brownie', NULL, 13.50, 87.00, '2025-11-19 18:34:25', 1763588065, ''),
(43, 18, 'Calabresa', 'P', 20.00, 130.50, '2025-11-19 18:36:07', 1763588167, ''),
(44, 18, 'Margherita', 'G', 50.00, 130.50, '2025-11-19 18:36:07', 1763588167, ''),
(45, 18, 'Frango  Com Catupiry', 'M', 40.00, 130.50, '2025-11-19 18:36:07', 1763588167, ''),
(46, 18, 'Refrigerante 350 ml', NULL, 5.00, 130.50, '2025-11-19 18:36:07', 1763588167, ''),
(47, 18, 'Torta de Limão', NULL, 15.50, 130.50, '2025-11-19 18:36:07', 1763588167, ''),
(48, 18, 'Calabresa', 'P', 20.00, 57.00, '2025-11-19 18:38:57', 1763588337, 'Brioco'),
(49, 18, 'Peperoni', 'P', 20.00, 57.00, '2025-11-19 18:38:57', 1763588337, 'Brioco'),
(50, 18, 'Guaracamp', NULL, 3.50, 57.00, '2025-11-19 18:38:57', 1763588337, 'Brioco'),
(51, 18, 'Brownie', NULL, 13.50, 57.00, '2025-11-19 18:38:57', 1763588337, 'Brioco');

--
-- Índices para tabelas despejadas
--

--
-- Índices de tabela `acessos`
--
ALTER TABLE `acessos`
  ADD PRIMARY KEY (`id`);

--
-- Índices de tabela `clientes`
--
ALTER TABLE `clientes`
  ADD PRIMARY KEY (`id`);

--
-- Índices de tabela `pedidos`
--
ALTER TABLE `pedidos`
  ADD PRIMARY KEY (`id`),
  ADD KEY `id_usuario` (`id_usuario`);

--
-- AUTO_INCREMENT para tabelas despejadas
--

--
-- AUTO_INCREMENT de tabela `acessos`
--
ALTER TABLE `acessos`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=47;

--
-- AUTO_INCREMENT de tabela `clientes`
--
ALTER TABLE `clientes`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=26;

--
-- AUTO_INCREMENT de tabela `pedidos`
--
ALTER TABLE `pedidos`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=52;

--
-- Restrições para tabelas despejadas
--

--
-- Restrições para tabelas `pedidos`
--
ALTER TABLE `pedidos`
  ADD CONSTRAINT `pedidos_ibfk_1` FOREIGN KEY (`id_usuario`) REFERENCES `clientes` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
