colllege> db.students.insertMany([{studrollno:1,studname: "Smith", grade:"B", hobbies:["reading","cycling"], fees:15000},{studrollno: 2,studname:"Kiran",grade:"A",hobbies:["playing","reading"],fess:1800},{sudrollno:3,studname:"Rahul",grade:"c",hobbies:["cycling", "dancing"],fees:12000},{studrollno:4,studname:"priya",grade:"B",hobbies:["reading","singing"],fess:16000},{studrollno:5,studname:"Amit",grade:"A",hobbies:["cycling","reading"],fees:20000},{studrollno:6,studname:"Sneha",grade:"C",hobbies:["dancing","singing"],fees: 14000},{studrollno:7,studname:"rohan",grade:"B",hobbies:["playing","cycling"],fees:17000}])
{
  acknowledged: true,
  insertedIds: {
    '0': ObjectId('6b2e1a6a63afd267e1a5ef9e'),
    '1': ObjectId('6b2e1a6a63afd267e1a5ef9f'),
    '2': ObjectId('6b2e1a6a63afd267e1a5efa0'),
    '3': ObjectId('6b2e1a6a63afd267e1a5efa1'),
    '4': ObjectId('6b2e1a6a63afd267e1a5efa2'),
    '5': ObjectId('6b2e1a6a63afd267e1a5efa3'),
    '6': ObjectId('6b2e1a6a63afd267e1a5efa4')
  }
}
colllege> db.students.find({hobbies:"reading"})
[
  {
    _id: ObjectId('6b2e1a6a63afd267e1a5ef9e'),
    studrollno: 1,
    studname: 'Smith',
    grade: 'B',
    hobbies: [ 'reading', 'cycling' ],
    fees: 15000
  },
  {
    _id: ObjectId('6b2e1a6a63afd267e1a5ef9f'),
    studrollno: 2,
    studname: 'Kiran',
    grade: 'A',
    hobbies: [ 'playing', 'reading' ],
    fess: 1800
  },
  {
    _id: ObjectId('6b2e1a6a63afd267e1a5efa1'),
    studrollno: 4,
    studname: 'priya',
    grade: 'B',
    hobbies: [ 'reading', 'singing' ],
    fess: 16000
  },
  {
    _id: ObjectId('6b2e1a6a63afd267e1a5efa2'),
    studrollno: 5,
    studname: 'Amit',
    grade: 'A',
    hobbies: [ 'cycling', 'reading' ],
    fees: 20000
  }
]
colllege> db.students.updateOne({studname:"Smith"},{$set:{grade:"A"}})
{
  acknowledged: true,
  insertedId: null,
  matchedCount: 1,
  modifiedCount: 1,
  upsertedCount: 0
}
colllege> db.students.find({name:"Smith"})

colllege> db.students.find({hobbies:"reading"})
[
  {
    _id: ObjectId('6b2e1a6a63afd267e1a5ef9e'),
    studrollno: 1,
    studname: 'Smith',
    grade: 'A',
    hobbies: [ 'reading', 'cycling' ],
    fees: 15000
  },
  {
    _id: ObjectId('6b2e1a6a63afd267e1a5ef9f'),
    studrollno: 2,
    studname: 'Kiran',
    grade: 'A',
    hobbies: [ 'playing', 'reading' ],
    fess: 1800
  },
  {
    _id: ObjectId('6b2e1a6a63afd267e1a5efa1'),
    studrollno: 4,
    studname: 'priya',
    grade: 'B',
    hobbies: [ 'reading', 'singing' ],
    fess: 16000
  },
  {
    _id: ObjectId('6b2e1a6a63afd267e1a5efa2'),
    studrollno: 5,
    studname: 'Amit',
    grade: 'A',
    hobbies: [ 'cycling', 'reading' ],
    fees: 20000
  }
]
colllege> db.students.find({name:"Smith"})

