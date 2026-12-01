with cleaned_pret as (
select nullif(trim(id_pret), '') as id_pret,
       case when length(trim(dt_pret)) = 8
            then try_to_date(replace(trim(dt_pret), '/', '-'), 'DD-MM-YY')
            else coalesce(
                 try_to_date(replace(replace(trim(dt_pret), '/', '-'), '.', '-'), 'YYYY-MM-DD'),
                 try_to_date(replace(replace(trim(dt_pret), '/', '-'), '.', '-'), 'DD-MM-YYYY'))
       end as dt_pret,
       try_to_number(replace(regexp_replace(mt_pret, '[^0-9,.-]', ''), ',', '.'), 16, 2) as mt_pret,
       try_to_number(trim(nb_duree_remboursement)) as nb_duree_remboursement,
       try_to_number(replace(regexp_replace(tx_interet_pret, '[^0-9,.-]', ''), ',', '.'), 6, 2) as tx_interet_pret,
       nullif(trim(cd_type_pret), '') as cd_type_pret,
       nullif(trim(id_emprunteur), '') as id_emprunteur,
       nullif(trim(cd_statut_pret), '') as cd_statut_pret,
       nullif(trim(cd_periodicite_remboursement), '') as cd_periodicite_remboursement
from {{ source('bronze', 'TB_PRET') }})

select *, row_number() over (partition by id_pret order by dt_pret) as rn
from cleaned_pret