-- CTE means Common Table Expression, which is a temporary result set that you can reference within a SELECT, INSERT, UPDATE, or DELETE statement. In this case, the CTE is named `raw_links` and it selects all columns from the `MOVIELENS.RAW.RAW_LINKS` table. The final SELECT statement then retrieves specific columns (`MOVIEID`, `TITLE`, and `GENRE`) from the `raw_links` CTE and renames them to `movie_id`, `title`, and `genre` respectively.
with raw_links as (
    select * from {{ source('movielens', 'r_links') }}
)
SELECT
    MOVIEID AS movie_id,
    imdbId AS imdb_id,
    tmdbId AS tmdb_id
FROM raw_links