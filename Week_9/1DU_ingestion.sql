\set ON_ERROR_STOP ON
\encoding UTF8

create schema if not exists bronze;

create table if not exists bronze.categories (
    category_id INT,
    category_name VARCHAR(25),
    description VARCHAR(255),
    _source_file TEXT DEFAULT 'categories.csv',
    _loaded_at TIMESTAMPTZ DEFAULT now()
);

create table if not exists bronze.customers (
    customer_id INT,
    customer_name VARCHAR(50),
    contact_name VARCHAR(50),
    address VARCHAR(50),
    city VARCHAR(20),
    postal_code VARCHAR(10),
    country VARCHAR(15),
    _source_file TEXT DEFAULT 'customers.csv',
    _loaded_at TIMESTAMPTZ DEFAULT now()
);

create table if not exists bronze.employees (
    employee_id INT,
    last_name VARCHAR(15),
    first_name VARCHAR(15),
    birth_date DATE,
    photo VARCHAR(50),
    notes TEXT,
    _source_file TEXT DEFAULT 'employees.csv',
    _loaded_at TIMESTAMPTZ DEFAULT now()
);

create table if not exists bronze.shippers (
    shipper_id INT,
    shipper_name VARCHAR(25),
    phone VARCHAR(15),
    _source_file TEXT DEFAULT 'shippers.csv',
    _loaded_at TIMESTAMPTZ DEFAULT now()
);

create table if not exists bronze.suppliers (
    supplier_id INT,
    supplier_name VARCHAR(50),
    contact_name VARCHAR(50),
    address VARCHAR(50),
    city VARCHAR(20),
    postal_code VARCHAR(10),
    country VARCHAR(15),
    phone VARCHAR(15),
    _source_file TEXT DEFAULT 'suppliers.csv',
    _loaded_at TIMESTAMPTZ DEFAULT now()
);

create table if not exists bronze.products (
    product_id INT,
    product_name VARCHAR(50),
    supplier_id INT,
    category_id INT,
    unit VARCHAR(25),
    price NUMERIC(10,2),
    _source_file TEXT DEFAULT 'products.csv',
    _loaded_at TIMESTAMPTZ DEFAULT now()
);

create table if not exists bronze.orders (
    order_id INT,
    customer_id INT,
    employee_id INT,
    order_date DATE,
    shipper_id INT,
    _source_file TEXT DEFAULT 'orders.csv',
    _loaded_at TIMESTAMPTZ DEFAULT now()
);

create table if not exists bronze.order_details (
    order_detail_id INT,
    order_id INT,
    product_id INT,
    quantity INT,
    _source_file TEXT DEFAULT 'order_details.csv',
    _loaded_at TIMESTAMPTZ DEFAULT now()
);

begin;

truncate bronze.categories,
bronze.customers,
bronze.employees,
bronze.shippers,
bronze.suppliers,
bronze.products,
bronze.orders,
bronze.order_details;

\copy bronze.categories (category_id, category_name, description) from 'data/categories.csv' with (format csv, header true)
\copy bronze.customers (customer_id, customer_name, contact_name, address, city, postal_code, country) from 'data/customers.csv' with (format csv, header true)
\copy bronze.employees (employee_id, last_name, first_name, birth_date, photo, notes) from 'data/employees.csv' with (format csv, header true)
\copy bronze.shippers (shipper_id, shipper_name, phone) from 'data/shippers.csv' with (format csv, header true)
\copy bronze.suppliers (supplier_id, supplier_name, contact_name, address, city, postal_code, country, phone) from 'data/suppliers.csv' with (format csv, header true)
\copy bronze.products (product_id, product_name, supplier_id, category_id, unit, price) from 'data/products.csv' with (format csv, header true)
\copy bronze.orders (order_id, customer_id, employee_id, order_date, shipper_id) from 'data/orders.csv' with (format csv, header true)
\copy bronze.order_details (order_detail_id, order_id, product_id, quantity) from 'data/order_details.csv' with (format csv, header true)

commit;
