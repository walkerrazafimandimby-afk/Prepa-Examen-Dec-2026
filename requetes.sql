-- 1. Liste par jour des motos et du livreur correspondant
select
    t.debut_date as jour,
    m.libelle as moto,
    l.nom as livreur,
    tr.distance_km as kilometres,
    t.montant_recette as recette,
    t.montant_carburant as carburant
from tournees t
join moto m on m.id = t.moto_id
join livreur l on l.id = t.livreur_id
join trajet tr on tr.id = t.trajet_id
order by t.debut_date, m.libelle;

-- 2. Total du bénéfice par moto
select
    m.libelle as moto,
    sum(t.montant_recette - t.montant_carburant) as benefice_total
from tournees t
join moto m on m.id = t.moto_id
group by m.libelle;

-- 3
select
    debut_date as jour,
    sum(montant_recette - montant_carburant) as benefice_total
from tournees
group by debut_date
order by debut_date;


4--
select
    t.debut_date as jour,
    t.id as tournee,
    t.montant_recette - t.montant_carburant as benefice
from tournees t
where t.montant_recette - t.montant_carburant = (
    select max(t2.montant_recette - t2.montant_carburant)
    from tournees t2
    where t2.debut_date = t.debut_date
)
order by t.debut_date;