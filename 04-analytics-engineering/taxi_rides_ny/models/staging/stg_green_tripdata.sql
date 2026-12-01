with 

source as (

    select * from {{ source('staging', 'green_tripdata') }}
    where vendorid is not null

),

renamed as (

    select
        to_hex(unique_row_id) as unique_row_id,
        
        cast(vendorid as int) as vendor_id,
        cast(ratecodeid as int) as rate_code_id,
        cast(pulocationid as int) as pickup_location_id,
        cast(dolocationid as int) as dropoff_location_id,

        cast(lpep_pickup_datetime as timestamp) as pickup_datetime,
        cast(lpep_dropoff_datetime as timestamp) as dropoff_datetime,

        cast(filename as string) as source_filename,

        cast(store_and_fwd_flag as string) as store_and_fwd_flag,

        cast(trip_type as integer) as trip_type,
        cast(passenger_count as integer) as passenger_count,
        cast(trip_distance as numeric) as trip_distance,
        
        cast(fare_amount as numeric) as fare_amount,
        cast(extra as numeric) as extra,
        cast(mta_tax as numeric) as mta_tax,
        cast(tip_amount as numeric) as tip_amount,
        cast(tolls_amount as numeric) as tolls_amount,
        cast(ehail_fee as numeric) as ehail_fee,
        cast(improvement_surcharge as numeric) as improvement_surcharge,
        cast(total_amount as numeric) as total_amount,
        cast(payment_type as integer) as payment_type,
        cast(congestion_surcharge as numeric) as congestion_surcharge

    from source

)

select * from renamed