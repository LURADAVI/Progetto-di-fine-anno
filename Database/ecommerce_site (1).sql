-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Creato il: Mag 04, 2026 alle 11:41
-- Versione del server: 10.4.32-MariaDB
-- Versione PHP: 8.0.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `ecommerce_site`
--

-- --------------------------------------------------------

--
-- Struttura della tabella `addresses`
--

CREATE TABLE `addresses` (
  `id` int(11) NOT NULL,
  `country` varchar(100) NOT NULL,
  `city` varchar(200) NOT NULL,
  `street_name` varchar(200) NOT NULL,
  `house_number` varchar(15) NOT NULL,
  `postal_code` varchar(15) DEFAULT NULL,
  `hashed` varchar(64) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `is_active` tinyint(1) DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dump dei dati per la tabella `addresses`
--

INSERT INTO `addresses` (`id`, `country`, `city`, `street_name`, `house_number`, `postal_code`, `hashed`, `created_at`, `is_active`) VALUES
(1, 'Italia', 'Legnano', 'Corso Giuseppe Garibaldi', '12', '20025', 'ed69983d707fc66bc3e5b970a4d77866bf6c6c7e', '2026-05-04 06:58:50', 1);

-- --------------------------------------------------------

--
-- Struttura della tabella `address_types`
--

CREATE TABLE `address_types` (
  `id` int(11) NOT NULL,
  `descriz` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Struttura della tabella `attributes`
--

CREATE TABLE `attributes` (
  `id` int(11) NOT NULL,
  `descriz` varchar(100) NOT NULL,
  `is_filterable` tinyint(1) DEFAULT 1,
  `is_variation` tinyint(1) DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Struttura della tabella `attribute_values`
--

CREATE TABLE `attribute_values` (
  `id` int(11) NOT NULL,
  `id_attribute` int(11) NOT NULL,
  `descriz` varchar(200) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Struttura della tabella `brands`
--

CREATE TABLE `brands` (
  `id` int(11) NOT NULL,
  `descriz` varchar(200) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Struttura della tabella `categories`
--

CREATE TABLE `categories` (
  `id` int(11) NOT NULL,
  `descriz` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dump dei dati per la tabella `categories`
--

INSERT INTO `categories` (`id`, `descriz`) VALUES
(24, 'Abbigliamento'),
(35, 'Alimentari'),
(29, 'Auto e Moto'),
(30, 'Bellezza'),
(23, 'Casa e Cucina'),
(21, 'Elettronica'),
(34, 'Fai da te'),
(38, 'Film e TV'),
(33, 'Giardino e Giardinaggio'),
(32, 'Giochi e Giocattoli'),
(22, 'Informatica'),
(26, 'Libri'),
(37, 'Musica e CD'),
(36, 'Prima infanzia'),
(39, 'Prodotti per animali'),
(31, 'Salute e Cura della persona'),
(25, 'Scarpe e Borse'),
(28, 'Sport e Tempo libero'),
(40, 'Ufficio e Cancelleria'),
(27, 'Videogiochi');

-- --------------------------------------------------------

--
-- Struttura della tabella `orders`
--

CREATE TABLE `orders` (
  `id` int(11) NOT NULL,
  `id_user` int(11) NOT NULL,
  `id_status` int(11) NOT NULL,
  `id_address` int(11) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Struttura della tabella `order_address`
--

CREATE TABLE `order_address` (
  `id` int(11) NOT NULL,
  `full_name` varchar(250) NOT NULL,
  `email` varchar(150) NOT NULL,
  `telephone` varchar(20) DEFAULT NULL,
  `country` varchar(100) NOT NULL,
  `city` varchar(200) NOT NULL,
  `street_name` varchar(200) NOT NULL,
  `house_number` varchar(15) NOT NULL,
  `postal_code` varchar(15) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Struttura della tabella `order_details`
--

CREATE TABLE `order_details` (
  `id` int(11) NOT NULL,
  `id_order` int(11) NOT NULL,
  `id_variant` int(11) NOT NULL,
  `current_u_price` decimal(10,2) NOT NULL,
  `quantity` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Struttura della tabella `order_statuses`
--

CREATE TABLE `order_statuses` (
  `id` int(11) NOT NULL,
  `descriz` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Struttura della tabella `payments`
--

CREATE TABLE `payments` (
  `id` int(11) NOT NULL,
  `id_order` int(11) NOT NULL,
  `id_status` int(11) NOT NULL,
  `id_method` int(11) NOT NULL,
  `total` decimal(20,2) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Struttura della tabella `payment_methods`
--

CREATE TABLE `payment_methods` (
  `id` int(11) NOT NULL,
  `descriz` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Struttura della tabella `payment_statuses`
--

CREATE TABLE `payment_statuses` (
  `id` int(11) NOT NULL,
  `descriz` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Struttura della tabella `products`
--

CREATE TABLE `products` (
  `id` int(11) NOT NULL,
  `id_brand` int(11) DEFAULT NULL,
  `id_seller` int(11) NOT NULL,
  `nome` varchar(500) NOT NULL,
  `description` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dump dei dati per la tabella `products`
--

INSERT INTO `products` (`id`, `id_brand`, `id_seller`, `nome`, `description`) VALUES
(1, NULL, 1, 'iPhone 15 Pro Max', 'Titanio naturale, 256GB, fotocamera 48MP.'),
(2, NULL, 1, 'MacBook Air M3', 'Display Liquid Retina 13.6 pollici, 8GB RAM.'),
(3, NULL, 1, 'Samsung Galaxy S24 Ultra', 'Display QHD+, 512GB, S-Pen inclusa.'),
(4, NULL, 1, 'Sony WH-1000XM5', 'Cuffie Noise Cancelling wireless, colore nero.'),
(5, NULL, 1, 'Apple Watch Series 9', 'Cassa in alluminio, cinturino Sport Loop.'),
(6, NULL, 1, 'Samsung Galaxy Tab S9', 'Tablet 11 pollici, 128GB, WiFi.'),
(7, NULL, 1, 'Sony PlayStation 5 Slim', 'Versione disco, 1TB SSD, bianco.'),
(8, NULL, 1, 'Bosch Lavatrice Serie 6', 'Carico 9kg, classe energetica A.'),
(9, NULL, 1, 'iPad Pro 12.9', 'Chip M2, Liquid Retina XDR, 256GB.'),
(10, NULL, 1, 'Sony Alpha 7 IV', 'Fotocamera mirrorless full-frame.'),
(11, NULL, 1, 'Samsung Monitor Odyssey', 'Curvo, 32 pollici, 240Hz.'),
(12, NULL, 1, 'Bosch Frigorifero NoFrost', 'Combinato, finitura acciaio inox.'),
(13, NULL, 1, 'AirPods Pro 2', 'Cancellazione attiva del rumore.'),
(14, NULL, 1, 'Samsung Galaxy Buds 2', 'Auricolari bluetooth con ANC.'),
(15, NULL, 1, 'Sony Soundbar HT-S40R', 'Sistema home cinema 5.1 ch.'),
(16, NULL, 2, 'Nike Air Force 1', 'Scarpe basse, colore bianco classico.'),
(17, NULL, 2, 'Adidas Stan Smith', 'Sneaker iconiche in pelle ecosostenibile.'),
(18, NULL, 2, 'Levi\'s 501 Original', 'Jeans taglio dritto, lavaggio medio.'),
(19, NULL, 2, 'Nike Tech Fleece', 'Felpa con cappuccio e zip, grigio melange.'),
(20, NULL, 2, 'Adidas Ultraboost', 'Scarpe da corsa ad alte prestazioni.'),
(21, NULL, 2, 'Levi\'s Trucker Jacket', 'Giacca di jeans classica, blu scuro.'),
(22, NULL, 2, 'Nike Jordan 1 Mid', 'Sneaker basket, colori rosso e nero.'),
(23, NULL, 2, 'Adidas Tiro Pantaloni', 'Pantaloni da allenamento sportivi.'),
(24, NULL, 2, 'Levi\'s T-Shirt Basic', 'Logo Batwing frontale, cotone bianco.'),
(25, NULL, 2, 'Nike Pro Training', 'Top a compressione a maniche lunghe.'),
(26, NULL, 2, 'Adidas Originals Gazelle', 'Sneaker scamosciate, blu navy.'),
(27, NULL, 2, 'Levi\'s 511 Slim Fit', 'Pantaloni slim stretch, nero.'),
(28, NULL, 2, 'Nike Heritage Zaino', 'Zaino casual per la scuola, nero.'),
(29, NULL, 2, 'Adidas Berretto Cuff', 'Berretto in maglia con logo ricamato.'),
(30, NULL, 2, 'Levi\'s Cintura in Pelle', 'Chiusura con fibbia classica.'),
(31, NULL, 3, 'Il Signore degli Anelli', 'Edizione illustrata da Alan Lee.'),
(32, NULL, 3, 'Harry Potter e la Pietra Filosofale', 'Prima edizione tascabile.'),
(33, NULL, 3, '1984 - George Orwell', 'Classico distopico, copertina rigida.'),
(34, NULL, 3, 'Dune - Frank Herbert', 'Romanzo di fantascienza epica.'),
(35, NULL, 3, 'Il Nome della Rosa', 'Giallo storico di Umberto Eco.'),
(36, NULL, 3, 'Cronache di Narnia', 'Raccolta completa dei sette libri.'),
(37, NULL, 3, 'Sherlock Holmes Omnibus', 'Tutti i racconti e i romanzi di Doyle.'),
(38, NULL, 3, 'La Divina Commedia', 'Edizione commentata per studenti.'),
(39, NULL, 3, 'Fondazione - Isaac Asimov', 'Il primo capitolo della saga galattica.'),
(40, NULL, 3, 'Piccole Donne', 'Classico della letteratura per ragazzi.'),
(41, NULL, 3, 'Cime Tempestose', 'Romanzo di Emily Brontë, ediz. speciale.'),
(42, NULL, 3, 'L\'Alchimista', 'Bestseller di Paulo Coelho.'),
(43, NULL, 3, 'Il Codice Da Vinci', 'Thriller di Dan Brown.'),
(44, NULL, 3, 'Odissea - Omero', 'Traduzione moderna in versi.'),
(45, NULL, 3, 'Sapiens: Da animali a dèi', 'Saggio storico di Harari.'),
(46, NULL, 4, 'Bosch Mixer a Immersione', 'Potenza 800W, accessori inclusi.'),
(47, NULL, 4, 'Bosch Tostapane Serie 4', 'Due scomparti, design elegante.'),
(48, NULL, 4, 'Bosch Bollitore Elettrico', 'Capacità 1.7L, spegnimento auto.'),
(49, NULL, 4, 'Set Padelle Antiaderenti', '3 pezzi (20, 24, 28 cm) per induzione.'),
(50, NULL, 4, 'Coltello da Chef Professionale', 'Acciaio inossidabile tedesco.'),
(51, NULL, 4, 'Macchina Caffè Espresso', 'Pressione 15 bar, serbatoio 1L.'),
(52, NULL, 4, 'Bilancia da Cucina Digitale', 'Precisione 1g, portata 5kg.'),
(53, NULL, 4, 'Set 6 Calici Vino Rosso', 'Cristallo trasparente, 450ml.'),
(54, NULL, 4, 'Friggitrice ad Aria 5L', 'Cottura senza olio, display touch.'),
(55, NULL, 4, 'Robot Aspirapolvere Smart', 'Mappatura laser e controllo app.'),
(56, NULL, 4, 'Portapane in Legno', 'Design vintage per cucina moderna.'),
(57, NULL, 4, 'Set Posate 24 Pezzi', 'Acciaio lucido per 6 persone.'),
(58, NULL, 4, 'Tagliere in Bambù XXL', 'Superficie resistente per affettare.'),
(59, NULL, 4, 'Lampada da Tavolo LED', 'Luce calda regolabile, USB.'),
(60, NULL, 4, 'Cuscini Arredo velluto', 'Set di 2, colore blu balena.'),
(61, NULL, 5, 'Nike Pallone Calcio', 'Modello professionale FIFA Quality.'),
(62, NULL, 5, 'Adidas Tappetino Yoga', 'Spessore 10mm antiscivolo.'),
(63, NULL, 5, 'Nike Guanti Palestra', 'Protezione palmo e supporto polso.'),
(64, NULL, 5, 'Borraccia Termica 1L', 'Mantiene freddo 24h, acciaio.'),
(65, NULL, 5, 'Set Manubri 10kg', '2 manubri da 5kg rivestiti in neoprene.'),
(66, NULL, 5, 'Borsa Sportiva 40L', 'Scomparto scarpe separato.'),
(67, NULL, 5, 'Racchetta Tennis Carbonio', 'Leggera per principianti e intermedi.'),
(68, NULL, 5, 'Bici Mountain Bike 29\"', 'Telaio alluminio, cambio 21 marce.'),
(69, NULL, 5, 'Tenda Campeggio 3 Persone', 'Impermeabile e montaggio rapido.'),
(70, NULL, 5, 'Sacco a Pelo Termico', 'Temperatura comfort 0 gradi.'),
(71, NULL, 5, 'Zaino Trekking 60L', 'Schienale traspirante e coprizaino.'),
(72, NULL, 5, 'Smartwatch Fitness', 'GPS integrato e cardiofrequenzimetro.'),
(73, NULL, 5, 'Occhiali Ciclismo Polarizzati', 'Protezione UV400, montatura leggera.'),
(74, NULL, 5, 'Panca Pesi Regolabile', 'Struttura solida per home gym.'),
(75, NULL, 5, 'Corda per Saltare Speed', 'Cavo d\'acciaio regolabile.'),
(76, NULL, 6, 'Barilla Fusilli 500g', 'Pasta di semola grano duro.'),
(77, NULL, 6, 'Barilla Sugo Pomodoro', 'Base basilico, 400g in vetro.'),
(78, NULL, 6, 'Barilla Biscotti Macine', 'Frollini con panna fresca.'),
(79, NULL, 6, 'Olio Extravergine 1L', 'Estratto a freddo, origine Italia.'),
(80, NULL, 6, 'Vino Chianti DOCG', 'Bottiglia 750ml, annata 2022.'),
(81, NULL, 6, 'Caffè in Grani 1kg', 'Miscela arabica e robusta.'),
(82, NULL, 6, 'Cioccolato Fondente 70%', 'Tavoletta 100g, cacao pregiato.'),
(83, NULL, 6, 'Miele d\'Acacia 500g', 'Biologico e artigianale.'),
(84, NULL, 6, 'Parmigiano Reggiano 24m', 'Confezione sottovuoto 300g.'),
(85, NULL, 6, 'Aceto Balsamico Modena', 'Invecchiato, bottiglia 250ml.'),
(86, NULL, 6, 'Riso Carnaroli 1kg', 'Ideale per risotti cremosi.'),
(87, NULL, 6, 'Confettura di Albicocche', 'Frutta 70%, vasetto 330g.'),
(88, NULL, 6, 'Taralli Pugliesi 250g', 'Fatti a mano con olio d\'oliva.'),
(89, NULL, 6, 'Thè Verde in Foglie', 'Confezione regalo 100g.'),
(90, NULL, 6, 'Sale Rosa Himalaya 1kg', 'Grana grossa per macinino.'),
(91, NULL, 7, 'Nintendo Switch OLED', 'Display 7 pollici, Joy-Con bianchi.'),
(92, NULL, 7, 'Zelda: Tears of Kingdom', 'Gioco per Nintendo Switch.'),
(93, NULL, 7, 'Sony DualSense Edge', 'Controller wireless pro per PS5.'),
(94, NULL, 7, 'LEGO Star Wars Millennium Falcon', 'Set di costruzione collezionisti.'),
(95, NULL, 7, 'Mario Kart 8 Deluxe', 'Il gioco di corse più amato.'),
(96, NULL, 7, 'Sony Cuffie Pulse 3D', 'Audio 3D per console PlayStation.'),
(97, NULL, 7, 'Mouse Gaming RGB', 'Sensore 16000 DPI programmabile.'),
(98, NULL, 7, 'Tastiera Meccanica', 'Switch blu, layout italiano.'),
(99, NULL, 7, 'Sedia Gaming Ergonomica', 'Pelle sintetica, supporto lombare.'),
(100, NULL, 7, 'Monitor 144Hz IPS', '27 pollici, tempo risposta 1ms.'),
(101, NULL, 7, 'Cavo HDMI 2.1 4K', 'Supporto 120Hz per PS5/Xbox.'),
(102, NULL, 7, 'Case PC Mid-Tower', 'Pannello vetro temperato, 3 ventole.'),
(103, NULL, 7, 'Alimentatore 750W Gold', 'Modulare, alta efficienza.'),
(104, NULL, 7, 'Webcam 1080p 60fps', 'Ideale per streaming e videochiamate.'),
(105, NULL, 7, 'Microfono a Condensatore', 'Connessione USB, supporto shock.'),
(106, NULL, 8, 'Set Tappetini Universali', 'Gomma resistente antiscivolo.'),
(107, NULL, 8, 'Olio Motore 5W-30 4L', 'Completamente sintetico.'),
(108, NULL, 8, 'Caricabatterie Auto 12V', 'Mantenitore di carica intelligente.'),
(109, NULL, 8, 'Lampadine LED H7', 'Luce bianca 6000K alta luminosità.'),
(110, NULL, 8, 'Kit Pulizia Auto Esterno', 'Shampoo, cera e panno microfibra.'),
(111, NULL, 8, 'Compressore Portatile', 'Gonfiatore pneumatici digitale.'),
(112, NULL, 8, 'Supporto Smartphone Auto', 'Aggancio bocchette aria magnetico.'),
(113, NULL, 8, 'Serratura Antifurto Volante', 'Acciaio temprato alta sicurezza.'),
(114, NULL, 8, 'Casco Moto Integrale', 'Taglia M, doppia visiera.'),
(115, NULL, 8, 'Guanti Moto Estivi', 'Protezioni nocche, traspiranti.'),
(116, NULL, 8, 'Bauletto Moto 30L', 'Piastra montaggio inclusa.'),
(117, NULL, 8, 'Sgrassatore Catena Moto', 'Spray 500ml alta efficacia.'),
(118, NULL, 8, 'Copertura Telo Moto XL', 'Impermeabile e anti-UV.'),
(119, NULL, 8, 'Specchietti Retrovisori End bar', 'Alluminio nero universali.'),
(120, NULL, 8, 'Kit Primo Soccorso Auto', 'Certificato DIN 13164.'),
(121, NULL, 9, 'Crema Viso Idratante', 'Acido ialuronico e vitamina E.'),
(122, NULL, 9, 'Siero Vitamina C', 'Illuminante e antiossidante.'),
(123, NULL, 9, 'Shampoo Ristrutturante', 'Senza solfati, per capelli secchi.'),
(124, NULL, 9, 'Maschera Argilla Verde', 'Purificante per pelli grasse.'),
(125, NULL, 9, 'Profumo Donna EDP 50ml', 'Note floreali e legnose.'),
(126, NULL, 9, 'Rasoio Elettrico Ricaricabile', 'Testine rotanti impermeabile.'),
(127, NULL, 9, 'Piastra per Capelli Ceramica', 'Riscaldamento rapido 230C.'),
(128, NULL, 9, 'Asciugacapelli Ionico', 'Potenza 2200W, colpo freddo.'),
(129, NULL, 9, 'Spazzolino Elettrico Sonic', '3 modalità pulizia, timer.'),
(130, NULL, 9, 'Set 12 Pennelli Trucco', 'Setole sintetiche alta qualità.'),
(131, NULL, 9, 'Smalto Semipermanente', 'Colore rosso scarlatto.'),
(132, NULL, 9, 'Olio Barba Idratante', 'Profumazione sandalo e agrumi.'),
(133, NULL, 9, 'Crema Solare SPF 50', 'Protezione alta, non unge.'),
(134, NULL, 9, 'Balsamo Labbra Karitè', 'Set da 3 stick nutrienti.'),
(135, NULL, 9, 'Gel Igienizzante Mani', 'Confezione risparmio 1L.'),
(136, NULL, 10, 'Carta A4 80g 500 fogli', 'Alta bianchezza per stampanti.'),
(137, NULL, 10, 'Set 10 Penne a Sfera', 'Inchiostro blu, punta media.'),
(138, NULL, 10, 'Agenda 2026 Giornaliera', 'Copertina rigida, formato A5.'),
(139, NULL, 10, 'Raccoglitore a Leva', 'Dorso 8cm, colore azzurro.'),
(140, NULL, 10, 'Calcolatrice Scientifica', 'Display 2 righe, 240 funzioni.'),
(141, NULL, 10, 'Zaino Porta PC 15.6\"', 'Protezione imbottita e USB.'),
(142, NULL, 10, 'Cucitrice da Tavolo', 'Corpo in metallo, punti inclusi.'),
(143, NULL, 10, 'Evidenziatori Set 4 colori', 'Punta a scalpello, neon.'),
(144, NULL, 10, 'Nastro Adesivo Trasparente', 'Pacco da 6 rotoli.'),
(145, NULL, 10, 'Mouse Pad Ergonomico', 'Supporto polso in memory foam.'),
(146, NULL, 10, 'Lavagna Bianca Magnetica', 'Misura 60x90cm, cornice alluminio.'),
(147, NULL, 10, 'Marker per Lavagna', 'Set 4 colori cancellabili.'),
(148, NULL, 10, 'Distruggi Documenti', 'Taglio a strisce, cestino 10L.'),
(149, NULL, 10, 'Post-it Note Gialle', 'Blocchetto 100 fogli autoadesivi.'),
(150, NULL, 10, 'Cartelle a Progetto', 'Dorso 5cm con elastico.');

-- --------------------------------------------------------

--
-- Struttura della tabella `product_attributes`
--

CREATE TABLE `product_attributes` (
  `id` int(11) NOT NULL,
  `id_product` int(11) DEFAULT NULL,
  `id_attribute_value` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Struttura della tabella `product_categories`
--

CREATE TABLE `product_categories` (
  `id` int(11) NOT NULL,
  `id_product` int(11) NOT NULL,
  `id_category` int(11) NOT NULL,
  `priority` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Struttura della tabella `product_images`
--

CREATE TABLE `product_images` (
  `id` int(11) NOT NULL,
  `id_variant` int(11) NOT NULL,
  `filename` varchar(64) NOT NULL,
  `mime_type` varchar(50) NOT NULL,
  `priority` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Struttura della tabella `product_variants`
--

CREATE TABLE `product_variants` (
  `id` int(11) NOT NULL,
  `id_product` int(11) NOT NULL,
  `price` decimal(10,2) NOT NULL,
  `discount_percent` decimal(5,2) DEFAULT 0.00,
  `stock` int(10) UNSIGNED NOT NULL,
  `reserved_stock` int(10) UNSIGNED DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Struttura della tabella `reviews`
--

CREATE TABLE `reviews` (
  `id` int(11) NOT NULL,
  `id_user` int(11) NOT NULL,
  `id_product` int(11) NOT NULL,
  `descriz` varchar(1000) NOT NULL,
  `n_stars` int(11) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ;

-- --------------------------------------------------------

--
-- Struttura della tabella `sellers`
--

CREATE TABLE `sellers` (
  `id` int(11) NOT NULL,
  `id_user` int(11) NOT NULL,
  `shop_name` varchar(255) NOT NULL,
  `vat_number` varchar(50) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dump dei dati per la tabella `sellers`
--

INSERT INTO `sellers` (`id`, `id_user`, `shop_name`, `vat_number`, `created_at`) VALUES
(1, 31, 'Tech Master Store', '01234567890', '2026-05-04 09:07:28'),
(2, 32, 'Moda Italiana Outlet', '12345678901', '2026-05-04 09:07:28'),
(3, 33, 'Libreria del Centro', '23456789012', '2026-05-04 09:07:28'),
(4, 34, 'Casa & Design Shop', '34567890123', '2026-05-04 09:07:28'),
(5, 35, 'Sport Extreme Online', '45678901234', '2026-05-04 09:07:28'),
(6, 36, 'Bio Gourmet Market', '56789012345', '2026-05-04 09:07:28'),
(7, 37, 'Gaming World Pro', '67890123456', '2026-05-04 09:07:28'),
(8, 38, 'Auto & Moto Accessori', '78901234567', '2026-05-04 09:07:28'),
(9, 39, 'Bellezza Naturale', '89012345678', '2026-05-04 09:07:28'),
(10, 40, 'Ufficio Moderno S.r.l.', '90123456789', '2026-05-04 09:07:28');

-- --------------------------------------------------------

--
-- Struttura della tabella `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `email` varchar(150) NOT NULL,
  `password` varchar(255) NOT NULL,
  `first_name` varchar(100) NOT NULL,
  `last_name` varchar(100) NOT NULL,
  `dob` date NOT NULL,
  `telephone` varchar(20) DEFAULT NULL,
  `profile_img` varchar(100) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dump dei dati per la tabella `users`
--

INSERT INTO `users` (`id`, `email`, `password`, `first_name`, `last_name`, `dob`, `telephone`, `profile_img`, `created_at`) VALUES
(1, 'francecolo@gmail.com', '$2y$10$MqsqbU/qd2WvGHqD9sb/UO9m6IgMnEn2ZqOo/KEexun/rwaHM/piu', 'Francesco', 'Colombo', '2026-05-17', '1234', NULL, '2026-05-04 06:52:39'),
(2, 'mario.rossi@example.com', '10487c8581423e8b2fbeed2b21c2cc53', 'Mario', 'Rossi', '1985-05-12', '3331234567', NULL, '2026-05-04 09:00:47'),
(3, 'luca.bianchi@example.com', '412c8d8b0f41d193687b58cac9b13b04', 'Luca', 'Bianchi', '1990-08-22', '3479876543', NULL, '2026-05-04 09:00:47'),
(4, 'giulia.verdi@example.com', '0f87709721525aeff58a9a37c2612f09', 'Giulia', 'Verdi', '1992-11-03', '3201122334', NULL, '2026-05-04 09:00:47'),
(5, 'anna.neri@example.com', 'acef62bc3fbcd94e4cb3d7a713cc597e', 'Anna', 'Neri', '1988-02-15', '3384455667', NULL, '2026-05-04 09:00:47'),
(6, 'paolo.gialli@example.com', '8b0e9ef95d98fb044f51f6a656b79563', 'Paolo', 'Gialli', '1988-07-25', '3297788990', NULL, '2026-05-04 09:00:47'),
(7, 'francesca.viola@example.com', '225522263a459c2e203019a805953efb', 'Francesca', 'Viola', '1995-12-10', '3405566778', NULL, '2026-05-04 09:00:47'),
(8, 'marco.bruni@example.com', 'f0c63a412da33d7af2d5dc527119df9f', 'Marco', 'Bruni', '1977-04-30', '3451122333', NULL, '2026-05-04 09:00:47'),
(9, 'elena.ferrari@example.com', '41b8b379d0e86e953ec2db5b43b24a60', 'Elena', 'Ferrari', '1991-09-14', '3318899001', NULL, '2026-05-04 09:00:47'),
(10, 'roberto.esposito@example.com', '16c02599ede671255dc9648b47e477f5', 'Roberto', 'Esposito', '1982-01-20', '3284455112', NULL, '2026-05-04 09:00:47'),
(11, 'simona.romano@example.com', 'ddc06189669c38e4e6babe9ad8c20421', 'Simona', 'Romano', '1994-06-05', '3346677889', NULL, '2026-05-04 09:00:47'),
(12, 'stefano.colombo@example.com', '53200b987364eb37949055c87c693754', 'Stefano', 'Colombo', '1990-03-18', '3392233445', NULL, '2026-05-04 09:00:47'),
(13, 'chiara.ricci@example.com', 'f51e6fb14048219753c043684f3cd0e5', 'Chiara', 'Ricci', '1987-10-22', '3485566112', NULL, '2026-05-04 09:00:47'),
(14, 'alessandro.marino@example.com', '0889d2b30a0fb8886c449b65d0084f5d', 'Alessandro', 'Marino', '1985-08-11', '3279988776', NULL, '2026-05-04 09:00:47'),
(15, 'valeria.greco@example.com', '480c24e5f3a6d3a99167b02ab2e59d14', 'Valeria', 'Greco', '1993-02-28', '3351122445', NULL, '2026-05-04 09:00:47'),
(16, 'davide.bruno@example.com', 'a9a0586ca6c40983e61c800efce1c510', 'Davide', 'Bruno', '1979-11-15', '3426677881', NULL, '2026-05-04 09:00:47'),
(17, 'marta.gallo@example.com', '4e3b515bc5b5db6eec9fde19a769cef7', 'Marta', 'Gallo', '1988-05-09', '3203344556', NULL, '2026-05-04 09:00:47'),
(18, 'giovanni.conti@example.com', '7f5ae0e54216bec36a999215850a9b8d', 'Giovanni', 'Conti', '1990-01-01', '3339988112', NULL, '2026-05-04 09:00:47'),
(19, 'alice.de_luca@example.com', 'bff8598667bd8fb6284039c4d0618b74', 'Alice', 'De Luca', '1996-07-19', '3497766554', NULL, '2026-05-04 09:00:47'),
(20, 'federico.costa@example.com', '362ce51f9c1fc3d438eb96dedcb89ba5', 'Federico', 'Costa', '1984-12-05', '3281122339', NULL, '2026-05-04 09:00:47'),
(21, 'silvia.giordano@example.com', '179d3501341ef8e0c88b2759fb679b99', 'Silvia', 'Giordano', '1992-04-14', '3314455662', NULL, '2026-05-04 09:00:47'),
(22, 'matteo.mancini@example.com', 'baa2880c5f3921422fb2470a6d10f23f', 'Matteo', 'Mancini', '1981-10-31', '3471122998', NULL, '2026-05-04 09:00:47'),
(23, 'laura.rizzo@example.com', '0d87ad0219b18caf48bf83364750b24a', 'Laura', 'Rizzo', '1995-03-22', '3298877665', NULL, '2026-05-04 09:00:47'),
(24, 'daniele.lombardi@example.com', 'd48d8cbb729829b9e96ef43434067219', 'Daniele', 'Lombardi', '1978-06-17', '3401122331', NULL, '2026-05-04 09:00:47'),
(25, 'sara.moretti@example.com', 'fdc6c804a64cc84a913d5c52bdb668c7', 'Sara', 'Moretti', '1989-09-08', '3345566771', NULL, '2026-05-04 09:00:47'),
(26, 'filippo.barbieri@example.com', '8d2fda842d150aa221cb4f0b7fec2175', 'Filippo', 'Barbieri', '1986-02-25', '3382233449', NULL, '2026-05-04 09:00:47'),
(27, 'claudia.fontana@example.com', '765b1b7eb36e8cc61fca1f471238762c', 'Claudia', 'Fontana', '1991-11-12', '3456677882', NULL, '2026-05-04 09:00:47'),
(28, 'emanuele.santoro@example.com', '1bec7e0661297a998a7844aacfc7d932', 'Emanuele', 'Santoro', '1983-05-20', '3271122335', NULL, '2026-05-04 09:00:47'),
(29, 'valentina.mariani@example.com', '7bf2872612cb5b1d5dc946d478aedc18', 'Valentina', 'Mariani', '1994-08-01', '3358899776', NULL, '2026-05-04 09:00:47'),
(30, 'andrea.rinaldi@example.com', '0691722459f503175c63e62d4ec0d7ec', 'Andrea', 'Rinaldi', '1980-01-15', '3421122337', NULL, '2026-05-04 09:00:47'),
(31, 'martina.caruso@example.com', '9119e41ecd83e8e11b891902b5843f29', 'Martina', 'Caruso', '1993-10-05', '3206677884', NULL, '2026-05-04 09:00:47'),
(32, 'simone.ferrara@example.com', '5a4287a80b8d5b10c165d015eac5ae3e', 'Simone', 'Ferrara', '1987-04-18', '3332233441', NULL, '2026-05-04 09:00:47'),
(33, 'erica.galli@example.com', '68af762f62debd3a6504b30f4c4f0eda', 'Erica', 'Galli', '1990-12-25', '3491122332', NULL, '2026-05-04 09:00:47'),
(34, 'riccardo.serra@example.com', '14b5f1edbeabc32a6ca28aa5dad3cf09', 'Riccardo', 'Serra', '1982-07-30', '3286677885', NULL, '2026-05-04 09:00:47'),
(35, 'noemi.pellegrini@example.com', 'f8da3716e69b9aae9d54bf9a636a7831', 'Noemi', 'Pellegrini', '1996-03-14', '3312233446', NULL, '2026-05-04 09:00:47'),
(36, 'gabriele.palumbo@example.com', '6473244e824d1ccb540cf0df4ac65c1d', 'Gabriele', 'Palumbo', '1985-09-22', '3476677880', NULL, '2026-05-04 09:00:47'),
(37, 'beatrice.sanna@example.com', '06f8cd3994da9744282891c8e7c5a5b6', 'Beatrice', 'Sanna', '1992-06-08', '3291122338', NULL, '2026-05-04 09:00:47'),
(38, 'lorenzo.farina@example.com', '1b4b9ce11b7cf48a7b1dfb2f67d4e21e', 'Lorenzo', 'Farina', '1979-02-17', '3406677883', NULL, '2026-05-04 09:00:47'),
(39, 'serena.riva@example.com', 'ffe5fd3642783678247f2d84e538eb0e', 'Serena', 'Riva', '1988-11-20', '3341122334', NULL, '2026-05-04 09:00:47'),
(40, 'tommaso.donati@example.com', '1f9b14ff256ae4cbf1515147afdfecd0', 'Tommaso', 'Donati', '1986-05-11', '3386677887', NULL, '2026-05-04 09:00:47'),
(41, 'greta.piras@example.com', '98a198139edf57781c1a70d958587cbc', 'Greta', 'Piras', '1994-01-29', '3452233440', NULL, '2026-05-04 09:00:47'),
(42, 'christian.neri@example.com', 'bd62edf4b092ad66cebe962de5be87fb', 'Christian', 'Neri', '1983-08-15', '3276677881', NULL, '2026-05-04 09:00:47'),
(43, 'giorgia.longo@example.com', '160e0cf5a144f16e6354ced0443186f0', 'Giorgia', 'Longo', '1991-04-03', '3352233442', NULL, '2026-05-04 09:00:47'),
(44, 'edoardo.patti@example.com', 'acb9749fd7ce74662b9527da6bd7d38a', 'Edoardo', 'Patti', '1980-12-10', '3428899003', NULL, '2026-05-04 09:00:47'),
(45, 'sofia.pagano@example.com', 'c6b6d641deb1cd45acb1bd67ef296d6e', 'Sofia', 'Pagano', '1995-09-27', '3201122330', NULL, '2026-05-04 09:00:47'),
(46, 'marco.guerra@example.com', '468ff5af329bd95b1cc9ac96930f14ab', 'Marco', 'Guerra', '1982-03-19', '3334455660', NULL, '2026-05-04 09:00:47'),
(47, 'ilaria.milani@example.com', '827ac3d8145e3987d7e7aa024404f93f', 'Ilaria', 'Milani', '1989-10-14', '3492233448', NULL, '2026-05-04 09:00:47'),
(48, 'samuele.rossini@example.com', '24841d9a49be230deebf343b17eca04f', 'Samuele', 'Rossini', '1985-06-21', '3289988770', NULL, '2026-05-04 09:00:47'),
(49, 'giada.rocca@example.com', '223ab8d962363a9517d7a04a636f0e1f', 'Giada', 'Rocca', '1993-01-12', '3315566773', NULL, '2026-05-04 09:00:47'),
(50, 'nicola.ferri@example.com', '9e56a9dea95a994db8ce6322d77bb2dc', 'Nicola', 'Ferri', '1978-07-04', '3471122336', NULL, '2026-05-04 09:00:47'),
(51, 'vanessa.pellegrino@example.com', '8398e99d6ba463a9fc37eedbc7c18af8', 'Vanessa', 'Pellegrino', '1990-05-30', '3294455661', NULL, '2026-05-04 09:00:47');

-- --------------------------------------------------------

--
-- Struttura della tabella `user_addresses`
--

CREATE TABLE `user_addresses` (
  `id` int(11) NOT NULL,
  `id_user` int(11) NOT NULL,
  `id_address` int(11) NOT NULL,
  `id_type` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Struttura della tabella `variant_attributes`
--

CREATE TABLE `variant_attributes` (
  `id` int(11) NOT NULL,
  `id_variant` int(11) DEFAULT NULL,
  `id_attribute_value` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Indici per le tabelle scaricate
--

--
-- Indici per le tabelle `addresses`
--
ALTER TABLE `addresses`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `hashed` (`hashed`);

--
-- Indici per le tabelle `address_types`
--
ALTER TABLE `address_types`
  ADD PRIMARY KEY (`id`);

--
-- Indici per le tabelle `attributes`
--
ALTER TABLE `attributes`
  ADD PRIMARY KEY (`id`);

--
-- Indici per le tabelle `attribute_values`
--
ALTER TABLE `attribute_values`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `id_attribute` (`id_attribute`,`descriz`);

--
-- Indici per le tabelle `brands`
--
ALTER TABLE `brands`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `descriz` (`descriz`);

--
-- Indici per le tabelle `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `descriz` (`descriz`);

--
-- Indici per le tabelle `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`id`),
  ADD KEY `id_user` (`id_user`),
  ADD KEY `id_status` (`id_status`),
  ADD KEY `id_address` (`id_address`);

--
-- Indici per le tabelle `order_address`
--
ALTER TABLE `order_address`
  ADD PRIMARY KEY (`id`);

--
-- Indici per le tabelle `order_details`
--
ALTER TABLE `order_details`
  ADD PRIMARY KEY (`id`),
  ADD KEY `id_order` (`id_order`),
  ADD KEY `id_variant` (`id_variant`);

--
-- Indici per le tabelle `order_statuses`
--
ALTER TABLE `order_statuses`
  ADD PRIMARY KEY (`id`);

--
-- Indici per le tabelle `payments`
--
ALTER TABLE `payments`
  ADD PRIMARY KEY (`id`),
  ADD KEY `id_order` (`id_order`),
  ADD KEY `id_status` (`id_status`),
  ADD KEY `id_method` (`id_method`);

--
-- Indici per le tabelle `payment_methods`
--
ALTER TABLE `payment_methods`
  ADD PRIMARY KEY (`id`);

--
-- Indici per le tabelle `payment_statuses`
--
ALTER TABLE `payment_statuses`
  ADD PRIMARY KEY (`id`);

--
-- Indici per le tabelle `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`),
  ADD KEY `id_brand` (`id_brand`),
  ADD KEY `id_seller` (`id_seller`);

--
-- Indici per le tabelle `product_attributes`
--
ALTER TABLE `product_attributes`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `id_product` (`id_product`,`id_attribute_value`),
  ADD KEY `id_attribute_value` (`id_attribute_value`);

--
-- Indici per le tabelle `product_categories`
--
ALTER TABLE `product_categories`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `id_product` (`id_product`,`id_category`),
  ADD KEY `id_category` (`id_category`);

--
-- Indici per le tabelle `product_images`
--
ALTER TABLE `product_images`
  ADD PRIMARY KEY (`id`),
  ADD KEY `id_variant` (`id_variant`);

--
-- Indici per le tabelle `product_variants`
--
ALTER TABLE `product_variants`
  ADD PRIMARY KEY (`id`),
  ADD KEY `id_product` (`id_product`);

--
-- Indici per le tabelle `reviews`
--
ALTER TABLE `reviews`
  ADD PRIMARY KEY (`id`),
  ADD KEY `id_user` (`id_user`),
  ADD KEY `id_product` (`id_product`);

--
-- Indici per le tabelle `sellers`
--
ALTER TABLE `sellers`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `id_user` (`id_user`);

--
-- Indici per le tabelle `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indici per le tabelle `user_addresses`
--
ALTER TABLE `user_addresses`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `id_user` (`id_user`,`id_address`,`id_type`),
  ADD KEY `id_address` (`id_address`),
  ADD KEY `id_type` (`id_type`);

--
-- Indici per le tabelle `variant_attributes`
--
ALTER TABLE `variant_attributes`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `id_variant` (`id_variant`,`id_attribute_value`),
  ADD KEY `id_attribute_value` (`id_attribute_value`);

--
-- AUTO_INCREMENT per le tabelle scaricate
--

--
-- AUTO_INCREMENT per la tabella `addresses`
--
ALTER TABLE `addresses`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT per la tabella `address_types`
--
ALTER TABLE `address_types`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT per la tabella `attributes`
--
ALTER TABLE `attributes`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT per la tabella `attribute_values`
--
ALTER TABLE `attribute_values`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT per la tabella `brands`
--
ALTER TABLE `brands`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT per la tabella `categories`
--
ALTER TABLE `categories`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=41;

--
-- AUTO_INCREMENT per la tabella `orders`
--
ALTER TABLE `orders`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT per la tabella `order_address`
--
ALTER TABLE `order_address`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT per la tabella `order_details`
--
ALTER TABLE `order_details`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT per la tabella `order_statuses`
--
ALTER TABLE `order_statuses`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT per la tabella `payments`
--
ALTER TABLE `payments`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT per la tabella `payment_methods`
--
ALTER TABLE `payment_methods`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT per la tabella `payment_statuses`
--
ALTER TABLE `payment_statuses`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT per la tabella `products`
--
ALTER TABLE `products`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=151;

--
-- AUTO_INCREMENT per la tabella `product_attributes`
--
ALTER TABLE `product_attributes`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT per la tabella `product_categories`
--
ALTER TABLE `product_categories`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT per la tabella `product_images`
--
ALTER TABLE `product_images`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT per la tabella `product_variants`
--
ALTER TABLE `product_variants`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT per la tabella `reviews`
--
ALTER TABLE `reviews`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT per la tabella `sellers`
--
ALTER TABLE `sellers`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT per la tabella `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=52;

--
-- AUTO_INCREMENT per la tabella `user_addresses`
--
ALTER TABLE `user_addresses`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT per la tabella `variant_attributes`
--
ALTER TABLE `variant_attributes`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- Limiti per le tabelle scaricate
--

--
-- Limiti per la tabella `attribute_values`
--
ALTER TABLE `attribute_values`
  ADD CONSTRAINT `attribute_values_ibfk_1` FOREIGN KEY (`id_attribute`) REFERENCES `attributes` (`id`);

--
-- Limiti per la tabella `orders`
--
ALTER TABLE `orders`
  ADD CONSTRAINT `orders_ibfk_1` FOREIGN KEY (`id_user`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `orders_ibfk_2` FOREIGN KEY (`id_status`) REFERENCES `order_statuses` (`id`),
  ADD CONSTRAINT `orders_ibfk_3` FOREIGN KEY (`id_address`) REFERENCES `order_address` (`id`);

--
-- Limiti per la tabella `order_details`
--
ALTER TABLE `order_details`
  ADD CONSTRAINT `order_details_ibfk_1` FOREIGN KEY (`id_order`) REFERENCES `orders` (`id`),
  ADD CONSTRAINT `order_details_ibfk_2` FOREIGN KEY (`id_variant`) REFERENCES `product_variants` (`id`);

--
-- Limiti per la tabella `payments`
--
ALTER TABLE `payments`
  ADD CONSTRAINT `payments_ibfk_1` FOREIGN KEY (`id_order`) REFERENCES `orders` (`id`),
  ADD CONSTRAINT `payments_ibfk_2` FOREIGN KEY (`id_status`) REFERENCES `payment_statuses` (`id`),
  ADD CONSTRAINT `payments_ibfk_3` FOREIGN KEY (`id_method`) REFERENCES `payment_methods` (`id`);

--
-- Limiti per la tabella `products`
--
ALTER TABLE `products`
  ADD CONSTRAINT `products_ibfk_1` FOREIGN KEY (`id_brand`) REFERENCES `brands` (`id`),
  ADD CONSTRAINT `products_ibfk_2` FOREIGN KEY (`id_seller`) REFERENCES `sellers` (`id`);

--
-- Limiti per la tabella `product_attributes`
--
ALTER TABLE `product_attributes`
  ADD CONSTRAINT `product_attributes_ibfk_1` FOREIGN KEY (`id_product`) REFERENCES `products` (`id`),
  ADD CONSTRAINT `product_attributes_ibfk_2` FOREIGN KEY (`id_attribute_value`) REFERENCES `attribute_values` (`id`);

--
-- Limiti per la tabella `product_categories`
--
ALTER TABLE `product_categories`
  ADD CONSTRAINT `product_categories_ibfk_1` FOREIGN KEY (`id_product`) REFERENCES `products` (`id`),
  ADD CONSTRAINT `product_categories_ibfk_2` FOREIGN KEY (`id_category`) REFERENCES `categories` (`id`);

--
-- Limiti per la tabella `product_images`
--
ALTER TABLE `product_images`
  ADD CONSTRAINT `product_images_ibfk_1` FOREIGN KEY (`id_variant`) REFERENCES `product_variants` (`id`);

--
-- Limiti per la tabella `product_variants`
--
ALTER TABLE `product_variants`
  ADD CONSTRAINT `product_variants_ibfk_1` FOREIGN KEY (`id_product`) REFERENCES `products` (`id`);

--
-- Limiti per la tabella `reviews`
--
ALTER TABLE `reviews`
  ADD CONSTRAINT `reviews_ibfk_1` FOREIGN KEY (`id_user`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `reviews_ibfk_2` FOREIGN KEY (`id_product`) REFERENCES `products` (`id`);

--
-- Limiti per la tabella `sellers`
--
ALTER TABLE `sellers`
  ADD CONSTRAINT `sellers_ibfk_1` FOREIGN KEY (`id_user`) REFERENCES `users` (`id`);

--
-- Limiti per la tabella `user_addresses`
--
ALTER TABLE `user_addresses`
  ADD CONSTRAINT `user_addresses_ibfk_1` FOREIGN KEY (`id_user`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `user_addresses_ibfk_2` FOREIGN KEY (`id_address`) REFERENCES `addresses` (`id`),
  ADD CONSTRAINT `user_addresses_ibfk_3` FOREIGN KEY (`id_type`) REFERENCES `address_types` (`id`);

--
-- Limiti per la tabella `variant_attributes`
--
ALTER TABLE `variant_attributes`
  ADD CONSTRAINT `variant_attributes_ibfk_1` FOREIGN KEY (`id_variant`) REFERENCES `product_variants` (`id`),
  ADD CONSTRAINT `variant_attributes_ibfk_2` FOREIGN KEY (`id_attribute_value`) REFERENCES `attribute_values` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
