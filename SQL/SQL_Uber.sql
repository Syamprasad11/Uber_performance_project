create database Uber_data;
use Uber_data;

select * from uber;


-- ==========================================
-- PROJECT: UBER RIDE BOOKING AND PERFORMENCE ANALYSIS
-- ==========================================

-- 1. BOOKING PERFORMANCE ANALYSIS

-- Q1. Find the total number of bookings.
select count(distinct booking_id) as total_number_of_booking from uber;

-- Q2. Find the total number of bookings for each booking status.
select 
booking_status,
count(distinct booking_id) as total_number_of_booking
from uber
group by booking_status
order by total_number_of_booking desc;

-- Q3. Calculate the percentage of bookings for each booking status.
select booking_status,
count(distinct booking_id) as total_number_of_booking,
round(count(distinct booking_id)*100/(select count(distinct booking_id) as total_number_of_booking from uber),2) as percentage_of_booking
from uber
group by booking_status
order by total_number_of_booking desc;

-- Q4. Calculate the overall ride completion rate.
select round(
sum(case when booking_status="Completed" then 1 else 0 end)*100/count(distinct booking_id),2) as ride_completeion_rate
from uber;


-- Q5. Find the total number of bookings for each vehicle type.
select vehicle_type,
count(distinct booking_id) as total_number_of_booking
from uber
group by vehicle_type
order by total_number_of_booking desc;


-- 2. TIME-BASED DEMAND ANALYSIS

-- Q6. Find the number of bookings for each hour.
select hour,
count(distinct booking_id) as total_number_of_booking
from uber
group by hour
order by total_number_of_booking desc;

-- Q7. Identify the busiest day of the week.
select dayname(date) as day,
count(distinct booking_id) as total_number_of_booking
from uber
group by dayname(date)
order by total_number_of_booking desc;

-- Q8. Find the total number of bookings for each month.
select monthname(date) as month,
count(distinct booking_id) as total_number_of_booking
from uber
group by monthname(date) 
order by total_number_of_booking desc;

-- Q9. Compare the number of weekday and weekend bookings.
select
case when dayofweek(date) in (1,7) then 'weekend' else 'weekday' end as day_type,
count(distinct booking_id) as total_number_of_booking
from uber
group by day_type;


-- 3. LOCATION ANALYSIS

-- Q10. Find the top 10 most popular pickup locations.
select pickup_location,
count(distinct booking_id) as total_number_of_booking
from uber
group by pickup_location
order by total_number_of_booking desc
limit 10;

-- Q11. Find the top 10 most popular drop locations.
select drop_location,
count(distinct booking_id) as total_number_of_booking
from uber
group by drop_location
order by total_number_of_booking desc
limit 10;


-- 4. CANCELLATION ANALYSIS

-- Q12. Calculate the overall ride cancellation rate.
select round(
sum(case when booking_status in ("Cancelled by Driver","Cancelled by Customer") then 1 else 0 end)*100/count(distinct booking_id),2) as ride_cancellation_rate
from uber;

-- Q13. Compare customer cancellations and driver cancellations.
select booking_status,
count(distinct booking_id) as total_number_of_booking
from uber
where booking_status in ("Cancelled by Driver","Cancelled by Customer")
group by booking_status;

-- Q14. Find the cancellation rate for each vehicle type.
select vehicle_type,
count(distinct booking_id) as total_number_of_booking,
round(sum(case when booking_status in ("Cancelled by Driver","Cancelled by Customer") then 1 else 0 end),2) as cancelled_booking,
round(sum(case when booking_status in ("Cancelled by Driver","Cancelled by Customer") then 1 else 0 end),2)*100/count(distinct booking_id) as vehicle_cancellation_rate
from uber
group by vehicle_type
order by vehicle_cancellation_rate desc;


-- 5. VEHICLE PERFORMANCE ANALYSIS

-- Q15. Calculate the average ride distance for each vehicle type
--      using completed rides only.
select vehicle_type,
round(avg(ride_distance),2) as Avg_ride_distance
from uber
where booking_status="Completed"
group by vehicle_type
order by Avg_ride_distance desc;

-- Q16. Calculate the average VTAT and CTAT for each vehicle type.
select vehicle_type,
round(avg(avg_vtat),2) as Avg_vtat,
round(avg(avg_ctat),2) as Avg_ctat
from uber
group by vehicle_type;


-- 6. REVENUE ANALYSIS

-- Q17. Calculate the total revenue from completed rides.
select sum(booking_value) as Total_revenue
from uber
where booking_status = "Completed";

-- Q18. Calculate the average booking value of completed rides.
select round(avg(booking_value),2) as Total_revenue
from uber
where booking_status = "Completed";

-- Q19. Identify the vehicle type generating the highest revenue.
select vehicle_type,
sum(booking_value) as Total_revenue
from uber
group by vehicle_type
order by Total_revenue desc
limit 1;


-- 7. CUSTOMER ANALYSIS

-- Q20. Find the total number of unique customers and repeat customers.
select count(*) as Unique_customers,
sum(case when booking_count>1 then 1 else 0 end) as repeated_customers,
sum(case when booking_count=1 then 1 else 0 end) as one_time__customers
from (select customer_id,
count(distinct booking_id) as booking_count
from uber
group by customer_id) as temp;

