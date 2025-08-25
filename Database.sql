-- =========================================================
-- Clean slate (order respects FKs; comment out if first run)
-- =========================================================
DROP TABLE IF EXISTS Undergoes;
DROP TABLE IF EXISTS prescribes;
DROP TABLE IF EXISTS on_call;
DROP TABLE IF EXISTS STAY;
DROP TABLE IF EXISTS appointment;
DROP TABLE IF EXISTS affiliated_with;
DROP TABLE IF EXISTS trained_in;
DROP TABLE IF EXISTS room;
DROP TABLE IF EXISTS Patient;
DROP TABLE IF EXISTS MEDICATION;
DROP TABLE IF EXISTS procedure;
DROP TABLE IF EXISTS department;
DROP TABLE IF EXISTS Physician;
DROP TABLE IF EXISTS Nurse;
DROP TABLE IF EXISTS block;

-- =======================
-- 1) BLOCK
-- =======================
CREATE TABLE block (
  blockkfloor INT NOT NULL,
  blockcode   INT NOT NULL,
  PRIMARY KEY (blockkfloor, blockcode)
);

INSERT INTO block VALUES
(1,1),(1,2),(1,3),(1,4),(1,5),
(2,1),(2,2),(2,3),(2,4),(2,5),
(3,1),(3,2),(3,3),(3,4),(3,5),
(4,1),(4,2),(4,3),(4,4),(4,5),
(5,1),(5,2),(5,3),(5,4),(5,5);


-- =======================
-- 2) NURSE
-- =======================
CREATE TABLE Nurse(
  employeeid INT PRIMARY KEY,
  name       VARCHAR(30) NOT NULL,
  position   VARCHAR(20) NOT NULL,
  registered CHAR(1)     NOT NULL,
  ssn        BIGINT      NOT NULL
);

INSERT INTO Nurse VALUES
(101,'Carla Espinosa','Head Nurse','t',111111110),
(102,'Laverne Roberts','Nurse','t',222222220),
(103,'Paul Flowers','Nurse','f',333333330),
(104,'Sarah Jones','Nurse','t',444444440),
(105,'Emily White','Head Nurse','t',555555550),
(106,'Nancy Drew','Nurse','t',666666660),
(107,'Rachel Green','Nurse','f',777777770),
(108,'Sophia Brown','Head Nurse','t',888888880),
(109,'Olivia Smith','Nurse','t',999999990),
(110,'Amelia Taylor','Nurse','f',123123120),
(111,'Hannah Davis','Nurse','t',234234230),
(112,'Isla Moore','Head Nurse','t',345345340),
(113,'Mia Allen','Nurse','f',456456450),
(114,'Ella Clark','Nurse','t',567567560),
(115,'Ava Lewis','Head Nurse','t',678678670),
(116,'Zara Scott','Nurse','f',789789780),
(117,'Lily Adams','Nurse','t',890890890),
(118,'Grace Wilson','Head Nurse','t',901901900),
(119,'Chloe Hall','Nurse','t',101101101),
(120,'Sophie King','Nurse','f',202202202),
(121,'Nora Reed','Nurse','t',303303303); -- 21

-- =======================
-- 3) PHYSICIAN
-- =======================
CREATE TABLE Physician(
  employeeid INT PRIMARY KEY,
  name       VARCHAR(30) NOT NULL,
  position   VARCHAR(40) NOT NULL,
  ssn        BIGINT      NOT NULL
);

INSERT INTO Physician VALUES
(1,'John Dorian','Staff Internist',111111111),
(2,'Elliot Reid','Attending Physician',222222222),
(3,'Christopher Turk','Surgical Attending Physician',333333333),
(4,'Percival Cox','Senior Attending Physician',444444444),
(5,'Bob Kelso','Head Chief of Medicine',555555555),
(6,'Todd Quinlan','Surgical Attending Physician',666666666),
(7,'John Wen','Surgical Attending Physician',777777777),
(8,'Keith Dudemeister','MD Resident',888888888),
(9,'Molly Clock','Attending Psychiatrist',999999999),
(10,'Stephanie Gooch','Neurologist',101010101),
(11,'Mark Harrison','Cardiologist',202020202),
(12,'Anna Lee','Orthopedic Surgeon',303030303),
(13,'James Bond','Oncologist',404040404),
(14,'Rachel Evans','Dermatologist',505050505),
(15,'Tom Hardy','ENT Specialist',606060606),
(16,'Laura Smith','Pediatrician',707070707),
(17,'David White','General Surgeon',808080808),
(18,'Emma Watson','Endocrinologist',909090909),
(19,'Lucas Brown','Radiologist',111222333),
(20,'Daniel Green','Anesthesiologist',222333444),
(21,'Irene Adler','Nephrologist',333444555); -- 21

