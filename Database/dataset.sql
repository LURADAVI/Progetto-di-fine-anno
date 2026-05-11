-- ============================================================
--  ECOMMERCE SITE — DATA DUMP
--  Generato per test / sviluppo
-- ============================================================

USE ecommerce_site;

-- ===================== LOOKUP TABLES =====================

INSERT INTO address_types (id, descriz) VALUES
(1, 'Spedizione'),
(2, 'Fatturazione'),
(3, 'Principale');

INSERT INTO order_statuses (id, descriz) VALUES
(1, 'In attesa'),
(2, 'Confermato'),
(3, 'In lavorazione'),
(4, 'Spedito'),
(5, 'Consegnato'),
(6, 'Annullato'),
(7, 'Rimborsato');

INSERT INTO payment_methods (id, descriz) VALUES
(1, 'Carta di credito'),
(2, 'PayPal'),
(3, 'Bonifico bancario'),
(4, 'Contrassegno'),
(5, 'Apple Pay'),
(6, 'Google Pay');

INSERT INTO payment_statuses (id, descriz) VALUES
(1, 'In attesa'),
(2, 'Completato'),
(3, 'Fallito'),
(4, 'Rimborsato'),
(5, 'Contestato');

-- ===================== BRANDS =====================

INSERT INTO brands (id, descriz) VALUES
(1,  'Nike'),
(2,  'Adidas'),
(3,  'Apple'),
(4,  'Samsung'),
(5,  'Sony'),
(6,  'Levi\'s'),
(7,  'Zara'),
(8,  'H&M'),
(9,  'IKEA'),
(10, 'Philips'),
(11, 'Bosch'),
(12, 'Puma'),
(13, 'Reebok'),
(14, 'Dyson'),
(15, 'Bose'),
(16, 'Logitech'),
(17, 'Xiaomi'),
(18, 'Huawei'),
(19, 'Dell'),
(20, 'HP');

-- ===================== CATEGORIES =====================

INSERT INTO categories (id, descriz) VALUES
(1,  'Abbigliamento'),
(2,  'Scarpe'),
(3,  'Elettronica'),
(4,  'Computer e Laptop'),
(5,  'Smartphone'),
(6,  'Audio'),
(7,  'Arredamento'),
(8,  'Elettrodomestici'),
(9,  'Sport'),
(10, 'Gaming'),
(11, 'Accessori Moda'),
(12, 'Bambini'),
(13, 'Giardinaggio'),
(14, 'Cucina'),
(15, 'Bellezza e Cura');

-- ===================== ATTRIBUTES =====================

INSERT INTO attributes (id, descriz, is_filterable, is_variation) VALUES
(1,  'Taglia',         TRUE,  TRUE),
(2,  'Colore',         TRUE,  TRUE),
(3,  'Materiale',      TRUE,  FALSE),
(4,  'Capacità',       TRUE,  TRUE),
(5,  'Connettività',   TRUE,  FALSE),
(6,  'Risoluzione',    TRUE,  FALSE),
(7,  'RAM',            TRUE,  TRUE),
(8,  'Storage',        TRUE,  TRUE),
(9,  'Peso',           FALSE, FALSE),
(10, 'Garanzia',       TRUE,  FALSE),
(11, 'Genere',         TRUE,  FALSE),
(12, 'Numero',         TRUE,  TRUE);

INSERT INTO attribute_values (id, id_attribute, descriz) VALUES
-- Taglia (1)
(1,  1, 'XS'),
(2,  1, 'S'),
(3,  1, 'M'),
(4,  1, 'L'),
(5,  1, 'XL'),
(6,  1, 'XXL'),
-- Colore (2)
(7,  2, 'Nero'),
(8,  2, 'Bianco'),
(9,  2, 'Rosso'),
(10, 2, 'Blu'),
(11, 2, 'Verde'),
(12, 2, 'Giallo'),
(13, 2, 'Grigio'),
(14, 2, 'Arancione'),
(15, 2, 'Rosa'),
(16, 2, 'Viola'),
-- Materiale (3)
(17, 3, 'Cotone'),
(18, 3, 'Poliestere'),
(19, 3, 'Lana'),
(20, 3, 'Pelle'),
(21, 3, 'Denim'),
(22, 3, 'Lino'),
(23, 3, 'Seta'),
-- Capacità (4)
(24, 4, '64 GB'),
(25, 4, '128 GB'),
(26, 4, '256 GB'),
(27, 4, '512 GB'),
(28, 4, '1 TB'),
-- Connettività (5)
(29, 5, 'Wi-Fi'),
(30, 5, 'Bluetooth'),
(31, 5, 'Wi-Fi + Bluetooth'),
(32, 5, '5G'),
(33, 5, '4G'),
-- Risoluzione (6)
(34, 6, 'Full HD'),
(35, 6, '4K'),
(36, 6, '8K'),
(37, 6, 'HD'),
-- RAM (7)
(38, 7, '4 GB'),
(39, 7, '8 GB'),
(40, 7, '16 GB'),
(41, 7, '32 GB'),
-- Storage (8)
(42, 8, '256 GB SSD'),
(43, 8, '512 GB SSD'),
(44, 8, '1 TB SSD'),
(45, 8, '2 TB SSD'),
-- Garanzia (10)
(46, 10, '1 anno'),
(47, 10, '2 anni'),
(48, 10, '3 anni'),
-- Genere (11)
(49, 11, 'Uomo'),
(50, 11, 'Donna'),
(51, 11, 'Unisex'),
-- Numero scarpe (12)
(52, 12, '36'),
(53, 12, '37'),
(54, 12, '38'),
(55, 12, '39'),
(56, 12, '40'),
(57, 12, '41'),
(58, 12, '42'),
(59, 12, '43'),
(60, 12, '44'),
(61, 12, '45');

-- ===================== USERS =====================

