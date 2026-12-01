with distinct_region as (
select distinct cd_region, lb_region
from {{ ref('ref_departement') }}
)

select row_number() over (order by cd_region) as id_dim_region,
cd_region, lb_region
from distinct_region
