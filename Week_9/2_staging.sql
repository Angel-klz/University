-- Active: 1795010243191@@127.0.0.1@5432@movielens_elt
create schema if not exists silver;

create view silver.stg_users AS
    select trim(id)::INT as user_id, trim(age)::INT as age, upper(trim(gender)) as gender,
    trim(occupation_id)::INT as occupation_id, trim(zip_code) as zip_code from bronze.users;

create view silver.stg_movies as 
    select trim(id)::INT as movie_id, trim(title) as title,
    trim(release_year)::INT as release_year
    from bronze.movies;


create view silver.stg_ratings AS
    SELECT
    trim(id)::INT as rating_id,
    trim(user_id)::INT as user_id,
    trim(movie_id)::INT as movie_id,
    trim(rating)::NUMERIC(2,1) as rating,
    trim(rated_at)::TIMESTAMP as rated_at
    from bronze.ratings;

create view silver.stg_occupations as 
    select trim(id)::INT as occupation_id,
    trim(name) as occupation_name
    from bronze.occupations;

create view silver.stg_age_groups as 
    select trim(id)::INT as age_group_id,
    trim(name) as age_group_name
    from bronze.age_group;

create view silver.stg_genres as 
    select trim(id)::INT as genre_id,
    trim(name) as genre_name
    from bronze.genres;
    
create view silver.stg_genres_movies as 
    select trim(id)::INT as genre_movie_id,
    trim(movie_id)::INT as movie_id,
    trim(genre_id)::INT as genre_id
    from bronze.genres_movies;
    

    