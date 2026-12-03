{{
    config(
        materialized='table'
    )
}}
-- CTE means Common Table Expression, which is a temporary result set that you can reference within a SELECT, INSERT, UPDATE, or DELETE statement. In this case, the CTE is named `raw_ratings` and it selects all columns from the `MOVIELENS.RAW.RAW_RATINGS` table. The final SELECT statement then retrieves specific columns (`MOVIEID`, `TITLE`, and `GENRE`) from the `raw_ratings` CTE and renames them to `movie_id`, `title`, and `genre` respectively.
with raw_ratings as (
    select * from {{ source('movielens', 'r_ratings') }}
)
SELECT
    USERID AS user_id,
    MOVIEID AS movie_id,
    RATING AS rating,
    TO_TIMESTAMP_LTZ(TIMESTAMP) AS rating_timestamp
FROM raw_ratings