-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Tempo de geração: 08/11/2025 às 15:40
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
-- Banco de dados: `forum_iot`
--

-- --------------------------------------------------------

--
-- Estrutura para tabela `posts`
--

CREATE TABLE `posts` (
  `id` int(11) NOT NULL,
  `titulo` varchar(200) NOT NULL,
  `categoria` varchar(100) NOT NULL,
  `conteudo` text NOT NULL,
  `anonimo` tinyint(1) DEFAULT 0,
  `user_id` int(11) NOT NULL,
  `topico` varchar(100) NOT NULL DEFAULT 'Entre outros'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `posts`
--

INSERT INTO `posts` (`id`, `titulo`, `categoria`, `conteudo`, `anonimo`, `user_id`, `topico`) VALUES
(29, 'Como treinar a equipe para lidar com ataques de IoT?', '', 'Percebemos que muitos colaboradores não sabem reconhecer comportamentos anormais em dispositivos conectados. Que tipo de treinamento é mais eficaz para reduzir vulnerabilidades humanas?', 0, 31, 'Treinamento'),
(30, 'A falta de incentivo interno atrapalha a segurança?', '', 'Apesar dos investimentos em sensores e conectividade, a equipe parece desmotivada em seguir boas práticas de segurança. Como melhorar o engajamento dos colaboradores?', 0, 32, 'Desmotivação'),
(31, 'Como lidar com senhas fracas em dispositivos rurais?', '', 'Em nossa fazenda conectada, vários equipamentos ainda vêm com senhas padrão. Qual a melhor estratégia para forçar uma atualização segura sem causar paralisações?', 0, 33, 'Problemas com Senhas'),
(32, 'Comunicação falha entre TI e o campo', '', 'A área de TI define padrões de segurança, mas os operadores rurais não recebem informações claras sobre as políticas. Alguém já implementou programas de comunicação interna sobre segurança de IoT?', 0, 34, 'Comunicação Interna'),
(33, 'Quedas de conexão impactando sensores', '', 'A infraestrutura de rede rural ainda é instável. Como garantir segurança e sincronização de dados mesmo com perdas momentâneas de conexão?', 0, 35, 'Infraestrutura'),
(34, 'Gerenciamento de acessos em fazendas inteligentes', '', 'Temos dispositivos com diferentes níveis de acesso, mas poucos controles sobre quem pode alterar configurações. Como implementar autenticação de múltiplos fatores nesses sistemas?', 0, 33, 'Gestão de Acesso'),
(35, 'Atualizações automáticas são seguras?', '', 'Alguns fabricantes enviam atualizações de firmware automaticamente. Isso é realmente seguro ou pode abrir brechas em nossos sistemas IoT agrícolas?', 0, 31, 'Atualizações e Patches'),
(36, 'Proteção física de dispositivos IoT no campo', '', 'Nossos sensores ficam em locais abertos e vulneráveis. Quais estratégias vocês adotam para proteger fisicamente os equipamentos contra sabotagens ou furtos?', 0, 32, 'Segurança Física'),
(37, 'Uso de IA para detectar anomalias em sensores', '', 'Estamos testando algoritmos de aprendizado de máquina para detectar padrões estranhos nos dados dos sensores. Alguém já implementou algo similar?', 0, 34, 'Entre Outros'),
(39, 'teste', '', 'testando', 0, 42, 'Entre outros'),
(40, 'Teste 01', '', 'testando anonimo', 1, 42, 'Entre outros');

-- --------------------------------------------------------

--
-- Estrutura para tabela `respostas`
--

CREATE TABLE `respostas` (
  `id` int(11) NOT NULL,
  `post_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `conteudo` text NOT NULL,
  `data` timestamp NOT NULL DEFAULT current_timestamp(),
  `anonimo` tinyint(1) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `respostas`
--

INSERT INTO `respostas` (`id`, `post_id`, `user_id`, `conteudo`, `data`, `anonimo`) VALUES
(11, 29, 32, 'Fizemos treinamentos práticos com cenários reais (simulando falhas e intrusões). O impacto na conscientização foi grande — recomendo módulos práticos + checklist diário.', '2025-11-08 13:51:10', 0),
(13, 29, 31, 'Aqui fizemos um treinamento prático simulando falhas reais nos sensores. O aprendizado foi muito maior que com palestras teóricas.', '2025-11-08 14:00:07', 0),
(14, 29, 32, 'Treinamento recorrente e rápido funciona melhor do que um curso longo por ano.', '2025-11-08 14:00:07', 0),
(15, 29, 33, 'Acho que curso online é suficiente, sem necessidade de prática.', '2025-11-08 14:00:07', 1),
(16, 30, 34, 'Sim, totalmente. Quando a liderança ignora segurança, os funcionários fazem o mesmo.', '2025-11-08 14:00:07', 0),
(17, 30, 35, 'Na nossa empresa, implantamos um sistema de pontuação por boas práticas e melhorou muito.', '2025-11-08 14:00:07', 0),
(18, 31, 31, 'Bloqueamos o uso de senhas padrão e exigimos autenticação multifator. A resistência inicial foi grande, mas deu certo.', '2025-11-08 14:00:07', 0),
(19, 31, 32, 'Forçar troca automática de senha a cada 90 dias foi o que funcionou aqui.', '2025-11-08 14:00:07', 0),
(20, 31, 33, 'Nós deixamos as senhas padrão mesmo e nunca tivemos problema.', '2025-11-08 14:00:07', 1),
(21, 32, 34, 'Implementamos reuniões mensais entre TI e operadores. A troca de informações melhorou muito.', '2025-11-08 14:00:07', 0),
(22, 32, 35, 'A comunicação precisa ser mais simples, sem jargões técnicos. Isso facilitou muito por aqui.', '2025-11-08 14:00:07', 0),
(23, 33, 36, 'Implementamos cache local nos gateways e sincronização posterior. Resolvido.', '2025-11-08 14:00:07', 0),
(24, 33, 31, 'Ainda temos falhas. Existe alguma ferramenta que avisa quando o sensor perde conexão?', '2025-11-08 14:00:07', 0),
(25, 34, 32, 'Criamos perfis de acesso e logs de auditoria. O MFA foi essencial para administradores.', '2025-11-08 14:00:07', 0),
(26, 34, 33, 'Pergunta: alguém recomenda alguma ferramenta de gestão de permissões simples pra IoT?', '2025-11-08 14:00:07', 0),
(27, 35, 34, 'Só se forem assinadas digitalmente e testadas antes. Atualizar sem controle é perigoso.', '2025-11-08 14:00:07', 0),
(28, 35, 35, 'A gente deixa as atualizações automáticas ativas, economiza tempo.', '2025-11-08 14:00:07', 1),
(29, 36, 31, 'Usamos caixas trancadas, etiquetas QR e câmeras próximas. Reduziu furtos.', '2025-11-08 14:00:08', 0),
(30, 36, 33, 'Colocar alarme é suficiente?', '2025-11-08 14:00:08', 0),
(31, 37, 34, 'A IA ajuda, mas precisa de dados limpos. Treinamos um modelo simples de anomalias e funcionou.', '2025-11-08 14:00:08', 0),
(32, 37, 36, 'Ficamos com medo de depender demais da IA. Como garantir que não haja falsos positivos?', '2025-11-08 14:00:08', 0),
(35, 35, 42, 'ok', '2025-11-08 14:30:46', 1);

-- --------------------------------------------------------

--
-- Estrutura para tabela `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `nome` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `senha` varchar(255) NOT NULL,
  `cnpj` varchar(14) NOT NULL,
  `nivel` enum('usuario','admin') DEFAULT 'usuario'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `users`
--

INSERT INTO `users` (`id`, `nome`, `email`, `senha`, `cnpj`, `nivel`) VALUES
(31, 'AgroTech Soluções', 'contato@agrotech.com', '$2y$10$5TWB4pUgaqGZr6lR0P3MteOX3cAlO5yV5VgxK6PkzzFSaHZPLWevO', '12345678000199', 'usuario'),
(32, 'Fazenda Conectada LTDA', 'suporte@fazendaconectada.com', '$2y$10$5TWB4pUgaqGZr6lR0P3MteOX3cAlO5yV5VgxK6PkzzFSaHZPLWevO', '98765432000177', 'usuario'),
(33, 'IoTSafe Security', 'admin@iotsafe.com', '$2y$10$5TWB4pUgaqGZr6lR0P3MteOX3cAlO5yV5VgxK6PkzzFSaHZPLWevO', '34567891000155', 'usuario'),
(34, 'GreenFarm Tecnologia', 'contato@greenfarm.com', '$2y$10$5TWB4pUgaqGZr6lR0P3MteOX3cAlO5yV5VgxK6PkzzFSaHZPLWevO', '45678912000133', 'usuario'),
(35, 'SmartAgro Systems', 'suporte@smartagro.com', '$2y$10$5TWB4pUgaqGZr6lR0P3MteOX3cAlO5yV5VgxK6PkzzFSaHZPLWevO', '65432109000144', 'usuario'),
(36, 'Administrador AGRIOT', 'admin@agriot.com', '$2y$10$5TWB4pUgaqGZr6lR0P3MteOX3cAlO5yV5VgxK6PkzzFSaHZPLWevO', '11223344000100', 'admin'),
(38, 'Gabritech', 'gabrielsel22@gmail.com', '$2y$10$BxiSdujvniQkNGzMAWy5HOCHwxtLnWDUFQsPCGjYNxrBJkPbVPnGe', '12345678912345', 'usuario'),
(41, 'Administrador Principal', 'adm@agriot.com', '$2b$10$DIFcw8reO3S2S/KyTIqiHeq2g6U66DKxrstL209PKU8A9VcFcFZ52', '99887766000100', 'admin'),
(42, 'TItech', 'gabriel22@gmail.com', '$2y$10$iiPFF0WirvkoFlb6bX7v6elIxsAvuEQC0uJZe/9YBKacqWvESkMkS', '12345678912345', 'usuario');

--
-- Índices para tabelas despejadas
--

--
-- Índices de tabela `posts`
--
ALTER TABLE `posts`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`);

--
-- Índices de tabela `respostas`
--
ALTER TABLE `respostas`
  ADD PRIMARY KEY (`id`),
  ADD KEY `post_id` (`post_id`),
  ADD KEY `user_id` (`user_id`);

--
-- Índices de tabela `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT para tabelas despejadas
--

--
-- AUTO_INCREMENT de tabela `posts`
--
ALTER TABLE `posts`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=42;

--
-- AUTO_INCREMENT de tabela `respostas`
--
ALTER TABLE `respostas`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=36;

--
-- AUTO_INCREMENT de tabela `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=43;

--
-- Restrições para tabelas despejadas
--

--
-- Restrições para tabelas `posts`
--
ALTER TABLE `posts`
  ADD CONSTRAINT `posts_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`);

--
-- Restrições para tabelas `respostas`
--
ALTER TABLE `respostas`
  ADD CONSTRAINT `respostas_ibfk_1` FOREIGN KEY (`post_id`) REFERENCES `posts` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `respostas_ibfk_2` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
