with trips as (
    select 
        trip_id,      
        vendor_id,
        
        t.rate_code_id,
        rc.rate_code_description,
        pickup_location_id,
        dropoff_location_id,
        
        pickup_datetime,
        dropoff_datetime,
        store_and_fwd_flag,
        t.trip_type,
        tt.trip_type_description,
        passenger_count,
        trip_distance,      
        fare_amount,
        extra,
        mta_tax,
        tip_amount,
        tolls_amount,
        ehail_fee,
        improvement_surcharge,
        total_amount,
        t.payment_type,
        pt.payment_type_description,
        congestion_surcharge,
        service_type
    from {{ ref("int_trips") }} as t
    left join {{ ref("rate_codes_lookup") }}  as rc on t.rate_code_id = rc.rate_code_id  
    left join {{ ref("trip_types") }} as tt on t.trip_type = tt.trip_type_id
    left join {{ ref("payment_types")}} as pt on t.payment_type = pt.payment_type_id
)

select *
from trips 
