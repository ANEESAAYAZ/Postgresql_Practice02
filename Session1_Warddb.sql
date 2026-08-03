
--Insert Query
INSERT INTO panchayath("panchayath_number", "panchayath_name", "president", "contact_number")VALUES(1, 'Panoor', 'Arun', '9999999999');

SELECT *
FROM information_schema.columns
WHERE table_name = 'panchayath';

SELECT * FROM panchayath;

INSERT INTO panchayath(panchayath_number, panchayath_name, president, contact_number)VALUES (2, 'Paniannoor', 'Varun', '8888888888');
INSERT INTO panchayath(panchayath_number, panchayath_name, president, contact_number)VALUES (3, 'Koothuparamba', 'Arjun', '7777777777');
INSERT INTO panchayath(panchayath_number, panchayath_name, president, contact_number)VALUES (4, 'Kannur', 'Ali', '6666666666');
INSERT INTO panchayath(panchayath_number, panchayath_name, president, contact_number)VALUES (5, 'Thalassery', 'Rahul', '9555555555');
INSERT INTO panchayath(panchayath_number, panchayath_name, president, contact_number)VALUES (6, 'Mattannur', 'Shihab', '9444444444');
INSERT INTO panchayath(panchayath_number, panchayath_name, president, contact_number)VALUES (7, 'Iritty', 'Nikhil', '9333333333');
INSERT INTO panchayath(panchayath_number, panchayath_name, president, contact_number)VALUES (8, 'Peravoor', 'Sajith', '9222222222');
INSERT INTO panchayath(panchayath_number, panchayath_name, president, contact_number)VALUES (9, 'Payyannur', 'Ameen', '9111111111');
INSERT INTO panchayath(panchayath_number, panchayath_name, president, contact_number)VALUES (10, 'Taliparamba', 'Suresh', '9000000000');


-- View Ward Table Structure
SELECT *
FROM information_schema.columns
WHERE table_name = 'ward';

-- Insert Sample Ward Data
INSERT INTO ward (ward_no, ward_name, member_name, member_contact_number)
VALUES (1, 'Central Ward', 'Rahul', '9876543210');

INSERT INTO ward (ward_no, ward_name, member_name, member_contact_number)
VALUES (2, 'North Ward', 'Anjali', '9876543211');

INSERT INTO ward (ward_no, ward_name, member_name, member_contact_number)
VALUES (3, 'South Ward', 'Arjun', '9876543212');

INSERT INTO ward (ward_no, ward_name, member_name, member_contact_number)
VALUES (4, 'East Ward', 'Sneha', '9876543213');

INSERT INTO ward (ward_no, ward_name, member_name, member_contact_number)
VALUES (5, 'West Ward', 'Nikhil', '9876543214');

-- Display Ward Data
SELECT * FROM ward;

-- Add Foreign Key Column
ALTER TABLE ward
ADD COLUMN panchayath_no BIGINT;

-- Create Foreign Key Relationship
ALTER TABLE ward
ADD CONSTRAINT fk_ward_panchayath_no
FOREIGN KEY (panchayath_no)
REFERENCES panchayath(panchayath_number);

-- Update Panchayath Numbers
UPDATE ward
SET panchayath_no = 3
WHERE ward_no = 1;

UPDATE ward
SET panchayath_no = 1
WHERE ward_no IN (2, 3);

UPDATE ward
SET panchayath_no = 2
WHERE ward_no IN (4, 5);

-- Verify Updates
SELECT * FROM ward;

-- Delete Existing Record
DELETE FROM ward
WHERE ward_no = 5;

-- Insert Additional Ward Records
INSERT INTO ward (ward_no, ward_name, member_name, member_contact_number, panchayath_no)
VALUES (5, 'West Ward', 'Nikhil', '9876543214', 2);

INSERT INTO ward (ward_no, ward_name, member_name, member_contact_number, panchayath_no)
VALUES (6, 'Hill View', 'Amina', '9876543215', 5);

INSERT INTO ward (ward_no, ward_name, member_name, member_contact_number, panchayath_no)
VALUES (7, 'Lake View', 'Shyam', '9876543216', 4);

INSERT INTO ward (ward_no, ward_name, member_name, member_contact_number, panchayath_no)
VALUES (8, 'Green Park', 'Fathima', '9876543217', 4);

INSERT INTO ward (ward_no, ward_name, member_name, member_contact_number, panchayath_no)
VALUES (9, 'Market Ward', 'Joseph', '9876543218', 5);

INSERT INTO ward (ward_no, ward_name, member_name, member_contact_number, panchayath_no)
VALUES (10, 'Riverside Ward', 'Meera', '9876543219', 2);

-- Display Final Ward Data
SELECT * FROM ward;

