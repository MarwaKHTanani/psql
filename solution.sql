--1
select first_name ,surname 
from authors;
--2
select * 
from authors 
order by surname 
limit 3;
-- 3
select * 
from authors 
where location is nut null;
--4
select * 
from authors 
where location !='Nazareth' or location is null;
--5
select * 
from authors 
where lower(surname) like'%wistle%';
--6
select publishers.name 
from publishers 
inner join books 
on publishers.id=books.publisher_id 
where books.name ='Python Made Easy';
--7
select publishers.name , books.name 
from publishers 
inner join books 
on publishers.id=books.publisher_id 
where publishers.name='No Starch Press';
--8
select books.name ,authors.first_name ,authors.surname
from authors 
inner join book_authors 
on authors.id=book_authors.author_id
inner join books 
on books.id=book_authors.book_id;
--9
select books.name
from books 
inner join book_authors 
on books.id=book_authors.book_id 
inner join authors 
on authors.id= book_authors.author_id 
where authors.first_name ='Ted' and authors.surname='Burns';
--10
select first_name,surname 
FROM authors 
inner join book_authors 
on authors.id=book_authors.author_id 
group by authors.id 
having count(book_id)>=3;
--11
select publishers.name ,count(books.id) as count 
from publishers 
inner join  books 
on publishers.id= books.publisher_id 
group by publishers.name 
order by count desc;
--12
select books.name , count(book_authors.author_id) as count 
from books 
inner join book_authors 
on books.id= book_authors.book_id 
where books.release_date > '1996-01-01' 
group by books.name 
order by count desc;
--13
(select 'highest' as type ,books.name, count(book_authors.author_id) as count 
from books 
inner join book_authors 
on books.id=book_authors.book_id 
group by books.name 
order by count desc limit 1) 
union all 
(select 'lowest' as type ,books.name, count(book_authors.author_id) as count 
from books 
inner join book_authors 
on books.id=book_authors.book_id 
group by books.name 
order by count asc limit 1);
--14
select concat (first_name ,' ', surname,' ' ,count(book_id)) 
from authors 
inner join book_authors 
on authors.id=book_authors.author_id 
group by authors.first_name, authors.surname 
order by count(book_id) desc limit 1;

--hard:
--*
alter table book_authors add primary key (book_id,author_id);
--*
select avg(count) as avgnum 
from (
select count(author_id) as count
from book_authors 
group by book_id);