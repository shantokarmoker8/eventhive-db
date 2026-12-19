# EventHive — Database Design & SQL Queries

## Project Overview

A PostgreSQL-based database has been developed to support EventHive, an event management system.

Users can book tickets for events and also organise their own events. The database stores information about users, events, bookings, ticket sales, and revenue generated from ticket bookings.

This project focuses on designing a relational database, defining entities and relationships, applying appropriate database constraints, and writing PostgreSQL queries.

## Design Considerations

### Database

Three tables form part of the database – `users`, `events`, and `bookings`.

### Design

- Each user has a unique email address.
- Users can either be attendees or event organisers.
- Each event is organised by one user (organiser).
- Event capacity must be greater than zero.
- The number of available seats cannot be negative or greater than the total number of seats.
- Ticket prices cannot be negative.
- A booking must reserve at least one ticket.
- Bookings may only have two statuses: confirmed or cancelled.
- Cancelled bookings are stored in the bookings table but are not included in ticket sales or revenue calculations.
- Booking records store the ticket price at the time of booking.
- All tables contain automatically populated fields to record when records were created and last updated.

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

This finds events with no bookings. Event details (ID, title and category) are shown and ordered by event ID. Events where bookings have been cancelled are excluded as they still contain booking data.

### Query 3: Available Tech Events

This query selects upcoming tech events which still have spaces available, starting from 1 February 2027 at 09:00 (+06:00). Events are then sorted by event date and event ID in ascending order, following the application of appropriate WHERE criteria.

### Query 4: Ticket Sales and Revenue

This query provides information relating to confirmed bookings, number of tickets sold and money raised for each event. Only events with more than 2 confirmed bookings are returned using INNER JOIN, WHERE, GROUP BY, COUNT, SUM and HAVING. Information is sorted in descending order by money raised and then in ascending order by event ID.

## Viva Video Link

**Viva Video:** [pending]

## Conclusion

This project describes how to design and implement a database utilising PostgreSQL. It also defines database tables and links between them together with SQL statements to access data relating to bookings, events and both ticket and money information.
