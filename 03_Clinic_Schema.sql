CREATE TABLE clinics (
    cid VARCHAR(50),
    clinic_name VARCHAR(100),
    city VARCHAR(50),
    state VARCHAR(50),
    country VARCHAR(50)
);

CREATE TABLE customer (
    uid VARCHAR(50),
    name VARCHAR(100),
    mobile VARCHAR(20)
);

CREATE TABLE clinic_sales (
    oid VARCHAR(50),
    uid VARCHAR(50),
    cid VARCHAR(50),
    amount INT,
    datetime DATETIME,
    sales_channel VARCHAR(50)
);

CREATE TABLE expenses (
    eid VARCHAR(50),
    cid VARCHAR(50),
    description VARCHAR(100),
    amount INT,
    datetime DATETIME
);

-- SAMPLE DATA
INSERT INTO clinics VALUES
('C1','Clinic A','Pune','MH','India'),
('C2','Clinic B','Mumbai','MH','India');

INSERT INTO clinic_sales VALUES
('O1','U1','C1',2000,'2021-09-10','Online'),
('O2','U2','C1',3000,'2021-09-15','Offline'),
('O3','U1','C2',5000,'2021-09-20','Online');

INSERT INTO expenses VALUES
('E1','C1','Supplies',1000,'2021-09-11'),
('E2','C2','Rent',2000,'2021-09-21');