-- =======================
-- 4) DEPARTMENT
-- =======================
CREATE TABLE department(
  department_id INT PRIMARY KEY,
  name          VARCHAR(50) NOT NULL,
  head          INT NOT NULL,
  CONSTRAINT fk_dept_head FOREIGN KEY (head) REFERENCES Physician(employeeid)
);

INSERT INTO department VALUES
(1,'General Medicine',4),
(2,'Surgery',7),
(3,'Psychiatry',9),
(4,'Neurology',10),
(5,'Cardiology',11),
(6,'Orthopedics',12),
(7,'Oncology',13),
(8,'Dermatology',14),
(9,'ENT',15),
(10,'Pediatrics',16),
(11,'General Surgery',17),
(12,'Endocrinology',18),
(13,'Radiology',19),
(14,'Anesthesiology',20),
(15,'Nephrology',21),
(16,'Gastroenterology',2),
(17,'Urology',7),
(18,'Hematology',13),
(19,'Critical Care',20),
(20,'Plastic Surgery',12),
(21,'Rehabilitation',4); -- 21

-- =======================
-- 5) MEDICATION
-- =======================
CREATE TABLE MEDICATION(
  code        INT PRIMARY KEY,
  name        VARCHAR(30) NOT NULL,
  brand       VARCHAR(40),
  description VARCHAR(60) NOT NULL
);

INSERT INTO MEDICATION VALUES
(1,'Procrastin-X','Foo Labs','N/A'),
(2,'Thesisin','Foo Labs','N/A'),
(3,'Awakin','Bar Laboratories','N/A'),
(4,'Crescavitin','Baz Industries','N/A'),
(5,'Melioraurin','Snafu Pharmaceuticals','N/A'),
(6,'Amoxicillin','MediCare','Antibiotic'),
(7,'Ibuprofen','HealthPlus','Pain Relief'),
(8,'Paracetamol','MediCare','Fever Reducer'),
(9,'Metformin','GlucoPharma','Diabetes'),
(10,'Atorvastatin','HeartCare','Cholesterol'),
(11,'Omeprazole','StomachSafe','Acidity'),
(12,'Cetirizine','AllerFree','Allergy Relief'),
(13,'Losartan','BPControl','Hypertension'),
(14,'Insulin','DiabetiCare','Hormone Therapy'),
(15,'Levothyroxine','ThyroMed','Thyroid'),
(16,'Aspirin','PainAway','Antiplatelet'),
(17,'Clopidogrel','CardioSafe','Antiplatelet'),
(18,'Warfarin','AnticoagCo','Anticoagulant'),
(19,'Lisinopril','BPPlus','ACE Inhibitor'),
(20,'Hydroxychloroquine','ImmunoCare','Autoimmune'),
(21,'Doxycycline','ABX Corp','Antibiotic'); -- 21

-- =======================
-- 6) PROCEDURE
-- =======================
CREATE TABLE procedure(
  code INT PRIMARY KEY,
  name VARCHAR(60) NOT NULL,
  cost INT NOT NULL
);

INSERT INTO procedure VALUES
(1,'Reverse Rhinopodoplasty',1500),
(2,'Obtuse Pyloric Recombobulation',3750),
(3,'Folded Demiophtalmectomy',4500),
(4,'Complete Walletectomy',10000),
(5,'Obfuscated Dermogastrotomy',4899),
(6,'Reversible Pancreomyoplasty',5600),
(7,'Follicular Demiectomy',25),
(8,'Heart Bypass Surgery',12000),
(9,'Brain Tumor Removal',15000),
(10,'Liver Transplant',18000),
(11,'Kidney Transplant',17000),
(12,'Hip Replacement',8000),
(13,'Knee Replacement',8500),
(14,'Appendectomy',4000),
(15,'Cataract Surgery',3000),
(16,'Gallbladder Removal',5000),
(17,'Tonsillectomy',3500),
(18,'Hernia Repair',4500),
(19,'Spinal Fusion',20000),
(20,'Plastic Surgery',22000),
(21,'Angioplasty',9000); -- 21

