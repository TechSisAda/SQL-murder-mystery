-- 1. Driver's License Table
DROP TABLE IF EXISTS drivers_license;
CREATE TABLE drivers_license(
    license_id INT PRIMARY KEY,
    age INT,
    height INT,
    eye_colour VARCHAR,
    hair_colour VARCHAR,
    gender VARCHAR,
    plate_number VARCHAR,
    car_make VARCHAR,
    car_model VARCHAR
);
-- INSERT INTO drivers_license (license_id)
-- SELECT DISTINCT license_id
-- FROM person_temp
-- WHERE license_id NOT IN (
--         SELECT license_id
--         FROM drivers_license
--     );
INSERT INTO drivers_license VALUES
    (100280, 72, 57, 'brown', 'red', 'male', 'P24L4U', 'Acura', 'MDX'),
    (100460, 63, 72, 'brown', 'brown', 'female', 'XF02T6', 'Cadillac', 'SRX'),
    (101029, 62, 74, 'green', 'green', 'female', 'VKY5KR', 'Scion', 'xB'),
    (101198, 43, 54, 'amber', 'brown', 'female', 'Y5NZ08', 'Nissan', 'Rogue'),
    (101255, 18, 79, 'blue', 'grey', 'female', '5162Z1', 'Lexus', 'GS'),
    (101494, 48, 55, 'blue', 'red', 'female', '81X1N7', 'Kia', 'Sportage'),
    (101568, 53, 78, 'brown', 'blue', 'male', 'SJ57LL', 'Saab', '45905'),
    (101586, 57, 70, 'amber', 'brown', 'male', '31U1KE', 'Jaguar', 'XK'),
    (101611, 40, 65, 'blue', 'white', 'female', '5O8VW7', 'GMC', 'Sierra Denali'),
    (101613, 81, 58, 'brown', 'grey', 'female', '5PCQB5', 'GMC', 'Sierra 2500' );


-- 2. INCOME TABLE
DROP TABLE IF EXISTS income; 
CREATE TABLE income( 
    ssn INT PRIMARY KEY, 
    income INT 
); 
-- INSERT INTO income (ssn) 
-- SELECT DISTINCT ssn
-- FROM person_temp 
-- WHERE ssn NOT IN (
--         SELECT ssn FROM income
--     );
INSERT INTO income VALUES 
(100009868,52200), 
(100169584,64500), 
(100300433,74400), 
(100355733,35900), 
(100366269,73000), 
(100593316,16100), 
(100626193,10800), 
(100739881,53800), 
(100749089,61200), 
(100958115,51200);

-- 3. PERSON TEMP TABLE (A temporary table without constraints)
DROP TABLE IF EXISTS person_temp; 
CREATE TABLE person_temp( 
    person_id INT PRIMARY KEY, 
    person_name VARCHAR, 
    license_id INT, 
    address_number INT, 
    address_street_name VARCHAR, 
    ssn INT 
    drivers_license(license_id),
    -- FOREIGN KEY (license_id) REFERENCES,
    --FOREIGN KEY (ssn) REFERENCES income(ssn) 
); 
SELECT DISTINCT ssn FROM person_temp 
WHERE ssn NOT IN (SELECT ssn FROM income); 
SELECT DISTINCT license_id FROM person_temp 
WHERE license_id NOT IN (SELECT license_id FROM drivers_license); 

INSERT INTO person_temp VALUES 
(10000,'Christoper Peteuil',993845,624,'Bankhall Ave',747714076), 
(10007,'Kourtney Calderwood',861794,2791,'Gustavus Blvd',477972044), 
(10010,'Muoi Cary',385336,741,'Northwestern Dr',828638512), 
(10016,'Era Moselle',431897,1987,'Wood Glade St',614621061), 
(10025,'Trena Hornby',550890,276,'Daws Hill Way',223877684), 
(10027,'Antione Godbolt',439509,2431,'Zelham Dr',491650087), 
(10034,'Kyra Buen',920494,1873,'Sleigh Dr',332497972), 
(10039,'Francesco Agundez',278151,736,'Buswell Dr',861079251), 
(10095,'Leslie Thate',729987,2772,'Camellia Park Circle',127944356), 
(10122,'Alva Conkel',779002,116,'Diversey Circle',148521773);


-- 4. Person Table (Permanent person table with constraints): 
DROP TABLE IF EXISTS person; 
CREATE TABLE person( 
    person_id INT PRIMARY KEY, 
    person_name VARCHAR, 
    license_id INT, 
    address_number INT, 
    address_street_name VARCHAR, 
    ssn INT, 
    FOREIGN KEY (license_id) REFERENCES drivers_license(license_id), 
    FOREIGN KEY (ssn) REFERENCES income(ssn) 
); 
INSERT INTO person VALUES 
(10000,'Christoper Peteuil',993845,624,'Bankhall Ave',747714076), 
(10007,'Kourtney Calderwood',861794,2791,'Gustavus Blvd',477972044), 
(10010,'Muoi Cary',385336,741,'Northwestern Dr',828638512), 
(10016,'Era Moselle',431897,1987,'Wood Glade St',614621061), 
(10025,'Trena Hornby',550890,276,'Daws Hill Way',223877684), 
(10027,'Antione Godbolt',439509,2431,'Zelham Dr',491650087), 
(10034,'Kyra Buen',920494,1873,'Sleigh Dr',332497972), 
(10039,'Francesco Agundez',278151,736,'Buswell Dr',861079251), 
(10095,'Leslie Thate',729987,2772,'Camellia Park Circle',127944356), 
(10122,'Alva Conkel',779002,116,'Diversey Circle',148521773);


