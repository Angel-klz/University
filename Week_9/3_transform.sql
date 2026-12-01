-- Active: 1795010243191@@127.0.0.1@5432@movielens_elt
\set ON_ERROR_STOP ON
\encoding UTF8

create schema if not exists gold;

create table gold.dim_user (
    user_id INT NOT NULL UNIQUE,
    gender CHAR(1) NOT NULL CHECK (gender IN ('M','F')),
    zip_code VARCHAR(10),
    age_group VARCHAR(20) NOT NULL,
    occupation VARCHAR(50) NOT NULL
);

create table gold.dim_movies (
    movie_id INT NOT NULL UNIQUE,
    title VARCHAR(200),
    release_year INT,
    genre_name VARCHAR(200) NOT NULL
);

create table gold.dim_date (
    date_id INT PRIMARY KEY,
    rated_at DATE NOT NULL UNIQUE,
    day INT NOT NULL,
    month INT NOT NULL,
    year INT NOT NULL,
    day_of_week INT NOT NULL,
    day_name VARCHAR(10) NOT NULL,
    week INT NOT NULL,
    month_name VARCHAR(10) NOT NULL,
    quarter INT NOT NULL
);

create table gold.dim_time (
    time_id INT PRIMARY KEY,
    rated_time TIME NOT NULL UNIQUE,
    hour INT NOT NULL,
    minute INT NOT NULL,
    second INT NOT NULL,
    time_of_day VARCHAR(10) NOT NULL
);

create table gold.fact_rating (
    rating_id INT PRIMARY KEY,
    user_id INT NOT NULL REFERENCES gold.dim_user (user_id),
    movie_id INT NOT NULL REFERENCES gold.dim_movies (movie_id),
    time_id INT NOT NULL REFERENCES gold.dim_time (time_id),
    date_id INT NOT NULL REFERENCES gold.dim_date (date_id),
    rating NUMERIC(2,1) NOT NULL CHECK (rating between 1 and 5),
    rating_count INT NOT NULL,
    rating_percentage INT NOT NULL
);

create index on gold.fact_rating (
    user_id
);
create index on gold.fact_rating (
    movie_id
);
create index on gold.fact_rating (
    time_id
);
create index on gold.fact_rating (
    date_id
);

-- psql -h localhost -p 5432 -U postgres -d movielens_elt -f 3_transform.sql

begin;

truncate gold.fact_rating,
gold.dim_user,
gold.dim_date,
gold.dim_time,
gold.dim_movies;
-- v pripade auto increment pouzit RESTART IDENTITY

insert into gold.dim_user (
    user_id,
    gender,
    zip_code,
    age_group,
    occupation
)
select u.user_id, u.gender, u.zip_code, coalesce(a.age_group_name, 'unknown'), coalesce(o.occupation_name, 'unknown')
from silver.stg_users u left outer join silver.stg_age_group a on a.age_group_id = u.age left outer join silver.stg_occupations on o.occupation_id = u.occupation_id
order by u.user_id;

insert into gold.dim_movies (
    movie_id,
    title,
    release_year,
    genre_name
)
select m.movie_id, m.title, m.release_year, coalesce(g.genre_name, 'unknown')
from silver.stg_movies m left outer join (select gm.movie_id, STRING_AGG(g.genre_name, ', ' order by g.genre_name) as genre_name from silver.stg_genres_movies gm
    join silver.stg_genres g on g.genre_id = gm.genre_id group by gm.movie_id) g on g.movie_id = m.movie_id order by m.movie_id;

--dim date
--dim time
--fact rating
commit;