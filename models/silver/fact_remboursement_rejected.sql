with join_remboursement as (
select r.id_remboursement, r.dt_remboursement, r.id_pret as id_pret_source, r.cd_mode_remboursement,
ca.id_dim_calendar,
fp.id_pret,
m.id_dim_mode_remboursement
from {{ ref('stg_remboursement') }} r
left outer join {{ ref('fact_pret') }} fp on r.id_pret = fp.id_pret
left outer join {{ ref('dim_mode_remboursement') }} m on r.cd_mode_remboursement = m.cd_mode_remboursement
left outer join {{ ref('dim_calendar') }} ca on r.dt_remboursement = ca.dt_calendar
)

select id_remboursement, dt_remboursement, id_pret_source as id_pret, cd_mode_remboursement,
convert_timezone('Europe/Paris', current_timestamp()) as rejected_at,
case
  when id_pret is null                   then 'unmatched pret'
  when id_dim_mode_remboursement is null then 'unmatched mode_remboursement'
  when id_dim_calendar is null           then 'unmatched calendar date'
end as rejected_reason
from join_remboursement
where id_dim_calendar is null
   or id_pret is null
   or id_dim_mode_remboursement is null