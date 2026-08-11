-- PHAN 1 --
CREATE TABLE football_team(
  team_id INT PRIMARY KEY AUTO_INCREMENT,
  team_name VARCHAR(100) NOT NULL,
  team_code VARCHAR(20) NOT NULL UNIQUE,
  home_area VARCHAR(100) NOT NULL,
  founded_date DATE NOT NULL 
);

CREATE TABLE player(
  player_id INT PRIMARY KEY AUTO_INCREMENT,
  full_name VARCHAR(100) NOT NULL,
  preferred_position VARCHAR(30),
  phone_number VARCHAR(15)NOT NULL UNIQUE,
  skill_rating DECIMAL(3,1) DEFAULT 5.0 CHECK(skill_rating BETWEEN 0.0 AND 10.0)
);

CREATE TABLE matches(
  match_id INT PRIMARY KEY AUTO_INCREMENT,
  team_id INT,
  opponent_name VARCHAR(100) NOT NULL,
  venue VARCHAR(150) NOT NULL,
  match_time DATETIME NOT NULL,
  pitch_free DECIMAL(10,2) CHECK(pitch_free >= 0),
  status VARCHAR(30) CHECK (status IN('Scheduled', 'Completed', 'Cancelled')),
  FOREIGN KEY (team_id) REFERENCES football_team(team_id)
);

CREATE TABLE match_registration(
  registration_id INT PRIMARY KEY AUTO_INCREMENT,
  match_id INT,
  player_id INT,
  attendance_status VARCHAR(30) CHECK(attendance_status IN('Registered', 'Played', 'Absent')),
  goals INT DEFAULT 0 CHECK(goals >= 0),
  registered_at DATETIME DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (match_id) REFERENCES matches(match_id),
  FOREIGN KEY (player_id) REFERENCES player(player_id)
);

 CREATE TABLE team_logs(
   log_id INT PRIMARY KEY AUTO_INCREMENT,
   registration_id INT,
   player_id INT,
   log_time DATETIME NOT NULL,
   note TEXT NOT NULL,
   FOREIGN KEY (registration_id) REFERENCES match_registration(registration_id),
   FOREIGN KEY (player_id) REFERENCES player(player_id)
 );
 
 -- PHAN 2--
 
 -- CAU 1 --
 INSERT INTO football_team(team_name, team_code, home_area, founded_date)
 VALUES ('Sài Gòn Strikers', 'SGS', 'Quận 1', '2018-10-3'),
        ('Thunder', 'TFC', 'TP Thủ Đức', '2021-6-15'),
        ('Brothers United', 'BRU', 'Bình Thạnh', '2016-9-20'),
        ('Weekend Warriors', 'WKW', 'QUận 7', '2022-8-1'),
        ('Office Eleven', '011', 'Gò Vấp', '2019-11-30');
        
INSERT INTO player(full_name, preferred_position, phone_number, skill_rating)
VALUES('Nguyễn Minh Khang', 'Tiền Đạo ', '901112233', 8.8),
	  ('Trần Hoàng Nam ', 'Tiền Vệ ', '902223344', 7.5),
      ('Lê Quốc Huy', 'Hậu Vệ ', '903334455', 7.8),
      ('Phạm Gia Bảo', 'Thủ Môn', '904445566', 8.2),
      ('Võ Gia Công', 'Tiền Vệ ', '095556677', 7);
      
INSERT INTO matches(match_id, team_id, opponent_name, venue, match_time, pitch_free, status)
VALUES(7001, 1, 'Black Cats', 'Sân Tao Đàn', '2026-05-20 18:00:00', 1200000, 'Scheduled'),
	  (7002, 3, 'Blue Sharks', 'Sân Gia Định', '2026-05-21 19:50:00', 1500000, 'Completed'),
      (7003, 2, 'Bình Minh FC', 'Sân Linh Trung', '2026-05-22 18:30:00', 1000000, 'Completed'),
      (7004, 4, 'Red Bulls', 'Sân Kỳ Hòa', '2026-05-23 20:00:00', 1300000, 'Cancelled'),
      (7005, 5, 'Young Boys', 'Sân Hoàng Văn Thụ', '2026-05-24 17:30:00', 1100000, 'Scheduled');
      