INSERT INTO users (id, email, password, first_name, last_name, dob, telephone) VALUES
(1,  'marco.rossi@email.it',       '$2b$12$examplehashedpw001', 'Marco',    'Rossi',      '1990-03-15', '+39 333 1234567'),
(2,  'giulia.bianchi@email.it',    '$2b$12$examplehashedpw002', 'Giulia',   'Bianchi',    '1988-07-22', '+39 347 2345678'),
(3,  'luca.ferrari@email.it',      '$2b$12$examplehashedpw003', 'Luca',     'Ferrari',    '1995-11-08', '+39 320 3456789'),
(4,  'sara.russo@email.it',        '$2b$12$examplehashedpw004', 'Sara',     'Russo',      '1992-04-30', '+39 366 4567890'),
(5,  'andrea.conti@email.it',      '$2b$12$examplehashedpw005', 'Andrea',   'Conti',      '1985-09-12', '+39 380 5678901'),
(6,  'elena.mancini@email.it',     '$2b$12$examplehashedpw006', 'Elena',    'Mancini',    '1993-01-25', '+39 338 6789012'),
(7,  'davide.greco@email.it',      '$2b$12$examplehashedpw007', 'Davide',   'Greco',      '1991-06-17', '+39 349 7890123'),
(8,  'chiara.ricci@email.it',      '$2b$12$examplehashedpw008', 'Chiara',   'Ricci',      '1987-12-03', '+39 377 8901234'),
(9,  'matteo.lombardi@email.it',   '$2b$12$examplehashedpw009', 'Matteo',   'Lombardi',   '1994-08-19', '+39 391 9012345'),
(10, 'valentina.galli@email.it',   '$2b$12$examplehashedpw010', 'Valentina','Galli',      '1996-02-28', '+39 328 0123456'),
(11, 'simone.costa@email.it',      '$2b$12$examplehashedpw011', 'Simone',   'Costa',      '1989-05-14', '+39 340 1234560'),
(12, 'federica.esposito@email.it', '$2b$12$examplehashedpw012', 'Federica', 'Esposito',   '1997-10-07', '+39 351 2345670'),
(13, 'admin.seller1@shopmail.it',  '$2b$12$examplehashedpw013', 'Giorgio',  'Martinelli', '1982-03-22', '+39 360 3456780'),
(14, 'admin.seller2@shopmail.it',  '$2b$12$examplehashedpw014', 'Patrizia', 'De Luca',    '1979-07-18', '+39 371 4567800'),
(15, 'admin.seller3@shopmail.it',  '$2b$12$examplehashedpw015', 'Roberto',  'Marini',     '1984-11-29', '+39 382 5678900');

-- ===================== SELLERS =====================

INSERT INTO sellers (id, id_user, shop_name, vat_number) VALUES
(1, 13, 'TechZone Store',      'IT12345678901'),
(2, 14, 'FashionHub Italia',   'IT98765432109'),
(3, 15, 'CasaDesign Shop',     'IT11223344556');

-- ===================== PRODUCTS =====================
-- 50 prodotti padre distribuiti tra 3 seller

