select row_number() over (order by d.cd_departement) as id_dim_departement,
d.cd_departement, d.lb_departement, r.id_dim_region
from {{ ref('ref_departement') }} d
inner join {{ ref('dim_region') }} r on d.cd_region = r.cd_region
