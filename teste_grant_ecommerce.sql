-- Active: 1781719738178@@mysql-1c959a5e-estudante-af5b.h.aivencloud.com@18971@ecommerce_teste
create user 'ana'@'%' IDENTIFIED BY'123';


grant all privileges 
ON ecommerce_teste.*
to 'ana'@'%';

flush privileges;

SELECT * FROM mysql.user;
SELECT * FROM mysql.db WHERE User = 'ana';