INSERT INTO products (id, id_brand, id_seller, descriz, description) VALUES
-- TechZone Store (seller 1) — tech
(1,  3,  1, 'iPhone 15 Pro',              'Smartphone Apple con chip A17 Pro, display Super Retina XDR da 6.1 pollici e sistema di fotocamere professionale.'),
(2,  4,  1, 'Samsung Galaxy S24 Ultra',   'Flagship Android con S Pen integrata, display Dynamic AMOLED 2X e fotocamera da 200 MP.'),
(3,  5,  1, 'Sony WH-1000XM5',            'Cuffie wireless over-ear con la migliore cancellazione del rumore della categoria, fino a 30 ore di autonomia.'),
(4,  15, 1, 'Bose QuietComfort 45',       'Cuffie Bluetooth premium con cancellazione attiva del rumore e suono bilanciato.'),
(5,  16, 1, 'Logitech MX Master 3S',      'Mouse wireless avanzato per professionisti, silenzioso, con rotella MagSpeed e 8000 DPI.'),
(6,  19, 1, 'Dell XPS 15',                'Laptop premium con display OLED 3.5K, Intel Core i7, 16 GB RAM e 512 GB SSD.'),
(7,  20, 1, 'HP Spectre x360',            'Convertibile 2-in-1 con schermo touch OLED, Intel Core i7 di ultima generazione e autonomia eccellente.'),
(8,  17, 1, 'Xiaomi 13T Pro',             'Smartphone Android con ricarica rapida da 120W, fotocamera Leica e display AMOLED 144 Hz.'),
(9,  18, 1, 'Huawei MatePad Pro 13.2',    'Tablet premium con display OLED 2.8K, penna M-Pencil inclusa e connettività Wi-Fi 6E.'),
(10, 5,  1, 'Sony PlayStation 5 Slim',    'Console di ultima generazione con SSD ultra-rapido, ray tracing e controller DualSense.'),
(11, 10, 1, 'Philips Hue Starter Kit',    'Kit di illuminazione smart con 3 lampadine E27 full-color e bridge Zigbee incluso.'),
(12, 14, 1, 'Dyson V15 Detect',           'Aspirapolvere senza filo con laser per rilevare la polvere, motore digitale da 240 AW.'),
(13, 16, 1, 'Logitech G Pro X Superlight','Mouse da gaming ultraleggero (60 g) con sensore HERO 25K e autonomia fino a 70 ore.'),
(14, 3,  1, 'Apple Watch Series 9',       'Smartwatch con chip S9, display sempre attivo, rilevamento crash e certificazione IP6X.'),
(15, 4,  1, 'Samsung 65\" Neo QLED 8K',   'Smart TV OLED 65 pollici con processore Neural Quantum 8K, HDR10+ e Dolby Atmos.'),
(16, 5,  1, 'Sony Alpha 7C II',           'Fotocamera mirrorless full-frame compatta, sensore da 33 MP, stabilizzazione a 5 assi.'),
(17, 11, 1, 'Bosch Serie 8 Frigorifero',  'Frigorifero combinato NoFrost con VitaFresh e display touch, classe energetica A.'),
-- FashionHub Italia (seller 2) — moda
(18, 1,  2, 'Nike Air Max 270',           'Sneaker lifestyle con l\'ammortizzazione Air Max più grande nella scarpa, tomaia in mesh.'),
(19, 2,  2, 'Adidas Ultraboost 23',       'Scarpa da running premium con intersuola Boost e tomaia Primeknit+ adattiva.'),
(20, 12, 2, 'Puma RS-X',                  'Sneaker chunky ispirata agli anni \'80 con intersuola Running System e grafica bold.'),
(21, 13, 2, 'Reebok Classic Leather',     'Iconica sneaker in pelle con suola in gomma vulcanizzata, disponibile in varianti colore classiche.'),
(22, 1,  2, 'Nike Tech Fleece Hoodie',    'Felpa con cappuccio in tessuto Tech Fleece ultraleggero e caldo, tasca canguro.'),
(23, 2,  2, 'Adidas Originals Trefoil Tee','T-shirt in cotone 100% con logo Trefoil stampato sul petto, vestibilità regular.'),
(24, 6,  2, 'Levi\'s 501 Original Jeans', 'Il jeans iconico a taglio dritto con bottoni, in denim rigido di qualità premium.'),
(25, 7,  2, 'Zara Blazer Strutturato',    'Blazer monopetto con spalle strutturate, fodera interna e vestibilità slim. Tessuto misto lana.'),
(26, 8,  2, 'H&M Parka Impermeabile',     'Parka con cappuccio rimovibile, rivestimento impermeabile e imbottitura riciclata. Pratico e sostenibile.'),
(27, 1,  2, 'Nike Dri-FIT Park T-Shirt',  'Maglia tecnica da allenamento con tessuto Dri-FIT che allontana il sudore dalla pelle.'),
(28, 2,  2, 'Adidas Tiro 23 Pants',       'Pantaloni da allenamento con zip alle caviglie, tessuto Aeroready e vestibilità affusolata.'),
(29, 12, 2, 'Puma Softride Premier Slip', 'Sneaker da running senza lacci con intersuola SoftRide morbida e ammortizzante.'),
(30, 6,  2, 'Levi\'s Sherpa Trucker Jacket','Giacca in denim con fodera in sherpa sintetico, chiusura a bottoni e tasche a toppa.'),
(31, 7,  2, 'Zara Abito Midi Floreale',   'Abito midi con stampa floreale all-over, scollo V, maniche lunghe e cintura in vita.'),
(32, 8,  2, 'H&M Maglione in Lana Merino','Maglione a collo alto in lana merino extra-fine, disponibile in colori neutri essenziali.'),
(33, 1,  2, 'Nike Air Force 1 \'07',      'L\'iconica sneaker da basket del 1982, in pelle piena con suola Air e design pulito.'),
(34, 13, 2, 'Reebok Nano X3',             'Scarpa da cross-training con sistema Flexweave e suola con protezione laterale.'),
-- CasaDesign Shop (seller 3) — casa e cucina
(35, 9,  3, 'IKEA BILLY Libreria',        'Libreria versatile in truciolato con finitura impiallacciatura betulla, include ripiani regolabili.'),
(36, 9,  3, 'IKEA POÄNG Poltrona',        'Poltrona con struttura in legno di betulla laminato e cuscino removibile e lavabile.'),
(37, 11, 3, 'Philips Airfryer XXL',       'Friggitrice ad aria con capienza da 7,2 L, tecnologia Rapid Air e cestello antiaderente.'),
(38, 11, 3, 'Philips Serie 9000 Ferro',   'Ferro da stiro a vapore con punta in SteamGlide Elite, 3000 W e sistema anti-goccia.'),
(39, 10, 3, 'Philips Hue Go',             'Luce portatile smart wireless, RGB full-color, fino a 6 ore di autonomia senza fili.'),
(40, 11, 3, 'Philips Serie 5000 Macchina Caffè','Macchina espresso super-automatica con macinacaffè integrato e schermo touch a colori.'),
(41, 14, 3, 'Dyson Purifier Hot+Cool',    'Purificatore, ventilatore e riscaldatore 3-in-1 con filtro HEPA e sensori di qualità dell\'aria.'),
(42, 11, 3, 'Philips PerfectCare Elite Steam Generator','Stazione di stiratura con serbatoio da 1,8 L, senza calcite e caldaia OptimalTemp.'),
(43, 9,  3, 'IKEA KALLAX Scaffale',       'Scaffale modulare con 16 scomparti, perfetto per abbinare inserti e ceste. Finitura bianca.'),
(44, 9,  3, 'IKEA SÖDERHAMN Divano 3 posti','Divano a 3 posti con struttura in legno massiccio e rivestimento sfoderabile lavabile.'),
(45, 11, 3, 'Philips Blender Pro',        'Frullatore ad alta potenza 1400 W con brocca in vetro da 2 L, 5 velocità e funzione pulse.'),
(46, 14, 3, 'Dyson Airblade Wash+Dry',    'Asciugamani e rubinetto combinati con tecnologia Airblade, filtro HEPA integrato.'),
(47, 9,  3, 'IKEA HEMNES Letto 160x200',  'Letto matrimoniale in legno massello di pino con testiera, inclusi listelli in legno.'),
(48, 11, 3, 'Philips Cucina Robot Multifunzione','Robot da cucina 1000 W con 8 accessori inclusi, capacità 4 L e display LED.'),
(49, 9,  3, 'IKEA ALEX Scrivania',        'Scrivania con cassettiera integrata su ruote, 4 cassetti, piano in truciolato bianco.'),
(50, 10, 3, 'Philips Smart Plug',         'Presa intelligente Wi-Fi con monitoraggio energetico, compatibile Alexa e Google Home.');

-- ===================== PRODUCT CATEGORIES =====================

INSERT INTO product_categories (id_product, id_category, priority) VALUES
-- Smartphone
(1,  5,  1), (1,  3,  2),
(2,  5,  1), (2,  3,  2),
(8,  5,  1), (8,  3,  2),
-- Audio
(3,  6,  1), (3,  3,  2),
(4,  6,  1), (4,  3,  2),
-- Periferiche
(5,  3,  1), (5,  10, 2),
-- Laptop
(6,  4,  1), (6,  3,  2),
(7,  4,  1), (7,  3,  2),
-- Tablet
(9,  3,  1),
-- Gaming
(10, 10, 1), (10, 3,  2),
(13, 10, 1), (13, 3,  2),
-- Smart home / Elettrodomestici
(11, 8,  1), (11, 3,  2),
(12, 8,  1),
(14, 3,  1),
(15, 3,  1),
(16, 3,  1),
(17, 8,  1),
-- Scarpe
(18, 2,  1), (18, 9,  2),
(19, 2,  1), (19, 9,  2),
(20, 2,  1),
(21, 2,  1),
(29, 2,  1), (29, 9,  2),
(33, 2,  1),
(34, 2,  1), (34, 9,  2),
-- Abbigliamento
(22, 1,  1), (22, 9,  2),
(23, 1,  1),
(24, 1,  1),
(25, 1,  1),
(26, 1,  1),
(27, 1,  1), (27, 9,  2),
(28, 1,  1), (28, 9,  2),
(30, 1,  1),
(31, 1,  1),
(32, 1,  1),
-- Casa
(35, 7,  1),
(36, 7,  1),
(37, 8,  1), (37, 14, 2),
(38, 8,  1),
(39, 8,  1), (39, 3,  2),
(40, 8,  1), (40, 14, 2),
(41, 8,  1),
(42, 8,  1),
(43, 7,  1),
(44, 7,  1),
(45, 8,  1), (45, 14, 2),
(46, 8,  1),
(47, 7,  1),
(48, 8,  1), (48, 14, 2),
(49, 7,  1),
(50, 3,  1), (50, 8,  2);

