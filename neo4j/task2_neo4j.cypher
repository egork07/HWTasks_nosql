// Reset database
MATCH (n)
DETACH DELETE n;

// Users
CREATE
  (:User {user_id: 1, user_name: 'John'}),
  (:User {user_id: 2, user_name: 'Mary'}),
  (:User {user_id: 3, user_name: 'Adrian'}),
  (:User {user_id: 4, user_name: 'Claire'}),
  (:User {user_id: 5, user_name: 'Holly'});

// Photos
CREATE
  (:Photo {photo_id: 1, photo_file: 'file_name1'}),
  (:Photo {photo_id: 2, photo_file: 'file_name2'}),
  (:Photo {photo_id: 3, photo_file: 'file_name3'}),
  (:Photo {photo_id: 4, photo_file: 'file_name4'}),
  (:Photo {photo_id: 5, photo_file: 'file_name5'}),
  (:Photo {photo_id: 6, photo_file: 'file_name6'}),
  (:Photo {photo_id: 7, photo_file: 'file_name7'}),
  (:Photo {photo_id: 8, photo_file: 'file_name8'});

// Posted photos
MATCH (u:User {user_id: 1}), (p:Photo {photo_id: 1})
CREATE (u)-[:POSTED]->(p);

MATCH (u:User {user_id: 4}), (p:Photo {photo_id: 2})
CREATE (u)-[:POSTED]->(p);

MATCH (u:User {user_id: 2}), (p:Photo {photo_id: 3})
CREATE (u)-[:POSTED]->(p);

MATCH (u:User {user_id: 1}), (p:Photo {photo_id: 4})
CREATE (u)-[:POSTED]->(p);

MATCH (u:User {user_id: 3}), (p:Photo {photo_id: 5})
CREATE (u)-[:POSTED]->(p);

MATCH (u:User {user_id: 4}), (p:Photo {photo_id: 6})
CREATE (u)-[:POSTED]->(p);

MATCH (u:User {user_id: 4}), (p:Photo {photo_id: 7})
CREATE (u)-[:POSTED]->(p);

MATCH (u:User {user_id: 2}), (p:Photo {photo_id: 8})
CREATE (u)-[:POSTED]->(p);

// Likes
MATCH (u:User {user_id: 2}), (p:Photo {photo_id: 1})
CREATE (u)-[:LIKED {dt: date('2024-01-26')}]->(p);

MATCH (u:User {user_id: 3}), (p:Photo {photo_id: 1})
CREATE (u)-[:LIKED {dt: date('2024-03-13')}]->(p);

MATCH (u:User {user_id: 5}), (p:Photo {photo_id: 1})
CREATE (u)-[:LIKED {dt: date('2024-02-04')}]->(p);

MATCH (u:User {user_id: 1}), (p:Photo {photo_id: 2})
CREATE (u)-[:LIKED {dt: date('2024-01-25')}]->(p);

MATCH (u:User {user_id: 4}), (p:Photo {photo_id: 3})
CREATE (u)-[:LIKED {dt: date('2024-01-25')}]->(p);

MATCH (u:User {user_id: 5}), (p:Photo {photo_id: 3})
CREATE (u)-[:LIKED {dt: date('2024-03-15')}]->(p);

MATCH (u:User {user_id: 5}), (p:Photo {photo_id: 4})
CREATE (u)-[:LIKED {dt: date('2024-03-20')}]->(p);

MATCH (u:User {user_id: 2}), (p:Photo {photo_id: 6})
CREATE (u)-[:LIKED {dt: date('2024-02-10')}]->(p);

MATCH (u:User {user_id: 1}), (p:Photo {photo_id: 7})
CREATE (u)-[:LIKED {dt: date('2024-02-19')}]->(p);

MATCH (u:User {user_id: 2}), (p:Photo {photo_id: 7})
CREATE (u)-[:LIKED {dt: date('2024-01-26')}]->(p);

MATCH (u:User {user_id: 3}), (p:Photo {photo_id: 7})
CREATE (u)-[:LIKED {dt: date('2024-01-12')}]->(p);

