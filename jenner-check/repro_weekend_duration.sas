/* Small simulated trip table with the same column names as orion.data_of_all */
data work.data_of_all;
  input trip_id start_date :date9. start_time :time5. duration;
  format start_date date9. start_time time5.;
  datalines;
1 04JUN2016 09:10 20
2 04JUN2016 09:40 1440
3 05JUN2016 09:20 30
4 05JUN2016 09:50 1440
5 06JUN2016 09:15 25
6 11JUN2016 09:30 1440
7 12JUN2016 09:35 1440
8 12JUN2016 09:45 40
;
run;

/* As written: AND binds tighter than OR */
proc sql;
title "Average Duration Weekend (as written)";
select hour(start_time) as daytime "Hour", sum(duration)/count(trip_id) "Average Duration" format=4.1, count(trip_id) "Trips"
from work.data_of_all
where weekday(start_date) = 1
or weekday(start_date) = 7
and duration ^= 1440
group by daytime;
quit;

/* With the weekend test grouped */
proc sql;
title "Average Duration Weekend (grouped)";
select hour(start_time) as daytime "Hour", sum(duration)/count(trip_id) "Average Duration" format=4.1, count(trip_id) "Trips"
from work.data_of_all
where (weekday(start_date) = 1
or weekday(start_date) = 7)
and duration ^= 1440
group by daytime;
quit;
