CREATE TABLE users (
  id_user    SERIAL PRIMARY KEY,
  name       VARCHAR(100) NOT NULL,
  email      VARCHAR(100) NOT NULL UNIQUE,
  password   VARCHAR(255) NOT NULL,
  role       VARCHAR(10)  NOT NULL DEFAULT 'user' CHECK (role IN ('admin','user')),
  created_at TIMESTAMP DEFAULT NOW()
);

CREATE TABLE categories (
  id_category SERIAL PRIMARY KEY,
  name        VARCHAR(100) NOT NULL,
  type        VARCHAR(50)
);

CREATE TABLE products (
  id_product  SERIAL PRIMARY KEY,
  id_category INT NOT NULL REFERENCES categories(id_category) ON DELETE RESTRICT,
  name        VARCHAR(150) NOT NULL,
  price       INT NOT NULL CHECK (price >= 0),
  stock       INT NOT NULL DEFAULT 0 CHECK (stock >= 0),
  image_url   VARCHAR(255),
  description TEXT,
  care_guide  TEXT,
  created_at  TIMESTAMP DEFAULT NOW()
);

CREATE TABLE orders (
  id_order         SERIAL PRIMARY KEY,
  id_user          INT NOT NULL REFERENCES users(id_user) ON DELETE RESTRICT,
  id_product       INT NOT NULL REFERENCES products(id_product) ON DELETE RESTRICT,
  quantity         INT NOT NULL CHECK (quantity > 0),
  total_price      INT NOT NULL,
  shipping_address TEXT NOT NULL,
  payment_proof    VARCHAR(255) NOT NULL,
  status           VARCHAR(20) NOT NULL DEFAULT 'Pending'
                   CHECK (status IN ('Pending','Diproses','Dikirim')),
  created_at       TIMESTAMP DEFAULT NOW()
);

INSERT INTO categories (name, type) VALUES
  ('Indoor', 'Tanaman dalam ruangan'),
  ('Outdoor', 'Tanaman luar ruangan'),
  ('Sukulen', 'Tanaman kecil tahan kering');