colllege> db.students.find({studname:"Smith"})
[
  {
    _id: ObjectId('6b2e1a6a63afd267e1a5ef9e'),
    studrollno: 1,
    studname: 'Smith',
    grade: 'A',
    hobbies: [ 'reading', 'cycling' ],
    fees: 15000
  }
]
colllege>  db.studentsupdateOne({studentname:"Kiran"},{$inc:{studrollno:1}})
TypeError: db.studentsupdateOne is not a function
colllege>  db.students.updateOne({studentname:"Kiran"},{$inc:{studrollno:1}})
{
  acknowledged: true,
  insertedId: null,
  matchedCount: 0,
  modifiedCount: 0,
  upsertedCount: 0
}
colllege> db.students.find({studname:"Kiran"})
[
  {
    _id: ObjectId('6b2e1a6a63afd267e1a5ef9f'),
    studrollno: 2,
    studname: 'Kiran',
    grade: 'A',
    hobbies: [ 'playing', 'reading' ],
    fess: 1800
  }
]
colllege> db.students.deleteOne({studrollno:4})
{ acknowledged: true, deletedCount: 1 }
colllege> db.students.find()
[
  {
    _id: ObjectId('6b2e1a6a63afd267e1a5ef9e'),
    studrollno: 1,
    studname: 'Smith',
    grade: 'A',
    hobbies: [ 'reading', 'cycling' ],
    fees: 15000
  },
  {
    _id: ObjectId('6b2e1a6a63afd267e1a5ef9f'),
    studrollno: 2,
    studname: 'Kiran',
    grade: 'A',
    hobbies: [ 'playing', 'reading' ],
    fess: 1800
  },
  {
    _id: ObjectId('6b2e1a6a63afd267e1a5efa0'),
    sudrollno: 3,
    studname: 'Rahul',
    grade: 'c',
    hobbies: [ 'cycling', 'dancing' ],
    fees: 12000
  },
  {
    _id: ObjectId('6b2e1a6a63afd267e1a5efa2'),
    studrollno: 5,
    studname: 'Amit',
    grade: 'A',
    hobbies: [ 'cycling', 'reading' ],
    fees: 20000
  },
  {
    _id: ObjectId('6b2e1a6a63afd267e1a5efa3'),
    studrollno: 6,
    studname: 'Sneha',
    grade: 'C',
    hobbies: [ 'dancing', 'singing' ],
    fees: 14000
  },
  {
    _id: ObjectId('6b2e1a6a63afd267e1a5efa4'),
    studrollno: 7,
    studname: 'rohan',
    grade: 'B',
    hobbies: [ 'playing', 'cycling' ],
    fees: 17000
  }
]
colllege> db.students.find({studrollno:4})

