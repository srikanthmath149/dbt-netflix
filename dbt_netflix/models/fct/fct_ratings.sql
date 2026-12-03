{{
    config(
        materialized='incremental',
        on_schema_change='fail'
    )
}}
with src_ratings as (
    select * from {{ ref('src_ratings') }}
)

SELECT
    user_id,
    movie_id,
    rating,
    rating_timestamp
FROM src_ratings
WHERE rating is not null
{% if is_incremental() %}
    AND rating_timestamp > (select max(rating_timestamp) from {{ this }})
{% endif %}

-- src_ratings base table max timestamp is 5pm -> 6pm
-- fct_ratings incremental table max timestamp is 5pm -> 6pm
-- this is the fct_ratings table, which is an incremental table that selects data from the src_ratings base table. The incremental logic is applied to only select new records based on the rating_timestamp column. The max timestamp of the src_ratings base table is 5pm, while the max timestamp of the fct_ratings incremental table is 6pm. This means that any new records with a rating_timestamp greater than 5pm will be included in the fct_ratings table during the next incremental run.