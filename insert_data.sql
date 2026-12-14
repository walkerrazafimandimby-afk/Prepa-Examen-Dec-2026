insert into depot (nom) values
('Depot Andravoahangy'),
('Depot Ankorondrano');

insert into zone_livraison (nom) values
('Analakely'),
('Ivandry'),
('Ambohijatovo'),
('Ambohimanarina');

insert into trajet (id_depot, id_zone, distance_km) values
(1, 1, 6),
(1, 2, 12),
(2, 2, 5),
(2, 3, 9);

insert into moto (libelle, versement_minimum) values
('Moto 1', 40000),
('Moto 2', 50000),
('Moto 3', 45000);
('Moto 4', 45000);

insert into livreur (nom) values
('Rakoto'),
('Rabe'),
('Soa');
('Jean');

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

insert into panne (date_panne, moto_id) values
('2026-12-03', 2),
('2026-12-04', 2),
('2026-12-10', 3);

insert into taux_salaire (date_effet, taux_eleve, taux_faible) values
('2026-01-01', 25, 8);