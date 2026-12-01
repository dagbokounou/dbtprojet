{{config(alias='dim_calendar')}}
with select_min_max_date as (
select min(id_dim_calendar) as min_dt, max(id_dim_calendar) as max_dt
from (select id_dim_calendar from {{ ref('fact_pret') }}
      union all
      select id_dim_calendar from {{ ref('fact_remboursement') }}))

select
c.id_dim_calendar,
c.dt_calendar,
c.nb_jour,
c.lb_jour,
c.nb_mois,
c.lb_mois,
c.lb_semestre,
c.nb_semestre,
c.lb_trimestre,
c.nb_trimestre,
c.nb_annee
from {{ ref('dim_calendar') }} c
INNER JOIN select_min_max_date mmd on c.id_dim_calendar between min_dt and max_dt