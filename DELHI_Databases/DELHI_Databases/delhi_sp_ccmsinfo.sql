-- MySQL dump 10.13  Distrib 8.0.30, for Win64 (x86_64)
--
-- Host: 202.65.131.96    Database: delhi_sp_ccmsinfo
-- ------------------------------------------------------
-- Server version	8.0.30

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
-- Table structure for table `tbl_devicescheduleinfo`
--

DROP TABLE IF EXISTS `tbl_devicescheduleinfo`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tbl_devicescheduleinfo` (
  `sno` int NOT NULL AUTO_INCREMENT,
  `deviceID` varchar(45) DEFAULT NULL,
  `schontime` varchar(5) DEFAULT NULL,
  `schofftime` varchar(5) DEFAULT NULL,
  `emergencymode` int DEFAULT NULL,
  `emergencyStatus` varchar(3) DEFAULT NULL,
  `meterdatastring` varchar(250) DEFAULT NULL,
  `updatedInfo` int DEFAULT '1',
  `emergencyflag` int DEFAULT '0',
  `otamode` int DEFAULT NULL,
  `otamodevalue` varchar(100) DEFAULT NULL,
  `emergencytimeperiod` int DEFAULT NULL,
  `emergencyoperation` int DEFAULT NULL,
  `otamodetype` varchar(2) DEFAULT NULL,
  `emergencyinput` varchar(45) DEFAULT NULL,
  `updateduser` varchar(150) DEFAULT NULL,
  `updateddateTime` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`sno`),
  KEY `idx_deviceID` (`deviceID`),
  KEY `idx_UpdatedInfo` (`updatedInfo`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tbl_devicescheduleinfo`
--

