
-- CTE means Common Table Expression, which is a temporary result set that you can reference within a SELECT, INSERT, UPDATE, or DELETE statement. In this case, the CTE is named `raw_movies` and it selects all columns from the `MOVIELENS.RAW.RAW_MOVIES` table. The final SELECT statement then retrieves specific columns (`MOVIEID`, `TITLE`, and `GENRE`) from the `raw_movies` CTE and renames them to `movie_id`, `title`, and `genre` respectively.
with raw_movies as (
    select * from {{ source('movielens', 'r_movies') }}
)
SELECT
    MOVIEID AS movie_id,
    TITLE AS title,
    GENRE AS genre
FROM raw_movies