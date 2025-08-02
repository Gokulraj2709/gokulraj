CREATE TABLE Employee_2 (
    emp_id INT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    birth_date DATE NOT NULL,
    sex ENUM('M', 'F') NOT NULL,
    salary INT NOT NULL CHECK (salary > 0),
    super_id INT,
    branch_id INT NOT NULL,
    
    -- Self-referencing foreign key to supervisor (optional)
    FOREIGN KEY (super_id) REFERENCES Employee2(emp_id)
        ON DELETE SET NULL ON UPDATE CASCADE
);
INSERT INTO Employee_2 VALUES(100, 'David', 'Wallace', '1967-11-17', 'M', 250000, NULL, 1);
INSERT INTO Employee_2 VALUES(101, 'Jan', 'Levinson', '1961-05-11', 'F', 110000, 100, 1);
INSERT INTO Employee_2 VALUES(102, 'Michael', 'Scott', '1964-03-15', 'M', 75000, 100, 2);
INSERT INTO Employee_2 values(103, 'Angela', 'Martin', '1971-06-25', 'F', 63000, 102, 2);
INSERT INTO Employee_2 values(104, 'Kelly', 'Kapoor', '1980-02-05', 'F', 55000, 102, 2);
INSERT INTO Employee_2 values(105, 'Stanley', 'Hudson', '1958-02-19', 'M', 69000, 102, 2);
INSERT INTO Employee_2 values(106, 'Josh', 'Porter', '1969-09-05', 'M', 78000, 100, 3);
INSERT INTO Employee_2 values(107, 'Andy', 'Bernard', '1973-07-22', 'M', 65000, 106, 3);
INSERT INTO Employee_2 values(108, 'Jim', 'Halpert', '1978-10-01', 'M', 71000, 106, 3);
select * from employee_2;