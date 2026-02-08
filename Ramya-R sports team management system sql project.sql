create database sportsteam_management;
use sportsteam_management;

create table  leagues (
    league_id int primary key auto_increment, 
    league_name  varchar(50) not null,
    country  varchar(50),
    founded_year int ,
    no_of_teams int,
    sponsor varchar(50)
);

select * from leagues;

create table teams (
    team_id int primary key auto_increment,
    team_name  varchar(50) not null,
    league_id int,
    city  varchar(50),
    coach_name varchar(50),
    founded_year int,
     foreign key  (league_id) references leagues(league_id)
);
select * from teams;
create table players (
    player_id int primary key auto_increment,
    player_name  varchar(50) not null,
    team_id int,
    age int,
    position varchar(50),
    nationality varchar(50),
       foreign key (team_id) references teams(team_id)
);

select * from players;

create table matches (
    match_id  int primary key auto_increment,
    home_team int,
    away_team int,
    match_date date,
    stadium  varchar(50),
    referee varchar(50),
    foreign key (home_team)  references teams(team_id),
    foreign key (away_team)  references teams(team_id)
);
select * from matches;
create table scores (
    score_id  int primary key auto_increment,
    match_id int,
    team_id int,
    goals int,
    possession_percent int,
    shots_on_target int,
     foreign key(match_id) references  matches(match_id),
     foreign key (team_id) references  teams(team_id)
);

select * from scores;

insert into leagues (league_id, league_name, country, founded_year, no_of_teams, sponsor) values
(1, 'Messy', 'England', 1992, 20, 'Barclays'),
(2, 'Alex', 'Spain', 1929, 20, 'Santander'),
(3, 'John', 'Italy', 1898, 20, 'TIM'),
(4, 'Ergen', 'Germany', 1963, 18, 'Audi'),
(5, 'Jessy', 'France', 1932, 20, 'Uber Eats'),
(6, 'Ered', 'Netherlands', 1956, 18, 'ING'),
(7, 'MLS', 'USA', 1993, 29, 'Adidas');

insert into teams (team_id, team_name, league_id, city, coach_name, founded_year) values
(1, 'Manchester United', 1, 'Manchester', 'Erik ten Hag', 1878),
(2, 'Chelsea', 1, 'London', 'Mauri', 1905),
(3, 'Real Madrid', 2, 'Madrid', 'Carlo ', 1902),
(4, 'Barcelona', 2, 'Barcelona', 'Xavi ', 1899),
(5, 'Juventus', 3, 'Turin', 'Allegri', 1897),
(6, 'Bayern Munich', 4, 'Munich', 'Thomas', 1900),
(7, 'PSG', 5, 'Paris', 'Luis', 1970);

insert into players (player_id, player_name, team_id, age, position, nationality) values
(1, ' Ronaldo', 1, 39, 'Forward', 'Portugal'),
(2, 'Mount', 2, 26, 'Midfielder', 'England'),
(3, 'Karim', 3, 37, 'Forward', 'France'),
(4, 'Pedri', 4, 22, 'Midfielder', 'Spain'),
(5, 'Chiesa', 5, 27, 'Winger', 'Italy'),
(6, 'Thomas', 6, 35, 'Forward', 'Germany'),
(7, 'Kylian', 7, 26, 'Forward', 'France');


insert into  matches (match_id, home_team, away_team, match_date, stadium, referee) values
(1, 1, 2, '2025-02-10', 'Old ', 'Michae'),
(2, 3, 4, '2025-02-11', 'Bernabeu', 'Antonio'),
(3, 5, 6, '2025-02-12', 'Stadium', 'Daniele'),
(4, 7, 1, '2025-02-13', 'Princes', 'Turpin'),
(5, 2, 3, '2025-02-14', ' Bridge', 'Chris'),
(6, 4, 5, '2025-02-15', 'Camp ', 'Gil'),
(7, 6, 7, '2025-02-16', ' Arena', 'Felix');