-- 5. Interview Table: 
DROP TABLE IF EXISTS interview; 
CREATE TABLE interview( 
    person_id INT, 
    transcript VARCHAR, 
    FOREIGN KEY (person_id) REFERENCES person(person_id) 
); 
INSERT INTO interview VALUES 
(28508,'I deny it! said the March Hare.'), 
(63713,''), 
(86208,'way, and the whole party swam to the shore.'), 
(35267,'lessons in here? Why, theres hardly room for YOU, and no room 
at all'), 
(33856,''), 
(82799,''), 
(66493,'would be offended again.'), 
(46263,'So he did, so he did, said the Gryphon, sighing in his turn; 
and both'), 
(54263,'very glad that it was over at last: and I do so like that 
curious song'), 
(62764,'come to the end: then stop.');


-- 6. Get_fit_now_member Table: 
DROP TABLE IF EXISTS get_fit_now_member; 
CREATE TABLE get_fit_now_member( 
    membership_id VARCHAR PRIMARY KEY, 
    person_id INT, 
    member_name VARCHAR, 
    membership_start_date DATE, 
    membership_status VARCHAR, 
    FOREIGN KEY (person_id) REFERENCES person(person_id) 
); 
INSERT INTO get_fit_now_member VALUES 
('NL318',65076,'Everette Koepke','2017/09/26','gold'), 
('AOE21',39426,'Noe Locascio','2017/10/05','regular'), 
('2PN28',63823,'Jeromy Heitschmidt','2018/02/15','silver'), 
('0YJ24',80651,'Waneta Wellard','2017/12/06','gold'), 
('3A08L',32858,'Mei Bianchin','2017/04/01','silver'), 
('6W6I2',69510,'Paris Accurso','2017/06/13','regular'), 
('5Y28Y',15218,'Millicent Yessios','2018/02/05','gold'), 
('156A7',79701,'Marcelino Leard','2018/04/28','silver'), 
('A5N3S',24541,'Mary Cameron','2017/05/01','gold'), 
('X0643',15247,'Shondra Ledlow','2017/05/21','silver');


-- 7. Facebook_event_checkin Table: 
DROP TABLE IF EXISTS facebook_event_checkin; 
CREATE TABLE facebook_event_checkin( 
    person_id INT, 
    event_id INT, 
    event_name VARCHAR, 
    event_date DATE, 
    FOREIGN KEY (person_id) REFERENCES person(person_id) 
); 
INSERT INTO facebook_event_checkin VALUES 
(28508,5880,'Nudists are people who wear one-button 
suits.','2017/09/13'), 
(63713,3865,'but that''s because it''s the best book on anything for 
the layman.','2017/10/09'), 
(63713,3999,'If Murphy''s Law can go wrong, it will.','2017/05/02'), 
(63713,6436,'Old programmers never die. They just branch to a new 
address.','2017/09/26'), 
(82998,4470,'Help a swallow land at Capistrano.','2017/10/22'), 
(82998,6186,'Good day to let down old friends who need 
help.','2017/09/21'), 
(82998,7364,'Among economists, the real world is often a special 
case.','2017/03/20'), 
(31811,8542,'-- Herbert Prochnow','2017/12/03'), 
(31811,4387,'The Pig, if I am not mistaken,','2018/01/06'), 
(61201,9621,'responsibility at the other.','2018/04/18');


-- 8. Get_fit_now_checkin Table: 
DROP TABLE IF EXISTS get_fit_now_checkin; 
CREATE TABLE get_fit_now_checkin( 
    membership_id VARCHAR, 
    check_in_date DATE, 
    check_in_time INT, 
    check_out_time INT 
); 
INSERT INTO get_fit_now_checkin VALUES 
('NL318','2018/02/12',329,365), 
('NL318','2017/08/11',469,920), 
('NL318','2018/04/29',506,554), 
('NL318','2018/01/28',124,759), 
('NL318','2017/10/27',418,1019), 
('NL318','2017/10/18',608,1074), 
('NL318','2017/11/27',850,954), 
('NL318','2017/06/27',591,715), 
('NL318','2018/01/14',777,813), 
('NL318','2017/11/07',148,460);


-- 9. Crime_scene_report Table: 
DROP TABLE IF EXISTS crime_scene_report; 
CREATE TABLE crime_scene_report( 
crime_date DATE, 
crime_type VARCHAR, 
description VARCHAR, 
city VARCHAR 
); 
INSERT INTO crime_scene_report VALUES 
('2018/01/15','robbery','A Man Dressed as Spider-Man Is on a Robbery 
Spree','NYC'), 
('2018/01/15','murder','Life? Dont talk to me about life.','Albany'), 
('2018/01/15','murder','Mama, I killed a man, put a gun against his 
head...','Reno'), 
('2018/02/15','murder','REDACTED REDACTED REDACTED','SQL City'), 
('2018/02/15','murder','Someone killed the guard! He took an arrow to 
the knee!','SQL City'), 
('2018/01/15','theft','Big Bully stole my lunch money!','Chicago'), 
('2018/01/15','fraud','Lorem ipsum dolor sit amet, consectetur 
adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore 
magna aliqua.','Seattle'), 
('2017/07/12','theft','A lone hunter stalks the night, firing arrows 
into the Darkness. There is no hiding, no escape. In the distance, the 
beast falters, tethered to the void. The killing blow comes without 
hesitation, without mercy.','SQL City'), 
('2017/08/20','arson','Wield the Hammer of Sol with honor, Titan, it is 
a thing of legend, both past and future.','SQL City'), 
('2017/11/10','robbery','The Gjallarhorn shoulder-mounted rocket system 
was forged from the armor of Guardians who fell at the Twilight Gap. 
Gifted to the survivors of that terrible battle, the Gjallarhorn is 
seen as a symbol of honor and survival.','SQL City');