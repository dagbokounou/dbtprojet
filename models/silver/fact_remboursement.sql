with join_remboursement as (
select r.id_remboursement,
ca.id_dim_calendar,
fp.id_pret,
fp.id_dim_emprunteur,
m.id_dim_mode_remboursement,
r.mt_rembourse,
r.mt_capital_paye,
r.mt_interet_paye
from {{ ref('stg_remboursement') }} r
left outer join {{ ref('fact_pret') }} fp on r.id_pret = fp.id_pret
left outer join {{ ref('dim_mode_remboursement') }} m on r.cd_mode_remboursement = m.cd_mode_remboursement
left outer join {{ ref('dim_calendar') }} ca on r.dt_remboursement = ca.dt_calendar
)

select id_remboursement,
id_dim_calendar,
id_pret,
id_dim_emprunteur,
id_dim_mode_remboursement,
mt_rembourse,
mt_capital_paye,
mt_interet_paye,
1 as remboursement_count
from join_remboursement
where id_dim_calendar is not null
  and id_pret is not null
  and id_dim_mode_remboursement is not null