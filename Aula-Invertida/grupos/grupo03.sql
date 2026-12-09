create database oficina2;

use oficina2;
create table clientes2 (
	id int auto_increment primary key, 
    nome varchar(100),
    telefone varchar(20)
);

insert into clientes2 (nome, telefone)
values
('João', '199999999'),
('Maria', '19999888'),
('Pedro', '19997777');

create database oficina_nova;

create table oficina_nova.clientes2;

create table oficina_nova.clientes2 like oficina2.clientes2;

insert into oficina_nova.clientes2
select * from oficina2.clientes2;

select * from oficina_nova.clientes2;

