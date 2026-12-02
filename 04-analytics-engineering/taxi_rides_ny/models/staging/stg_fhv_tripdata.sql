with 

source as (

    select * from {{ source('staging', 'fhv_tripdata') }}
    where dispatching_base_num is not null

),

renamed as (

    select
        cast(dispatching_base_num as string) as dispatching_base_num,
        cast(pickup_datetime as timestamp) as pickup_datetime,
        cast(dropoff_datetime as timestamp) as dropoff_datetime,
        cast(pulocationid as int) as pickup_location_id,
        cast(dolocationid as int) as dropoff_location_id,
        cast(sr_flag as string) as shared_ride_flag,
        cast(affiliated_base_number as string) as affiliated_base_number
    from source

)

select * from renamed
