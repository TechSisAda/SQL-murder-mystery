						--🕵️‍♂️SQL MURDER MYSTERY BY GROUP C1🕵️‍♂️

-- QUERY 1 -- Find the murder record
SELECT *
FROM crime_scene_report
WHERE crime_type ILIKE 'murder'
  AND city = 'SQL City'
  AND crime_date = '2018-01-15';

-- QUERY 2 -- Find witness Annabel on Franklin Ave
SELECT *
FROM person
WHERE person_name ILIKE '%Annabel%'
  AND address_street_name ILIKE '%Franklin Ave%';

-- QUERY 3 -- Find witness on Northwestern Dr (Morty)
SELECT *
FROM person
WHERE address_street_name ILIKE '%Northwestern Dr%'
ORDER BY address_number DESC
LIMIT 2;

-- QUERY 4 -- Read interviews for both witnesses
SELECT *
FROM interview
WHERE person_id IN (14887, 16371);

-- QUERY 5 -- Find gold members with membership_id like '%48Z%'
SELECT *
FROM get_fit_now_member
WHERE membership_status = 'gold'
  AND membership_id ILIKE '%48Z%';

-- QUERY 6 -- Check gym check-ins on 2018-01-09 for those membership IDs
SELECT *
FROM get_fit_now_checkin
WHERE membership_id IN ('48Z7A','48Z55')
  AND check_in_date = '2018-01-09';

-- QUERY 7 -- Find drivers licenses with plate fragment 'H42W'
SELECT *
FROM drivers_license
WHERE plate_number ILIKE '%H42W%';

-- QUERY 8 -- Interviews for suspected persons (confirmation of killer)
SELECT *
FROM interview
WHERE person_id IN (28819, 67318);

-- QUERY 9 -- Locate female Tesla Model S drivers with red hair and height 65-67 (mastermind profile)
SELECT *
FROM drivers_license
WHERE height BETWEEN 65 AND 67
  AND hair_colour = 'red'
  AND car_make ILIKE '%Tesla%'
  AND car_model ILIKE '%Model S%'
  AND gender = 'female';

-- QUERY 10 -- Map candidate licenses to persons and check income to identify mastermind
SELECT p.person_id, p.person_name, p.license_id, p.ssn
FROM person p
WHERE p.license_id IN (291182, 202298, 918773);

SELECT *
FROM income
WHERE ssn IN (961388910, 337169072, 987756388)
  AND income IS NOT NULL
ORDER BY income DESC;

-- QUERY 11 -- Cross-check facebook event attendance (SQL Symphony Concert, Dec 2017) to confirm mastermind
SELECT p.person_id,
       p.person_name,
       p.ssn,
       dl.gender,
       dl.height,
       dl.hair_colour,
       dl.car_make,
       dl.car_model,
       fbc.event_name,
       COUNT(fbc.event_name) AS event_count
FROM drivers_license dl
  JOIN person p ON dl.license_id = p.license_id
  RIGHT JOIN facebook_event_checkin fbc ON p.person_id = fbc.person_id
WHERE dl.height BETWEEN 65 AND 67
  AND dl.gender = 'female'
  AND dl.hair_colour ILIKE '%red%'
  AND dl.car_make = 'Tesla'
  AND dl.car_model = 'Model S'
  AND fbc.event_name ILIKE '%SQL Symphony Concert%'
  AND fbc.event_date BETWEEN '2017-12-01' AND '2017-12-31'
GROUP BY 1,2,3,4,5,6,7,8,9;

