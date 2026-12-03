{{
    config(
        materialized='table'
    )
}}
-- CTE means Common Table Expression, which is a temporary result set that you can reference within a SELECT, INSERT, UPDATE, or DELETE statement. In this case, the CTE is named `raw_tags` and it selects all columns from the `MOVIELENS.RAW.RAW_TAGS` table. The final SELECT statement then retrieves specific columns (`MOVIEID`, `TITLE`, and `GENRE`) from the `raw_tags` CTE and renames them to `movie_id`, `title`, and `genre` respectively.
with raw_tag as (
    select * from {{ source('movielens', 'r_tags') }}
)
SELECT
    USERID AS user_id,
    MOVIEID AS movie_id,
    TAG AS tag,
    TO_TIMESTAMP_LTZ(TIMESTAMP) AS tag_timestamp
FROM raw_tag