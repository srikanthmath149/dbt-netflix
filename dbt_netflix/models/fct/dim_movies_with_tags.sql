{{
    config(
        materialized='ephemeral'
    )
}}

with movies as (
    select * from {{ ref('dim_movies') }}
),
tags as (
    select * from {{ ref('dim_genome_tags') }}
),
scores as (
    select * from {{ ref('fct_genome_scores') }}
)
SELECT
    m.movie_id,
    m.movie_title,
    m.genre_array,
    t.tag_id,
    t.tag_name,
    s.relevance_score
FROM movies m
LEFT JOIN scores s ON m.movie_id = s.movie_id
LEFT JOIN tags t ON s.tag_id = t.tag_id
