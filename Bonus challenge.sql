---BONUS CHALLENGE 😁😁:- Solving the murder in one script using CTEs, Subqueries and Joins
WITH crime AS (
    /* This CTE isolate the specific crime for investigation
     which we know is a Murder in SQL city on 2018-01-15 */
    SELECT *
    FROM crime_scene_report
    WHERE crime_type = 'murder'
        AND city = 'SQL City'
        AND crime_date = '2018-01-15'
),
--Select the two relevant witnesses based on name and street clues.
witnesses AS (
    SELECT person_id
    FROM person
    WHERE (
            person_name ILIKE '%Annabel%'
            AND address_street_name ILIKE '%Franklin Ave%'
        )
        OR address_street_name ILIKE '%Northwestern Dr%'
    ORDER BY address_number DESC -- we are told that it was the last house on the street.
    LIMIT 2
), -- Fetching interviews for selected witnesses only.
witness_interviews AS (
    SELECT *
    FROM interview
    WHERE person_id IN (
            SELECT person_id
            FROM witnesses
        ) -- subqueries:- query inside a query
),
-- Filter gym members based on gold status and membership pattern.
suspect_gym AS (
    SELECT *
    FROM get_fit_now_member
    WHERE membership_status = 'gold'
        AND membership_id ILIKE '%48Z%'
),
-- Confirm gym attendance on the specific date mentioned by one of the witnesses
suspect_checkin AS (
    SELECT DISTINCT membership_id
    FROM get_fit_now_checkin
    WHERE membership_id IN (
            SELECT membership_id
            FROM suspect_gym
        )
        AND check_in_date = '2018-01-09'
),
--Pre-filter licenses based on the partial plate number.
suspect_plate AS (
    SELECT *
    FROM drivers_license
    WHERE plate_number ILIKE '%H42W%' --ILIKE is used for case insensitive matching
),
--Identify the person who satisfies all three witness clues: gym membership, check-in, plate.
possible_killer AS (
    SELECT p.person_id,
        p.person_name
    FROM person p
        JOIN suspect_gym gm ON gm.person_id = p.person_id --link membership to person
        JOIN suspect_plate dl ON dl.license_id = p.license_id --verify vehicle info
    WHERE gm.membership_id IN (
            SELECT membership_id
            FROM suspect_checkin
        )
),
-- Get the killer’s interview to extract clues for the mastermind.
killer_interview AS (
    SELECT *
    FROM interview
    WHERE person_id = (
            SELECT person_id
            FROM possible_killer
        )
),
-- Filter people based on the clues from the killer's interview
-- woman, height 65–67, red hair, Tesla Model S, attended SQL Symphony Concert 3 times
mastermind_profile AS (
    SELECT p.person_id,
        p.person_name
    FROM drivers_license dl
        JOIN person p ON p.license_id = dl.license_id
        JOIN facebook_event_checkin fb ON fb.person_id = p.person_id
    WHERE dl.gender = 'female'
        AND dl.hair_colour ILIKE '%red%'
        AND dl.height BETWEEN 65 AND 67
        AND dl.car_make = 'Tesla'
        AND dl.car_model = 'Model S'
        AND fb.event_name ILIKE '%SQL Symphony Concert%'
        AND fb.event_date BETWEEN '2017-12-01' AND '2017-12-31'
    GROUP BY 1,
        2
    HAVING COUNT(fb.event_name) = 3 -- ensure exact attendance
) -- Final output:
-- Uses subqueries to pull a single value from each CTE 
--return killer and mastermind names 
SELECT (
        SELECT person_name
        FROM possible_killer
    ) AS killer_name,
    (
        SELECT person_name
        FROM mastermind_profile
    ) AS mastermind_name;