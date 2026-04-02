use students;
show tables;
select * from student;
Delimiter $$
create function get_mark(name varchar(30))
returns int
deterministic
begin
declare mark int;
select stu_marks into mark from student where student_name=name;
return mark;
end $$
Delimiter ;

select get_mark("Rithu") as Student_mark ;