colllege> db.students.find({studrollno:7})
[
  {
    _id: ObjectId('6b2e1a6a63afd267e1a5efa4'),
    studrollno: 7,
    studname: 'rohan',
    grade: 'B',
    hobbies: [ 'playing', 'cycling' ],
    fees: 17000
  }
]
colllege> dbstudents.countDocuments({grade:"B"})
ReferenceError: dbstudents is not defined
colllege> db.students.countDocuments({grade:"B"})
1
colllege> db.students.countDocuments({grade:"A"})
3
colllege> db.students.find().sort({studrollno:1})
[
  {
    _id: ObjectId('6b2e1a6a63afd267e1a5efa0'),
    sudrollno: 3,
    studname: 'Rahul',
    grade: 'c',
    hobbies: [ 'cycling', 'dancing' ],
    fees: 12000
  },
  {
    _id: ObjectId('6b2e1a6a63afd267e1a5ef9e'),
    studrollno: 1,
    studname: 'Smith',
    grade: 'A',
    hobbies: [ 'reading', 'cycling' ],
    fees: 15000
  },
  {
    _id: ObjectId('6b2e1a6a63afd267e1a5ef9f'),
    studrollno: 2,
    studname: 'Kiran',
    grade: 'A',
    hobbies: [ 'playing', 'reading' ],
    fess: 1800
  },
  {
    _id: ObjectId('6b2e1a6a63afd267e1a5efa2'),
    studrollno: 5,
    studname: 'Amit',
    grade: 'A',
    hobbies: [ 'cycling', 'reading' ],
    fees: 20000
  },
  {
    _id: ObjectId('6b2e1a6a63afd267e1a5efa3'),
    studrollno: 6,
    studname: 'Sneha',
    grade: 'C',
    hobbies: [ 'dancing', 'singing' ],
    fees: 14000
  },
  {
    _id: ObjectId('6b2e1a6a63afd267e1a5efa4'),
    studrollno: 7,
    studname: 'rohan',
    grade: 'B',
    hobbies: [ 'playing', 'cycling' ],
    fees: 17000
  }
]
colllege> db.students.find().sort({studrollno:7})
MongoInvalidArgumentError: Invalid sort direction: 7
colllege> db.students.find().sort({studrollno:-1})
[
  {
    _id: ObjectId('6b2e1a6a63afd267e1a5efa4'),
    studrollno: 7,
    studname: 'rohan',
    grade: 'B',
    hobbies: [ 'playing', 'cycling' ],
    fees: 17000
  },
  {
    _id: ObjectId('6b2e1a6a63afd267e1a5efa3'),
    studrollno: 6,
    studname: 'Sneha',
    grade: 'C',
    hobbies: [ 'dancing', 'singing' ],
    fees: 14000
  },
  {
    _id: ObjectId('6b2e1a6a63afd267e1a5efa2'),
    studrollno: 5,
    studname: 'Amit',
    grade: 'A',
    hobbies: [ 'cycling', 'reading' ],
    fees: 20000
  },
  {
    _id: ObjectId('6b2e1a6a63afd267e1a5ef9f'),
    studrollno: 2,
    studname: 'Kiran',
    grade: 'A',
    hobbies: [ 'playing', 'reading' ],
    fess: 1800
  },
  {
    _id: ObjectId('6b2e1a6a63afd267e1a5ef9e'),
    studrollno: 1,
    studname: 'Smith',
    grade: 'A',
    hobbies: [ 'reading', 'cycling' ],
    fees: 15000
  },
  {
    _id: ObjectId('6b2e1a6a63afd267e1a5efa0'),
    sudrollno: 3,
    studname: 'Rahul',
    grade: 'c',
    hobbies: [ 'cycling', 'dancing' ],
    fees: 12000
  }
]
colllege> db.studentsfind().skip(3).limit(2)
TypeError: db.studentsfind is not a function
colllege> db.students.find().skip(3).limit(2)
[
  {
    _id: ObjectId('6b2e1a6a63afd267e1a5efa2'),
    studrollno: 5,
    studname: 'Amit',
    grade: 'A',
    hobbies: [ 'cycling', 'reading' ],
    fees: 20000
  },
  {
    _id: ObjectId('6b2e1a6a63afd267e1a5efa3'),
    studrollno: 6,
    studname: 'Sneha',
    grade: 'C',
    hobbies: [ 'dancing', 'singing' ],
    fees: 14000
  }
]
colllege> db.students.find().skip(3).limit(3)
[
  {
    _id: ObjectId('6b2e1a6a63afd267e1a5efa2'),
    studrollno: 5,
    studname: 'Amit',
    grade: 'A',
    hobbies: [ 'cycling', 'reading' ],
    fees: 20000
  },
  {
    _id: ObjectId('6b2e1a6a63afd267e1a5efa3'),
    studrollno: 6,
    studname: 'Sneha',
    grade: 'C',
    hobbies: [ 'dancing', 'singing' ],
    fees: 14000
  },
  {
    _id: ObjectId('6b2e1a6a63afd267e1a5efa4'),
    studrollno: 7,
    studname: 'rohan',
    grade: 'B',
    hobbies: [ 'playing', 'cycling' ],
    fees: 17000
  }
]
colllege> db.students.find({$and:[{grade:"A"},{hobbies:"cycling"}]})
[
  {
    _id: ObjectId('6b2e1a6a63afd267e1a5ef9e'),
    studrollno: 1,
    studname: 'Smith',
    grade: 'A',
    hobbies: [ 'reading', 'cycling' ],
    fees: 15000
  },
  {
    _id: ObjectId('6b2e1a6a63afd267e1a5efa2'),
    studrollno: 5,
    studname: 'Amit',
    grade: 'A',
    hobbies: [ 'cycling', 'reading' ],
    fees: 20000
  }
]
colllege> db.deleteOne({studname:"Sneha"})
TypeError: db.deleteOne is not a function
colllege> db.students.deleteOne({studname:"Sneha"})
{ acknowledged: true, deletedCount: 1 }
colllege> db.students.find({grade:{$in:["A","C"]}})
[
  {
    _id: ObjectId('6b2e1a6a63afd267e1a5ef9e'),
    studrollno: 1,
    studname: 'Smith',
    grade: 'A',
    hobbies: [ 'reading', 'cycling' ],
    fees: 15000
  },
  {
    _id: ObjectId('6b2e1a6a63afd267e1a5ef9f'),
    studrollno: 2,
    studname: 'Kiran',
    grade: 'A',
    hobbies: [ 'playing', 'reading' ],
    fess: 1800
  },
  {
    _id: ObjectId('6b2e1a6a63afd267e1a5efa2'),
    studrollno: 5,
    studname: 'Amit',
    grade: 'A',
    hobbies: [ 'cycling', 'reading' ],
    fees: 20000
  }
]
colllege> db.students.find({grade:{$nin:["A","C"]}})
[
  {
    _id: ObjectId('6b2e1a6a63afd267e1a5efa0'),
    sudrollno: 3,
    studname: 'Rahul',
    grade: 'c',
    hobbies: [ 'cycling', 'dancing' ],
    fees: 12000
  },
  {
    _id: ObjectId('6b2e1a6a63afd267e1a5efa4'),
    studrollno: 7,
    studname: 'rohan',
    grade: 'B',
    hobbies: [ 'playing', 'cycling' ],
    fees: 17000
  }
]
colllege> db.students.count()
DeprecationWarning: Collection.count() is deprecated. Use countDocuments or estimatedDocumentCount.
5
colllege> db.Students.aggregate([
|     {
|         $group: {
|             _id: "$Grade",
|             TotalStudents: { $sum: 1 }
|         }
|     }
| ])

colllege> db.Students.aggregate([
|     {
|         $group: {
|             _id: "$grade",
|             TotalStudents: { $sum: 1 }
|         }
|     }
| ])

colllege> db.Students.aggregate([
|     {
|         $group: {
|             _id: "$grade",
|             TotalStudents: { $sum: 1 }
|         }
|     }
| ])
colllege> db.Students.aggregate([
|     {
|         $group: {
|             _id: "$Grade",
|             TotalStudents: { $sum: 1 }
|         }
|     }
| ])
colllege> db.Students.aggregate([
|     {
|         $group: {
|             _id: "$grade",
|             TotalStudents: { $sum: 1 }
|         }
|     }
| ])

colllege> db.Students.find({
|     StudRollNo: { $gt: 5 }
| })

colllege> db.students.aggregate([
|     {
|         $group: {
|             _id: "$grade",
|             TotalStudents: { $sum: 1 }
|         }
|     }
| ])
[
  { _id: 'c', TotalStudents: 1 },
  { _id: 'A', TotalStudents: 3 },
  { _id: 'B', TotalStudents: 1 }
]
colllege>