insert into  scores (score_id, match_id, team_id, goals, possession_percent, shots_on_target) values
(1, 1, 1, 2, 55, 6),
(2, 1, 2, 1, 45, 4),
(3, 2, 3, 3, 60, 8),
(4, 2, 4, 2, 40, 5),
(5, 3, 5, 1, 52, 3),
(6, 3, 6, 1, 48, 4),
(7, 4, 7, 2, 58, 7);


-- TCL

select * from  teams;
savepoint sp1;
alter table players modify column age int not null;
select * from  players;
savepoint sp2;
alter table teams add column captain varchar(50);
savepoint sp3;
rollback;
commit;

-- DQL

select  team_name, city from teams;

select  player_name, age from players
where age > 30;

select match_id, match_date from matches
where stadium = 'Bernabeu';

-- DML

insert into teams (team_id, team_name, league_id, city, coach_name, founded_year) values
 (10,'Inter Milan', 3, 'India', 'Simone', 1908);

update players set nationality = 'Argentina' where player_name = 'Ronaldo';
 
delete from  scores where  score_id = 7;

--  DDL

create table referees (
    ref_id int primary key,
    ref_name varchar(50),
    country varchar(50)
);
truncate table referees;
alter table matches add column attendance int;
alter table matches modify  column stadium varchar(60) not null;

alter table leagues drop  column sponsor;

-- DQL

select * from leagues;
select * from teams;
select * from players;
select * from matches;
select * from scores;

select  players.player_name, players.position, teams.team_name
from players
inner join teams on players.team_id = teams.team_id
where players.position = 'Forward';


select team_id, goals 
from scores
 order by goals desc limit 2;

-- group by and having

select teams.team_name, count(matches.match_id) as  total_matches
from teams
inner join matches on teams.team_id = matches.home_team
group by teams.team_name
having count(matches.match_id) > 1;

-- group  by and order by

select  teams.team_name, count(players.player_id) as player_count
from  teams
join players on teams.team_id = players.team_id
group by teams.team_name
order by player_count desc;

-- limit offset

select player_name, age, position
from players
order by  age asc
limit  3 offset 2;


-- joins

-- RIGHT JOIN
select  *
from players p
right join teams t on p.team_id = t.team_id
where   p.age;

-- LEFT JOIN
select *
from matches m
left join teams t on m.home_team = t.team_id
where m.stadium;

-- INNER JOIN
select *
from scores s
inner  join teams t on s.team_id = t.team_id;

-- CROSS JOIN
select *
from teams t
cross join players p
order by t.team_id desc;

-- FULL OUTER JOIN

select t.team_name, p.player_name
from teams t
left join players p on t.team_id = p.team_id
union
select t.team_name, p.player_name
from teams t
right join players p on t.team_id = p.team_id;

-- subquery

select age from players 
where age > (select avg(age) from players);

-- string functions

select player_name, upper(player_name)
from players;

select player_name, LOWER(player_name) 
from players;

select player_name, LENGTH(player_name) 
from players;

select player_name, SUBSTRING(player_name, 1, 3) 
from players;

select team_name, left(team_name, 5) 
from teams;

select team_name, right(team_name, 3) 
from teams;

select team_name, reverse(team_name) 
from teams;

-- view

create view AvgAge as
select age from players 
where age > (select avg(age) from players);

select * from AvgAge;

drop view AvgAge;

-- aggregate function

select COUNT(*) from players;

select SUM(goals) from scores;

select MIN(age) from players;

select MAX(age) from players;



-- trigger

create table player_log (
    log_id  int auto_increment primary key,
    player_id int,
    inserted_at datetime
);

create trigger after_player_insert
after  insert on players
for each row
insert into player_log(player_id, inserted_at) values (new.player_id, new.inserted_at);

drop trigger after_player_insert;

-- index

CREATE INDEX ramya ON players(player_name);

SELECT * 
FROM players p
JOIN teams t ON p.team_id = t.team_id;









