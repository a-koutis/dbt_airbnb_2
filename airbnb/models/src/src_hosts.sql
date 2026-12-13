with src_hosts as
(
select *
from {{source('airbnb', 'hosts')}}
)
select id AS host_id,
    NAME AS host_name,
    is_superhost,
    created_at,
    updated_at
from src_hosts