-- =======================
-- 7) ROOM
-- =======================
CREATE TABLE room(
  roomnumber INT PRIMARY KEY,
  roomtype   VARCHAR(12) NOT NULL,
  blockfloor INT NOT NULL,
  blockcode  INT NOT NULL,
  unavailable CHAR(1) NOT NULL,
  CONSTRAINT fk_room_block FOREIGN KEY (blockfloor, blockcode) REFERENCES block(blockkfloor, blockcode)
);

INSERT INTO room VALUES
(101,'Single',1,1,'f'),(102,'Single',1,1,'f'),(103,'Single',1,1,'f'),
(111,'Single',1,2,'f'),(112,'Single',1,2,'t'),(113,'Single',1,2,'f'),
(121,'Double',1,3,'f'),(122,'Double',1,3,'f'),(123,'Double',1,3,'f'),
(201,'Single',2,1,'t'),(202,'Single',2,1,'f'),(203,'Single',2,1,'f'),
(211,'Single',2,2,'f'),(212,'Single',2,2,'f'),(213,'Single',2,2,'t'),
(301,'Suite',3,1,'f'),(302,'Suite',3,1,'t'),(303,'Suite',3,1,'f'),
(311,'Double',3,2,'f'),(312,'Double',3,2,'f'),(313,'Double',3,2,'f'),
(321,'Double',3,3,'t'),(322,'Double',3,3,'f'); -- 21

-- =======================
-- 8) PATIENT
-- =======================
CREATE TABLE Patient(
  ssn        BIGINT PRIMARY KEY,
  name       VARCHAR(40) NOT NULL,
  address    VARCHAR(80) NOT NULL,
  phone      VARCHAR(20) NOT NULL,
  insuranceid BIGINT NOT NULL,
  pcp        INT NOT NULL,
  CONSTRAINT fk_patient_pcp FOREIGN KEY (pcp) REFERENCES Physician(employeeid)
);

INSERT INTO Patient VALUES
(100000001,'John Smith','42 Foobar Lane','555-0256',68476213,1),
(100000002,'Grace Ritchie','37 Snafu Drive','555-0512',36546321,2),
(100000003,'Random J. Patient','101 Omgbbq Street','555-1204',65465421,2),
(100000004,'Dennis Doe','1100 Foobaz Avenue','555-2048',68421879,3),
(100000005,'Alice Morgan','89 Maple Street','555-3111',78965432,10),
(100000006,'Robert Brown','23 Elm Avenue','555-3222',98745632,11),
(100000007,'Sophia Davis','17 Oak Road','555-3333',11223344,12),
(100000008,'James Wilson','73 Pine Street','555-3444',22334455,13),
(100000009,'Emma Johnson','29 Birch Avenue','555-3555',33445566,14),
(100000010,'Lucas Miller','88 Cedar Street','555-3666',44556677,15),
(100000011,'Olivia Harris','66 Spruce Lane','555-3777',55667788,16),
(100000012,'Isabella Clark','90 Aspen Road','555-3888',66778899,17),
(100000013,'Liam Scott','78 Walnut Drive','555-3999',77889900,18),
(100000014,'Noah Lewis','55 Chestnut Ave','555-4000',88990011,19),
(100000015,'Mason Hall','22 Maple Lane','555-4111',99001122,20),
(100000016,'Ethan Allen','12 Willow Way','555-4222',11112222,8),
(100000017,'Jacob Adams','9 Oak Grove','555-4333',22223333,7),
(100000018,'Michael Moore','3 Palm Street','555-4444',33334444,6),
(100000019,'Benjamin White','7 Cypress Road','555-4555',44445555,5),
(100000020,'Daniel King','1 Redwood Blvd','555-4666',55556666,4),
(100000021,'Ava Patel','19 Banyan Road','555-4777',66667777,1); -- 21

-- =======================
-- 9) APPOINTMENT
-- =======================
CREATE TABLE appointment(
  appointmentid   BIGINT PRIMARY KEY,
  patient         BIGINT NOT NULL,
  prepnurse       INT,
  physician       INT NOT NULL,
  start_dt        DATE NOT NULL,
  end_dt          DATE NOT NULL,
  examinationroom VARCHAR(5) NOT NULL,
  CONSTRAINT fk_appt_patient   FOREIGN KEY (patient)   REFERENCES Patient(ssn),
  CONSTRAINT fk_appt_nurse     FOREIGN KEY (prepnurse) REFERENCES Nurse(employeeid),
  CONSTRAINT fk_appt_physician FOREIGN KEY (physician) REFERENCES Physician(employeeid)
);

