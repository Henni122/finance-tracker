CREATE TABLE categories (
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    name varchar(100) NOT NULL CHECK(TRIM(name)<> ''),
    type varchar(10) NOT NULL CHECK (TYPE IN ('INCOME', 'EXPENSE')),
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP
);