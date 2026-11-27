-- F2. Doanh thu theo phim (xem đề). Viết MỘT câu SELECT bên dưới, kết thúc bằng dấu ;
SELECT m.title, 
COALESCE(sum(b.quantity), 0) AS so_ve_da_ban,
COALESCE(sum(b.total_amount), 0) AS doanh_thu
FROM movies AS m
LEFT JOIN showtimes AS s ON s.movie_id = m.id
LEFT JOIN bookings AS b ON b.showtime_id = s.id AND b.status = 'CONFIRMED'
GROUP BY m.id, m.title
ORDER BY doanh_thu DESC, m.title ASC;