-- ===================== PRODUCT ATTRIBUTES (livello prodotto) =====================

INSERT INTO product_attributes (id_product, id_attribute_value) VALUES
-- iPhone 15 Pro — garanzia, connettività
(1,  46), (1,  32),
-- Samsung S24 Ultra
(2,  47), (2,  32),
-- Sony WH-1000XM5 — connettività, garanzia
(3,  31), (3,  46),
-- Bose QC45
(4,  31), (4,  46),
-- Logitech MX Master 3S
(5,  30), (5,  46),
-- Dell XPS 15
(6,  47), (6,  34),
-- HP Spectre x360
(7,  47), (7,  34),
-- Xiaomi 13T Pro
(8,  46), (8,  32),
-- Huawei MatePad Pro
(9,  47), (9,  29),
-- PlayStation 5
(10, 46), (10, 31),
-- Nike Air Max 270 — genere
(18, 49),
-- Adidas Ultraboost 23
(19, 49),
-- Puma RS-X — unisex
(20, 51),
-- Reebok Classic Leather
(21, 51),
-- Nike Tech Fleece — materiale, genere
(22, 18), (22, 49),
-- Adidas T-Shirt
(23, 17), (23, 51),
-- Levi's 501 — materiale, genere
(24, 21), (24, 49),
-- Zara Blazer — materiale
(25, 19), (25, 50),
-- H&M Parka — genere
(26, 50),
-- Nike Dri-FIT
(27, 18), (27, 49),
-- Adidas Tiro 23
(28, 18), (28, 49),
-- Puma Softride
(29, 51),
-- Levi's Sherpa — materiale
(30, 21), (30, 49),
-- Zara Abito
(31, 22), (31, 50),
-- H&M Maglione
(32, 19), (32, 50),
-- Nike Air Force 1
(33, 20), (33, 51),
-- Reebok Nano X3
(34, 18), (34, 51);

-- ===================== PRODUCT VARIANTS =====================
-- ~100 varianti totali

INSERT INTO product_variants (id, id_product, price, discount_percent, stock, reserved_stock) VALUES
-- iPhone 15 Pro (prod 1) — varianti per Capacità
(1,  1, 1199.00,  5.00, 50, 3),
(2,  1, 1399.00,  5.00, 35, 2),
(3,  1, 1599.00,  0.00, 20, 0),
-- Samsung Galaxy S24 Ultra (prod 2)
(4,  2, 1299.00,  8.00, 40, 4),
(5,  2, 1499.00,  5.00, 25, 1),
-- Sony WH-1000XM5 (prod 3) — colori
(6,  3,  349.00, 10.00, 80, 5),
(7,  3,  349.00, 10.00, 60, 3),
-- Bose QC45 (prod 4) — colori
(8,  4,  299.00,  5.00, 70, 2),
(9,  4,  299.00,  5.00, 45, 1),
-- Logitech MX Master 3S (prod 5) — colori
(10, 5,  109.00,  0.00, 120,8),
(11, 5,  109.00,  0.00, 90, 4),
-- Dell XPS 15 (prod 6) — RAM+Storage
(12, 6, 1549.00,  0.00, 15, 2),
(13, 6, 1899.00,  0.00, 10, 1),
-- HP Spectre x360 (prod 7)
(14, 7, 1699.00,  5.00, 12, 0),
(15, 7, 1999.00,  0.00, 8,  0),
-- Xiaomi 13T Pro (prod 8) — Capacità
(16, 8,  649.00, 12.00, 60, 6),
(17, 8,  749.00,  8.00, 40, 3),
-- Huawei MatePad Pro (prod 9)
(18, 9,  749.00,  5.00, 30, 2),
-- PlayStation 5 Slim (prod 10)
(19, 10, 449.00,  0.00, 100,10),
-- Philips Hue Starter Kit (prod 11)
(20, 11, 159.00,  0.00, 200,12),
-- Dyson V15 Detect (prod 12)
(21, 12, 649.00,  8.00, 25, 3),
-- Logitech G Pro X Superlight (prod 13) — colori
(22, 13, 159.00,  0.00, 90, 7),
(23, 13, 159.00,  0.00, 70, 4),
-- Apple Watch Series 9 (prod 14) — Taglia
(24, 14, 449.00,  0.00, 50, 5),
(25, 14, 479.00,  0.00, 40, 3),
-- Samsung 65" TV (prod 15)
(26, 15,2499.00,  6.00, 10, 1),
-- Sony Alpha 7C II (prod 16)
(27, 16,2299.00,  0.00, 8,  0),
-- Bosch Frigorifero (prod 17)
(28, 17, 999.00,  5.00, 15, 2),
-- Nike Air Max 270 (prod 18) — numeri
(29, 18, 129.00,  0.00, 30, 2),
(30, 18, 129.00,  0.00, 25, 1),
(31, 18, 129.00,  0.00, 20, 3),
(32, 18, 129.00,  0.00, 15, 0),
(33, 18, 129.00,  0.00, 12, 1),
-- Adidas Ultraboost (prod 19) — numeri + colori
(34, 19, 179.00,  5.00, 20, 2),
(35, 19, 179.00,  5.00, 18, 1),
(36, 19, 179.00,  0.00, 15, 0),
-- Puma RS-X (prod 20) — numeri
(37, 20,  89.00, 10.00, 40, 3),
(38, 20,  89.00, 10.00, 35, 2),
-- Reebok Classic (prod 21)
(39, 21,  79.00,  0.00, 50, 4),
(40, 21,  79.00,  0.00, 45, 2),
-- Nike Tech Fleece Hoodie (prod 22) — taglie
(41, 22, 119.00,  0.00, 40, 3),
(42, 22, 119.00,  0.00, 50, 5),
(43, 22, 119.00,  0.00, 35, 2),
(44, 22, 119.00,  0.00, 25, 1),
-- Adidas Trefoil Tee (prod 23) — taglie + colori
(45, 23,  29.00,  0.00, 100,8),
(46, 23,  29.00,  0.00, 90, 6),
(47, 23,  29.00,  0.00, 80, 4),
-- Levi's 501 (prod 24) — taglie
(48, 24, 109.00,  5.00, 30, 3),
(49, 24, 109.00,  5.00, 25, 2),
(50, 24, 109.00,  5.00, 20, 1),
-- Zara Blazer (prod 25) — taglie
(51, 25, 149.00,  0.00, 20, 2),
(52, 25, 149.00,  0.00, 18, 1),
(53, 25, 149.00,  0.00, 15, 0),
-- H&M Parka (prod 26) — taglie
(54, 26,  89.00,  0.00, 35, 4),
(55, 26,  89.00,  0.00, 30, 3),
-- Nike Dri-FIT (prod 27) — taglie
(56, 27,  34.00,  0.00, 80, 6),
(57, 27,  34.00,  0.00, 70, 5),
(58, 27,  34.00,  0.00, 60, 3),
-- Adidas Tiro 23 (prod 28) — taglie
(59, 28,  49.00,  5.00, 50, 4),
(60, 28,  49.00,  5.00, 45, 2),
-- Puma Softride (prod 29) — numeri
(61, 29,  69.00, 10.00, 25, 2),
(62, 29,  69.00, 10.00, 20, 1),
-- Levi's Sherpa Jacket (prod 30) — taglie
(63, 30, 139.00,  0.00, 20, 2),
(64, 30, 139.00,  0.00, 18, 1),
-- Zara Abito (prod 31) — taglie
(65, 31,  79.00,  0.00, 25, 3),
(66, 31,  79.00,  0.00, 20, 2),
-- H&M Maglione Merino (prod 32) — colori + taglie
(67, 32,  59.00,  0.00, 30, 2),
(68, 32,  59.00,  0.00, 28, 1),
-- Nike Air Force 1 (prod 33) — numeri
(69, 33, 109.00,  0.00, 40, 5),
(70, 33, 109.00,  0.00, 35, 3),
(71, 33, 109.00,  0.00, 30, 2),
-- Reebok Nano X3 (prod 34) — numeri
(72, 34, 129.00,  5.00, 20, 2),
(73, 34, 129.00,  5.00, 18, 1),
-- IKEA BILLY (prod 35) — colori
(74, 35,  89.00,  0.00, 60, 8),
(75, 35,  89.00,  0.00, 50, 5),
-- IKEA POÄNG (prod 36)
(76, 36, 149.00,  0.00, 30, 3),
-- Philips Airfryer (prod 37)
(77, 37, 249.00,  8.00, 40, 4),
-- Philips Ferro (prod 38)
(78, 38,  89.00,  5.00, 55, 6),
-- Philips Hue Go (prod 39)
(79, 39,  79.00,  0.00, 80, 7),
-- Philips Macchina Caffè (prod 40)
(80, 40, 599.00,  6.00, 20, 2),
-- Dyson Purifier (prod 41)
(81, 41, 549.00,  4.00, 18, 1),
-- Philips Steam Generator (prod 42)
(82, 42, 299.00,  0.00, 25, 2),
-- IKEA KALLAX (prod 43)
(83, 43,  99.00,  0.00, 45, 6),
-- IKEA Divano (prod 44)
(84, 44, 649.00,  5.00, 12, 1),
-- Philips Blender (prod 45)
(85, 45,  79.00,  0.00, 50, 4),
-- Dyson Airblade (prod 46)
(86, 46,1099.00,  0.00,  5, 0),
-- IKEA Letto (prod 47)
(87, 47, 299.00,  0.00, 20, 2),
-- Philips Robot (prod 48)
(88, 48, 149.00,  0.00, 35, 3),
-- IKEA ALEX (prod 49)
(89, 49, 179.00,  0.00, 30, 2),
-- Philips Smart Plug (prod 50)
(90, 50,  29.00,  0.00, 150,12);

