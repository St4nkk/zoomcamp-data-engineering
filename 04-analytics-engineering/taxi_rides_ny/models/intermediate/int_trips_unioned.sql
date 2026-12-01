with green_tripdata as (
    select 
        unique_row_id,      
        vendor_id,
        rate_code_id,
        pickup_location_id,
        dropoff_location_id,
        pickup_datetime,
        dropoff_datetime,
        source_filename,
        cast(store_and_fwd_flag = 'Y' as bool) as store_and_fwd_flag,
        trip_type,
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
        payment_type,
        congestion_surcharge,
        'Green' as service_type

    from {{ ref("stg_green_tripdata") }}
),

yellow_tripdata as (
    select 
        unique_row_id,     
        vendor_id,
        rate_code_id,
        pickup_location_id,
        dropoff_location_id,      
        pickup_datetime,
        dropoff_datetime,    
        source_filename,     
        cast(store_and_fwd_flag = 'Y' as bool) as store_and_fwd_flag,
        cast(1 as int) as trip_type,
        passenger_count,
        trip_distance,
        fare_amount,
        extra,
        mta_tax,
        tip_amount,
        tolls_amount,
        cast(0 as numeric) as ehail_fee,
        improvement_surcharge,
        total_amount,
        payment_type,
        congestion_surcharge,
        'Yellow' as service_type

    from {{ ref("stg_yellow_tripdata") }}
),

unioned  as (
    select *
    from green_tripdata

    union all

    select *
    from yellow_tripdata
)

select * from unioned