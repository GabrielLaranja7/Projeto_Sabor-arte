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
-- Índices de tabela `pedidos`
--
ALTER TABLE `pedidos`
  ADD PRIMARY KEY (`id`),
  ADD KEY `id_usuario` (`id_usuario`);

--
-- AUTO_INCREMENT para tabelas despejadas
--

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
