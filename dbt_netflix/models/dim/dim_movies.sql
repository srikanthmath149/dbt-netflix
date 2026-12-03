with src_movies as (
    select * from {{ ref('src_movies') }}
)
SELECT 
    movie_id,
    INITCAP(TRIM(title)) AS movie_title,
    SPLIT(genre, '|') AS genre_array
FROM src_movies