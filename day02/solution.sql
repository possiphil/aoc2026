create or replace table program as (
    select pos, strpos('roygbv', color) as color_value
    from read_text('~/Developer/aoc26/day02/input.txt'), unnest(string_split(trim(content), ''))
    with ordinality as t(color, pos)
);

-- Part 1
with moves (cur, prev) as (
    select color_value, lag(color_value, 1, 1) over (order by pos)
    from program
)
select coalesce(sum((cur - prev + 5) % 6 + 1), 0) as total_moves
from moves;

-- Part 2
with moves (cur, prev) as (
    select color_value, lag(color_value, 1, 1) over (order by (color_value + 4) % 6 desc)
    from program
)
select coalesce(sum((cur - prev + 5) % 6 + 1), 0) as total_moves
from moves;