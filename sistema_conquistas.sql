-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Tempo de geração: 02/12/2026 às 00:35
-- Versão do servidor: 8.0.42
-- Versão do PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Banco de dados: `sistema_conquistas`
--

-- --------------------------------------------------------

--
-- Estrutura para tabela `conquista`
--

CREATE TABLE `conquista` (
  `id_conquista` int NOT NULL,
  `nome` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `descricao` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `pontos` int NOT NULL DEFAULT '0',
  `raridade` enum('comum','rara') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'comum',
  `id_jogo` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `conquista`
--

INSERT INTO `conquista` (`id_conquista`, `nome`, `descricao`, `pontos`, `raridade`, `id_jogo`) VALUES
(1, 'Caçador de Monstros', 'Derrote 50 monstros.', 10, 'comum', 1),
(2, 'Mestre dos Gwents', 'Vença todos os jogadores de Gwent.', 50, 'rara', 1),
(3, 'Senhor do Círculo', 'Derrote o primeiro chefe.', 10, 'comum', 2),
(4, 'Lorde Elden', 'Termine o jogo com o final Era da Ordem.', 80, 'rara', 2);

-- --------------------------------------------------------

--
-- Estrutura para tabela `distribuidora`
--

CREATE TABLE `distribuidora` (
  `id_distribuidora` int NOT NULL,
  `nome` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `pais` varchar(60) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `site` varchar(150) COLLATE utf8mb4_unicode_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `distribuidora`
--

INSERT INTO `distribuidora` (`id_distribuidora`, `nome`, `pais`, `site`) VALUES
(1, 'CD Projekt', 'Polônia', 'https://www.cdprojekt.com'),
(2, 'Bandai Namco', 'Japão', 'https://www.bandainamco.com'),
(3, 'Sony Interactive Entertainment', 'Japão', 'https://www.sie.com');

-- --------------------------------------------------------

--
-- Estrutura para tabela `estudio`
--

CREATE TABLE `estudio` (
  `id_estudio` int NOT NULL,
  `nome` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `pais` varchar(60) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `ano_fundacao` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `estudio`
--

INSERT INTO `estudio` (`id_estudio`, `nome`, `pais`, `ano_fundacao`) VALUES
(1, 'CD Projekt Red', 'Polônia', 1994),
(2, 'FromSoftware', 'Japão', 1986),
(3, 'Naughty Dog', 'Estados Unidos', 1984),
(4, 'Rockstar', 'Escócia', 1994);

-- --------------------------------------------------------

--
-- Estrutura para tabela `jogo`
--

CREATE TABLE `jogo` (
  `id_jogo` int NOT NULL,
  `titulo` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `genero` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `data_lancamento` date DEFAULT NULL,
  `id_estudio` int NOT NULL,
  `id_distribuidora` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `jogo`
--

INSERT INTO `jogo` (`id_jogo`, `titulo`, `genero`, `data_lancamento`, `id_estudio`, `id_distribuidora`) VALUES
(1, 'The Witcher 3: Wild Hunt', 'RPG', '2015-05-19', 1, 1),
(2, 'Elden Ring', 'RPG de Ação', '2022-02-25', 1, 2);

-- --------------------------------------------------------

--
-- Estrutura para tabela `usuario`
--

CREATE TABLE `usuario` (
  `id_usuario` int NOT NULL,
  `nickname` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `usuario`
--

INSERT INTO `usuario` (`id_usuario`, `nickname`, `email`) VALUES
(3, 'felipe_play', 'felipe@email.com');

-- --------------------------------------------------------

--
-- Estrutura para tabela `usuario_conquista`
--

CREATE TABLE `usuario_conquista` (
  `id_usuario` int NOT NULL,
  `id_conquista` int NOT NULL,
  `data_desbloqueio` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Índices para tabelas despejadas
--

--
-- Índices de tabela `conquista`
--
ALTER TABLE `conquista`
  ADD PRIMARY KEY (`id_conquista`),
  ADD KEY `fk_conquista_jogo` (`id_jogo`);

--
-- Índices de tabela `distribuidora`
--
ALTER TABLE `distribuidora`
  ADD PRIMARY KEY (`id_distribuidora`);

--
-- Índices de tabela `estudio`
--
ALTER TABLE `estudio`
  ADD PRIMARY KEY (`id_estudio`);

--
-- Índices de tabela `jogo`
--
ALTER TABLE `jogo`
  ADD PRIMARY KEY (`id_jogo`),
  ADD KEY `fk_jogo_estudio` (`id_estudio`),
  ADD KEY `fk_jogo_distribuidora` (`id_distribuidora`);

--
-- Índices de tabela `usuario`
--
ALTER TABLE `usuario`
  ADD PRIMARY KEY (`id_usuario`),
  ADD UNIQUE KEY `nickname` (`nickname`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Índices de tabela `usuario_conquista`
--
ALTER TABLE `usuario_conquista`
  ADD PRIMARY KEY (`id_usuario`,`id_conquista`),
  ADD KEY `fk_uc_conquista` (`id_conquista`);

--
-- AUTO_INCREMENT para tabelas despejadas
--

--
-- AUTO_INCREMENT de tabela `conquista`
--
ALTER TABLE `conquista`
  MODIFY `id_conquista` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT de tabela `distribuidora`
--
ALTER TABLE `distribuidora`
  MODIFY `id_distribuidora` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT de tabela `estudio`
--
ALTER TABLE `estudio`
  MODIFY `id_estudio` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT de tabela `jogo`
--
ALTER TABLE `jogo`
  MODIFY `id_jogo` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT de tabela `usuario`
--
ALTER TABLE `usuario`
  MODIFY `id_usuario` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- Restrições para tabelas despejadas
--

--
-- Restrições para tabelas `conquista`
--
ALTER TABLE `conquista`
  ADD CONSTRAINT `fk_conquista_jogo` FOREIGN KEY (`id_jogo`) REFERENCES `jogo` (`id_jogo`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Restrições para tabelas `jogo`
--
ALTER TABLE `jogo`
  ADD CONSTRAINT `fk_jogo_distribuidora` FOREIGN KEY (`id_distribuidora`) REFERENCES `distribuidora` (`id_distribuidora`) ON DELETE RESTRICT ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_jogo_estudio` FOREIGN KEY (`id_estudio`) REFERENCES `estudio` (`id_estudio`) ON DELETE RESTRICT ON UPDATE CASCADE;

--
-- Restrições para tabelas `usuario_conquista`
--
ALTER TABLE `usuario_conquista`
  ADD CONSTRAINT `fk_uc_conquista` FOREIGN KEY (`id_conquista`) REFERENCES `conquista` (`id_conquista`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_uc_usuario` FOREIGN KEY (`id_usuario`) REFERENCES `usuario` (`id_usuario`) ON DELETE CASCADE ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
