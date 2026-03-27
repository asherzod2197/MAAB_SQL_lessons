# SQL Constraints Practice

## 1. NOT NULL Constraint

### Step 1: Create table without NOT NULL

```sql
CREATE TABLE student (
    id INT,
    name VARCHAR(50),
    age INT
);
```

### Step 2: Add NOT NULL constraint

```sql
ALTER TABLE student
ALTER COLUMN id INT NOT NULL;
```

---

## 2. UNIQUE Constraint

### Step 1: Create table with UNIQUE

```sql
CREATE TABLE product (
    product_id INT UNIQUE,
    product_name VARCHAR(50),
    price DECIMAL(10,2)
);
```

### Step 2: Drop UNIQUE constraint

```sql
ALTER TABLE product
DROP CONSTRAINT product_product_id_key;
```

### Step 3: Add UNIQUE again

```sql
ALTER TABLE product
ADD CONSTRAINT unique_product_id UNIQUE (product_id);
```

### Step 4: Composite UNIQUE constraint

```sql
ALTER TABLE product
ADD CONSTRAINT unique_product_combination 
UNIQUE (product_id, product_name);
```

---

## 3. PRIMARY KEY Constraint

### Step 1: Create table with PRIMARY KEY

```sql
CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_name VARCHAR(50),
    order_date DATE
);
```

### Step 2: Drop PRIMARY KEY

```sql
ALTER TABLE orders
DROP CONSTRAINT orders_pkey;
```

### Step 3: Add PRIMARY KEY again

```sql
ALTER TABLE orders
ADD CONSTRAINT pk_orders PRIMARY KEY (order_id);
```

---

## 4. FOREIGN KEY Constraint

### Step 1: Create tables with FOREIGN KEY

```sql
CREATE TABLE category (
    category_id INT PRIMARY KEY,
    category_name VARCHAR(50)
);

CREATE TABLE item (
    item_id INT PRIMARY KEY,
    item_name VARCHAR(50),
    category_id INT,
    CONSTRAINT fk_category
    FOREIGN KEY (category_id)
    REFERENCES category(category_id)
);
```

### Step 2: Drop FOREIGN KEY

```sql
ALTER TABLE item
DROP CONSTRAINT fk_category;
```

### Step 3: Add FOREIGN KEY again

```sql
ALTER TABLE item
ADD CONSTRAINT fk_category
FOREIGN KEY (category_id)
REFERENCES category(category_id);
```

---

## 5. CHECK Constraint

### Step 1: Create table with CHECK

```sql
CREATE TABLE account (
    account_id INT PRIMARY KEY,
    balance DECIMAL(10,2),
    account_type VARCHAR(20),
    CHECK (balance >= 0),
    CHECK (account_type IN ('Saving', 'Checking'))
);
```

### Step 2: Drop CHECK constraints

```sql
ALTER TABLE account
DROP CONSTRAINT account_balance_check;

ALTER TABLE account
DROP CONSTRAINT account_account_type_check;
```

### Step 3: Add CHECK again

```sql
ALTER TABLE account
ADD CONSTRAINT chk_balance CHECK (balance >= 0);

ALTER TABLE account
ADD CONSTRAINT chk_account_type 
CHECK (account_type IN ('Saving', 'Checking'));
```

---

## 6. DEFAULT Constraint

### Step 1: Create table with DEFAULT

```sql
CREATE TABLE customer (
    customer_id INT PRIMARY KEY,
    name VARCHAR(50),
    city VARCHAR(50) DEFAULT 'Unknown'
);
```

### Step 2: Drop DEFAULT

```sql
ALTER TABLE customer
ALTER COLUMN city DROP DEFAULT;
```

### Step 3: Add DEFAULT again

```sql
ALTER TABLE customer
ALTER COLUMN city SET DEFAULT 'Unknown';
```

---

## 7. IDENTITY Column

### Step 1: Create table with IDENTITY

```sql
CREATE TABLE invoice (
    invoice_id INT IDENTITY(1,1),
    amount DECIMAL(10,2)
);
```

### Step 2: Insert rows

```sql
INSERT INTO invoice (amount) VALUES (100);
INSERT INTO invoice (amount) VALUES (200);
INSERT INTO invoice (amount) VALUES (300);
INSERT INTO invoice (amount) VALUES (400);
INSERT INTO invoice (amount) VALUES (500);
```

### Step 3: Enable IDENTITY_INSERT

```sql
SET IDENTITY_INSERT invoice ON;

INSERT INTO invoice (invoice_id, amount)
VALUES (100, 999);

SET IDENTITY_INSERT invoice OFF;
```

---

## 8. All Constraints Together

### Create table

```sql
CREATE TABLE books (
    book_id INT IDENTITY(1,1) PRIMARY KEY,
    title VARCHAR(100) NOT NULL,
    price DECIMAL(10,2) CHECK (price > 0),
    genre VARCHAR(50) DEFAULT 'Unknown'
);
```

### Insert valid data

```sql
INSERT INTO books (title, price, genre)
VALUES ('SQL Basics', 25.50, 'Education');

INSERT INTO books (title, price)
VALUES ('Unknown Book', 15.00);
```

### Test invalid data

```sql
-- This will fail (price <= 0)
INSERT INTO books (title, price)
VALUES ('Bad Book', -10);

-- This will fail (title NULL)
INSERT INTO books (price)
VALUES (20);
```

---

## 9. Library Management System

### Create tables

```sql
CREATE TABLE Book (
    book_id INT PRIMARY KEY,
    title VARCHAR(100),
    author VARCHAR(100),
    published_year INT
);

CREATE TABLE Member (
    member_id INT PRIMARY KEY,
    name VARCHAR(100),
    email VARCHAR(100),
    phone_number VARCHAR(20)
);

CREATE TABLE Loan (
    loan_id INT PRIMARY KEY,
    book_id INT,
    member_id INT,
    loan_date DATE,
    return_date DATE,
    FOREIGN KEY (book_id) REFERENCES Book(book_id),
    FOREIGN KEY (member_id) REFERENCES Member(member_id)
);
```

### Insert sample data

```sql
-- Books
INSERT INTO Book VALUES (1, 'Clean Code', 'Robert C. Martin', 2008);
INSERT INTO Book VALUES (2, 'The Pragmatic Programmer', 'Andrew Hunt', 1999);

-- Members
INSERT INTO Member VALUES (1, 'Ali', 'ali@mail.com', '123456789');
INSERT INTO Member VALUES (2, 'Vali', 'vali@mail.com', '987654321');

-- Loans
INSERT INTO Loan VALUES (1, 1, 1, '2024-01-01', NULL);
INSERT INTO Loan VALUES (2, 2, 2, '2024-01-05', '2024-01-10');
```

---
