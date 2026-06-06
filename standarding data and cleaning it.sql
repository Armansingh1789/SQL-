                       -- data cleaning --
                       
SELECT * FROM clean.original ;

select substring_index(Department_region,'-',1) as department,substring_index(Department_region,'-',-1) as region from original;

alter table original 
rename column `ï»¿Employee_ID` to emp_id ; #`ï»¿Employee_ID` 

alter table original 
add column department varchar(100),
add column region varchar(100) ;


update original 
set department=substring_index(Department_region,'-',1) ; 
update original
set region=substring_index(Department_region,'-',-1) ;


alter table original drop column Department_Region;

           -- Removing duplicates--
           
select * , row_number() over(partition by emp_id) as row_num
 from original ; 

with stage_01 as (
select * , row_number() over(partition by emp_id) as row_num      -- These are the duplicates
 from original )
 select * from stage_01 where row_num >1; 
 
 
 with stage_01 as (
select * , row_number() over(partition by emp_id) as row_num      
 from original )                                    -- The target table stage_01 of the DELETE is not updatable	0.000 sec
delete from stage_01 where row_num >1; 
 
create table stage_02 
like original ;
 
select * from stage_02 ;


alter table stage_02 
add column row_num int ;


insert into stage_02 
select * , row_number() over(partition by emp_id) as row_num
 from original ; 

set sql_safe_updates =0;
delete from stage_02 where row_num>1;

select * from stage_02 ;

select count(distinct(emp_id))-count(emp_id) from stage_02;  -- finding duplicate emp_id 

select count(distinct first_name) ,count(distinct(last_name)),count(distinct(email)) from stage_02 ;
select count(last_name),count(first_name),count(email) from stage_02;

           


