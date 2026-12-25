// Create three post offices
CREATE
(p1:PostOffice {name: 'Pune Head Post Office'}),
(p2:PostOffice {name: 'Mumbai Post Office'}),
(p3:PostOffice {name: 'Nashik Post Office'});


// // Create three customers
CREATE
(c1:Customer {name: 'Amit', age: 30}),
(c2:Customer {name: 'Priya', age: 25}),
(c3:Customer {name: 'Rahul', age: 35});


// Create three postal services
CREATE
(s1:PostalService {name: 'Speed Post'}),
(s2:PostalService {name: 'Registered Post'}),
(s3:PostalService {name: 'Parcel Service'});




//Amit uses Speed Post at Pune
MATCH (c:Customer {name: 'Amit'}),
      (s:PostalService {name: 'Speed Post'}),
      (p:PostOffice {name: 'Pune Head Post Office'})
CREATE (c)-[:USES]->(s),
       (c)-[:VISITS]->(p);

//Priya uses Registered Post at Mumbai
MATCH (c:Customer {name: 'Priya'}),
      (s:PostalService {name: 'Registered Post'}),
      (p:PostOffice {name: 'Mumbai Post Office'})
CREATE (c)-[:USES]->(s),
       (c)-[:VISITS]->(p);

//Rahul uses Parcel Service at Nashik
MATCH (c:Customer {name: 'Rahul'}),
      (s:PostalService {name: 'Parcel Service'}),
      (p:PostOffice {name: 'Nashik Post Office'})
CREATE (c)-[:USES]->(s),
       (c)-[:VISITS]->(p);

//Amit also uses Parcel Service
MATCH (c:Customer {name: 'Amit'}),
      (s:PostalService {name: 'Parcel Service'})
CREATE (c)-[:USES]->(s);




// Pune provides Speed Post and Parcel Service
MATCH (p:PostOffice {name: 'Pune Head Post Office'}),
      (s1:PostalService {name: 'Speed Post'}),
      (s2:PostalService {name: 'Parcel Service'})
CREATE (p)-[:PROVIDES]->(s1),
       (p)-[:PROVIDES]->(s2);

// Mumbai provides Registered Post
MATCH (p:PostOffice {name: 'Mumbai Post Office'}),
      (s:PostalService {name: 'Registered Post'})
CREATE (p)-[:PROVIDES]->(s);

// Nashik provides Parcel Service
MATCH (p:PostOffice {name: 'Nashik Post Office'}),
      (s:PostalService {name: 'Parcel Service'})
CREATE (p)-[:PROVIDES]->(s);





// 1 Find customers and the services they use
MATCH (c:Customer)-[:USES]->(s:PostalService)
RETURN c.name, s.name;



// 2 Find Amit and the services he uses
MATCH (c:Customer {name: 'Amit'})-[:USES]->(s:PostalService)
RETURN s.name;


// 3 Find customers using Parcel Service
MATCH (c:Customer)-[:USES]->(s:PostalService {name: 'Parcel Service'})
RETURN c.name;


// 4 Find services provided by Pune Post Office
MATCH (p:PostOffice {name: 'Pune Head Post Office'})-[:PROVIDES]->(s:PostalService)
RETURN s.name;


// 5 Find post offices providing Parcel Service
MATCH (p:PostOffice)-[:PROVIDES]->(s:PostalService {name: 'Parcel Service'})
RETURN p.name;

// 6 Find customers older than 25
MATCH (c:Customer)
WHERE c.age > 25
RETURN c.name, c.age;

// 7 Count customers using each postal service
MATCH (c:Customer)-[:USES]->(s:PostalService)
RETURN s.name, COUNT(c) AS TotalCustomers;


// 8 Add prices to postal services
MATCH (s:PostalService {name: 'Speed Post'})
SET s.price = 50;

MATCH (s:PostalService {name: 'Registered Post'})
SET s.price = 30;

MATCH (s:PostalService {name: 'Parcel Service'})
SET s.price = 100;

// Find the most expensive postal service
MATCH (s:PostalService)
RETURN s.name, s.price
ORDER BY s.price DESC
LIMIT 2;


// 9 Display all nodes and relationships
MATCH (a)-[r]->(b)
RETURN a, r, b;

// Delete all nodes and their relationships
MATCH (n)
DETACH DELETE n;