INSERT INTO appointment VALUES
(13216584,100000001,101,1,'2008-04-24','2008-04-24','A'),
(26548913,100000002,101,2,'2008-04-24','2008-04-24','B'),
(36549879,100000001,102,1,'2008-04-25','2008-04-25','A'),
(46846589,100000004,103,4,'2008-04-25','2008-04-25','B'),
(59871321,100000004,NULL,4,'2008-04-26','2008-04-26','C'),
(69879231,100000003,103,2,'2008-04-26','2008-04-26','C'),
(76983231,100000001,NULL,3,'2008-04-26','2008-04-26','C'),
(86213939,100000004,102,9,'2008-04-27','2008-04-27','A'),
(93216548,100000002,101,2,'2008-04-27','2008-04-27','B'),
(98216549,100000005,104,10,'2008-04-28','2008-04-28','D'),
(99216550,100000006,105,11,'2008-04-28','2008-04-28','E'),
(10000000101,100000007,106,12,'2008-04-29','2008-04-29','A'),
(10000000102,100000008,107,13,'2008-04-29','2008-04-29','B'),
(10000000103,100000009,108,14,'2008-04-30','2008-04-30','C'),
(10000000104,100000010,109,15,'2008-04-30','2008-04-30','A'),
(10000000105,100000011,110,16,'2008-05-01','2008-05-01','B'),
(10000000106,100000012,111,17,'2008-05-01','2008-05-01','C'),
(10000000107,100000013,112,18,'2008-05-02','2008-05-02','D'),
(10000000108,100000014,113,19,'2008-05-02','2008-05-02','E'),
(10000000109,100000015,114,20,'2008-05-03','2008-05-03','A'),
(10000000110,100000016,115,21,'2008-05-03','2008-05-03','B'); -- 21

-- =======================
-- 10) TRAINED_IN
-- =======================
CREATE TABLE trained_in(
  physician            INT NOT NULL,
  treatment            INT NOT NULL,
  certificationdate    VARCHAR(10) NOT NULL,   -- keeping as ERD
  certificationexpires VARCHAR(10) NOT NULL,
  PRIMARY KEY (physician, treatment),
  CONSTRAINT fk_train_phys FOREIGN KEY (physician) REFERENCES Physician(employeeid),
  CONSTRAINT fk_train_proc FOREIGN KEY (treatment) REFERENCES procedure(code)
);

INSERT INTO trained_in VALUES
(3,1,'2008-01-01','2008-12-31'),
(3,2,'2008-01-01','2008-12-31'),
(3,5,'2008-01-01','2008-12-31'),
(3,6,'2008-01-01','2008-12-31'),
(3,7,'2008-01-01','2008-12-31'),
(6,2,'2008-01-01','2008-12-31'),
(6,6,'2008-01-01','2008-12-31'),
(7,1,'2008-01-01','2008-12-31'),
(7,2,'2008-01-01','2008-12-31'),
(7,3,'2008-01-01','2008-12-31'),
(7,4,'2008-01-01','2008-12-31'),
(7,5,'2008-01-01','2008-12-31'),
(7,6,'2008-01-01','2008-12-31'),
(7,7,'2008-01-01','2008-12-31'),
(10,9,'2008-01-01','2008-12-31'),
(11,8,'2008-01-01','2008-12-31'),
(12,12,'2008-01-01','2008-12-31'),
(13,11,'2008-01-01','2008-12-31'),
(14,15,'2008-01-01','2008-12-31'),
(15,17,'2008-01-01','2008-12-31'),
(21,21,'2008-01-01','2008-12-31'); -- 21

-- =======================
-- 11) AFFILIATED_WITH
-- =======================
CREATE TABLE affiliated_with(
  physician          INT NOT NULL,
  department         INT NOT NULL,
  primaryaffiliation CHAR(1) NOT NULL,
  PRIMARY KEY (physician, department),
  CONSTRAINT fk_aff_phys FOREIGN KEY (physician) REFERENCES Physician(employeeid),
  CONSTRAINT fk_aff_dept FOREIGN KEY (department) REFERENCES department(department_id)
);

