create table kha1.book(
	book_id serial primary key,
	title varchar(255),
	author varchar(255),
	genre varchar(50),
	price decimal(10,2),
	description text,
	create_at timestamp default current_timestamp
);
--1 
create index idx_genre on kha1.book(author);
CREATE EXTENSION pg_trgm;
create index idx_authorrr on kha1.book using gin(author gin_trgm_ops);
--2
EXPLAIN ANALYZE 
select * from kha1.book 
where author ilike '%Rowling%'; -- Planning time: 1.342ms, Execution time: 0.032ms
EXPLAIN ANALYZE 
select * from kha1.book 
where genre = 'Fantasy';  -- Planning time: 0.108ms, Execution time: 0.061ms
--3
create index idx_titile on kha1.book USING GIN (title gin_trgm_ops);
create index idx_description on kha1.book using gin(description gin_trgm_ops);
-- 4
create index idx_price on kha1.book(price);
cluster kha1.book using idx_price;

