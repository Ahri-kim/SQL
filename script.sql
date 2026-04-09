CREATE TABLE department1 (
	dept_id varchar2(10),
	dept_name varchar2(20) NOT NULL, 
	office varchar2(20),
	CONSTRAINT pk_department1 PRIMARY Key(dept_id)
)

CREATE TABLE student1 (
	stu_id varchar2(10),
	resident_id varchar2(14) NOT NULL,
	name varchar2(10) NOT NULL,
	YEAR int,
	address varchar2(10),
	dept_id varchar2(10),
	CONSTRAINT pk_student1 PRIMARY KEY(stu_id),
	CONSTRAINT fk_student1 FOREIGN key(dept_id)
	REFERENCES department1(dept_id)
)

CREATE TABLE professor1 (
	prof_id varchar2(10),
	resident_id varchar2(14) NOT NULL,
	name varchar2(10) NOT NULL,
	dept_id varchar2(10),
	POSITION varchar2(10),
	year_emp int,
	CONSTRAINT pk_professor1 PRIMARY key(prof_id),
	CONSTRAINT fk_professor1 foreign key(dept_id)
		REFERENCES department1(dept_id)
)

CREATE TABLE course1 (
	course_id varchar2(10),
	title varchar2(14) NOT NULL,
	credit int,
	CONSTRAINT pk_course1 PRIMARY key(course_id)
)

CREATE TABLE class1 (
	class_id varchar2(10),
	course_id varchar2(10),
	YEAR int,
	semester int,
	division char(1),
	prof_id varchar2(10),
	classroom varchar2(9),
	enroll int,
	CONSTRAINT pk_class1 PRIMARY key(class_id),
	CONSTRAINT fk_class2 FOREIGN key(course_id)
	REFERENCES course1(course_id),
	CONSTRAINT fk_class3 FOREIGN key(prof_id)
	REFERENCES professor1(prof_id)
)

CREATE TABLE takes1 (
	stu_id varchar2(10),
	class_id varchar2(10),
	grade char(5),
	CONSTRAINT pk_takes1 PRIMARY key(stu_id, class_id),
	CONSTRAINT fk_takes2 FOREIGN key(stu_id)
	REFERENCES student1(stu_id),
	CONSTRAINT fk_takes3 FOREIGN key(class_id)
	REFERENCES class1(class_id)
)

insert into department1 values('920', '컴퓨터공학과', '201호');
insert into department1 values('923', '산업공학과', '207호');
insert into department1 values('925', '전자공학과', '308호');

insert into student1 values('1292001', '900424*1825409', '김광식', 3, '서울', 920);
insert into student1 values('1292002', '900305*1730021', '김정현', 3, '서울', 920);
insert into student1 values('1292003', '891021*2308302', '김현정', 4, '대전', 920);
insert into student1 values('1292301', '890902*2704012', '김현정', 2, '대구', 923);
insert into student1 values('1292303', '910715*1524390', '박광수', 3, '광주', 923);
insert into student1 values('1292305', '921011*1809003', '김우주', 4, '부산', 923);
insert into student1 values('1292501', '900825*1506390', '박철수', 3, '대전', 925);
insert into student1 values('1292502', '911011*1809003', '백태성', 3, '서울', 925);

insert into professor1 values('92001', '590327*1839240', '이태규', '920', '교수', 1997);
insert into professor1 values('92002', '690702*1350026', '고희석', '920', '부교수', 2003);
insert into professor1 values('92301', '741011*2765501', '최성희', '923', '부교수', 2005);
insert into professor1 values('92302', '750728*1102458', '김태석', '923', '교수', 1999);
insert into professor1 values('92501', '620505*1200546', '박철재', '925', '조교수', 2007);
insert into professor1 values('92502', '740101*1830264', '장민석', '925', '부교수', 2005);
	
insert into course1 values('C101', '전산개론', 3);
insert into course1 values('C102', '자료구조', 3);
insert into course1 values('C103', '디비', 4);
insert into course1 values('C301', '운영체제', 3);
insert into course1 values('C302', '컴터구조', 3);
insert into course1 values('C303', '이산수학', 4);
insert into course1 values('C304', '객체지향', 4);
insert into course1 values('C501', '인공지능', 3);
insert into course1 values('C502', '알고리즘', 2);

