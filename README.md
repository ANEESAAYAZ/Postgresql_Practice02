# Postgresql_Practice02

# Ward Data Management Script

## Overview

This SQL script creates and manages sample data for the `ward` table in a PostgreSQL database. It demonstrates how to insert records, establish a foreign key relationship with the `panchayath` table, update existing records, delete records, and retrieve data.

## Features

- Inserts sample ward records.
- Adds a new foreign key column (`panchayath_no`).
- Creates a foreign key constraint between the `ward` and `panchayath` tables.
- Updates existing ward records with their corresponding panchayath numbers.
- Deletes and reinserts records to maintain data consistency.
- Displays the contents of the table for verification.

---

## Script Workflow

### 1. View Table Structure

Retrieves the metadata of the `ward` table to verify its columns.

```sql
SELECT *
FROM information_schema.columns
WHERE table_name = 'ward';
```

---

### 2. Insert Initial Ward Records

Inserts five sample ward records into the `ward` table.

| Ward No | Ward Name | Member Name |
|---------:|-----------|-------------|
| 1 | Central Ward | Rahul |
| 2 | North Ward | Anjali |
| 3 | South Ward | Arjun |
| 4 | East Ward | Sneha |
| 5 | West Ward | Nikhil |

---

### 3. Display Ward Data

Displays all records currently stored in the `ward` table.

```sql
SELECT * FROM ward;
```

---

### 4. Add Foreign Key Column

Adds a new column named `panchayath_no` to establish a relationship with the `panchayath` table.

```sql
ALTER TABLE ward
ADD COLUMN panchayath_no BIGINT;
```

---

### 5. Create Foreign Key Constraint

Creates a foreign key relationship between:

- `ward.panchayath_no`
- `panchayath.panchayath_number`

This ensures that every ward references a valid panchayath.

---

### 6. Update Existing Records

Assigns each ward to its corresponding panchayath using `UPDATE` statements.

Example:

```sql
UPDATE ward
SET panchayath_no = 3
WHERE ward_no = 1;
```

---

### 7. Delete and Reinsert Record

Deletes Ward No. 5 and reinserts it with the associated `panchayath_no`.

This demonstrates the use of both `DELETE` and `INSERT` operations.

---

### 8. Insert Additional Records

Adds five more ward records (Ward 6–10), each linked to a panchayath through the foreign key.

---

### 9. Verify Final Data

Retrieves all records from the `ward` table to confirm successful execution.

```sql
SELECT * FROM ward;
```

---

## SQL Operations Demonstrated

- `SELECT`
- `INSERT`
- `ALTER TABLE`
- `ADD COLUMN`
- `ADD CONSTRAINT`
- `FOREIGN KEY`
- `UPDATE`
- `DELETE`

---

## Learning Objectives

This script demonstrates how to:

- Populate a PostgreSQL table with sample data.
- Modify an existing table structure.
- Create relationships between tables using foreign keys.
- Update existing records.
- Delete and reinsert records.
- Verify database changes using SQL queries.

---

## Expected Outcome

After executing this script:

- The `ward` table contains **10 sample records**.
- Each ward is associated with a valid panchayath through a foreign key.
- Referential integrity between the `ward` and `panchayath` tables is maintained.
- The database is ready for testing CRUD operations, SQL joins, and backend integration using applications such as FastAPI.