MATCH (u:User {user_id: 5}), (p:Photo {photo_id: 7})
CREATE (u)-[:LIKED {dt: date('2024-03-05')}]->(p);

MATCH (u:User {user_id: 4}), (p:Photo {photo_id: 8})
CREATE (u)-[:LIKED {dt: date('2024-03-18')}]->(p);

MATCH (u:User {user_id: 3}), (p:Photo {photo_id: 8})
CREATE (u)-[:LIKED {dt: date('2024-02-11')}]->(p);

// Comments
MATCH (u:User {user_id: 3}), (p:Photo {photo_id: 2})
CREATE (u)-[:COMMENTED {
    comment_id: 1,
    comment_text: 'Good'
}]->(p);

MATCH (u:User {user_id: 1}), (p:Photo {photo_id: 3})
CREATE (u)-[:COMMENTED {
    comment_id: 2,
    comment_text: 'Excellent'
}]->(p);

MATCH (u:User {user_id: 5}), (p:Photo {photo_id: 3})
CREATE (u)-[:COMMENTED {
    comment_id: 3,
    comment_text: 'Not bad'
}]->(p);

MATCH (u:User {user_id: 1}), (p:Photo {photo_id: 8})
CREATE (u)-[:COMMENTED {
    comment_id: 4,
    comment_text: 'Ok'
}]->(p);

MATCH (u:User {user_id: 2}), (p:Photo {photo_id: 8})
CREATE (u)-[:COMMENTED {
    comment_id: 5,
    comment_text: 'Cool'
}]->(p);


// Followers
MATCH (a:User {user_id: 2}), (b:User {user_id: 1})
CREATE (a)-[:FOLLOWS]->(b);

MATCH (a:User {user_id: 3}), (b:User {user_id: 1})
CREATE (a)-[:FOLLOWS]->(b);

MATCH (a:User {user_id: 4}), (b:User {user_id: 1})
CREATE (a)-[:FOLLOWS]->(b);

MATCH (a:User {user_id: 1}), (b:User {user_id: 2})
CREATE (a)-[:FOLLOWS]->(b);

MATCH (a:User {user_id: 3}), (b:User {user_id: 2})
CREATE (a)-[:FOLLOWS]->(b);

MATCH (a:User {user_id: 2}), (b:User {user_id: 3})
CREATE (a)-[:FOLLOWS]->(b);

MATCH (a:User {user_id: 4}), (b:User {user_id: 3})
CREATE (a)-[:FOLLOWS]->(b);

MATCH (a:User {user_id: 1}), (b:User {user_id: 4})
CREATE (a)-[:FOLLOWS]->(b);

MATCH (a:User {user_id: 5}), (b:User {user_id: 3})
CREATE (a)-[:FOLLOWS]->(b);



// Query 1
MATCH (u:User {user_name: 'Holly'})-[c:COMMENTED]->(p:Photo {photo_file: 'file_name3'})
SET c.comment_text = 'Very Good'
RETURN
    u.user_name AS user,
    p.photo_file AS photo,
    c.comment_text AS comment;

// Query 2
MATCH (john:User {user_name: 'John'})-[f:FOLLOWS]->()
DELETE f;

// Query 3
MATCH (mary:User {user_name: 'Mary'})
      -[:FOLLOWS]->
      (u:User)
      -[:POSTED]->
      (p:Photo)

RETURN
    u.user_name AS author,
    p.photo_file AS photo
ORDER BY author, photo;

// Query 4
MATCH (:User {user_name: 'Claire'})
      -[:POSTED]->
      (p:Photo)
      <-[l:LIKED]-()

RETURN count(l) AS total_likes;

// Query 5
MATCH (holly:User {user_name: 'Holly'})
      -[:FOLLOWS]->
      (common:User)
      <-[:FOLLOWS]-
      (candidate:User)

WHERE candidate <> holly
  AND NOT (holly)-[:FOLLOWS]->(candidate)

RETURN DISTINCT
    candidate.user_name AS recommended_user,
    collect(common.user_name) AS mutual_connections
ORDER BY recommended_user;