insert into class1 values('C101-01', 'C101', 2012, 1, 'A', '92301', '301호', 40);
insert into class1 values('C102-01', 'C102', 2012, 1, 'A', '92001', '209호', 30);
insert into class1 values('C103-01', 'C103', 2012, 1, 'A', '92501', '208호', 30);
insert into class1 values('C103-02', 'C103', 2012, 1, 'B', '92301', '301호', 30);
insert into class1 values('C501-01', 'C501', 2012, 1, 'A', '92501', '103호', 45);
insert into class1 values('C501-02', 'C501', 2012, 1, 'B', '92502', '204호', 25);
insert into class1 values('C301-01', 'C301', 2012, 2, 'A', '92502', '301호', 30);
insert into class1 values('C302-01', 'C302', 2012, 2, 'A', '92501', '209호', 45);
insert into class1 values('C502-01', 'C502', 2012, 2, 'A', '92001', '209호', 30);
insert into class1 values('C502-02', 'C502', 2012, 2, 'B', '92301', '103호', 26);

insert into takes1 values('1292001', 'C101-01', 'B+');
insert into takes1 values('1292001', 'C103-01', 'A+');
insert into takes1 values('1292001', 'C301-01', 'A');
insert into takes1 values('1292002', 'C102-01', 'A');
insert into takes1 values('1292002', 'C103-01', 'B+');
insert into takes1 values('1292002', 'C502-01', 'C+');
insert into takes1 values('1292003', 'C103-02', 'B');
insert into takes1 values('1292003', 'C501-02', 'A+');
insert into takes1 values('1292301', 'C102-01', 'C+');
insert into takes1 values('1292303', 'C102-01', 'C');
insert into takes1 values('1292303', 'C103-02', 'B+');
insert into takes1 values('1292303', 'C501-01', 'A+');

SELECT * FROM tab
purge recyclebin;
SELECT * FROM tab;
FROM department1

SELECT * FROM student1

UPDATE STUDENT1
SET YEAR = YEAR+1

SELECT * FROM student1

UPDATE STUDENT1 
SET YEAR = YEAR-1

SELECT * FROM professor1
WHERE name='고희석'

UPDATE PROFESSOR1 
SET POSITION='부교수', dept_id='920'
WHERE name='고희석'

SELECT * FROM professor1
WHERE name='김태석'

DELETE FROM professor1
WHERE name='김태석'

SELECT name,2026-YEAR_EMP  FROM professor1

INSERT INTO STUDENT1 
values('1292002','900305*1730021','김현정',3,'서울','921')

SELECT name, dept_id
FROM student1, DEPARTMENT1
WHERE student1.dept_id=department1.DEPT_ID 

SELECT student1.name, student1.stu_id, department1.dept_name 
FROM STUDENT1, department1 
WHERE student1.dept_id=department1.DEPT_ID 

SELECT student1.stu_id, student1.NAME 
FROM student1, DEPARTMENT1
WHERE student1.dept_id=department1.DEPT_ID AND
	student1.YEAR=3 AND 
	department1.dept_name='컴퓨터공학과'

select 	name, stu_id
from 	student1
where 	year = 3 or year = 4
order by 	name, stu_id

select 	name, stu_id
from 	student1
where 	year = 3 or year = 4
order by 	name desc, stu_id

select 	student1.name, department1.dept_name
from 	student1, department1
where 	student1.dept_id = department1.dept_id

SELECT s.ADDRESS 
FROM STUDENT1 s  
WHERE name='김광식'

SELECT s2.name
FROM STUDENT1 s ,STUDENT1 s2 
WHERE s.ADDRESS  = s2.ADDRESS 
AND s.name='김광식'

select 	name 이름, position 직위, 2012-year_emp 재직연수
from 	professor1

SELECT * FROM STUDENT1 s WHERE name LIKE '김%'

SELECT * FROM STUDENT1 s 
WHERE resident_id LIKE '%*2%' OR RESIDENT_ID LIKE '%*4%'

SELECT name FROM STUDENT1 s 
UNION all
SELECT name FROM PROFESSOR1 p 

SELECT s.stu_id
FROM STUDENT1 s ,DEPARTMENT1 d ,TAKES1 t 
WHERE s.DEPT_ID = d.DEPT_ID and
	t.STU_ID = s.STU_ID  AND 
	dept_name='컴퓨터공학과'AND grade='A+'
	
