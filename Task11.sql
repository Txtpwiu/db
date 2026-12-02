--Задание 1: Приведение к Третьей нормальной форме (3НФ)
-- CREATE TABLE Books (
--     book_id INT PRIMARY KEY,
--     title VARCHAR(255),
--     author_name VARCHAR(255),
--     publisher_id INT,
--     publisher_name VARCHAR(255),    -- Название издательства
--     publisher_city VARCHAR(100)     -- Город, в котором находится издательство
-- );
--Здесь publisher_name и publisher_city неключевые столбцы. Они зависят от другого неключевого столбца publisher_id. Значит, 3НФ нарушена.
CREATE TABLE Publishers(
    publisher_id SERIAL PRIMARY KEY,
    publisher_name VARCHAR(255) NOT NULL,
    publisher_city VARCHAR(100) NOT NULL
);


CREATE TABLE Books(
    book_id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    author_name VARCHAR(255) NOT NULL,
    publisher_id INT REFERENCES Publishers(publisher_id)
);





--Задание 2: Приведение к Третьей нормальной форме (3НФ)
-- CREATE TABLE RaceResults (
--     race_id INT,
--     driver_id INT,
--     car_model VARCHAR(100),      -- Модель автомобиля
--     car_manufacturer VARCHAR(100), -- Производитель автомобиля
--     finish_time TIME,
--     PRIMARY KEY (race_id, driver_id)
-- );
--3НФ нарушена потому что, car_model и car_manufacturer — оба неключевые столбцы. Производитель зависит от другого неключевого столбца  модели.


CREATE TABLE Car_models(
    car_model_id SERIAL PRIMARY KEY,
    car_model VARCHAR(100),
    car_manufacturer VARCHAR(100)
);
CREATE TABLE Races(
    race_id INT NOT NULL,
    driver_id INT NOT NULL,
    car_model_id INT NOT NULL REFERENCES Car_models(car_model_id),
    finish_time TIME,
    PRIMARY KEY (race_id, driver_id)
);




--Задание 3 (со звездочкой): Приведение к Нормальной форме Бойса-Кодда (НФБК)
-- CREATE TABLE RoomBookings (
--     booking_time DATETIME,
--     room_name VARCHAR(100),
--     event_name VARCHAR(255),
--     event_type VARCHAR(50)
-- );
--Правило нарушено так как  здесь event_type определяет room_name, но сам не является ключом


CREATE TABLE Eventss(
    event_id SERIAL PRIMARY KEY,
    event_name VARCHAR(255) NOT NULL,
    event_type VARCHAR(50) NOT NULL
);


CREATE TABLE Type_events(
    event_type VARCHAR(50) PRIMARY KEY,
    room_name VARCHAR(100) NOT NULL
);


CREATE TABLE Bookings(
    event_id INT REFERENCES Eventss(event_id),
    room_name VARCHAR(100) NOT NULL,
    PRIMARY KEY (booking_time,room_name)
);