INSERT INTO match_registration(registration_id, match_id, player_id, attendance_status, goals, registered_at)
VALUES(8001, 7002, 1, 'Played', 2, '2026-05-19 09:00'),
	  (8002, 7002, 3, 'Played', 0, '2026-05-19 09:15'),
      (8003, 7001, 2, 'Registered', 0, '2026-05-18 20:00'),
      (8004, 7003, 5, 'Played', 1, '2026-05-20 08:30'),
      (8005, 7004, 5, 'Absent', 0, '2026-05-21 10:00');

INSERT INTO team_logs(registration_id, player_id, log_time, note)
VALUES(8003, 2, '2026-05-18 20:05', 'Xác nhận tham gia trận'),
      (8001, 1, '2026-05-19 09:05', 'Đăng kí đá chính'),
      (8002, 3, '2026-05-19 09:20', 'Xác nhận tham gia trận'),
      (8004, 5, '2026-05-20 08:35', 'Đã có mặt tại sân'),
      (8005, 4, '2026-05-23 20:05', 'Vắng mặt không báo trước');
      
-- PAHN 2 --
-- 1: TANG pitch_free len 100.000 --
UPDATE matches
SET pitch_free = pitch_free + 100000
WHERE status = 'Completed';

-- 2: Xoa cac bang ghi trong team_logs co log_time truoc ngay 20/05/2026
DELETE FROM team_logs
WHERE log_time < '2026-05-18';

-- PHAN 3 --
-- 1 --
SELECT full_name, preferred_position, skill_rating
FROM player
WHERE skill_rating > 7.8 OR preferred_position = 'Tiền Vệ ';

-- CAU 2 --
SELECT opponent_name, venue ,match_time 
FROM matches
WHERE match_time BETWEEN '2026-05-20' AND '2026-05-22'
     AND opponent_name LIKE 'B%';
-- CAU 3 --
SELECT registration_id, goals, registered_at
FROM match_registration
ORDER BY goals DESC, registration_id ASC
LIMIT 2 OFFSET 2;

-- PHAN 4 --
-- CAU 1 --
SELECT ft.team_name AS 'TEN DOI BONG',
	   m.opponent_name AS 'TEN DOI DOI THU',
       p.full_name AS 'HO VA TEN CAU THU',
       p.preferred_position AS 'VI TRI SO TRUONG',
       mr.goals AS 'SO BAN THANG',
       m.match_time AS 'THOI GIAN THI DAU'
FROM match_registration mr 
JOIN player p ON mr.player_id = p.player_id
JOIN matches m ON mr.match_id = m.match_id
JOIN football_team ft ON m.team_id = ft.team_id;
       
-- CAU 2 --
SELECT p.full_name, sum(mr.goals) AS tong_so_bang_thang
FROM player p
JOIN match_registration mr ON p.player_id = mr.player_id
WHERE mr.attendance_status = 'Played'
GROUP BY p.player_id, p.full_name
HAVING SUM(mr.goals) > 1;

-- CAU 3 --
SELECT player_id, full_name, skill_rating
FROM player
WHERE skill_rating = (SELECT MAX(skill_rating) FROM player);

-- PHAN 5 --
-- CAU 1 --
CREATE INDEX idx_attendance_goals
ON match_registration(attendance_status, goals);

-- CAU 2 --
CREATE VIEW view_player_status AS
SELECT p.player_id, p.full_name,
       COUNT(mr.registration_id) AS tong_so_tran_dang_ki,
       COALESCE(SUM(mr.goals), 0) AS tong_so_ban_thang
FROM player p
LEFT JOIN match_registration mr ON p.player_id =mr.player_id AND mr.attendance_status != 'Absent'
GROUP BY p.player_id, p.full_name





       




      