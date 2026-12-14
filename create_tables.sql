create database livraison;

use livraison;

drop table if exists panne;
drop table if exists tournees;
drop table if exists taux_salaire;
drop table if exists trajet;
drop table if exists livreur;
drop table if exists moto;
drop table if exists zone_livraison;
drop table if exists depot;

create table zone_livraison (
    id int auto_increment primary key,
    nom varchar(100) not null
);

create table depot (
    id int auto_increment primary key, 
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
    id int primary key auto_increment,
    libelle varchar(20) not null,
    versement_minimum double not null
);

create table livreur (
    id int primary key auto_increment,
    nom varchar(100) not null
);

create table tournees (
    id int primary key auto_increment,
    debut_date date not null,
    debut_heure time not null,
    fin_date date not null,
    fin_heure time not null,
    livreur_id int not null,
    moto_id int not null,
    trajet_id int not null,
    montant_recette double not null,
    montant_carburant double not null,
    foreign key (livreur_id) references livreur(id),
    foreign key (moto_id) references moto(id),
    foreign key (trajet_id) references trajet(id),
    unique (livreur_id, debut_date, debut_heure),
    unique (moto_id, debut_date, debut_heure)
);

create table panne (
    id int primary key auto_increment,
    debut_date date not null,
    fin_date date not null,
    moto_id int not null,
    foreign key (moto_id) references moto(id)
);

create table taux_salaire (
    id int primary key auto_increment,
    date_effet date not null,
    taux_eleve double not null,
    taux_faible double not null
);
