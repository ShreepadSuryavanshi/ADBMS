// UNIVERSITY COURSE MANAGEMENT SYSTEM
// CREATE NODES


// Create Student Arun

MERGE (arun:Student {name: 'Arun'})
SET arun.age = 20;

// Create Student Bala

MERGE (bala:Student {name: 'Bala'})
SET bala.age = 21;

// Create Course CSE

MERGE (cse:Course {courseName: 'CSE'});

// Create Course IT

MERGE (it:Course {courseName: 'IT'});

// Create Professor Dr. Smith

MERGE (prof:Professor {name: 'Dr. Smith'});


// RELATIONSHIPS


// Arun enrolled in CSE

MATCH (arun:Student {name: 'Arun'}),
      (cse:Course {courseName: 'CSE'})
MERGE (arun)-[:ENROLLED_IN]->(cse);

// Bala enrolled in IT

MATCH (bala:Student {name: 'Bala'}),
      (it:Course {courseName: 'IT'})
MERGE (bala)-[:ENROLLED_IN]->(it);

// Dr. Smith teaches CSE

MATCH (prof:Professor {name: 'Dr. Smith'}),
      (cse:Course {courseName: 'CSE'})
MERGE (prof)-[:TEACHES]->(cse);

// Dr. Smith teaches IT

MATCH (prof:Professor {name: 'Dr. Smith'}),
      (it:Course {courseName: 'IT'})
MERGE (prof)-[:TEACHES]->(it);


// Q1. Find all students and the courses
// they are enrolled in

MATCH (s:Student)-[:ENROLLED_IN]->(c:Course)
RETURN s.name AS StudentName,
       c.courseName AS CourseName;


// Q2. Find which courses are taught by Dr. Smith

MATCH (p:Professor {name: 'Dr. Smith'})
      -[:TEACHES]->(c:Course)
RETURN c.courseName AS CourseName;


// Q3. Find all students enrolled in a course
// taught by Dr. Smith

MATCH (s:Student)-[:ENROLLED_IN]->(c:Course)
      <-[:TEACHES]-(p:Professor {name: 'Dr. Smith'})
RETURN s.name AS StudentName,
       c.courseName AS CourseName;


// Q4. Find which course Bala enrolled in

MATCH (s:Student {name: 'Bala'})
      -[:ENROLLED_IN]->(c:Course)
RETURN c.courseName AS CourseName,
       s.name AS StudentName;
        


// Q5. Find all students enrolled in CSE

MATCH (s:Student)-[:ENROLLED_IN]->
      (c:Course {courseName: 'CSE'})
RETURN s.name AS StudentName;


// Q6. Find all students enrolled in IT

MATCH (s:Student)-[:ENROLLED_IN]->
      (c:Course {courseName: 'IT'})
RETURN s.name AS StudentName;


// Q7. Find professor teaching Arun's course

MATCH (s:Student {name: 'Arun'})
      -[:ENROLLED_IN]->(c:Course)
      <-[:TEACHES]-(p:Professor)
RETURN p.name AS ProfessorName,
       c.courseName AS CourseName;


// Q8. Show complete system details

MATCH (s:Student)-[e:ENROLLED_IN]->(c:Course)
      <-[t:TEACHES]-(p:Professor)
RETURN s, e, c, t, p;


// Q9. List all students

MATCH (s:Student)
RETURN s.name AS StudentName,
       s.age AS Age;


// Q10. Drop Database

// :use system

// DROP DATABASE neo4j;