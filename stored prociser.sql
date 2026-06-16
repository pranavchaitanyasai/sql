use nc;
create table players
(
player_id int,
player_name varchar(500),
country varchar(50),
goals int);

INSERT INTO players VALUES
(1,'Lionel Messi','Argentina',850),
(2,'Cristiano Ronaldo','Portugal',938),
(3,'Neymar Jr','Brazil',450),
(4,'Kylian Mbappe','France',380),
(5,'Harry Kane','England',420),
(6,'Robert Lewandowski','Poland',690),
(7,'Erling Haaland','Norway',320),
(8,'Luka Modric','Croatia',130),
(9,'Mohamed Salah','Egypt',360),
(10,'Kevin De Bruyne','Belgium',170);
insert into players values(11,'peddi','appallarajapuram',332);
-- stored prociser
DELIMITER //

CREATE PROCEDURE show_players()
BEGIN
    SELECT * FROM players;
END //

DELIMITER ;
-- call 
call show_players;
DELIMITER //

CREATE PROCEDURE top3_players()
BEGIN
    SELECT *
    FROM players
    ORDER BY goals DESC
    LIMIT 3;
END //
 
DELIMITER ;
CALL top3_players();
-- update 
SET SQL_SAFE_UPDATES = 0;
DELIMITER //
update  players
set goals=450
where player_id=11;
select * from players;

call update players;
-- out
DELIMITER //
create procedure player_count_country(in var varchar(50), out total_player int) begin
select count(*) from players where country=var into total_player;
end//
DELIMITER ;
drop procedure player_count_country;
call player_count_country('brazil',@total_count);
select @total_count as player_count_country;