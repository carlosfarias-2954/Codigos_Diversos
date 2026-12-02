create database bd_rh;

use bd_rh;

create table tb_funcionario
(matricula int not null primary key,
funcionario char(50),
dt_nascimento date,
cd_setor int,
cd_cargo int,
salario decimal(12,2)
);

create table tb_setor
(cd_setor int not null primary key,
setor char(20));

create table tb_cargo
(cd_cargo int not null primary key,
cargo char(20));

alter table tb_funcionario
add constraint fk_setor foreign key (cd_setor)
references tb_setor (cd_setor);

insert into tb_cargo
(cd_cargo, cargo)
values
(1, "Enfermeiro(a)"),
(2, "Adminstrador(a)");

insert into tb_setor
(cd_setor, setor)
values
(1, "Enfermaria"),
(2, "Adminstracao");

insert into tb_funcionario
(matricula, funcionario, dt_nascimento, cd_setor, cd_cargo, salario)
values
(1, "Ana Clara", "1977-07-05", 1, 1, 3000),
(2, "Patricia Azevedo", "1944-07-04", 2, 1, 4000);

update tb_funcionario
set cd_cargo = 2
where matricula = 2;

select * from tb_funcionario order by funcionario;

delimiter $$
create function fc_idade(dt_nascimento date)
returns int
deterministic
begin 
	declare idade int;
    set idade = floor(datediff(curdate(), dt_nascimento)/ 365.25);
    return idade;
end $$

delimiter ;

select funcionario, dt_nascimento, fc_idade(dt_nascimento), salario from tb_funcionario;

select sum(salario) as total_salario from tb_funcionario;

select avg(salario) as media_salario from tb_funcionario;

select f.funcionario, c.cargo from tb_funcionario f
inner join tb_cargo c
on f.cd_cargo = c.cd_cargo;

select funcionario from tb_funcionario
where cd_cargo or cd_setor = 1;

select funcionario from tb_funcionario
where cd_cargo and cd_setor = 1;

create view consulta_01 as
select f.funcionario, c.cargo from tb_funcionario f
inner join tb_cargo c
on f.cd_cargo = c.cd_cargo;

create view consulta_02 as
select f.funcionario, s.setor from tb_funcionario f
inner join tb_setor s
on f.cd_cargo = s.cd_setor;

select s.cd_setor, count(f.matricula) as qtd_funcionario
from tb_setor s
left join tb_funcionario f
on s.cd_setor = f.cd_setor
group by s.cd_setor, s.setor;

select s.* from tb_setor s
left join tb_funcionario f 
on s.cd_setor = f.cd_setor
where f.matricula is null;

select funcionario, fc_idade(dt_nascimento) from tb_funcionario;

start transaction;

update tb_funcionario
set salario = salario * 1.10;

rollback;

select funcionario from tb_funcionario
where salario > (select avg(salario) from tb_funcionario);