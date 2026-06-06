SELECT * ,row_number() over(partition by emp_id order by emp_id ) as row_num from startersql.employee; # add row_number 

with find_dupli as (
SELECT * ,row_number() over(partition by emp_id  ) as row_num from startersql.employee
)
select * from find_dupli  where row_num>1;
#just to clear what is duplicate decide to delete and put it in to cte table

create table del_dupli like employee;  #create a new table just like exiting one
alter table del_dupli add column row_num int ;  # adding new column row_num which is not in exiting table 

insert into del_dupli 
SELECT * ,row_number() over(partition by emp_id  ) as row_num from startersql.employee ; # inserting orginal data of exting table wich extra column row_num

set sql_safe_updates=0; # turn off safe mode of sql
delete from del_dupli where row_num >1; # perform main task to  permanent delete duplicate 
select * from del_dupli;