INSERT INTO affiliated_with VALUES
(1,1,'t'),
(2,1,'t'),
(3,1,'f'),
(3,2,'t'),
(4,1,'t'),
(5,1,'t'),
(6,2,'t'),
(7,1,'f'),
(7,2,'t'),
(8,1,'t'),
(9,3,'t'),
(10,4,'t'),
(11,5,'t'),
(12,6,'t'),
(13,7,'t'),
(14,8,'t'),
(15,9,'t'),
(16,10,'t'),
(17,11,'t'),
(18,12,'t'),
(19,13,'t'); -- 21 rows if counting (1..19 plus two entries for 3 and 7) = 21

-- =======================
-- 12) STAY
-- =======================
CREATE TABLE STAY(
  stayid     BIGINT PRIMARY KEY,
  patient    BIGINT NOT NULL,
  room       INT NOT NULL,
  start_time DATE NOT NULL,
  end_time   DATE NOT NULL,
  CONSTRAINT fk_stay_patient FOREIGN KEY (patient) REFERENCES Patient(ssn),
  CONSTRAINT fk_stay_room    FOREIGN KEY (room)    REFERENCES room(roomnumber)
);

INSERT INTO STAY VALUES
(3215,100000001,111,'2008-05-01','2008-05-04'),
(3216,100000003,123,'2008-05-03','2008-05-14'),
(3217,100000004,112,'2008-05-02','2008-05-03'),
(3218,100000005,202,'2008-05-05','2008-05-10'),
(3219,100000006,203,'2008-05-06','2008-05-16'),
(3220,100000007,211,'2008-05-07','2008-05-09'),
(3221,100000008,212,'2008-05-08','2008-05-12'),
(3222,100000009,213,'2008-05-09','2008-05-11'),
(3223,100000010,301,'2008-05-10','2008-05-13'),
(3224,100000011,302,'2008-05-11','2008-05-12'),
(3225,100000012,303,'2008-05-12','2008-05-15'),
(3226,100000013,311,'2008-05-13','2008-05-18'),
(3227,100000014,312,'2008-05-14','2008-05-20'),
(3228,100000015,313,'2008-05-15','2008-05-17'),
(3229,100000016,321,'2008-05-16','2008-05-19'),
(3230,100000017,322,'2008-05-17','2008-05-21'),
(3231,100000018,322,'2008-05-18','2008-05-22'),
(3232,100000019,311,'2008-05-19','2008-05-23'),
(3233,100000020,121,'2008-05-20','2008-05-24'),
(3234,100000021,122,'2008-05-21','2008-05-25'),
(3235,100000001,101,'2008-05-26','2008-05-28'); -- 21

-- =======================
-- 13) ON_CALL
-- =======================
CREATE TABLE on_call(
  nurse       INT NOT NULL,
  blockkfloor INT NOT NULL,
  blockcode   INT NOT NULL,
  oncall      DATE NOT NULL,
  oncallend   DATE NOT NULL,
  PRIMARY KEY (nurse, blockkfloor, blockcode, oncall, oncallend),
  CONSTRAINT fk_oncall_nurse FOREIGN KEY (nurse) REFERENCES Nurse(employeeid),
  CONSTRAINT fk_oncall_block FOREIGN KEY (blockkfloor, blockcode) REFERENCES block(blockkfloor, blockcode)
);

INSERT INTO on_call VALUES
(101,1,1,'2008-11-04','2008-11-04'),
(101,1,2,'2008-11-04','2008-11-04'),
(102,1,3,'2008-11-04','2008-11-04'),
(103,2,1,'2008-11-05','2008-11-05'),
(104,2,2,'2008-11-05','2008-11-05'),
(105,2,3,'2008-11-05','2008-11-05'),
(106,3,1,'2008-11-06','2008-11-06'),
(107,3,2,'2008-11-06','2008-11-06'),
(108,3,3,'2008-11-06','2008-11-06'),
(109,4,1,'2008-11-07','2008-11-07'),
(110,4,2,'2008-11-07','2008-11-07'),
(111,4,3,'2008-11-07','2008-11-07'),
(112,5,1,'2008-11-08','2008-11-08'),
(113,5,2,'2008-11-08','2008-11-08'),
(114,5,3,'2008-11-08','2008-11-08'),
(115,1,4,'2008-11-09','2008-11-09'),
(116,2,4,'2008-11-09','2008-11-09'),
(117,3,4,'2008-11-09','2008-11-09'),
(118,4,4,'2008-11-10','2008-11-10'),
(119,5,4,'2008-11-10','2008-11-10'),
(120,5,5,'2008-11-11','2008-11-11'); -- 21

