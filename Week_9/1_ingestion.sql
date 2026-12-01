-- Active: 1795010243191@@127.0.0.1@5432@movielens_elt
--create database MOVIELENS_ELT;
\set ON_ERROR_STOP ON
\encoding UTF8

create schema if not exists bronze;

create table if not exists bronze.ratings(
    id TEXT,
    user_id TEXT,
    movie_id TEXT,
    rating TEXT,
    rated_at TEXT,
    _source_file TEXT DEFAULT 'ratings.csv',
    _loaded_at TIMESTAMPTZ DEFAULT now()
);

create table if not exists bronze.users(
    id TEXT,
    age TEXT,
    gender TEXT,
    occupation_id TEXT,
    zip_code TEXT,
    _source_file TEXT DEFAULT 'users.csv',
    _loaded_at TIMESTAMPTZ DEFAULT now()
);

create table if not exists bronze.movies(
    id TEXT,
    title TEXT,
    release_year TEXT,
    _source_file TEXT DEFAULT 'movies.csv',
    _loaded_at TIMESTAMPTZ DEFAULT now()
);

create table if not exists bronze.occupations(
    id TEXT,
    name TEXT,
    _source_file TEXT DEFAULT 'occupations.csv',
    _loaded_at TIMESTAMPTZ DEFAULT now()
);

create table if not exists bronze.age_group(
    id TEXT,
    name TEXT,
    _source_file TEXT DEFAULT 'age_group.csv',
    _loaded_at TIMESTAMPTZ DEFAULT now()
);

create table if not exists bronze.genres(
    id TEXT,
    name TEXT,
    _source_file TEXT DEFAULT 'genres.csv',
    _loaded_at TIMESTAMPTZ DEFAULT now()
);

create table if not exists bronze.genres_movies(
    id TEXT,
    movie_id TEXT,
    genre_id TEXT,
    _source_file TEXT DEFAULT 'genres_movies.csv',
    _loaded_at TIMESTAMPTZ DEFAULT now()
);

begin;
truncate bronze.ratings,
bronze.users,
bronze.movies,
bronze.genres,
bronze.occupations,
bronze.age_group,
bronze.genres_movies;
\copy bronze.occupations (
    id,
    name
) from 'data/occupations.csv'
with (format csv, header true);
\copy bronze.ratings (
    id,
    user_id,
    movie_id,
    rating,
    rated_at
) from 'data/ratings.csv'
with (format csv, header true);
\copy bronze.genres (
    id,
    name
) from 'data/genres.csv'
with (format csv, header true);
\copy bronze.age_group (
    id,
    name
) from 'data/age_group.csv'
with (format csv, header true);
\copy bronze.movies (
    id,
    title,
    release_year
) from 'data/movies.csv'
with (format csv, header true);
\copy bronze.users (
    id,
    age,
    gender,
    occupation_id,
    zip_code
) from 'data/users.csv'
with (format csv, header true);
\copy bronze.genres_movies (
    id,
    movie_id,
    genre_id
) from 'data/genres_movies.csv'
with (format csv, header true);
commit;