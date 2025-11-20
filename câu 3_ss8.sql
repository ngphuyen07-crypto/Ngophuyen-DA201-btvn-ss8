create table books(
book_id int primary key,
title VARCHAR(100),
author VARCHAR(150),
publication_year int,
pages int
);

create table BorrowingRecords(
record_id int primary key,
book_id int,
foreign key (book_id) references books(book_id),
borrow_date date
);

select count(*) as total_books
from books;

select sum(pages) as total_pages_in_library
from books;

select avg(pages) as  average_pages_per_book
from books;

select min(publication_year) as oldest_book_year
from books;

select max(publication_year) as newest_book_year
from books;

select min(borrow_date) as  first_borrow_date
from BorrowingRecords;

select count(*) as books_after_2000
from books
where publication_year > 2000;






