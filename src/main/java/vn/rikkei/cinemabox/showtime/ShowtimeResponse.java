package vn.rikkei.cinemabox.showtime;

import java.time.LocalDateTime;

public record ShowtimeResponse(
    Long id,
    String movieTitle,
    String roomName,
    LocalDateTime startTime,
    Long Price,
    Integer availableSeats
) {
} 
