{{config(alias='dim_emprunteur')}}

with emprunteur_age as (
select e.*,
datediff('year', e.dt_naissance_emprunteur, current_date())
  - case when dateadd('year', datediff('year', e.dt_naissance_emprunteur, current_date()), e.dt_naissance_emprunteur) > current_date()
         then 1 else 0 end as nb_age,
case when e.cd_postal_emprunteur like '97%' then left(e.cd_postal_emprunteur, 3)
     when e.cd_postal_emprunteur like '20%' then case when e.cd_postal_emprunteur < '20200' then '2A' else '2B' end
     else left(e.cd_postal_emprunteur, 2)
end as cd_departement
from {{ ref('dim_emprunteur') }} e),

geographic_area as (
select d.cd_departement, d.lb_departement, r.cd_region, r.lb_region
from {{ ref('dim_departement') }} d
inner join {{ ref('dim_region') }} r on d.id_dim_region = r.id_dim_region)

select e.id_dim_emprunteur,
e.valid_from,
e.valid_to,
e.is_current_version,
e.id_emprunteur,
e.lb_civilite_emprunteur,
e.lb_nom_emprunteur,
e.lb_prenom_emprunteur,
e.dt_naissance_emprunteur,
e.nb_age,
ta.lb_tranche_age,
e.lb_email_emprunteur,
e.cd_postal_emprunteur,
ga.cd_departement,
ga.lb_departement,
ga.cd_region,
ga.lb_region,
te.cd_type_emprunteur,
te.lb_type_emprunteur,
se.cd_statut_emprunteur,
se.lb_statut_emprunteur
from emprunteur_age e
inner join {{ ref('dim_type_emprunteur') }} te on e.id_dim_type_emprunteur = te.id_dim_type_emprunteur
inner join {{ ref('dim_statut_emprunteur') }} se on e.id_dim_statut_emprunteur = se.id_dim_statut_emprunteur
left outer join {{ ref('ref_tranche_age') }} ta on e.nb_age between ta.age_min and ta.age_max
left outer join geographic_area ga on e.cd_departement = ga.cd_departement
