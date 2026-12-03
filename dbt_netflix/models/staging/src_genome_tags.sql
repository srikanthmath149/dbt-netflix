-- CTE means Common Table Expression, which is a temporary result set that you can reference within a SELECT, INSERT, UPDATE, or DELETE statement. In this case, the CTE is named `raw_genome_tags` and it selects all columns from the `MOVIELENS.RAW.RAW_GENOME_TAGS` table. The final SELECT statement then retrieves specific columns (`tagId`, `tag`) from the `raw_genome_tags` CTE and renames them to `tag_id`, `tag` respectively.
with raw_genome_tags as (
    select * from {{ source('movielens', 'r_genome_tags') }}
)
SELECT
    tagId AS tag_id,
    tag
FROM raw_genome_tags