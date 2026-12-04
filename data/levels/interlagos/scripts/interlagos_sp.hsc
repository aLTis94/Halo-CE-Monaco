(global real temp 0)

(global short modulo_tmp 0)
(global boolean finished false)
(global unit winner_player none)
(global long timer_minutes 0)
(global long timer_seconds 0)
(global long race_start_minutes 0)
(global long race_start_seconds 0)
(global long race_start_minutes1 0)
(global long race_start_seconds1 0)
(global long race_finish_minutes 0)
(global long race_finish_seconds 0)
(global long best_lap_time 10000000)

(global real accel_start 0)


(script continuous real_timer
	(set timer_minutes (modulo (/ (game_time_authoritative) 1800) 60))
	(set timer_seconds (modulo (/ (game_time_authoritative) 30) 60))
)

;(script continuous car_hp
;	(if (< (unit_get_shield car0) 1) (inspect (unit_get_shield car0)))
;	(if (< (unit_get_shield car1) 1) (inspect (unit_get_shield car1)))
;)

(script continuous speedo
	(cls)
	(speed car0 dummy0)
	;(speed car1 dummy1)
)

(script static void (speed (unit car) (object dummy))
	(set temp (- (objects_distance_to_object car dummy) 0.118159))
	;(inspect temp)
	(set temp (* temp 108000)) ; ticks to hours
	;(set temp (objects_distance_to_object car dummy))
	;(print "world units per hour")
	;(inspect temp)
	
	(print "km/h")
	(set temp (* temp 0.003048)) ;world units to km
	(inspect temp)
	
	(objects_attach car "" dummy "")
	(objects_detach car dummy)
)

;*(script startup get_accel
	(sleep 50)
	(sleep_until (> temp 1) 1)
	(print "start")
	(set accel_start (game_time_authoritative))
	(sleep_until (>= temp 100) 1)
	(print "reached speed")
	(inspect (- (game_time_authoritative) accel_start))
	(inspect (/ (- (game_time_authoritative) accel_start) 30))
)*;

(script static short (modulo (short x) (short y))
  (set modulo_tmp (/ x y))
  (- x (* modulo_tmp y))
)