SELECT stu_id
FROM STUDENT1 s ,DEPARTMENT1 d 
WHERE s.DEPT_ID =d.DEPT_ID AND dept_name='컴퓨터공학과'
intersect
SELECT stu_id
FROM takes1
WHERE grade='A+'

SELECT stu_id FROM STUDENT1 s ,DEPARTMENT1 d     --301,303,305
WHERE s.DEPT_ID =d.DEPT_ID  AND dept_name='산업공학과'
MINUS
SELECT stu_id FROM takes1                        --303,003,001
WHERE grade='A+'                                 --301,305

SELECT title, credit, YEAR, semester, c.DIVISION 
FROM course1, CLASS1 c 
WHERE course1.course_id=c.course_id

SELECT * FROM CLASS1 c

SELECT * FROM COURSE1 

SELECT title, credit, YEAR, semester
FROM COURSE1 c LEFT OUTER JOIN CLASS1 c2 
using(course_id)

SELECT title, credit, YEAR, semester
FROM course1 RIGHT OUTER JOIN CLASS1 c 
using(course_id)

SELECT title, credit, YEAR, semester
FROM course1, CLASS1 c 
WHERE course1.course_id(+) = c.COURSE_ID 

SELECT count(*)
FROM STUDENT1 s 
WHERE YEAR=3

SELECT count(comm) FROM EMP e

SELECT count(DISTINCT dept_id)
FROM student1

SELECT count(*)
FROM STUDENT1 s ,DEPARTMENT1 d 
WHERE s.DEPT_ID =d.DEPT_ID  AND d.DEPT_NAME ='컴퓨터공학과'

SELECT sum(2026-year_emp)
FROM PROFESSOR1 p 

INSERT INTO PROFESSOR1 
   values('92302','750728*1102458','김태석',923,'교수',1999);

SELECT * FROM EMP e 

SELECT * FROM DEPT d 

SELECT ename, dname, loc
from 	emp , DEPT d 
WHERE emp.DEPTNO =d.DEPTNO AND ename ='SMITH'

SELECT sum(sal) FROM EMP e 
WHERE job='ANALYST'

SELECT sum(sal)
FROM emp,DEPT d 
WHERE emp.deptno = d.DEPTNO AND dname='RESEARCH'

SELECT avg(2026-year_emp)
FROM PROFESSOR1 p 

SELECT max(sal), count(sal), min(sal),avg(sal)
FROM EMP e ,DEPT d 
WHERE e.DEPTNO =d.DEPTNO  AND dname='ACCOUNTING'

SELECT dept_id,count(*)
FROM STUDENT1 s 
GROUP BY DEPT_ID 

SELECT dept_name,count(*)
FROM STUDENT1 s ,DEPARTMENT1 d 
WHERE s.DEPT_ID =d.DEPT_ID 
GROUP BY dept_name

select 	dname, count(*), avg(sal), max(sal), min(sal)
from 	emp e, dept d
where 	e.deptno = d.deptno
group by 	dname

SELECT dept_name,count(*), avg(2026-year_emp),max(2026-year_emp)
FROM PROFESSOR1 p ,DEPARTMENT1 d 
WHERE p.DEPT_ID =d.DEPT_ID 
GROUP BY dept_name

SELECT dept_name,count(*),avg(2012-year_emp),max(2012-year_emp)
FROM PROFESSOR1 p ,DEPARTMENT1 d 
WHERE p.DEPT_ID =d.DEPT_ID 
GROUP BY DEPT_NAME 
HAVING avg(2012-year_emp)>= 10

SELECT dname,count(*),avg(sal),max(sal),min(sal)
FROM EMP e 
JOIN DEPT d 
ON e.DEPTNO =d.DEPTNO 
GROUP BY d.DNAME 
HAVING count(*)>=5

SELECT * FROM EMP e WHERE e.COMM IS null

SELECT * FROM EMP e WHERE e.COMM IS not null

SELECT * FROM emp WHERE comm <> 500

SELECT count(comm) FROM emp

SELECT title FROM COURSE1 c 
WHERE course_id IN (
	SELECT DISTINCT COURSE_ID 
	FROM CLASS1 c2 
	WHERE classroom='301호')
	
