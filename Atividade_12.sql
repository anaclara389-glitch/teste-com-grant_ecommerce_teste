-- Active: 1781719738178@@mysql-1c959a5e-estudante-af5b.h.aivencloud.com@18971@defaultdb
use defaultdb;

CREATE TABLE clientes (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    data_cadastro TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 2. Inserindo alguns dados de teste (Para testar o INSERT e SELECT)
INSERT INTO clientes (nome, email) VALUES 
('Ana Silva', 'ana.silva@email.com'),
('Bruno Costa', 'bruno.costa@email.com'),
('Carlos Souza', 'carlos.souza@email.com');


CREATE USER 'teste'@'mysql-1c959a5e-estudante-af5b.h.aivencloud.com' IDENTIFIED BY'1234';

SELECT * FROM mysql.user;

CREATE USER 'teste2'@'localhost' IDENTIFIED BY'';

SELECT host,user
FROM mysql.user;

DROP USER'teste2'@'localhost';

SELECT host,user FROM mysql.user;


CREATE USER 'usuario'@'endereco' IDENTIFIED BY 'senha';


GRANT all privileges -- conceder privilégios
ON defaultdb.clientes
TO 'teste'@'mysql-1c959a5e-estudante-af5b.h.aivencloud.com';

-- Para conceder todos os privilégios disponíveis a um usuário, utilize o seguinte comando:
GRANT ALL PRIVILEGES ON *.* TO'teste'@'mysql-1c959a5e-estudante-af5b.h.aivencloud.com';

-- solicitar ao servidor que recarregue as configurações de privilégios.
FLUSH PRIVILEGES;
-- -------------------------------------------------------------------------------------------------
CREATE USER 'teste3'@'localhost' IDENTIFIED BY'1234'; -- novo usuario

Grant CREATE,SELECT,INSERT,UPDATE
ON *.*
TO'teste3'@'localhost';

FLUSH PRIVILEGES;