-- ===================== VARIANT ATTRIBUTES =====================

INSERT INTO variant_attributes (id_variant, id_attribute_value) VALUES
-- iPhone 15 Pro
(1,  24),  -- 64 GB
(2,  25),  -- 128 GB
(3,  26),  -- 256 GB
-- Samsung S24 Ultra
(4,  25),  -- 128 GB
(5,  26),  -- 256 GB
-- Sony WH-1000XM5
(6,  7),   -- Nero
(7,  8),   -- Bianco
-- Bose QC45
(8,  7),   -- Nero
(9,  13),  -- Grigio
-- Logitech MX Master 3S
(10, 7),   -- Nero
(11, 13),  -- Grigio
-- Dell XPS 15
(12, 39), (12, 42),  -- 8GB RAM, 256GB SSD
(13, 40), (13, 43),  -- 16GB RAM, 512GB SSD
-- HP Spectre x360
(14, 39), (14, 43),  -- 8GB, 512GB
(15, 40), (15, 44),  -- 16GB, 1TB
-- Xiaomi 13T Pro
(16, 25),  -- 128 GB
(17, 26),  -- 256 GB
-- Apple Watch Series 9
(24, 2),   -- S (40mm)
(25, 4),   -- L (45mm)
-- Logitech G Pro X Superlight
(22, 8),   -- Bianco
(23, 7),   -- Nero
-- Nike Air Max 270
(29, 56),  -- 40
(30, 57),  -- 41
(31, 58),  -- 42
(32, 59),  -- 43
(33, 60),  -- 44
-- Adidas Ultraboost
(34, 57), -- 41 - Nero
(35, 58), -- 42 - Bianco
(36, 59), -- 43 - Blu
-- Puma RS-X
(37, 57),  -- 41
(38, 58),  -- 42
-- Reebok Classic
(39, 57),  -- 41
(40, 58),  -- 42
-- Nike Tech Fleece Hoodie
(41, 2),   -- S
(42, 3),   -- M
(43, 4),   -- L
(44, 5),   -- XL
-- Adidas Trefoil Tee
(45, 2),   -- S
(46, 3),   -- M
(47, 4),   -- L
-- Levi's 501
(48, 3),   -- M
(49, 4),   -- L
(50, 5),   -- XL
-- Zara Blazer
(51, 2),   -- S
(52, 3),   -- M
(53, 4),   -- L
-- H&M Parka
(54, 3),   -- M
(55, 4),   -- L
-- Nike Dri-FIT
(56, 2),   -- S
(57, 3),   -- M
(58, 4),   -- L
-- Adidas Tiro 23
(59, 3),   -- M
(60, 4),   -- L
-- Puma Softride
(61, 57),  -- 41
(62, 58),  -- 42
-- Levi's Sherpa Jacket
(63, 3),   -- M
(64, 4),   -- L
-- Zara Abito
(65, 2),   -- S
(66, 3),   -- M
-- H&M Maglione
(67, 8),   -- Bianco
(68, 13),  -- Grigio
-- Nike Air Force 1
(69, 56),  -- 40
(70, 57),  -- 41
(71, 58),  -- 42
-- Reebok Nano X3
(72, 57),  -- 41
(73, 58),  -- 42
-- IKEA BILLY
(74, 8),   -- Bianco
(75, 20),  -- Rovere (usiamo 20 = Pelle come placeholder; nei dati reali sarebbe un valore a parte)
-- Nike Adidas colori extra
(34, 7),   -- Nero (su Ultraboost 41)
(35, 8),   -- Bianco (su Ultraboost 42)
(36, 10);  -- Blu (su Ultraboost 43)

