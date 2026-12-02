--ЗАДАНИЕ 1: ПРИВЕДЕНИЕ К ПЕРВОЙ НОРМАЛЬНОЙ ФОРМЕ (1НФ)
-- CREATE TABLE Projects (
--     project_id INT PRIMARY KEY,
--     project_name VARCHAR(255),
--     team_members VARCHAR(1000) -- Пример: 'Алексеев, Борисов, Васильева'
-- );
-- Изначальная структура нарушает 1НФ потому что team_members имеет в себе 3 фамилии в одной ячейке. а в правиля должно быть одно значение.
CREATE TABLE Projects(
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL
);
CREATE TABLE Employees(
    employee_id SERIAL PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL
);
CREATE TABLE Team_members(
    project_id INT REFERENCES Projects(project_id),
    employee_id INT REFERENCES Employees(employee_id),
    PRIMARY KEY (project_id, employee_id)
);


--ЗАДАНИЕ 2:ПРИВЕДЕНИЕ КО ВТОРОЙ НОРМАЛЬНОЙ ФОРМЕ(2НФ)
-- CREATE TABLE EquipmentRentals (
--     client_id INT,
--     equipment_id INT,
--     client_name VARCHAR(255),    -- Имя клиента
--     client_email VARCHAR(255),   -- Email клиента
--     equipment_name VARCHAR(255), -- Название оборудования
--     rental_date DATE,            -- Дата аренды
--     PRIMARY KEY (client_id, equipment_id)
-- );
--В исходной таблице нарушена 2НФ, потому что client_name и client_email зависят только от client_id, а equipment_name — только от equipment_id.

CREATE TABLE Clients(
    client_id SERIAL PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL
);

CREATE TABLE Equipments(
    equipment_id SERIAL PRIMARY KEY,
    equipment_name VARCHAR(100) NOT NULL
);

CREATE TABLE Rentals(
    rental_id SERIAL PRIMARY KEY,
    client_id INT REFERENCES Clients(client_id),
    equipment_id INT REFERENCES Equipments(equipment_id),
    rental_date DATE NOT NULL,
    UNIQUE (client_id,equipment_id)
);



--Задание 3 (со звездочкой): Комплексная нормализация

-- CREATE TABLE StudentGrades (
--     student_id INT,
--     course_id INT,
--     student_name VARCHAR(255),
--     course_professor VARCHAR(255),
--     assignments_and_grades TEXT, -- Пример содержимого: '{"Quiz 1": 85, "Midterm": 92, "Essay": 88}'
--     PRIMARY KEY (student_id, course_id)
-- );
--Изначальная таблица нарушает 1НФ, потому что в assignments_and_grades хранится несколько оценок в одной ячейке.
--full_name и course_professor нарушали 2НФ, потому что зависели только от части составного ключа.

CREATE TABLE Students (
    student_id SERIAL PRIMARY KEY,
    full_name VARCHAR (100) NOT NULL
);

CREATE TABLE Courses(
    course_id SERIAL PRIMARY KEY,
    course_professor VARCHAR(255),
);

CREATE TABLE Assessments(
    student_id INT REFERENCES Students(student_id),
    course_id INT REFERENCES Courses(course_id),
    assignment_name VARCHAR(255) NOT NULL,
    grades INT NOT NULL,
    PRIMARY KEY (student_id, course_id, assignment_name)
);



