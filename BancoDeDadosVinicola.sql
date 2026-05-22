CREATE SCHEMA `atividadesomativa02` ;

CREATE TABLE atividadesomativa02.Regiao(
	codRegiao BIGINT PRIMARY KEY AUTO_INCREMENT,
	nomeRegiao VARCHAR(100) NOT NULL,
	descricaoRegiao TEXT
);
CREATE TABLE atividadesomativa02.Vinicola(
	codVinicola BIGINT PRIMARY KEY AUTO_INCREMENT NOT NULL,
	nomeVinicola VARCHAR(100) NOT NULL,
	descricaoVinicola TEXT,
	emailVinicola VARCHAR(15),
	codRegiao BIGINT,
	FOREIGN KEY (codRegiao) REFERENCES atividadesomativa02.Regiao(codRegiao)
);
CREATE TABLE atividadesomativa02.Vinho(
    codVinho BIGINT PRIMARY KEY AUTO_INCREMENT NOT NULL,
    nomeVinho VARCHAR(50) NOT NULL,
    tipoVinho VARCHAR(30) NOT NULL,
    anoVinho INT NOT NULL,
    descricaoVinho TEXT,
    codVinicola BIGINT,
    FOREIGN KEY (codVinicola) REFERENCES atividadesomativa02.Vinicola(codVinicola)
);

-- Criando 5 registros na tabela região
INSERT INTO atividadesomativa02.Regiao 
(nomeRegiao, descricaoRegiao)
VALUES
('Toscana', 'famosa por vinhos como Chianti e Brunello di Montalcino'),
('Piemonte', 'famosa por Barolo e Barbaresco'),
('Vêneto', 'destaque para Amarone e Prosecco'),
('Sicília', 'vinhos de clima quente, tintos e brancos marcantes'),
('Calábria', 'conhecida por vinhos tintos mais intensos e quentes, Destaque para o Cirò, feito principalmente com a uva Gaglioppo');

-- Criando 5 registros na tabela vinícola
INSERT INTO atividadesomativa02.Vinicola
(nomeVinicola, descricaoVinicola, emailVinicola, codRegiao)
VALUES
('Tenuta Torciano', 'Vinícola tradicional com degustações e vinhos premium toscanos', '@torciano', 1),
('Marchesi di Barolo', 'Histórica produtora de Barolo, referência em vinhos do Piemonte', '@marchesibarolo', 2),
('Bisol1542', 'Vinícola renomada pela produção de Prosecco em Valdobbiadene', '@bisol.it', 3),
('Donnafugata', 'Famosa por vinhos sicilianos elegantes e inovação enológica', '@donnafugata.it', 4),
('Librandi','Referência da Calábria, destaque para o vinho Cirò', '@librandi.it', 5);

-- Criando 5 registros na tabela vinho
INSERT INTO atividadesomativa02.Vinho
(nomeVinho, tipoVinho, anoVinho, descricaoVinho, codVinicola)
VALUES
('Vernaccia di San Gimignano', 'Branco', 2022, 'Vinho fresco e mineral, com notas cítricas e florais', 1),
('Barolo DOCG Riserva', 'Tinto', 2019, 'Vinho elegante e intenso, com taninos macios e especiarias', 2),
('Prosecco Superiore DOCG', 'Espumante', 2023, 'Espumante leve e frutado, com aroma floral e boa acidez', 3),
('Mille e una Notte', 'Tinto', 2020, 'Vinho siciliano encorpado, com frutas maduras e toque balsâmico', 4),
('Cirò Rosso Classico', 'Tinto', 2021, 'Tinto estruturado, com frutas vermelhas e especiarias', 5);

-- Criando usuario sommelier
CREATE USER 'sommelier'@'localhost' IDENTIFIED BY 'SUA_SENHA_AQUI';
GRANT SELECT (codVinicola, nomeVinicola) ON atividadesomativa02.vinicola TO 'sommelier'@'localhost';

-- Criando limite de consultas
-- 1 tabela de consultas
CREATE TABLE atividadesomativa02.consultas (
    idConsulta INT AUTO_INCREMENT PRIMARY KEY,
    usuario VARCHAR(100) NOT NULL,
    horario DATETIME NOT NULL
);

DELIMITER //
CREATE PROCEDURE atividadesomativa02.consultar_vinicola()
BEGIN
	IF (SELECT COUNT(*) FROM consultas
		WHERE usuario = USER()
        AND horario >= NOW() - INTERVAL 1 HOUR) >= 40
	THEN 
		SELECT 'limite de consultas por hora atingido' AS mensagem;
	ELSE 
     SELECT codVinicola, nomeVinicola FROM Vinicola;
     SELECT * FROM Vinicola;
	END IF;
END // 
DELIMITER ; 

-- Dar a permissão de utilização da procedure para o usuario sommelier
GRANT EXECUTE ON PROCEDURE atividadesomativa02.consultar_vinicola TO 'sommelier'@'localhost';
-- Dar permissão de inserir na tabela criada consultas, que é utilizada para precedure
GRANT INSERT ON atividadesomativa02.consultas TO 'sommelier'@'localhost';