-- ===================== PRODUCT IMAGES =====================

INSERT INTO product_images (id_variant, filename, mime_type, priority) VALUES
(1,  'iphone15pro_128_black.jpg',       'image/jpeg', 1),
(2,  'iphone15pro_256_black.jpg',       'image/jpeg', 1),
(3,  'iphone15pro_512_black.jpg',       'image/jpeg', 1),
(4,  's24ultra_256_titanium.jpg',       'image/jpeg', 1),
(5,  's24ultra_512_titanium.jpg',       'image/jpeg', 1),
(6,  'sony_wh1000xm5_black.jpg',        'image/jpeg', 1),
(7,  'sony_wh1000xm5_white.jpg',        'image/jpeg', 1),
(8,  'bose_qc45_black.jpg',             'image/jpeg', 1),
(9,  'bose_qc45_grey.jpg',              'image/jpeg', 1),
(10, 'logitech_mx3s_black.jpg',         'image/jpeg', 1),
(11, 'logitech_mx3s_grey.jpg',          'image/jpeg', 1),
(12, 'dell_xps15_8gb.jpg',              'image/jpeg', 1),
(13, 'dell_xps15_16gb.jpg',             'image/jpeg', 1),
(14, 'hp_spectre_8gb.jpg',              'image/jpeg', 1),
(15, 'hp_spectre_16gb.jpg',             'image/jpeg', 1),
(16, 'xiaomi13t_128gb.jpg',             'image/jpeg', 1),
(17, 'xiaomi13t_256gb.jpg',             'image/jpeg', 1),
(18, 'huawei_matepro_wifi.jpg',         'image/jpeg', 1),
(19, 'ps5slim_std.jpg',                 'image/jpeg', 1),
(20, 'philips_hue_starter.jpg',         'image/jpeg', 1),
(21, 'dyson_v15.jpg',                   'image/jpeg', 1),
(22, 'logitech_gpro_white.jpg',         'image/jpeg', 1),
(23, 'logitech_gpro_black.jpg',         'image/jpeg', 1),
(24, 'applewatch9_40mm.jpg',            'image/jpeg', 1),
(25, 'applewatch9_45mm.jpg',            'image/jpeg', 1),
(26, 'samsung_qled65.jpg',              'image/jpeg', 1),
(27, 'sony_a7c2.jpg',                   'image/jpeg', 1),
(28, 'bosch_frigo.jpg',                 'image/jpeg', 1),
(29, 'nike_am270_40.jpg',               'image/jpeg', 1),
(30, 'nike_am270_41.jpg',               'image/jpeg', 1),
(31, 'nike_am270_42.jpg',               'image/jpeg', 1),
(32, 'nike_am270_43.jpg',               'image/jpeg', 1),
(33, 'nike_am270_44.jpg',               'image/jpeg', 1),
(34, 'adidas_ub23_41_black.jpg',        'image/jpeg', 1),
(35, 'adidas_ub23_42_white.jpg',        'image/jpeg', 1),
(36, 'adidas_ub23_43_blue.jpg',         'image/jpeg', 1),
(41, 'nike_techfleece_s.jpg',           'image/jpeg', 1),
(42, 'nike_techfleece_m.jpg',           'image/jpeg', 1),
(43, 'nike_techfleece_l.jpg',           'image/jpeg', 1),
(44, 'nike_techfleece_xl.jpg',          'image/jpeg', 1),
(45, 'adidas_trefoil_s.jpg',            'image/jpeg', 1),
(48, 'levis501_m.jpg',                  'image/jpeg', 1),
(49, 'levis501_l.jpg',                  'image/jpeg', 1),
(51, 'zara_blazer_s.jpg',               'image/jpeg', 1),
(52, 'zara_blazer_m.jpg',               'image/jpeg', 1),
(54, 'hm_parka_m.jpg',                  'image/jpeg', 1),
(74, 'ikea_billy_white.jpg',            'image/jpeg', 1),
(76, 'ikea_poang.jpg',                  'image/jpeg', 1),
(77, 'philips_airfryer.jpg',            'image/jpeg', 1),
(80, 'philips_caffe.jpg',               'image/jpeg', 1),
(81, 'dyson_purifier.jpg',              'image/jpeg', 1),
(83, 'ikea_kallax.jpg',                 'image/jpeg', 1),
(84, 'ikea_soderhamn.jpg',              'image/jpeg', 1),
(87, 'ikea_hemnes_letto.jpg',           'image/jpeg', 1),
(89, 'ikea_alex_scrivania.jpg',         'image/jpeg', 1),
(90, 'philips_smartplug.jpg',           'image/jpeg', 1);

-- ===================== REVIEWS =====================

INSERT INTO reviews (id_user, id_product, descriz, n_stars) VALUES
(1,  1,  'iPhone eccezionale, velocità incredibile e fotocamera professionale. Vale ogni centesimo!', 5),
(2,  1,  'Ottimo smartphone, ma il prezzo è davvero alto. Le foto vengono meravigliose.',             4),
(3,  2,  'La S Pen è fantastica per prendere appunti. Schermo superlativo. Consigliato.',             5),
(4,  3,  'Cancellazione del rumore impressionante. Perfetta per il lavoro da remoto.',                5),
(5,  3,  'Ottime cuffie, un po\' scomode dopo ore di utilizzo, ma la qualità audio è top.',           4),
(6,  4,  'Suono bilanciato e confortevole. Non battono le Sony ma sono comunque eccellenti.',         4),
(7,  5,  'Il mouse migliore che abbia mai usato. Scroll magnetico fantastico.',                       5),
(8,  6,  'Display OLED stupendo, laptop velocissimo. Leggero e portatile.',                          5),
(9,  6,  'Ottimo laptop ma scalda un po\' sotto carico pesante. Display magnifico.',                  4),
(10, 7,  'Versatile e potente, perfetto come ibrido. La penna touch è precisa.',                     4),
(1,  10, 'PlayStation 5 Slim è compatta e silenziosa. I giochi in 4K sono uno spettacolo.',          5),
(2,  12, 'Dyson V15 aspira tutto, il laser per la polvere è una chicca geniale.',                    5),
(3,  14, 'Apple Watch preciso e utile. L\'autonomia potrebbe essere migliore ma è accettabile.',     4),
(4,  18, 'Nike Air Max comode fin dal primo giorno. Ottima ammortizzazione.',                        5),
(5,  19, 'Adidas Ultraboost le migliori scarpe da running. Correre non è mai stato così comodo.',    5),
(6,  22, 'Felpa Nike Tech Fleece leggerissima ma calda. Qualità premium.',                           5),
(7,  24, 'Jeans Levi\'s 501 classici, durano per anni. Taglia fedele.',                             4),
(8,  33, 'Air Force 1 iconiche, stile senza tempo. Tomaia in pelle di qualità.',                    5),
(9,  35, 'IKEA BILLY ottima libreria, facile da montare. Molto spazio e prezzo imbattibile.',        4),
(10, 37, 'Airfryer Philips XXL eccellente. Cucino per 4 persone senza problemi, velocissimo.',      5),
(11, 40, 'Macchina caffè Philips perfetta. Espresso cremoso ogni mattina. Facile da pulire.',        5),
(12, 41, 'Dyson Purifier silenzioso ed efficace. Aria in casa decisamente più pulita.',              5),
(1,  44, 'Divano IKEA comodissimo, si monta facilmente. Rivestimento lavabile, ottima scelta.',     4),
(2,  47, 'Letto IKEA solido e bello esteticamente. Legno di qualità. Montaggio semplice.',          5),
(3,  50, 'Smart plug utilissima, compatibile con tutto. Monitoraggio energetico molto preciso.',     4);

