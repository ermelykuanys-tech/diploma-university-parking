-- 5-жұмыс: SQL сұраулар (SQLite)

-- Прецедент: Тұрақ орнын брондау (бос орындарды көру)
SELECT ps.id, pz.name AS zone, ps.number
FROM parking_spots ps JOIN parking_zones pz ON pz.id = ps.zone_id
WHERE ps.status = 'free'
  AND ps.id NOT IN (
      SELECT spot_id FROM bookings
      WHERE status = 'active'
        AND start_at < '2026-12-02 18:00' AND end_at > '2026-12-02 09:00');

-- Прецедент: Менің брондауларымды көру
SELECT b.id, ps.number AS spot, v.plate_number, b.start_at, b.end_at, b.status
FROM bookings b
JOIN parking_spots ps ON ps.id = b.spot_id
JOIN vehicles v ON v.id = b.vehicle_id
WHERE b.user_id = 1
ORDER BY b.start_at;

-- Прецедент: Қызметкер кестесін ескеріп орынды ұсыну (сол күнгі жұмыс уақыты)
SELECT u.full_name, ws.day_of_week, ws.start_time, ws.end_time
FROM work_schedules ws JOIN users u ON u.id = ws.user_id
WHERE ws.day_of_week = 1
ORDER BY ws.start_time;

-- Прецедент: Әкімшінің тұрақ жүктемесі есебі (аймақ бойынша брондау саны)
SELECT pz.name AS zone, COUNT(b.id) AS active_bookings
FROM parking_zones pz
LEFT JOIN parking_spots ps ON ps.zone_id = pz.id
LEFT JOIN bookings b ON b.spot_id = ps.id AND b.status = 'active'
GROUP BY pz.id, pz.name
ORDER BY active_bookings DESC;

-- Прецедент: Оқылмаған хабарламаларды көру
SELECT n.id, n.message, n.created_at
FROM notifications n
WHERE n.user_id = 1 AND n.is_read = 0;

-- Прецедент: Бөлім бойынша брондау статистикасы (GROUP BY + JOIN)
SELECT d.name AS department, COUNT(b.id) AS total_bookings
FROM bookings b
JOIN users u ON u.id = b.user_id
JOIN departments d ON d.id = u.department_id
GROUP BY d.id, d.name
ORDER BY total_bookings DESC;
