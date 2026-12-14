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