SELECT DISTINCT title
FROM COURSE1 c ,CLASS1 c2 
WHERE c.COURSE_ID =c2.COURSE_ID AND 
	classroom='301호'

SELECT title 
FROM COURSE1 c 
WHERE course_id NOT IN 
				(SELECT DISTINCT COURSE_ID 
				FROM CLASS1 c2
				WHERE YEAR=2012and semester=2)
				
CREATE OR replace VIEW v_takes1 AS 
	SELECT stu_id,class_id
	FROM TAKES1 t 

SELECT * FROM V_TAKES1 vt 

create or replace VIEW cs_student1 as
	select 	s.stu_id, s.resident_id, s.name, s.year, s.address, s.dept_id
	from 	student1, department1
	where 	s.dept_id = d.dept_id and 
		d.dept_name = '컴퓨터공학과'
 
CREATE OR REPLACE VIEW V_akes1 AS
	SELECT stu_id, class_id
	FROM takes1
	WITH READ ONLY;

SELECT * FROM CLASS1 c 

SELECT deptno AS 부서코드, dname AS 부서명, loc AS 지역2 FROM dept;

SELECT empno, ename ||'('|| job ||')' employee2 FROM emp;

SELECT ename, round(sal/12, 1), trunc(sal/12, 1)02 FROM emp;

SELECT ename, HIREDATE, to_number(to_char(HIREDATE,'YYYY'))입사년도,
to_number(to_char(HIREDATE,'MM'))입사월,
to_number(to_char(HIREDATE,'DD'))입사일
FROM emp;

SELECT ename, hiredate,
to_char(hiredate,'YYYY')입사년도,
to_char(hiredate,'MM')월,
to_char(hiredate,'DD')일
FROM emp;

SELECT sysdate FROM dual;

SELECT * FROM dual;

SELECT to_char(sysdate,'YYYY,MM,DD')날짜,
to_char(sysdate,'YYYY.MON.DAY')문자형
FROM dual;

SELECT ename,
CASE WHEN sal>2000
THEN sal
ELSE 2000
END revised_salary
FROM emp;

SELECT * FROM dept;

SELECT loc,
CASE loc
WHEN 'NEW YORK' THEN 'east'
WHEN 'BOSTON' THEN 'east'
WHEN 'CHICAGO' THEN 'center'
WHEN 'DALLAS' THEN 'center'
ELSE 'etc'
END AS area
FROM dept;

SELECT loc,
decode(loc,
'NEW YORK', 'east',
'BOSTON','east',
'DALLAS','center',
'CHICAGO','center')area
FROM dept;

SELECT ENAME,
CASE WHEN SAL>=3000 THEN 'HIGH'
WHEN SAL>=1000 THEN 'MID'
ELSE 'LOW'
END AS SALARY_GRADE
FROM EMP;

SELECT ENAME, EMPNO, SAL, NVL(COMM,0) FROM EMP e ;

SELECT EMPNO, ENAME, SAL,
CASE WHEN COMM IS NULL
THEN 0
ELSE COMM
END AS COMMISSION,
SAL + (CASE WHEN COMM IS NULL
		THEN 0
		ELSE COMM
		END ) RESULT
FROM EMP

SELECT * FROM EMP e 
WHERE COMM IS NULL;

SELECT * FROM EMP e 
WHERE rownum<=5;

SELECT * 
FROM( 
	SELECT ename, sal, comm, sal+nvl(comm, 0) salsum
	FROM emp order BY 4 )
WHERE rownum<=4;

SELECT * FROM EMP e 
WHERE sal BETWEEN 1500 AND 2500;

SELECT dname,JOB, 
	COUNT(*)"TOTAL EMPL",
	SUM(SAL)"TOTAL SAL"
FROM EMP, DEPT d 
WHERE D.DEPTNO  = EMP.DEPTNO 
GROUP BY DNAME, JOB 
ORDER BY 1, 2

SELECT DNAME, JOB,
	COUNT(*)"TOTAL EMPL",
	SUM(SAL)"TOTAL SAL"
FROM EMP, DEPT d 
WHERE D.DEPTNO  = EMP.DEPTNO 
GROUP BY ROLLUP (DNAME, JOB)
ORDER BY 1, 2


INSERT INTO EMP (EMPNO, ENAME) VALUES('1234','BOB')

SELECT * FROM EMP e

DELETE FROM emp
WHERE empno='1234'















