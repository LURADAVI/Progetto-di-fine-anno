CREATE DATABASE IF NOT EXISTS ecommerce_site;
USE ecommerce_site;

-- ===================== USERS =====================
CREATE TABLE users (
    id          INT          PRIMARY KEY AUTO_INCREMENT,
    email       VARCHAR(150) NOT NULL,
    password    VARCHAR(255) NOT NULL,
    first_name  VARCHAR(100) NOT NULL,
    last_name   VARCHAR(100) NOT NULL,
    dob         DATE         NOT NULL,
    telephone   VARCHAR(20),
    profile_img VARCHAR(100),
    created_at  TIMESTAMP    DEFAULT CURRENT_TIMESTAMP,

    UNIQUE (email)
);

-- ===================== SELLERS =====================
CREATE TABLE sellers (
    id          INT          PRIMARY KEY AUTO_INCREMENT,
    id_user     INT          NOT NULL,
    shop_name   VARCHAR(255) NOT NULL,
    vat_number  VARCHAR(50),
    created_at  TIMESTAMP    DEFAULT CURRENT_TIMESTAMP,

    UNIQUE (id_user),

    FOREIGN KEY (id_user) REFERENCES users(id)
);

-- ===================== ADDRESSES =====================
CREATE TABLE addresses (
    id           INT          PRIMARY KEY AUTO_INCREMENT,
    country      VARCHAR(100) NOT NULL,
    city         VARCHAR(200) NOT NULL,
    street_name  VARCHAR(200) NOT NULL,
    house_number VARCHAR(15)  NOT NULL,
    postal_code  VARCHAR(15),
    hashed       VARCHAR(64)  NOT NULL,
    created_at   TIMESTAMP    DEFAULT CURRENT_TIMESTAMP,
    is_active    BOOLEAN      DEFAULT TRUE,

    UNIQUE (hashed)
);

CREATE TABLE address_types (
    id      INT         PRIMARY KEY AUTO_INCREMENT,
    descriz VARCHAR(50) NOT NULL
);

CREATE TABLE user_addresses (
    id         INT PRIMARY KEY AUTO_INCREMENT,
    id_user    INT NOT NULL,
    id_address INT NOT NULL,
    id_type    INT NOT NULL,

    UNIQUE (id_user, id_address, id_type),

    FOREIGN KEY (id_user)    REFERENCES users(id),
    FOREIGN KEY (id_address) REFERENCES addresses(id),
    FOREIGN KEY (id_type)    REFERENCES address_types(id)
);

-- ===================== ORDER ADDRESS SNAPSHOT =====================
CREATE TABLE order_address (
    id           INT          PRIMARY KEY AUTO_INCREMENT,
    full_name    VARCHAR(250) NOT NULL,
    email        VARCHAR(150) NOT NULL,
    telephone    VARCHAR(20),
    country      VARCHAR(100) NOT NULL,
    city         VARCHAR(200) NOT NULL,
    street_name  VARCHAR(200) NOT NULL,
    house_number VARCHAR(15)  NOT NULL,
    postal_code  VARCHAR(15)
);

-- ===================== BRANDS =====================
CREATE TABLE brands (
    id      INT          PRIMARY KEY AUTO_INCREMENT,
    descriz VARCHAR(200) NOT NULL,

    UNIQUE (descriz)
);

-- ===================== PRODUCTS =====================
CREATE TABLE products (
    id          INT          PRIMARY KEY AUTO_INCREMENT,
    id_brand    INT,
    id_seller   INT          NOT NULL,
    descriz     VARCHAR(500) NOT NULL,
    description TEXT,

    FOREIGN KEY (id_brand)  REFERENCES brands(id),
    FOREIGN KEY (id_seller) REFERENCES sellers(id)
);

-- ===================== CATEGORIES =====================
CREATE TABLE categories (
    id      INT          PRIMARY KEY AUTO_INCREMENT,
    descriz VARCHAR(100) NOT NULL,

    UNIQUE (descriz)
);

CREATE TABLE product_categories (
    id          INT PRIMARY KEY AUTO_INCREMENT,
    id_product  INT NOT NULL,
    id_category INT NOT NULL,
    priority    INT NOT NULL,

    UNIQUE (id_product, id_category),

    FOREIGN KEY (id_product)  REFERENCES products(id),
    FOREIGN KEY (id_category) REFERENCES categories(id)
);

-- ===================== VARIANTS =====================
CREATE TABLE product_variants (
    id               INT           PRIMARY KEY AUTO_INCREMENT,
    id_product       INT           NOT NULL,
    price            DECIMAL(10,2) NOT NULL,
    discount_percent DECIMAL(5,2)  DEFAULT 0,
    stock            INT UNSIGNED  NOT NULL,
    reserved_stock   INT UNSIGNED  DEFAULT 0,

    FOREIGN KEY (id_product) REFERENCES products(id)
);

-- ===================== ATTRIBUTES =====================
CREATE TABLE attributes (
    id            INT          PRIMARY KEY AUTO_INCREMENT,
    descriz       VARCHAR(100) NOT NULL,
    is_filterable BOOLEAN      DEFAULT TRUE,
    is_variation  BOOLEAN      DEFAULT TRUE
);

