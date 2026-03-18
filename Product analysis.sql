create database project;
use project;
CREATE TABLE user_events (
  user_id INT,
  event VARCHAR(50),
  event_time DATETIME
);
 INSERT INTO user_events VALUES
(1,'app_open','2024-01-01 10:00:00'),
(1,'signup','2024-01-01 10:02:00'),
(1,'browse','2024-01-01 10:05:00'),
(1,'add_to_cart','2024-01-01 10:10:00'),
(1,'purchase','2024-01-01 10:20:00'),
(2,'app_open','2024-01-01 11:00:00'),
(2,'browse','2024-01-01 11:05:00'),
(3,'app_open','2024-01-01 12:00:00'),
(3,'signup','2024-01-01 12:03:00'),
(4,'app_open','2024-01-02 09:00:00'),
(4,'signup','2024-01-02 09:02:00'),
(4,'browse','2024-01-02 09:05:00'),
(5,'app_open','2024-01-02 10:00:00'),
(6,'app_open','2024-01-02 11:00:00'),
(6,'signup','2024-01-02 11:02:00'),
(6,'browse','2024-01-02 11:05:00'),
(6,'add_to_cart','2024-01-02 11:10:00'),
(7,'app_open','2024-01-03 10:00:00'),
(7,'signup','2024-01-03 10:03:00'),
(7,'browse','2024-01-03 10:06:00'),
(7,'add_to_cart','2024-01-03 10:10:00'),
(7,'purchase','2024-01-03 10:20:00'),
(1,'app_open','2024-01-02 10:00:00'),  
(1,'browse','2024-01-02 10:05:00'),
(3,'app_open','2024-01-03 12:00:00');  
SELECT * FROM user_events;
SELECT event, COUNT(DISTINCT user_id) AS users
FROM user_events
GROUP BY event;
SELECT user_id, COUNT(DISTINCT DATE(event_time)) AS active_days
FROM user_events
GROUP BY user_id;





