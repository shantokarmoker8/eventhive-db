--* ================[Query 1: Booking History]================


select
    b.id as booking_id,
    u.name as attendee_name,
    e.id as event_id,
    e.title as event_title,
    b.tickets_booked,
    b.total_price,
    b.status
from bookings as b
inner join users as u
    on b.attendee_id = u.id
inner join events as e
    on b.event_id = e.id
order by b.id asc;


-- query 2: events with no booking history
--* ================[Query 2: Events with No Booking History]================

select
    e.id as event_id,
    e.title,
    e.category
from events as e
where not exists (
    select 1
    from bookings as b
    where b.event_id = e.id
)
order by e.id asc;