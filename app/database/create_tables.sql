create database livraison;

use livraison;

create table zone_livraison (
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

insert into depot (nom) values
('Depot Andravoahangy'),
('Depot Ankorondrano');

insert into zone_livraison (nom) values
('Analakely'),
('Ivandry'),
('Ambohijatovo');

insert into trajet (id_depot, id_zone, distance_km) values
(1, 1, 6),
(1, 2, 12),
(2, 2, 5),
(2, 3, 9);

insert into moto (libelle, versement_minimum) values
('Moto 1', 40000),
('Moto 2', 50000),
('Moto 3', 45000);

insert into livreur (nom) values
('Rakoto'),
('Rabe'),
('Soa');

insert into tournees
(debut_date, debut_heure, fin_date, fin_heure, livreur_id, moto_id, trajet_id, montant_recette, montant_carburant)
values
('2026-12-01', '08:00:00', '2026-12-01', '10:00:00', 1, 1, 1, 25000, 6000),
('2026-12-01', '11:00:00', '2026-12-01', '14:00:00', 1, 1, 2, 35000, 9000),
('2026-12-01', '08:30:00', '2026-12-01', '11:00:00', 2, 2, 3, 30000, 5000),
('2026-12-02', '08:00:00', '2026-12-02', '10:30:00', 1, 2, 2, 40000, 9000),
('2026-12-02', '09:00:00', '2026-12-02', '11:00:00', 2, 1, 4, 20000, 7000),
('2026-12-02', '13:00:00', '2026-12-02', '15:00:00', 3, 3, 1, 28000, 5000),
('2026-12-03', '08:00:00', '2026-12-03', '10:00:00', 3, 1, 3, 15000, 4000);

insert into panne (debut_date, fin_date, moto_id) values
('2026-11-13', '2026-11-14', 2),
('2026-11-18', '2026-11-18', 1),
('2026-11-29', '2026-12-01', 3),
('2026-12-03', '2026-12-04', 2),
('2026-12-10', '2026-12-10', 3);

insert into taux_salaire (date_effet, taux_eleve, taux_faible) values
('2026-01-01', 25, 8);