-- ===================== ORDER ADDRESS (snapshot) =====================

INSERT INTO order_address (id, full_name, email, telephone, country, city, street_name, house_number, postal_code) VALUES
(1,  'Marco Rossi',       'marco.rossi@email.it',       '+39 333 1234567', 'Italia', 'Milano',  'Via Torino',        '15',  '20123'),
(2,  'Giulia Bianchi',    'giulia.bianchi@email.it',    '+39 347 2345678', 'Italia', 'Roma',    'Via del Corso',     '88',  '00186'),
(3,  'Luca Ferrari',      'luca.ferrari@email.it',      '+39 320 3456789', 'Italia', 'Torino',  'Corso Francia',     '220', '10141'),
(4,  'Sara Russo',        'sara.russo@email.it',        '+39 366 4567890', 'Italia', 'Napoli',  'Via Toledo',        '7',   '80132'),
(5,  'Andrea Conti',      'andrea.conti@email.it',      '+39 380 5678901', 'Italia', 'Bologna', 'Via Indipendenza',  '34',  '40121'),
(6,  'Elena Mancini',     'elena.mancini@email.it',     '+39 338 6789012', 'Italia', 'Firenze', 'Via Calzaiuoli',    '12',  '50122'),
(7,  'Davide Greco',      'davide.greco@email.it',      '+39 349 7890123', 'Italia', 'Venezia', 'Rio Terà San Polo', '1',   '30125'),
(8,  'Chiara Ricci',      'chiara.ricci@email.it',      '+39 377 8901234', 'Italia', 'Bari',    'Corso Vittorio Emanuele','55','70122'),
(9,  'Matteo Lombardi',   'matteo.lombardi@email.it',   '+39 391 9012345', 'Italia', 'Palermo', 'Via Maqueda',       '180', '90133'),
(10, 'Valentina Galli',   'valentina.galli@email.it',   '+39 328 0123456', 'Italia', 'Genova',  'Via XX Settembre',  '3',   '16121'),
(11, 'Simone Costa',      'simone.costa@email.it',      '+39 340 1234560', 'Italia', 'Catania', 'Via Etnea',         '290', '95128'),
(12, 'Federica Esposito', 'federica.esposito@email.it', '+39 351 2345670', 'Italia', 'Verona',  'Corso Porta Borsari','22', '37121'),
(13, 'Marco Rossi',       'marco.rossi@email.it',       '+39 333 1234567', 'Italia', 'Milano',  'Via Torino',        '15',  '20123'),
(14, 'Giulia Bianchi',    'giulia.bianchi@email.it',    '+39 347 2345678', 'Italia', 'Roma',    'Via del Corso',     '88',  '00186'),
(15, 'Luca Ferrari',      'luca.ferrari@email.it',      '+39 320 3456789', 'Italia', 'Torino',  'Corso Francia',     '220', '10141'),
(16, 'Sara Russo',        'sara.russo@email.it',        '+39 366 4567890', 'Italia', 'Napoli',  'Via Toledo',        '7',   '80132'),
(17, 'Andrea Conti',      'andrea.conti@email.it',      '+39 380 5678901', 'Italia', 'Bologna', 'Via Indipendenza',  '34',  '40121'),
(18, 'Elena Mancini',     'elena.mancini@email.it',     '+39 338 6789012', 'Italia', 'Firenze', 'Via Calzaiuoli',    '12',  '50122'),
(19, 'Davide Greco',      'davide.greco@email.it',      '+39 349 7890123', 'Italia', 'Venezia', 'Rio Terà San Polo', '1',   '30125'),
(20, 'Chiara Ricci',      'chiara.ricci@email.it',      '+39 377 8901234', 'Italia', 'Bari',    'Corso Vittorio Emanuele','55','70122'),
(21, 'Matteo Lombardi',   'matteo.lombardi@email.it',   '+39 391 9012345', 'Italia', 'Palermo', 'Via Maqueda',       '180', '90133'),
(22, 'Valentina Galli',   'valentina.galli@email.it',   '+39 328 0123456', 'Italia', 'Genova',  'Via XX Settembre',  '3',   '16121'),
(23, 'Simone Costa',      'simone.costa@email.it',      '+39 340 1234560', 'Italia', 'Catania', 'Via Etnea',         '290', '95128'),
(24, 'Federica Esposito', 'federica.esposito@email.it', '+39 351 2345670', 'Italia', 'Verona',  'Corso Porta Borsari','22', '37121'),
(25, 'Marco Rossi',       'marco.rossi@email.it',       '+39 333 1234567', 'Italia', 'Milano',  'Via Torino',        '15',  '20123');

-- ===================== ORDERS =====================

