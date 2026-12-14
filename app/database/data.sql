create database livraison;

use livraison;

create table depot (
    id int auto_increment primary key , 
    nom varchar(100) not null
);

create table zone_livraison(
    id int auto_increment primary key , 
    nom varchar(100) not null
);

create table trajet (
    id int auto_increment primary key,
    id_depot int not null,
    id_zone int not null,
    distance_km double not null,
    foreign key (id_depot) references depot(id),
    foreign key (id_zone) references zone_livraison(id)
);

create table moto (
    id int primary key auto_increment , 
    libelle varchar(20)
);

create table livreur (
    id int primary key auto_increment , 
    nom varchar(100)
);

create table tournees (
    id int primary key auto_increment ,
    debut_date date not null, 
    debut_heure time not null , 
    fin_date date not null, 
    fin_heure time not null , 
    livreur_id int , 
    moto_id int , 
    frais double, 
    montant_carubrant double ,
    foreign key (livreur_id) references livreur(id),
    foreign key (moto_id) references moto(id)
);

