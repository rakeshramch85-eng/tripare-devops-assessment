-- Insert 100 Hotel Bookings

INSERT INTO hotel_bookings (
    org_id,
    hotel_id,
    city,
    checkin_date,
    checkout_date,
    amount,
    status,
    created_at
)

SELECT

gen_random_uuid(),

'HTL-' || (1000 + gs),

(
ARRAY[
'delhi',
'mumbai',
'bangalore',
'hyderabad',
'kolkata',
'chennai'
]
)[((gs % 6)+1)],

CURRENT_DATE + (gs % 10),

CURRENT_DATE + (gs % 10) + 2,

(1000 + gs * 150)::numeric,

(
ARRAY[
'CONFIRMED',
'CANCELLED',
'PENDING',
'COMPLETED'
]
)[((gs % 4)+1)],

NOW() - ((gs % 30) || ' days')::interval

FROM generate_series(1,100) gs;



-- Insert Booking Events

INSERT INTO booking_events (
booking_id,
event_type,
payload,
created_at
)

SELECT

id,

'BOOKING_CREATED',

jsonb_build_object(
'source','web',
'status',status
),

created_at

FROM hotel_bookings

LIMIT 50;