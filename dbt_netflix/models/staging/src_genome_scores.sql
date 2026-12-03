-- CTE means Common Table Expression, which is a temporary result set that you can reference within a SELECT, INSERT, UPDATE, or DELETE statement. In this case, the CTE is named `raw_genome_scores` and it selects all columns from the `MOVIELENS.RAW.RAW_GENOME_SCORES` table. The final SELECT statement then retrieves specific columns (`tagId`, `tag`) from the `raw_genome_scores` CTE and renames them to `tag_id`, `tag` respectively.
with raw_genome_scores as (
    select * from {{ source('movielens', 'r_genome_scores') }}
)
SELECT
    movieId AS movie_id,
    tagId AS tag_id,
    relevance
FROM raw_genome_scores