LOCK TABLES `tbl_devicescheduleinfo` WRITE;
/*!40000 ALTER TABLE `tbl_devicescheduleinfo` DISABLE KEYS */;
/*!40000 ALTER TABLE `tbl_devicescheduleinfo` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tbl_findlogs`
--

DROP TABLE IF EXISTS `tbl_findlogs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tbl_findlogs` (
  `sno` int NOT NULL AUTO_INCREMENT,
  `deviceID` varchar(45) NOT NULL DEFAULT '',
  `metertype` varchar(15) DEFAULT NULL,
  `statusupdateTime` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `meterupdateTime` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `voltage` decimal(6,3) NOT NULL DEFAULT '0.000',
  `current` decimal(6,3) NOT NULL DEFAULT '0.000',
  `pf` decimal(4,2) NOT NULL DEFAULT '0.00',
  `frequency` decimal(4,2) NOT NULL DEFAULT '0.00',
  `schOn` varchar(8) NOT NULL DEFAULT '00:00',
  `schOff` varchar(8) NOT NULL DEFAULT '00:00',
  `RTUStatus` varchar(10) DEFAULT 'Working',
  `acinputstatus` int DEFAULT '0',
  `doorstatus` int DEFAULT '0',
  `contactorstatus` int DEFAULT '0',
  `activepower` decimal(8,2) NOT NULL DEFAULT '0.00',
  `apparentpower` decimal(10,3) NOT NULL DEFAULT '0.000',
  `kvah` decimal(10,3) NOT NULL DEFAULT '0.000',
  `gsmsignalstrength` varchar(10) DEFAULT '0',
  `lightstatus` int DEFAULT '0',
  `maximumdemand` varchar(10) DEFAULT '0',
  `maximumdemanddate` datetime DEFAULT NULL,
  `maximumdemandkva` varchar(10) DEFAULT NULL,
  `maximumdemandkvadate` datetime DEFAULT NULL,
  `emergencyMode` int DEFAULT '0',
  `emergencyStatus` varchar(5) DEFAULT NULL,
  `poweronhours` int DEFAULT '0',
  `cummulativekwh` decimal(10,3) DEFAULT '0.000',
  `tampercount` int DEFAULT NULL,
  `simnumber` varchar(25) DEFAULT NULL,
  `relaystatus` int DEFAULT NULL,
  `wdtcount` int DEFAULT NULL,
  `mcuid` varchar(25) DEFAULT NULL,
  `imeinumber` varchar(25) DEFAULT NULL,
  PRIMARY KEY (`sno`),
  UNIQUE KEY `sno_unique` (`sno`),
  KEY `threephaseupdate_index` (`deviceID`,`voltage`,`current`,`statusupdateTime`,`relaystatus`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tbl_findlogs`
--

LOCK TABLES `tbl_findlogs` WRITE;
/*!40000 ALTER TABLE `tbl_findlogs` DISABLE KEYS */;
/*!40000 ALTER TABLE `tbl_findlogs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tbl_meterdatalastreceivedlog`
--

DROP TABLE IF EXISTS `tbl_meterdatalastreceivedlog`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tbl_meterdatalastreceivedlog` (
  `sno` int NOT NULL AUTO_INCREMENT,
  `deviceID` varchar(45) NOT NULL DEFAULT '',
  `metertype` varchar(15) DEFAULT NULL,
  `statusupdateTime` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `meterupdateTime` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `voltage` decimal(6,3) NOT NULL DEFAULT '0.000',
  `current` decimal(6,3) NOT NULL DEFAULT '0.000',
  `pf` decimal(4,2) NOT NULL DEFAULT '0.00',
  `frequency` decimal(4,2) NOT NULL DEFAULT '0.00',
  `schOn` varchar(8) NOT NULL DEFAULT '00:00',
  `schOff` varchar(8) NOT NULL DEFAULT '00:00',
  `RTUStatus` varchar(10) DEFAULT 'Working',
  `acinputstatus` int DEFAULT '0',
  `doorstatus` int DEFAULT '0',
  `contactorstatus` int DEFAULT '0',
  `activepower` decimal(8,2) NOT NULL DEFAULT '0.00',
  `apparentpower` decimal(10,3) NOT NULL DEFAULT '0.000',
  `kvah` decimal(10,3) NOT NULL DEFAULT '0.000',
  `gsmsignalstrength` varchar(10) DEFAULT '0',
  `lightstatus` int DEFAULT '0',
  `maximumdemand` varchar(10) DEFAULT '0',
  `maximumdemanddate` datetime DEFAULT NULL,
  `maximumdemandkva` varchar(10) DEFAULT NULL,
  `maximumdemandkvadate` datetime DEFAULT NULL,
  `emergencyMode` int DEFAULT '0',
  `emergencyStatus` varchar(5) DEFAULT NULL,
  `poweronhours` int DEFAULT '0',
  `cummulativekwh` decimal(10,3) DEFAULT '0.000',
  `tampercount` int DEFAULT NULL,
  `simnumber` varchar(25) DEFAULT NULL,
  `relaystatus` int DEFAULT NULL,
  `wdtcount` int DEFAULT NULL,
  `mcuid` varchar(25) DEFAULT NULL,
  `imeinumber` varchar(25) DEFAULT NULL,
  PRIMARY KEY (`deviceID`),
  UNIQUE KEY `sno_unique` (`sno`),
  KEY `threephaseupdate_index` (`deviceID`,`voltage`,`current`,`statusupdateTime`,`relaystatus`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tbl_meterdatalastreceivedlog`
--

LOCK TABLES `tbl_meterdatalastreceivedlog` WRITE;
/*!40000 ALTER TABLE `tbl_meterdatalastreceivedlog` DISABLE KEYS */;
/*!40000 ALTER TABLE `tbl_meterdatalastreceivedlog` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tbl_meterdatalog`
--

DROP TABLE IF EXISTS `tbl_meterdatalog`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tbl_meterdatalog` (
  `sno` int NOT NULL AUTO_INCREMENT,
  `deviceID` varchar(45) NOT NULL DEFAULT '',
  `metertype` varchar(15) DEFAULT NULL,
  `statusupdateTime` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `meterupdateTime` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `voltage` decimal(6,3) NOT NULL DEFAULT '0.000',
  `current` decimal(6,3) NOT NULL DEFAULT '0.000',
  `pf` decimal(4,2) NOT NULL DEFAULT '0.00',
  `frequency` decimal(4,2) NOT NULL DEFAULT '0.00',
  `schOn` varchar(8) NOT NULL DEFAULT '00:00',
  `schOff` varchar(8) NOT NULL DEFAULT '00:00',
  `RTUStatus` varchar(10) DEFAULT 'Working',
  `acinputstatus` int DEFAULT '0',
  `doorstatus` int DEFAULT '0',
  `contactorstatus` int DEFAULT '0',
  `activepower` decimal(8,2) NOT NULL DEFAULT '0.00',
  `apparentpower` decimal(10,3) NOT NULL DEFAULT '0.000',
  `kvah` decimal(10,3) NOT NULL DEFAULT '0.000',
  `gsmsignalstrength` varchar(10) DEFAULT '0',
  `lightstatus` int DEFAULT '0',
  `maximumdemand` varchar(10) DEFAULT '0',
  `maximumdemanddate` datetime DEFAULT NULL,
  `maximumdemandkva` varchar(10) DEFAULT NULL,
  `maximumdemandkvadate` datetime DEFAULT NULL,
  `emergencyMode` int DEFAULT '0',
  `emergencyStatus` varchar(5) DEFAULT NULL,
  `poweronhours` int DEFAULT '0',
  `cummulativekwh` decimal(10,3) DEFAULT '0.000',
  `tampercount` int DEFAULT NULL,
  `simnumber` varchar(25) DEFAULT NULL,
  `relaystatus` int DEFAULT NULL,
  `wdtcount` int DEFAULT NULL,
  `mcuid` varchar(25) DEFAULT NULL,
  `imeinumber` varchar(25) DEFAULT NULL,
  PRIMARY KEY (`sno`),
  UNIQUE KEY `sno_unique` (`sno`),
  KEY `threephaseupdate_index` (`deviceID`,`voltage`,`current`,`statusupdateTime`,`relaystatus`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tbl_meterdatalog`
--

LOCK TABLES `tbl_meterdatalog` WRITE;
/*!40000 ALTER TABLE `tbl_meterdatalog` DISABLE KEYS */;
/*!40000 ALTER TABLE `tbl_meterdatalog` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping events for database 'delhi_sp_ccmsinfo'
--

--
-- Dumping routines for database 'delhi_sp_ccmsinfo'
--
/*!50003 DROP PROCEDURE IF EXISTS `DeviceScheduleInformation` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`fcadmin`@`%` PROCEDURE `DeviceScheduleInformation`(IN CCMSDeviceID varchar(45))
BEGIN
declare em int;
select emergencymode into em from tbl_devicescheduleinfo where deviceID=CCMSDeviceID;
if em=1 then
select date_format(updateddateTime,'%y%m%d%H%i%S') as updatedtime,em ,EmergencyOperation,emergencyinput from tbl_devicescheduleinfo where deviceID=CCMSDeviceID;
else
set em=2;
Select date_format(updateddateTime,'%y%m%d%H%i%S') as updatedtime,em,OTAModeType,OTAModeValue from tbl_devicescheduleinfo where deviceID=CCMSDeviceID;
end if;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `DeviceScheduleInfo_Update` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`fcadmin`@`%` PROCEDURE `DeviceScheduleInfo_Update`(IN _deviceID varchar(45),IN _schontime varchar(5),IN _schofftime varchar(5),IN _emergencymode INT(1),IN _emergencyStatus varchar(3),IN _emergencyflag INT(1),IN _otamode INT(1),IN  _otamodevalue varchar(100),IN _emergencytimeperiod INT(11),IN _emergencyoperation INT(1),IN _otamodetype varchar(2),IN _emergencyinput varchar(45),IN _updateduser varchar(150),IN _updateddateTime datetime)
BEGIN
IF Exists(Select * from tbl_devicescheduleinfo where deviceID = _deviceID) then
update tbl_devicescheduleinfo set schontime=_schontime,schofftime=_schofftime,emergencymode=_emergencymode,emergencyStatus=_emergencyStatus,emergencyflag=_emergencyflag,otamode=_otamode,otamodevalue=_otamodevalue,emergencytimeperiod=_emergencytimeperiod,emergencyoperation=_emergencyoperation,otamodetype=_otamodetype,emergencyinput=_emergencyinput,updateduser=_updateduser,updateddateTime=_updateddateTime where deviceID=_deviceID;
End if;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `FindLogs` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`fcadmin`@`%` PROCEDURE `FindLogs`(IN _deviceid varchar(45))
BEGIN
select * from tbl_findlogs where deviceID=_deviceid order by statusupdateTime desc limit 200;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `Insert_DeviceScheduleInfo` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`fcadmin`@`%` PROCEDURE `Insert_DeviceScheduleInfo`(IN _deviceID varchar(45),IN _schontime varchar(5),IN _schofftime varchar(5),IN _emergencymode INT(1),IN _emergencyStatus varchar(3),IN _emergencyflag INT(1),IN _otamode INT(1),IN  _otamodevalue varchar(100),IN _emergencytimeperiod INT(11),IN _emergencyoperation INT(1),IN _otamodetype varchar(2),IN _emergencyinput varchar(45),IN _updateduser varchar(150),IN _updateddateTime datetime)
BEGIN
insert into tbl_devicescheduleinfo(deviceID,schontime,schofftime,emergencymode,emergencyStatus,emergencyflag,otamode,otamodevalue,emergencytimeperiod,emergencyoperation,otamodetype,emergencyinput,updateduser,updateddateTime) values (_deviceID,_schontime,_schofftime,_emergencymode,_emergencyStatus,_emergencyflag,_otamode,_otamodevalue,_emergencytimeperiod,_emergencyoperation,_otamodetype,_emergencyinput,_updateduser,_updateddateTime);
END ;;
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

-- Dump completed on 2025-01-22 22:45:46