CREATE TABLE attribute_values (
    id           INT          PRIMARY KEY AUTO_INCREMENT,
    id_attribute INT          NOT NULL,
    descriz      VARCHAR(200) NOT NULL,

    UNIQUE (id_attribute, descriz),

    FOREIGN KEY (id_attribute) REFERENCES attributes(id)
);

CREATE TABLE product_attributes (
    id                 INT PRIMARY KEY AUTO_INCREMENT,
    id_product         INT,
    id_attribute_value INT,

    UNIQUE (id_product, id_attribute_value),

    FOREIGN KEY (id_product)         REFERENCES products(id),
    FOREIGN KEY (id_attribute_value) REFERENCES attribute_values(id)
);

CREATE TABLE variant_attributes (
    id                 INT PRIMARY KEY AUTO_INCREMENT,
    id_variant         INT,
    id_attribute_value INT,

    UNIQUE (id_variant, id_attribute_value),

    FOREIGN KEY (id_variant)         REFERENCES product_variants(id),
    FOREIGN KEY (id_attribute_value) REFERENCES attribute_values(id)
);

-- ===================== IMAGES =====================
CREATE TABLE product_images (
    id         INT         PRIMARY KEY AUTO_INCREMENT,
    id_variant INT         NOT NULL,
    filename   VARCHAR(64) NOT NULL,
    mime_type  VARCHAR(50) NOT NULL,
    priority   INT         NOT NULL,

    FOREIGN KEY (id_variant) REFERENCES product_variants(id)
);

-- ===================== REVIEWS =====================
CREATE TABLE reviews (
    id          INT           PRIMARY KEY AUTO_INCREMENT,
    id_user     INT           NOT NULL,
    id_product  INT           NOT NULL,
    descriz     VARCHAR(1000) NOT NULL,
    n_stars     INT           NOT NULL,
    created_at  TIMESTAMP     DEFAULT CURRENT_TIMESTAMP,

    CHECK (n_stars BETWEEN 1 AND 5),

    FOREIGN KEY (id_user)    REFERENCES users(id),
    FOREIGN KEY (id_product) REFERENCES products(id)
);

-- ===================== ORDERS =====================
CREATE TABLE order_statuses (
    id      INT         PRIMARY KEY AUTO_INCREMENT,
    descriz VARCHAR(50) NOT NULL
);

CREATE TABLE orders (
    id         INT       PRIMARY KEY AUTO_INCREMENT,
    id_user    INT       NOT NULL,
    id_status  INT       NOT NULL,
    id_address INT       NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (id_user)    REFERENCES users(id),
    FOREIGN KEY (id_status)  REFERENCES order_statuses(id),
    FOREIGN KEY (id_address) REFERENCES order_address(id)
);

CREATE TABLE order_details (
    id              INT           PRIMARY KEY AUTO_INCREMENT,
    id_order        INT           NOT NULL,
    id_variant      INT           NOT NULL,
    current_u_price DECIMAL(10,2) NOT NULL,
    quantity        INT           NOT NULL,

    FOREIGN KEY (id_order)   REFERENCES orders(id),
    FOREIGN KEY (id_variant) REFERENCES product_variants(id)
);

-- ===================== CART =====================
CREATE TABLE cart_statuses (
    id      INT          PRIMARY KEY AUTO_INCREMENT,
    descriz VARCHAR(100) NOT NULL
);

CREATE TABLE carts (
    id         INT       PRIMARY KEY AUTO_INCREMENT,
    id_user    INT       NOT NULL,
    id_status  INT       NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (id_user)   REFERENCES users(id),
    FOREIGN KEY (id_status) REFERENCES cart_statuses(id)
);

CREATE TABLE cart_items (
    id         INT       PRIMARY KEY AUTO_INCREMENT,
    id_cart    INT       NOT NULL,
    id_variant INT       NOT NULL,
    quantity   INT       NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    UNIQUE (id_cart, id_variant),

    FOREIGN KEY (id_cart)    REFERENCES carts(id),
    FOREIGN KEY (id_variant) REFERENCES product_variants(id)
);

-- ===================== PAYMENTS =====================
CREATE TABLE payment_methods (
    id      INT          PRIMARY KEY AUTO_INCREMENT,
    descriz VARCHAR(100) NOT NULL
);

CREATE TABLE payment_statuses (
    id      INT          PRIMARY KEY AUTO_INCREMENT,
    descriz VARCHAR(100) NOT NULL
);

CREATE TABLE payments (
    id         INT           PRIMARY KEY AUTO_INCREMENT,
    id_order   INT           NOT NULL,
    id_status  INT           NOT NULL,
    id_method  INT           NOT NULL,
    total      DECIMAL(20,2) NOT NULL,
    created_at TIMESTAMP     DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (id_order)  REFERENCES orders(id),
    FOREIGN KEY (id_status) REFERENCES payment_statuses(id),
    FOREIGN KEY (id_method) REFERENCES payment_methods(id)
);