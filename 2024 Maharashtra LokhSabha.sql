create database Maharashtra_2024_LS;
use Maharashtra_2024_LS;
create table Party_Seats (party_name VARCHAR(100),alliance VARCHAR(50),seats_won INT);

insert into Party_Seats VALUES
('Indian National Congress (INC)', 'MVA', 13),
('Shiv Sena (Uddhav Balasaheb Thackeray)', 'MVA', 9),
('Nationalist Congress Party (Sharad Pawar)', 'MVA', 8),
('Bharatiya Janata Party (BJP)', 'NDA', 9),
('Shiv Sena (Eknath Shinde)', 'NDA', 7),
('Nationalist Congress Party (Ajit Pawar)', 'NDA', 1),
('Independent / Others', 'Others', 1);
select * from Party_Seats;

select alliance, SUM(seats_won) AS total_seats
from Party_Seats
group by alliance 
order by total_seats DESC; 

SELECT party_name, seats_won,
rank() OVER (ORDER BY seats_won DESC)
FROM Party_Seats;

SELECT party_name, seats_won,
ROUND((seats_won*100.0/48),2) AS seat_percentage
FROM Party_Seats
ORDER BY seat_percentage DESC;

CREATE VIEW Party_Seat_Summary AS
SELECT party_name, alliance, seats_won,
ROUND((seats_won*100.0/48),2) AS seat_percentage
FROM Party_Seats;
SELECT * FROM Party_Seat_Summary;

SELECT party_name, seats_won
FROM Party_Seats
ORDER BY seats_won DESC
LIMIT 1;

SELECT party_name, seats_won
FROM Party_Seats
WHERE seats_won >= 8;

SELECT SUM(seats_won) AS total_seats_declared
FROM Party_Seats;