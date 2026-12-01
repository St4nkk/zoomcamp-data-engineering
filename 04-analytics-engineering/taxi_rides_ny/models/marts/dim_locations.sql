with taxi_zone_lookup as (
    select * from {{ ref("zone_lookup") }}
)

select * from taxi_zone_lookup