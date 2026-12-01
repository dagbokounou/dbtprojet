{{config(alias='fact_pret')}}
select p.id_pret,
p.id_dim_calendar,
p.id_dim_emprunteur,
p.id_dim_type_pret,
p.id_dim_statut_pret,
p.id_dim_periodicite_remboursement,
p.mt_pret,
p.nb_duree_remboursement,
p.tx_interet_pret,
tm.lb_tranche_montant,
p.pret_count
from {{ ref('fact_pret') }} p
left outer join {{ ref('ref_tranche_montant') }} tm on p.mt_pret between tm.mt_min and tm.mt_max