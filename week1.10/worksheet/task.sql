-- W1
SELECT members.membership, COUNT(*) AS total_trips,
       ROUND(SUM(trips.cost), 2) AS total_cost
FROM members
JOIN trips ON members.member_id = trips.member_id
GROUP BY members.membership
ORDER BY total_trips DESC;

-- W2
SELECT members.first_name, members.last_name,
       COUNT(*) AS total_trips
FROM members
JOIN trips ON members.member_id = trips.member_id
GROUP BY members.member_id
HAVING COUNT(*) > 10
ORDER BY total_trips DESC, members.last_name ASC;

-- W3
SELECT trips.trip_id, members.last_name,
       stations.name, trips.duration_mins
FROM trips
JOIN members ON trips.member_id = members.member_id
JOIN stations ON trips.start_station = stations.station_id
WHERE trips.duration_mins > 60
ORDER BY trips.duration_mins DESC;

-- W4
SELECT stations.name, COUNT(*) AS total_trips
FROM stations
JOIN trips ON stations.station_id = trips.start_station
WHERE trips.start_time LIKE '2026-11%'
GROUP BY stations.station_id
HAVING COUNT(*) > 5
ORDER BY total_trips DESC, stations.name ASC;

-- W5
SELECT members.last_name,
       ROUND(SUM(trips.cost), 2) AS total_cost
FROM members
JOIN trips ON members.member_id = trips.member_id
JOIN bikes ON trips.bike_id = bikes.bike_id
WHERE bikes.bike_type = 'electric'
GROUP BY members.member_id
HAVING SUM(trips.cost) > 50
ORDER BY total_cost DESC;