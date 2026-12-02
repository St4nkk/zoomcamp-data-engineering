with zone_revenue as(
    select 
        coalesce(l.zone, 'Unknown zone') as pickup_zone,
        date(date_trunc(t.pickup_datetime, month)) as revenue_month,
        service_type,

        -- Revenue breakdown (summed by zone, month, and service type)
        sum(fare_amount) as revenue_monthly_fare,
        sum(extra) as revenue_monthly_extra,
        sum(mta_tax) as revenue_monthly_mta_tax,
        sum(tip_amount) as revenue_monthly_tip_amount,
        sum(tolls_amount) as revenue_monthly_tolls_amount,
        sum(ehail_fee) as revenue_monthly_ehail_fee,
        sum(improvement_surcharge) as revenue_monthly_improvement_surcharge,
        sum(total_amount) as revenue_monthly_total_amount,

        -- Additional metrics for operational analysis
        count(trip_id) as total_monthly_trips,
        avg(passenger_count) as avg_monthly_passenger_count,
        avg(trip_distance) as avg_monthly_trip_distance

    from {{ ref("fact_trips") }} as t
    inner join {{ ref("dim_locations") }} as l on t.pickup_location_id = l.location_id
    group by 
        pickup_zone,
        revenue_month,
        service_type

)

select 
    *
from zone_revenue


