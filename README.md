# EventHive — Database Design & SQL Queries

## Project Overview

A PostgreSQL-based database has been developed to support EventHive, an event management system.

Users can book tickets for events and also organise their own events. The database stores information about users, events, bookings, ticket sales, and revenue generated from ticket bookings.

This project focuses on designing a relational database, defining entities and relationships, applying appropriate database constraints, and writing PostgreSQL queries.

## Design Considerations

### Database

Three tables form part of the database – `users`, `events`, and `bookings`.

### Design

**Email**

Each person has their own unique email address.

**Attendee and/or organiser**

Users can act as attendees and/or event organisers.

**Events are organised by one person**

Each event is organised by one user – the event organiser.

**Minimum number of places**

An event must have more than 0 places.

**All places available**

New events have all of their places available.

**Places**

The number of available places cannot be less than zero or exceed the total number of places for an event.

**Prices**

Ticket prices cannot be negative.

**At least one ticket**

A booking must always reserve at least one ticket.

**Confirmed and cancelled**

Bookings can only be confirmed or cancelled. Cancelled bookings are stored in the bookings table but are excluded from ticket sales and revenue calculations.

**Self-bookings**

Users cannot book their own events.

**Total cost**

The total cost of a booking is equal to the number of tickets booked multiplied by the ticket price at the time of booking.

**Price**

The ticket price is also recorded for each booking at the time the booking is made.

**Automatically populated**

All tables have fields that are automatically populated to show when each record was created and last updated.

## Table Details

### 1. Users Table

Stores information about users who can book tickets or organise events.

| Column        | Data Type    | Description                                          |
| ------------- | ------------ | ---------------------------------------------------- |
| id            | BIGINT       | Primary key, auto-generated                          |
| name          | VARCHAR(100) | User's name                                          |
| email         | VARCHAR(255) | Unique email address                                 |
| password_hash | VARCHAR(255) | Hashed password                                      |
| role          | VARCHAR(20)  | User role: attendee or organizer (default: attendee) |
| created_at    | TIMESTAMPTZ  | Record creation timestamp                            |
| updated_at    | TIMESTAMPTZ  | Last update timestamp                                |

### 2. Events Table

Stores information about events organised by users.

| Column          | Data Type     | Description                           |
| --------------- | ------------- | ------------------------------------- |
| id              | BIGINT        | Primary key, auto-generated           |
| title           | VARCHAR(255)  | Event title                           |
| description     | TEXT          | Event description                     |
| category        | VARCHAR(100)  | Event category                        |
| event_date      | TIMESTAMPTZ   | Event date and time                   |
| location        | VARCHAR(255)  | Event location                        |
| total_seats     | INTEGER       | Total event capacity (greater than 0) |
| available_seats | INTEGER       | Number of available seats             |
| price           | NUMERIC(10,2) | Price per ticket (cannot be negative) |
| organizer_id    | BIGINT        | Foreign key referencing users(id)     |
| created_at      | TIMESTAMPTZ   | Record creation timestamp             |
| updated_at      | TIMESTAMPTZ   | Last update timestamp                 |

### 3. Bookings Table

Stores ticket booking information for events.

| Column         | Data Type     | Description                                                 |
| -------------- | ------------- | ----------------------------------------------------------- |
| id             | BIGINT        | Primary key, auto-generated                                 |
| event_id       | BIGINT        | Foreign key referencing events(id)                          |
| attendee_id    | BIGINT        | Foreign key referencing users(id)                           |
| tickets_booked | INTEGER       | Number of tickets booked (minimum 1)                        |
| total_price    | NUMERIC(10,2) | Total booking price                                         |
| status         | VARCHAR(20)   | Booking status: confirmed or cancelled (default: confirmed) |
| created_at     | TIMESTAMPTZ   | Record creation timestamp                                   |
| updated_at     | TIMESTAMPTZ   | Last update timestamp                                       |

## Table Relationships

The database contains the following relationships:

1. **Users and Events (One-to-Many):** One user can organise multiple events, but each event belongs to only one organiser.

2. **Users and Bookings (One-to-Many):** One user can make multiple bookings, but each booking belongs to one user.

3. **Events and Bookings (One-to-Many):** One event can have multiple bookings, but each booking belongs to one event.

4. **Users and Events (Many-to-Many):** Users can attend multiple events, and each event can have multiple attendees. This relationship is established through the `bookings` table.

### Foreign Key Relationships

- `events.organizer_id` references `users.id`.
- `bookings.attendee_id` references `users.id`.
- `bookings.event_id` references `events.id`.

## Entity Relationship Diagram (ERD)

An ERD shows the design of the EventHive database together with three tables, key fields, primary and foreign keys and links between tables.

**ERD Link:** [EventHive Database Design](https://drawsql.app/teams/shantokarmoker8/diagrams/eventhive)

## Query Explanations

### Query 1: Booking History

The query below combines the data from three tables – bookings, users and events – and returns information relating to each booking, including user details, event details, number of tickets and cost. Both confirmed and cancelled bookings are included. Bookings are listed in ascending order of booking ID.

### Query 2: Unbooked Events

This finds events with no booking records. Event details (ID, title and category) are shown and ordered by event ID. Events with any booking records, including cancelled bookings, are excluded as they still contain booking history.

### Query 3: Available Tech Events

This query selects upcoming tech events which still have spaces available, starting from 1 February 2027 at 09:00 (+06:00). Events are then sorted by event date and event ID in ascending order, following the application of appropriate WHERE criteria.

### Query 4: Ticket Sales and Revenue

This query provides information relating to confirmed bookings, number of tickets sold and money raised for each event. Only events with more than 2 confirmed bookings are returned using INNER JOIN, WHERE, GROUP BY, COUNT, SUM and HAVING. Information is sorted in descending order by money raised and then in ascending order by event ID.

## Viva Video Links

1. **Primary Key:** [Watch Video 1](https://drive.google.com/file/d/1FyrMURv6VYb6MxpVenHK8xc0-uesgtUJ/view?usp=sharing)
2. **Foreign Key:** [Watch Video 2](https://drive.google.com/file/d/1UxIgYHWj9sbcanPl9spDoES1N_zP8_5S/view?usp=drive_link)
3. **WHERE vs HAVING:** [Watch Video 3](https://drive.google.com/file/d/1Z4OQVWMPMGVTUIHlbfGhwdQn96E0snpI/view?usp=drive_link)
4. **INNER JOIN vs LEFT JOIN:** [Watch Video 4](https://drive.google.com/file/d/1dp2GFFKwaMyZnO_bx8JvjhCLuuZpyAtO/view?usp=drive_link)

## Conclusion

This project describes how to design and implement a database utilising PostgreSQL. It also defines database tables and links between them together with SQL statements to access data relating to bookings, events and both ticket and money information.
