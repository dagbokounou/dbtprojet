with cleaned_emprunteur as (
select nullif(trim(id_emprunteur), '') as id_emprunteur,
       case when trim(lb_civilite_emprunteur) in ('', '-', 'N/A', 'NULL') then null
            else trim(lb_civilite_emprunteur) end as lb_civilite_emprunteur,
       nullif(trim(regexp_replace(initcap(lb_nom_emprunteur), '\\s+', ' ')), '') as lb_nom_emprunteur,
       nullif(trim(regexp_replace(initcap(lb_prenom_emprunteur), '\\s+', ' ')), '') as lb_prenom_emprunteur,
       try_to_date(trim(dt_naissance_emprunteur), 'DD/MM/YYYY') as dt_naissance_emprunteur,
       case when trim(lb_email_emprunteur) in ('', '-', 'N/A', 'NULL') then null
            else lower(trim(lb_email_emprunteur)) end as lb_email_emprunteur,
       case when trim(cd_postal_emprunteur) in ('', '-', 'N/A', 'NULL') then null
            else lpad(trim(cd_postal_emprunteur), 5, '0') end as cd_postal_emprunteur,
       nullif(trim(cd_type_emprunteur), '') as cd_type_emprunteur,
       nullif(trim(cd_statut_emprunteur), '') as cd_statut_emprunteur
from {{ source('bronze', 'TB_EMPRUNTEUR') }})

select *, row_number() over (partition by id_emprunteur order by lb_nom_emprunteur, lb_prenom_emprunteur) as rn
from cleaned_emprunteur