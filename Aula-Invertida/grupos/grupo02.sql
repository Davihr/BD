Create user 'mafe'@'localhost'
identified by '1234';

Grant select, insert, update, delete
on ecommerce.produtos
to 'mafe'@'localhost';


create user 'thais'@'localhost'
identified by '1234';

grant select
on ecommerce.produtos
to 'thais'@'localhost';

show grants for 'mafe'@'localhost';
show grants for 'thais'@'localhost';

revoke select on table produtos from 'thais'@'localhost';


drop user 'thais'@'localhost';
