-- MySQL dump 10.13  Distrib 8.0.34, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: cinema_management
-- ------------------------------------------------------
-- Server version	8.4.8

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `ve`
--

DROP TABLE IF EXISTS `ve`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ve` (
  `ID_ve` int NOT NULL,
  `ID_suat` int NOT NULL,
  `ID_phong` int NOT NULL,
  `ma_ghe` varchar(10) NOT NULL,
  `ID_khach` int NOT NULL,
  `ID_nhan_vien` int NOT NULL,
  `gia_ve` int NOT NULL,
  `thoi_gian_mua` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`ID_ve`),
  KEY `fk_Ve_SuatChieu` (`ID_suat`),
  KEY `fk_Ve_Ghe` (`ID_phong`,`ma_ghe`),
  KEY `fk_Ve_KhachHang` (`ID_khach`),
  KEY `fk_Ve_NhanVien` (`ID_nhan_vien`),
  CONSTRAINT `fk_Ve_Ghe` FOREIGN KEY (`ID_phong`, `ma_ghe`) REFERENCES `ghe` (`ID_phong`, `ma_ghe`),
  CONSTRAINT `fk_Ve_KhachHang` FOREIGN KEY (`ID_khach`) REFERENCES `khachhang` (`ID_khach`),
  CONSTRAINT `fk_Ve_NhanVien` FOREIGN KEY (`ID_nhan_vien`) REFERENCES `nhanvien` (`ID_nhan_vien`),
  CONSTRAINT `fk_Ve_SuatChieu` FOREIGN KEY (`ID_suat`) REFERENCES `suatchieu` (`ID_suat`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ve`
--

LOCK TABLES `ve` WRITE;
/*!40000 ALTER TABLE `ve` DISABLE KEYS */;
INSERT INTO `ve` VALUES (1,101,1,'A01',1,2,150000,'2026-04-14 21:50:01'),(1009,101,1,'A02',1,2,100000,'2026-04-14 22:29:35'),(5001,999,99,'A01',1,2,100000,'2026-04-14 22:13:01');
/*!40000 ALTER TABLE `ve` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `trg_Check_Ghe_DuyNhat` BEFORE INSERT ON `ve` FOR EACH ROW BEGIN
    IF EXISTS (SELECT 1 FROM Ve WHERE ID_suat = NEW.ID_suat AND ID_phong = NEW.ID_phong AND ma_ghe = NEW.ma_ghe) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Loi: Ghe nay da co nguoi dat cho suat chieu nay!';
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `trg_Check_SucChua` BEFORE INSERT ON `ve` FOR EACH ROW BEGIN
    DECLARE v_max_ghe INT;
    DECLARE v_hien_tai INT;
    SELECT tong_so_ghe INTO v_max_ghe FROM PhongChieu WHERE ID_phong = NEW.ID_phong;
    SELECT COUNT(*) INTO v_hien_tai FROM Ve WHERE ID_suat = NEW.ID_suat;
    IF v_hien_tai >= v_max_ghe THEN
        SIGNAL SQLSTATE '45001' SET MESSAGE_TEXT = 'Loi: Suat chieu nay da ban het ve!';
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `trg_Check_NhanVienBanVe` BEFORE INSERT ON `ve` FOR EACH ROW BEGIN
    DECLARE v_chuc_vu VARCHAR(30);
    SELECT chuc_vu INTO v_chuc_vu FROM NhanVien WHERE ID_nhan_vien = NEW.ID_nhan_vien;
    
    IF v_chuc_vu NOT IN ('Ban ve', 'Quan ly') THEN
        SIGNAL SQLSTATE '45002' 
        SET MESSAGE_TEXT = 'Loi: Nhan vien nay không co quyen thuc hien ban ve!';
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `trg_Check_ThoiGianMua` BEFORE INSERT ON `ve` FOR EACH ROW BEGIN
    DECLARE v_ngay_chieu DATE;
    DECLARE v_gio_chieu TIME;
    
    SELECT ngay_chieu, gio_bat_dau INTO v_ngay_chieu, v_gio_chieu 
    FROM SuatChieu 
    WHERE ID_suat = NEW.ID_suat;
    
    IF (v_ngay_chieu < CURRENT_DATE) OR (v_ngay_chieu = CURRENT_DATE AND v_gio_chieu < CURRENT_TIME) THEN
        SIGNAL SQLSTATE '45003' 
        SET MESSAGE_TEXT = 'Loi: Khong the ban ve cho suat chieu da bat dau hoac da ket thuc!';
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `trg_Update_DiemTichLuy` AFTER INSERT ON `ve` FOR EACH ROW BEGIN
    UPDATE KhachHang 
    SET diem_tich_luy = diem_tich_luy + 10 
    WHERE ID_khach = NEW.ID_khach;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-04-16 22:53:36
