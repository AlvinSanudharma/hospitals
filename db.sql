-- -------------------------------------------------------------
-- TablePlus 26.6.0(730)
--
-- https://tableplus.com/
--
-- Database: hospitals
-- Generation Time: 2026-06-30 11:53:46.0130
-- -------------------------------------------------------------


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;


DROP TABLE IF EXISTS `appointments`;
CREATE TABLE `appointments` (
  `appointment_id` int NOT NULL AUTO_INCREMENT,
  `patient_id` int NOT NULL,
  `doctor_id` int NOT NULL,
  `appointment_date` datetime NOT NULL,
  `complaint` text,
  `diagnosis` text NOT NULL,
  `total_cost` decimal(12,2) DEFAULT NULL,
  `status` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`appointment_id`),
  KEY `fk_patient` (`patient_id`),
  KEY `fk_doctor` (`doctor_id`),
  CONSTRAINT `fk_doctor` FOREIGN KEY (`doctor_id`) REFERENCES `doctors` (`doctor_id`) ON DELETE CASCADE,
  CONSTRAINT `fk_patient` FOREIGN KEY (`patient_id`) REFERENCES `patients` (`patient_id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=19 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

DROP TABLE IF EXISTS `doctors`;
CREATE TABLE `doctors` (
  `doctor_id` int NOT NULL AUTO_INCREMENT,
  `full_name` varchar(100) NOT NULL,
  `specialization` varchar(100) DEFAULT NULL,
  `phone_number` varchar(20) DEFAULT NULL,
  `room_number` varchar(20) NOT NULL,
  PRIMARY KEY (`doctor_id`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

DROP TABLE IF EXISTS `medicines`;
CREATE TABLE `medicines` (
  `medicine_id` int NOT NULL AUTO_INCREMENT,
  `medicine_name` varchar(100) NOT NULL,
  `category` varchar(50) NOT NULL,
  `stock` int DEFAULT NULL,
  `unit` varchar(20) NOT NULL,
  `price` decimal(12,2) NOT NULL,
  PRIMARY KEY (`medicine_id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

DROP TABLE IF EXISTS `patients`;
CREATE TABLE `patients` (
  `patient_id` int NOT NULL AUTO_INCREMENT,
  `medical_record_number` varchar(25) NOT NULL,
  `full_name` varchar(100) NOT NULL,
  `gender` enum('L','P') NOT NULL,
  `birth_date` date NOT NULL,
  `phone_number` varchar(20) DEFAULT NULL,
  `address` text,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`patient_id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

DROP TABLE IF EXISTS `prescriptions`;
CREATE TABLE `prescriptions` (
  `prescription_id` int NOT NULL AUTO_INCREMENT,
  `appointment_id` int NOT NULL,
  `medicine_id` int NOT NULL,
  `quantity` int DEFAULT NULL,
  `dosage` varchar(100) NOT NULL,
  `notes` text,
  PRIMARY KEY (`prescription_id`),
  KEY `fk_appointment` (`appointment_id`),
  KEY `fk_medicine` (`medicine_id`),
  CONSTRAINT `fk_appointment` FOREIGN KEY (`appointment_id`) REFERENCES `appointments` (`appointment_id`) ON DELETE CASCADE,
  CONSTRAINT `fk_medicine` FOREIGN KEY (`medicine_id`) REFERENCES `medicines` (`medicine_id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

INSERT INTO `appointments` (`appointment_id`, `patient_id`, `doctor_id`, `appointment_date`, `complaint`, `diagnosis`, `total_cost`, `status`) VALUES
(1, 1, 2, '2026-06-20 09:00:00', 'Demam dan batuk 3 hari', 'Infeksi saluran pernapasan atas', 150000.00, 'Completed'),
(2, 2, 1, '2026-06-02 10:00:00', 'Nyeri ulu hati', 'Gastritis', 200000.00, 'Completed'),
(3, 3, 3, '2026-06-03 11:00:00', 'Nyeri lutut', 'Cedera ringan', 250000.00, 'Completed'),
(4, 4, 4, '2026-05-04 13:00:00', 'Kontrol kehamilan', 'Normal', 300000.00, 'Completed'),
(5, 5, 5, '2026-05-05 08:30:00', 'Sakit kepala', 'Migrain', 180000.00, 'Completed'),
(6, 6, 2, '2026-06-06 09:30:00', 'Demam tinggi', 'Infeksi virus', 150000.00, 'Completed'),
(7, 7, 6, '2026-06-07 10:15:00', 'Detak jantung cepat', 'Aritmia ringan', 400000.00, 'Completed'),
(8, 8, 3, '2026-06-08 14:00:00', 'Cedera olahraga', 'Sprain ankle', 220000.00, 'Completed'),
(9, 9, 7, '2026-06-09 11:30:00', 'Ruam kulit', 'Dermatitis', 170000.00, 'Completed'),
(10, 10, 1, '2026-06-10 15:00:00', 'Cek rutin', 'Sehat', 100000.00, 'Completed'),
(11, 1, 3, '2026-06-11 09:00:00', 'Nyeri punggung', 'Muscle strain', 200000.00, 'Completed'),
(12, 2, 5, '2026-06-12 10:30:00', 'Pusing', 'Migrain ringan', 180000.00, 'Completed'),
(13, 3, 4, '2026-06-13 13:00:00', 'Kontrol kandungan', 'Normal', 300000.00, 'Scheduled'),
(14, 4, 6, '2026-06-14 08:00:00', 'Nyeri dada', 'Observasi jantung', 450000.00, 'Scheduled'),
(15, 5, 7, '2026-06-15 09:45:00', 'Gatal kulit', 'Alergi', 170000.00, 'Completed'),
(16, 6, 1, '2026-06-16 10:00:00', 'Batuk lama', 'Bronkitis', 200000.00, 'Cancelled'),
(17, 7, 2, '2026-06-17 11:00:00', 'Demam ringan', 'Viral infection', 150000.00, 'Completed'),
(18, 8, 5, '2026-06-20 09:00:00', 'Sakit kepala berat', 'Migrain akut', 250000.00, 'Scheduled');

INSERT INTO `doctors` (`doctor_id`, `full_name`, `specialization`, `phone_number`, `room_number`) VALUES
(1, 'Dr. Andi Pratama', 'Penyakit Dalam', '081234567111', 'A-101'),
(2, 'Dr. Siti Rahma', 'Anak (Pediatri)', '081234567222', 'B-202'),
(3, 'Dr. I Made Yoga', 'Ortopedi', '081234567333', 'C-303'),
(4, 'Dr. Ni Luh Dewi', 'Kandungan (Obgyn)', '081234567444', 'D-404'),
(5, 'Dr. Budi Santosa', 'Saraf (Neurologi)', '081234567555', 'E-505'),
(6, 'Dr. Ketut Ariana', 'Jantung', '081234567666', 'F-606'),
(7, 'Dr. Ayu Wulandari', 'Kulit & Kelamin', '081234567777', 'G-707'),
(8, 'Dr. Made Sukma', 'Anak (Pediatri)', '081234567888', 'B-208'),
(9, 'Dr. Putu Ananda', 'Anak (Pediatri)', '081234567999', 'B-209');

INSERT INTO `medicines` (`medicine_id`, `medicine_name`, `category`, `stock`, `unit`, `price`) VALUES
(1, 'Paracetamol 500mg', 'Analgesik', 200, 'Tablet', 2000.00),
(2, 'Amoxicillin 500mg', 'Antibiotik', 150, 'Kapsul', 3500.00),
(3, 'Ibuprofen 400mg', 'Anti Inflamasi', 120, 'Tablet', 3000.00),
(4, 'Cetrizine 10mg', 'Antihistamin', 180, 'Tablet', 2500.00),
(5, 'Omeprazole 20mg', 'Antasida', 100, 'Kapsul', 4000.00),
(6, 'Salbutamol Syrup', 'Bronkodilator', 80, 'Botol', 15000.00),
(7, 'Mefenamic Acid 500mg', 'Analgesik', 130, 'Tablet', 3200.00),
(8, 'Loperamide 2mg', 'Antidiare', 90, 'Tablet', 2800.00),
(9, 'Vitamin C 1000mg', 'Suplemen', 250, 'Tablet', 1800.00),
(10, 'Ranitidine 150mg', 'Antasida', 110, 'Tablet', 2700.00);

INSERT INTO `patients` (`patient_id`, `medical_record_number`, `full_name`, `gender`, `birth_date`, `phone_number`, `address`, `created_at`) VALUES
(1, 'RM-20260001', 'Budi Santoso', 'L', '1990-05-12', '081234567890', 'Jl. Gatot Subroto No. 10, Denpasar', '2026-06-26 10:11:26'),
(2, 'RM-20260002', 'Siti Aminah', 'P', '1985-11-03', '082198765432', 'Denpasar', '2026-06-26 10:15:41'),
(3, 'RM-20260003', 'I Made Wirawan', 'L', '1995-02-18', '081357924680', 'Kuta', '2026-06-26 10:15:41'),
(4, 'RM-20260004', 'Ni Luh Putri', 'P', '2000-07-25', '081246809753', 'Ubud', '2026-06-26 10:15:41'),
(5, 'RM-20260005', 'Andi Pratama', 'L', '1988-09-14', '081298347561', 'Denpasar', '2026-06-26 10:15:41'),
(6, 'RM-20260006', 'Dewi Lestari', 'P', '1992-03-10', '081234111222', 'Gianyar', '2026-06-26 10:15:41'),
(7, 'RM-20260007', 'Agus Setiawan', 'L', '1987-08-21', '081233344455', 'Tabanan', '2026-06-26 10:15:41'),
(8, 'RM-20260008', 'Komang Adi', 'L', '1998-12-01', '081299988877', 'Sanur', '2026-06-26 10:15:41'),
(9, 'RM-20260009', 'Made Sari', 'P', '1996-06-17', '081277766655', 'Jimbaran', '2026-06-26 10:15:41'),
(10, 'RM-20260010', 'Putu Arya', 'L', '1993-09-30', '081211122233', 'Canggu', '2026-06-26 10:15:41');

INSERT INTO `prescriptions` (`prescription_id`, `appointment_id`, `medicine_id`, `quantity`, `dosage`, `notes`) VALUES
(1, 1, 1, 10, '3x1 sehari setelah makan', 'Habiskan obat'),
(2, 1, 4, 5, '2x1 sehari', 'Jika gatal berlanjut'),
(3, 2, 5, 7, '1x1 sebelum tidur', 'Untuk lambung'),
(4, 2, 3, 6, '3x1 sehari', 'Jika nyeri muncul'),
(5, 3, 3, 8, '2x1 sehari', 'Istirahatkan lutut'),
(6, 3, 7, 5, '2x1 setelah makan', 'Anti nyeri'),
(7, 4, 9, 10, '1x1 sehari', 'Suplemen ibu hamil'),
(8, 5, 1, 8, '3x1 sehari', 'Turunkan demam'),
(9, 5, 4, 6, '2x1 sehari', 'Anti alergi'),
(10, 6, 1, 10, '3x1 sehari', 'Demam virus'),
(11, 6, 2, 7, '3x1 sehari', 'Antibiotik wajib dihabiskan'),
(12, 7, 6, 1, '3x1 5ml', 'Sirup batuk'),
(13, 7, 5, 5, '1x1 malam', 'Lambung terkontrol'),
(14, 8, 3, 6, '2x1 sehari', 'Cedera ringan'),
(15, 8, 8, 5, '3x1 sehari', 'Anti diare bila perlu'),
(16, 9, 4, 5, '2x1 sehari', 'Alergi kulit'),
(17, 9, 1, 6, '3x1 sehari', 'Kurangi demam'),
(18, 10, 9, 10, '1x1 sehari', 'Vitamin rutin'),
(19, 11, 7, 6, '2x1 sehari', 'Nyeri otot'),
(20, 11, 3, 5, '2x1 sehari', 'Pereda nyeri');



/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;