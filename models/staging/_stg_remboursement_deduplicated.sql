with cleaned_remboursement as (
select nullif(trim(id_remboursement), '') as id_remboursement,
       case when length(trim(dt_remboursement)) = 8
            then try_to_date(replace(trim(dt_remboursement), '/', '-'), 'DD-MM-YY')
            else coalesce(
                 try_to_date(replace(replace(trim(dt_remboursement), '/', '-'), '.', '-'), 'YYYY-MM-DD'),
                 try_to_date(replace(replace(trim(dt_remboursement), '/', '-'), '.', '-'), 'DD-MM-YYYY'))
       end as dt_remboursement,
       try_to_number(replace(regexp_replace(mt_rembourse, '[^0-9,.-]', ''), ',', '.'), 16, 2) as mt_rembourse,
       try_to_number(replace(regexp_replace(mt_capital_paye, '[^0-9,.-]', ''), ',', '.'), 16, 2) as mt_capital_paye,
       try_to_number(replace(regexp_replace(mt_interet_paye, '[^0-9,.-]', ''), ',', '.'), 16, 2) as mt_interet_paye,
       nullif(trim(cd_mode_remboursement), '') as cd_mode_remboursement,
       nullif(trim(id_pret), '') as id_pret
from {{ source('bronze', 'TB_REMBOURSEMENT') }})

select *, row_number() over (partition by id_remboursement order by dt_remboursement) as rn
from cleaned_remboursement