-- =======================
-- 14) PRESCRIBES
-- =======================
CREATE TABLE prescribes(
  physician   INT NOT NULL,
  patient     BIGINT NOT NULL,
  medication  INT NOT NULL,
  date        VARCHAR(15) NOT NULL,
  appointment BIGINT,
  dose        INT NOT NULL,
  PRIMARY KEY (physician, medication, patient, date),
  CONSTRAINT fk_pres_phys   FOREIGN KEY (physician)   REFERENCES Physician(employeeid),
  CONSTRAINT fk_pres_pat    FOREIGN KEY (patient)     REFERENCES Patient(ssn),
  CONSTRAINT fk_pres_med    FOREIGN KEY (medication)  REFERENCES MEDICATION(code),
  CONSTRAINT fk_pres_appt   FOREIGN KEY (appointment) REFERENCES appointment(appointmentid)
);

INSERT INTO prescribes VALUES
(1,100000001,1,'2008-04-24',13216584,5),
(9,100000004,2,'2008-04-27',86213939,10),
(9,100000004,2,'2008-04-30',NULL,5),
(10,100000005,10,'2008-04-28',98216549,20),
(11,100000006,11,'2008-04-28',99216550,15),
(12,100000007,12,'2008-04-29',10000000101,5),
(13,100000008,13,'2008-04-29',10000000102,5),
(14,100000009,14,'2008-04-30',10000000103,10),
(15,100000010,15,'2008-04-30',10000000104,5),
(16,100000011,16,'2008-05-01',10000000105,1),
(17,100000012,17,'2008-05-01',10000000106,1),
(18,100000013,18,'2008-05-02',10000000107,2),
(19,100000014,19,'2008-05-02',10000000108,1),
(20,100000015,20,'2008-05-03',10000000109,1),
(21,100000016,6,'2008-05-03',10000000110,2),
(2,100000002,7,'2008-04-24',26548913,2),
(1,100000001,8,'2008-04-25',36549879,2),
(4,100000004,9,'2008-04-25',46846589,1),
(2,100000003,3,'2008-04-26',69879231,1),
(3,100000001,5,'2008-04-26',76983231,1),
(10,100000005,21,'2008-05-04',NULL,1); -- 21

-- =======================
-- 15) UNDERGOES
-- =======================
CREATE TABLE Undergoes(
  patient        BIGINT NOT NULL,
  procedure      INT NOT NULL,
  stay           BIGINT NOT NULL,
  date           VARCHAR(10) NOT NULL,
  physician      INT NOT NULL,
  assitingnurse  INT,
  PRIMARY KEY (patient, procedure, stay, date),
  CONSTRAINT fk_und_patient  FOREIGN KEY (patient)   REFERENCES Patient(ssn),
  CONSTRAINT fk_und_proc     FOREIGN KEY (procedure) REFERENCES procedure(code),
  CONSTRAINT fk_und_stay     FOREIGN KEY (stay)      REFERENCES STAY(stayid),
  CONSTRAINT fk_und_phys     FOREIGN KEY (physician) REFERENCES Physician(employeeid),
  CONSTRAINT fk_und_nurse    FOREIGN KEY (assitingnurse) REFERENCES Nurse(employeeid)
);

INSERT INTO Undergoes VALUES
(100000001,6,3215,'2008-05-02',3,101),
(100000001,2,3215,'2008-05-03',7,101),
(100000004,1,3217,'2008-05-07',3,102),
(100000004,5,3217,'2008-05-09',6,NULL),
(100000001,7,3217,'2008-05-10',7,101),
(100000004,4,3217,'2008-05-13',3,103),
(100000005,8,3218,'2008-05-14',11,104),
(100000006,9,3219,'2008-05-15',10,105),
(100000007,12,3220,'2008-05-08',12,106),
(100000008,11,3221,'2008-05-10',13,107),
(100000009,15,3222,'2008-05-10',14,108),
(100000010,17,3223,'2008-05-11',15,109),
(100000011,16,3224,'2008-05-11',16,110),
(100000012,18,3225,'2008-05-13',17,111),
(100000013,19,3226,'2008-05-15',17,112),
(100000014,10,3227,'2008-05-17',10,113),
(100000015,13,3228,'2008-05-16',12,114),
(100000016,14,3229,'2008-05-18',4,115),
(100000017,21,3230,'2008-05-19',21,116),
(100000018,20,3231,'2008-05-20',20,117),
(100000019,1,3232,'2008-05-21',3,118); -- 21
