drop table produits;

create database flight_produits;

create table produits (
    id int auto_increment primary key,
    nom varchar(30) not null,
    description text,
    prix decimal(8, 2) not null,
    image varchar(20) not null
);

insert into produits (nom, description, prix, image) values ('Crayons de Nöel', 'Des crayons stylés pour vivre Nöel!', 10000, '1.jpg');
insert into produits (nom, description, prix, image) values ('Gourde be', 'Mangetaheta famonjena va ianao? Manala hetaheta ito fa mandehana mivavaka!', 39000, '2.jpg');
insert into produits (nom, description, prix, image) values ('Carnet de Nöel', 'Carnets adaptés aux crayons assortis', 25000, '3.jpg');