INSERT INTO orders (id, id_user, id_status, id_address, created_at) VALUES
(1,  1,  5, 1,  '2025-01-05 10:23:00'),
(2,  2,  5, 2,  '2025-01-12 14:35:00'),
(3,  3,  5, 3,  '2025-01-20 09:10:00'),
(4,  4,  4, 4,  '2025-02-03 16:45:00'),
(5,  5,  4, 5,  '2025-02-10 11:00:00'),
(6,  6,  3, 6,  '2025-02-18 13:20:00'),
(7,  7,  2, 7,  '2025-02-25 08:55:00'),
(8,  8,  1, 8,  '2025-03-01 17:30:00'),
(9,  9,  5, 9,  '2025-03-07 12:10:00'),
(10, 10, 5, 10, '2025-03-14 10:00:00'),
(11, 11, 6, 11, '2025-03-20 15:40:00'),
(12, 12, 7, 12, '2025-03-25 09:30:00'),
(13, 1,  5, 13, '2025-04-02 11:15:00'),
(14, 2,  4, 14, '2025-04-10 14:50:00'),
(15, 3,  3, 15, '2025-04-18 16:00:00'),
(16, 4,  5, 16, '2025-04-25 10:30:00'),
(17, 5,  2, 17, '2025-05-02 09:45:00'),
(18, 6,  5, 18, '2025-05-08 13:00:00'),
(19, 7,  4, 19, '2025-05-12 15:20:00'),
(20, 8,  5, 20, '2025-05-19 11:10:00'),
(21, 9,  1, 21, '2025-06-01 08:30:00'),
(22, 10, 5, 22, '2025-06-08 12:45:00'),
(23, 11, 5, 23, '2025-06-15 14:00:00'),
(24, 12, 3, 24, '2025-06-22 10:20:00'),
(25, 1,  5, 25, '2025-07-01 09:00:00');

-- ===================== ORDER DETAILS =====================

INSERT INTO order_details (id_order, id_variant, current_u_price, quantity) VALUES
-- Ordine 1: iPhone 15 Pro 256GB + Logitech MX Master
(1,  2,  1399.00, 1),
(1,  10, 109.00,  1),
-- Ordine 2: Sony WH-1000XM5 nero
(2,  6,  349.00,  1),
-- Ordine 3: Adidas Ultraboost 42 + Levi's 501 L
(3,  35, 179.00,  1),
(3,  49, 109.00,  1),
-- Ordine 4: Dell XPS 15 16GB
(4,  13, 1899.00, 1),
-- Ordine 5: Nike Air Max 270 42 + Nike Tech Fleece M
(5,  31, 129.00,  1),
(5,  42, 119.00,  1),
-- Ordine 6: PlayStation 5 Slim x2
(6,  19, 449.00,  2),
-- Ordine 7: Philips Airfryer + Smart Plug
(7,  77, 249.00,  1),
(7,  90, 29.00,   2),
-- Ordine 8: Samsung Galaxy S24 Ultra 256GB
(8,  5,  1499.00, 1),
-- Ordine 9: IKEA BILLY bianco + IKEA Poäng
(9,  74, 89.00,   2),
(9,  76, 149.00,  1),
-- Ordine 10: Apple Watch S9 45mm + Philips Hue Starter
(10, 25, 479.00,  1),
(10, 20, 159.00,  1),
-- Ordine 11: annullato — HP Spectre 16GB
(11, 15, 1999.00, 1),
-- Ordine 12: rimborsato — Dyson V15
(12, 21, 649.00,  1),
-- Ordine 13: Xiaomi 13T 256GB + Logitech G Pro bianco
(13, 17, 749.00,  1),
(13, 22, 159.00,  1),
-- Ordine 14: Adidas Trefoil Tee S + Zara Blazer M
(14, 45, 29.00,   2),
(14, 52, 149.00,  1),
-- Ordine 15: Philips Macchina Caffè
(15, 80, 599.00,  1),
-- Ordine 16: Reebok Classic 41 + Reebok Nano X3 41
(16, 39, 79.00,   1),
(16, 72, 129.00,  1),
-- Ordine 17: IKEA KALLAX + IKEA Alex Scrivania
(17, 83, 99.00,   1),
(17, 89, 179.00,  1),
-- Ordine 18: Puma RS-X 41 + H&M Parka M
(18, 37, 89.00,   1),
(18, 54, 89.00,   1),
-- Ordine 19: Dyson Purifier Hot+Cool
(19, 81, 549.00,  1),
-- Ordine 20: Bose QC45 nero + Philips Blender
(20, 8,  299.00,  1),
(20, 85, 79.00,   1),
-- Ordine 21: Huawei MatePad Pro
(21, 18, 749.00,  1),
-- Ordine 22: Nike Air Force 1 42 x2 + Nike Dri-FIT M
(22, 71, 109.00,  2),
(22, 57, 34.00,   3),
-- Ordine 23: Philips Serie 9000 Ferro + Steam Generator
(23, 78, 89.00,   1),
(23, 82, 299.00,  1),
-- Ordine 24: IKEA HEMNES Letto + IKEA SÖDERHAMN Divano
(24, 87, 299.00,  1),
(24, 84, 649.00,  1),
-- Ordine 25: Sony Alpha 7C II
(25, 27, 2299.00, 1);

-- ===================== PAYMENTS =====================

INSERT INTO payments (id_order, id_status, id_method, total, created_at) VALUES
(1,  2, 1, 1508.00, '2025-01-05 10:25:00'),
(2,  2, 2,  349.00, '2025-01-12 14:37:00'),
(3,  2, 1,  288.00, '2025-01-20 09:12:00'),
(4,  2, 3, 1899.00, '2025-02-03 16:47:00'),
(5,  2, 5,  248.00, '2025-02-10 11:02:00'),
(6,  2, 1,  898.00, '2025-02-18 13:22:00'),
(7,  2, 6,  307.00, '2025-02-25 08:57:00'),
(8,  1, 2, 1499.00, '2025-03-01 17:32:00'),
(9,  2, 1,  327.00, '2025-03-07 12:12:00'),
(10, 2, 5,  638.00, '2025-03-14 10:02:00'),
(11, 1, 1, 1999.00, '2025-03-20 15:42:00'),
(12, 4, 2,  649.00, '2025-03-25 09:32:00'),
(13, 2, 1,  908.00, '2025-04-02 11:17:00'),
(14, 2, 6,  207.00, '2025-04-10 14:52:00'),
(15, 2, 3,  599.00, '2025-04-18 16:02:00'),
(16, 2, 1,  208.00, '2025-04-25 10:32:00'),
(17, 2, 2,  278.00, '2025-05-02 09:47:00'),
(18, 2, 5,  178.00, '2025-05-08 13:02:00'),
(19, 2, 1,  549.00, '2025-05-12 15:22:00'),
(20, 2, 6,  378.00, '2025-05-19 11:12:00'),
(21, 1, 2,  749.00, '2025-06-01 08:32:00'),
(22, 2, 1,  320.00, '2025-06-08 12:47:00'),
(23, 2, 3,  388.00, '2025-06-15 14:02:00'),
(24, 2, 1,  948.00, '2025-06-22 10:22:00'),
(25, 2, 2, 2299.00, '2025-07-01 09:02:00');