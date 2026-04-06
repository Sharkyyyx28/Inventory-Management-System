CREATE TABLE Company (
  id SERIAL PRIMARY KEY,
  name TEXT
);

CREATE TABLE Warehouse (
  id SERIAL PRIMARY KEY,
  company_id INT REFERENCES Company(id),
  name TEXT,
  location TEXT
);

CREATE TABLE Product (
  id SERIAL PRIMARY KEY,
  company_id INT REFERENCES Company(id),
  name TEXT,
  sku TEXT UNIQUE,
  price DECIMAL,
  type TEXT
);

CREATE TABLE Inventory (
  id SERIAL PRIMARY KEY,
  product_id INT REFERENCES Product(id),
  warehouse_id INT REFERENCES Warehouse(id),
  quantity INT,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE InventoryLog (
  id SERIAL PRIMARY KEY,
  product_id INT,
  warehouse_id INT,
  change INT,
  reason TEXT,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE Supplier (
  id SERIAL PRIMARY KEY,
  name TEXT,
  contact_email TEXT
);

CREATE TABLE ProductSupplier (
  product_id INT,
  supplier_id INT,
  PRIMARY KEY(product_id, supplier_id)
);

CREATE TABLE BundleItems (
  bundle_id INT,
  product_id INT,
  quantity INT
);

CREATE TABLE Sales (
  id SERIAL PRIMARY KEY,
  product_id INT,
  warehouse_id INT,
  quantity INT,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);