{{
  config(
    materialized = 'incremental',
    unique_key = 'rejection_id'
  )
}}

select {{ dbt_utils.generate_surrogate_key(['id_emprunteur', 'lb_nom_emprunteur', 'lb_prenom_emprunteur', 'dt_naissance_emprunteur', 'rn']) }} as rejection_id,
       id_emprunteur, lb_civilite_emprunteur, lb_nom_emprunteur, lb_prenom_emprunteur,
       dt_naissance_emprunteur, lb_email_emprunteur, cd_postal_emprunteur,
       cd_type_emprunteur, cd_statut_emprunteur,
       convert_timezone('Europe/Paris', current_timestamp()) as rejected_at,
       case
            when id_emprunteur is null           then 'missing emprunteur identifier'
            when lb_nom_emprunteur is null       then 'missing last name'
            when lb_prenom_emprunteur is null    then 'missing first name'
            when dt_naissance_emprunteur is null then 'missing or invalid birth date'
            when cd_type_emprunteur is null      then 'missing type_emprunteur code'
            when cd_statut_emprunteur is null    then 'missing statut_emprunteur code'
            when rn > 1                          then 'deduplicate key'
       end as rejected_reason
from {{ ref('_stg_emprunteur_deduplicated') }}
where (rn > 1
       or id_emprunteur is null
       or lb_nom_emprunteur is null
       or lb_prenom_emprunteur is null
       or dt_naissance_emprunteur is null
       or cd_type_emprunteur is null
       or cd_statut_emprunteur is null)
