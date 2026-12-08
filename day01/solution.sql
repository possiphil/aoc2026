create or replace table lines as (
    select unnest(string_split(rtrim(content, chr(10)), chr(10)))::int as x
    from read_text('~/Developer/aoc26/day01/input.txt') as file(filename, content, size, last_modified)
);

create or replace view Part1(x) as (
    select x * lag(x) over (order by x) * lag(x, 2) over (order by x) prod
    from (select x from lines group by x order by count(*) desc, x limit 3) r
    order by prod nulls last limit 1
);

create or replace view Part2(x) as (
    select x * lag(x) over (order by x) * lag(x, 2) over (order by x) prod
    from (select x from lines group by x order by count(*), x limit 3) r
    order by prod nulls last limit 1
);

select (select x from part1) as Part1, (select x from part2) as Part2;