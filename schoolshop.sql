-- MySQL dump 10.13  Distrib 8.0.40, for Win64 (x86_64)
--
-- Host: localhost    Database: schoolshop
-- ------------------------------------------------------
-- Server version	8.0.40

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
-- Table structure for table `category`
--

DROP TABLE IF EXISTS `category`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `category` (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '分类编号',
  `name` varchar(100) DEFAULT NULL COMMENT '分类名称',
  `img` varchar(200) DEFAULT NULL COMMENT '分类图标',
  `create_time` datetime DEFAULT NULL COMMENT '添加时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=1296068622 DEFAULT CHARSET=utf8mb3 COMMENT='商品分类';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `category`
--

LOCK TABLES `category` WRITE;
/*!40000 ALTER TABLE `category` DISABLE KEYS */;
INSERT INTO `category` VALUES (1296068619,'男装','http://localhost:9090/file/download/73f89aeb947a43e89b3659a0ff1b672b.png','2024-07-15 20:57:53','2024-07-16 20:57:53'),(1296068618,'女装','http://localhost:9090/file/download/55bd5da9284b453b8820268fecc7cfbc.png','2024-07-15 20:57:53','2024-07-16 20:57:53'),(1296068617,'日用品','http://localhost:9090/file/download/3e47380afc354c1ea527fddf629828da.png','2024-07-15 20:57:53','2024-07-16 20:57:53'),(1296068616,'手机','http://localhost:9090/file/download/9ca20cd7eb9c4d97a1a30b3aebd0373a.png','2024-07-15 20:57:53','2024-07-16 20:57:53'),(1296068615,'电脑','http://localhost:9090/file/download/d5dc286b54464e7ba29df59bd7370708.png','2024-07-15 20:57:53','2024-07-16 20:57:53'),(1296068620,'书籍','http://localhost:9090/file/download/774b28b43f914c5f907d914c82a0f644.png','2024-07-15 20:57:53','2024-07-16 20:57:53'),(1296068621,'运动用品','http://192.168.0.105:9090/file/download/7d604f2be10a4be7adf9c5391b1cf6d6.jpg','2024-07-15 20:57:53','2024-07-16 20:57:53');
/*!40000 ALTER TABLE `category` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `dict`
--

DROP TABLE IF EXISTS `dict`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `dict` (
  `id` int NOT NULL AUTO_INCREMENT,
  `code` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '编码',
  `value` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '内容',
  `type` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '类型',
  `deleted` int DEFAULT '0' COMMENT '删除',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE KEY `c_d` (`code`,`deleted`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=20 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `dict`
--

LOCK TABLES `dict` WRITE;
/*!40000 ALTER TABLE `dict` DISABLE KEYS */;
INSERT INTO `dict` VALUES (2,'message','message','icon',0),(3,'menu','menu','icon',0),(4,'grid','grid','icon',0),(5,'house','house','icon',0),(6,'user','user','icon',0),(7,'file','files','icon',0),(8,'money','money','icon',0),(9,'school','school','icon',0),(10,'notebook','notebook','icon',0),(11,'coin','coin','icon',0),(12,'set-up','set-up','icon',0),(13,'postcard','postcard','icon',0),(14,'food','food','icon',0),(15,'position','position','icon',0),(16,'chat-line-round','chat-line-round','icon',0),(17,'chat-dot-round','chat-dot-round','icon',0),(18,'setting','setting','icon',0),(19,'comment','comment','icon',0);
/*!40000 ALTER TABLE `dict` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `goods`
--

DROP TABLE IF EXISTS `goods`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `goods` (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '商品编号',
  `name` varchar(200) DEFAULT NULL COMMENT '商品名称',
  `img` varchar(500) DEFAULT NULL COMMENT '商品图片',
  `newold_radio` varchar(100) DEFAULT NULL COMMENT '新旧程序,全新|九成新|八成新|七成新|六成新|五成新',
  `content` text COMMENT '详情描述',
  `price` varchar(100) DEFAULT NULL COMMENT '价格',
  `category_id` int DEFAULT NULL COMMENT '商品分类',
  `status_radio` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT '下架' COMMENT '状态,下架|上架',
  `user_id` int DEFAULT NULL COMMENT '卖家',
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=22 DEFAULT CHARSET=utf8mb3 COMMENT='商品';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `goods`
--

LOCK TABLES `goods` WRITE;
/*!40000 ALTER TABLE `goods` DISABLE KEYS */;
INSERT INTO `goods` VALUES (2,'联想笔记本电脑小新Pro16轻薄本','http://localhost:9090/file/download/8b46df8169bf4a1abff661813d41299f.png','九成新','<p><span style=\"color: rgb(102, 102, 102); background-color: rgb(255, 255, 255); font-size: 12px;\">本商品质保周期为2年质保，在此时间范围内可提交维修申请，具体请以厂家服务为准。 如因质量问题或故障，凭厂商维修中心或特约维修点的质量检测证明，享受7日内退货，15日内换货，15日以上在质保期内享受免费保修等三包服务！<br>(注:如厂家在商品介绍中有售后保障的说明,则此商品按照厂家说明执行售后保障服务。)</span></p>','4999',1296068615,'上架',24),(3,'洁比世 漱口杯【2只装】','http://localhost:9090/file/download/8415d02dc8b04a7caea353bf2b3e2130.png','全新','<p><span style=\"color: rgb(102, 102, 102); background-color: rgb(255, 255, 255); font-size: 12px;\">京东平台卖家销售并发货的商品，由平台卖家提供发票和相应的售后服务。请您放心购买！<br>注：因厂家会在没有任何提前通知的情况下更改产品包装、产地或者一些附件，本司不能确保客户收到的货物与商城图片、产地、附件说明完全一致。只能确保为原厂正货！并且保证与当时市场上同样主流新品一致。若本商城没有及时更新，请大家谅解！</span></p>','9.9',1296068617,'上架',25),(4,'Meizu魅族20 高通骁龙8Gen2','http://localhost:9090/file/download/7ad484acb82f4e0c930e7718e5b9ac44.png','八成新','<p><span style=\"color: rgb(102, 102, 102); background-color: rgb(255, 255, 255); font-size: 12px;\">本商品质保周期为1年质保，在此时间范围内可提交维修申请，具体请以厂家服务为准。 如因质量问题或故障，凭厂商维修中心或特约维修点的质量检测证明，享受7日内退货，15日内换货，15日以上在质保期内享受免费保修等三包服务！<br>(注:如厂家在商品介绍中有售后保障的说明,则此商品按照厂家说明执行售后保障服务。) 您可以查询本品牌在各地售后服务中心的联系方式，</span><a href=\"http://www.meizu.com/\" target=\"_blank\" style=\"text-align: start;\">请点击这儿查询......</a><br><br><span style=\"color: rgb(102, 102, 102); background-color: rgb(255, 255, 255); font-size: 12px;\">品牌官方网站：</span><a href=\"http://www.meizu.com/\" target=\"_blank\" style=\"text-align: start;\">http://www.meizu.com</a><br><span style=\"color: rgb(102, 102, 102); background-color: rgb(255, 255, 255); font-size: 12px;\">售后服务电话：400-788-3333</span></p>','1999',1296068616,'上架',24),(5,'荣耀Play6C 5000mAh大电池','http://localhost:9090/file/download/87d0e078143d4baab097a4c314b6e835.png','九成新','<p><span style=\"color: rgb(102, 102, 102); background-color: rgb(255, 255, 255); font-size: 12px;\">本商品质保周期为1年质保，在此时间范围内可提交维修申请，具体请以厂家服务为准。 如因质量问题或故障，凭厂商维修中心或特约维修点的质量检测证明，享受7日内退货，15日内换货，15日以上在质保期内享受免费保修等三包服务！<br>(注:如厂家在商品介绍中有售后保障的说明,则此商品按照厂家说明执行售后保障服务。)</span></p><p><img src=\"http://localhost:9090/file/download/a2b19778d7a348329b105ed89f635233.png\" alt=\"\" data-href=\"\" style=\"\"/></p>','2399',1296068616,'上架',24),(6,'新款弹力商务休闲衬衣男','http://localhost:9090/file/download/b923422b35a749408ff1d6e3a2a457f9.png','全新','<p><span style=\"font-size: 12px; background-color: rgb(255, 255, 255); color: rgb(102, 102, 102);\">京东平台卖家销售并发货的商品，由平台卖家提供发票和相应的售后服务。请您放心购买！</span></p><p><span style=\"font-size: 12px; background-color: rgb(255, 255, 255); color: rgb(102, 102, 102);\">注：因厂家会在没有任何提前通知的情况下更改产品包装、产地或者一些附件，本司不能确保客户收到的货物与商城图片、产地、附件说明完全一致。只能确保为原厂正货！并且保证与当时市场上同样主流新品一致。若本商城没有及时更新，请大家谅解！</span></p><p><br></p><p><img src=\"http://localhost:9090/file/download/9a7163deee414462a0801f262a083eb0.png\"></p>','99',1296068619,'上架',24),(18,'Java语言程序设计','http://localhost:9090/file/download/3fe4349595034891871ed27f03db7382.jpg','九成新','','18',1296068620,'下架',27),(19,'水盆','http://localhost:9090/file/download/1f48922a9abb4110b0ee0e4be7f09d81.jpg','七成新','','3',1296068617,'上架',30),(20,'中性笔','http://localhost:9090/file/download/11876b20fe2b4fe9a7291d66347780b3.jpg','九成新','<p>中性笔一共10把</p>','10',1296068617,'上架',35);
/*!40000 ALTER TABLE `goods` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `members`
--

DROP TABLE IF EXISTS `members`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `members` (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '会员编号',
  `name` varchar(200) DEFAULT NULL COMMENT '姓名',
  `stuno` varchar(200) DEFAULT NULL COMMENT '学生证号码',
  `file` varchar(500) DEFAULT NULL COMMENT '学生证图片',
  `phone` varchar(100) DEFAULT NULL COMMENT '手机号码',
  `address` varchar(200) DEFAULT NULL COMMENT '住址',
  `sex_radio` varchar(10) DEFAULT NULL COMMENT '性别,男|女',
  `user_id` int DEFAULT NULL COMMENT '用户编号',
  `clazz` varchar(100) DEFAULT NULL COMMENT '年级班级',
  `create_time` datetime DEFAULT NULL COMMENT '添加时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=230715405 DEFAULT CHARSET=utf8mb3 COMMENT='会员';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `members`
--

LOCK TABLES `members` WRITE;
/*!40000 ALTER TABLE `members` DISABLE KEYS */;
INSERT INTO `members` VALUES (230715394,'小猿','2024001','http://localhost:9090/file/download/1f724974ccf54a49b42836f275b3a687.jpg','13233335555','福州软件职业技术学院','男',24,'2024级计算机科学1班','2024-07-16 20:57:53','2024-07-16 20:57:53'),(230715395,'小木','2024002','http://localhost:9090/file/download/6c54ad66ea834442bddb47dd5547d09f.jpg','13466667777','福州软件职业技术学院','男',25,'2024级网络工程1班','2024-07-16 20:57:53','2024-07-16 20:57:53'),(230715397,'小蜡笔','2025001',NULL,'13328862525','福州软件职业技术学院','女',27,'2025级软件技术1班','2025-10-15 13:12:41','2025-10-15 13:12:41'),(230715398,'小歆歆','2025002',NULL,'12312561268','福州软件职业技术学院','女',30,'2025级移动互联应用技术1班','2025-10-15 14:05:06','2025-10-15 14:05:06'),(230715399,'刘德华','2023001',NULL,'13212366789','福州软件职业技术学院','男',31,'2023级信息安全技术应用1班','2025-10-15 15:30:59','2025-10-15 15:30:59'),(230715400,'周杰伦','2023002',NULL,'13356778897','福州软件职业技术学院','男',32,'2023智能产品开发1班','2025-10-15 15:31:40','2025-10-15 15:31:40'),(230715403,'林小小','2025006',NULL,'13567889866','福州软件职业技术学院','女',35,'2025级软件技术2班','2025-10-16 01:16:11','2025-10-16 01:16:11'),(230715404,NULL,'2025007',NULL,NULL,NULL,NULL,36,NULL,'2025-10-25 10:20:18','2025-10-25 10:20:18');
/*!40000 ALTER TABLE `members` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `notice`
--

DROP TABLE IF EXISTS `notice`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `notice` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '名称',
  `content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci COMMENT '内容',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `user_id` int DEFAULT NULL COMMENT '创建人id',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=28 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `notice`
--

LOCK TABLES `notice` WRITE;
/*!40000 ALTER TABLE `notice` DISABLE KEYS */;
INSERT INTO `notice` VALUES (19,'校园学生二手商品交易平台测试公告','','2025-10-14 23:56:05',NULL),(20,'校园学生二手商品交易平台功能测试','','2025-10-14 23:57:44',NULL),(21,'校园学生二手商品交易平台设计说明书','','2025-10-14 23:58:26',NULL),(22,'校园学生二手商品交易平台安装说明书','','2025-10-14 23:58:55',NULL),(23,'校园学生二手商品交易平台使用说明书','','2025-10-15 00:07:22',NULL),(24,'校园学生二手商品交易平台介绍','<p><br></p>','2025-10-15 00:09:03',NULL),(25,'校园学生二手商品交易平台上线公告','<p><img src=\"http://localhost:9090/file/download/ec54207168764a9ba017753076a1d085.png\" alt=\"\" data-href=\"\" style=\"\"/></p>','2025-10-15 00:10:26',NULL),(26,'校园学生二手商品交易平台使用注意事项','','2025-10-15 14:03:31',NULL),(27,'校园学生二手商品交易平台纠纷处理流程','','2025-10-15 14:03:49',NULL);
/*!40000 ALTER TABLE `notice` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `orders`
--

DROP TABLE IF EXISTS `orders`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `orders` (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '订单编号',
  `name` varchar(100) DEFAULT NULL COMMENT '订单号',
  `content` text COMMENT '订单明细',
  `state_radio` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL COMMENT '订单状态,已下单|已发货|已收货|已取消',
  `user_id` int DEFAULT NULL COMMENT '买家',
  `amount` double DEFAULT NULL COMMENT '总金额',
  `create_time` datetime DEFAULT NULL COMMENT '下单时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `biz_user_id` int DEFAULT NULL COMMENT '卖家',
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=55 DEFAULT CHARSET=utf8mb3 COMMENT='订单';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `orders`
--

LOCK TABLES `orders` WRITE;
/*!40000 ALTER TABLE `orders` DISABLE KEYS */;
INSERT INTO `orders` VALUES (50,'20250923230837','<p>支付方式：微信支付<br>商品明细：<br></p><ul><li>商品：Meizu魅族20 高通骁龙8Gen2，单价：1999</li></ul><p><br></p>','已发货',24,1999,'2025-09-23 23:08:37','2025-09-23 23:08:37',24),(51,'20251015153307','<p>支付方式：微信支付<br>商品明细：<br></p><ul><li>商品：Java语言程序设计，单价：18</li></ul><p><br></p>','已取消',32,18,'2025-10-15 15:33:07','2025-10-15 15:33:07',27),(53,'20251016012147','<p>支付方式：支付宝<br>商品明细：<br></p><ul><li>商品：Java语言程序设计，单价：18</li></ul><p><br></p>','已下单',35,18,'2025-10-16 01:21:47','2025-10-16 01:21:47',27),(54,'20251025102429','支付方式：微信支付<br/>商品明细：<br/><ul><li>商品：荣耀Play6C 5000mAh大电池，单价：2399</li></ul>','已下单',36,2399,'2025-10-25 10:24:30','2025-10-25 10:24:30',24),(49,'20250923230739','<p>支付方式：支付宝<br>商品明细：<br></p><ul><li>商品：新款弹力商务休闲衬衣男，单价：99</li></ul><p><br></p>','已收货',24,99,'2025-09-23 23:07:40','2025-09-23 23:07:40',24);
/*!40000 ALTER TABLE `orders` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `paytype`
--

DROP TABLE IF EXISTS `paytype`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `paytype` (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '方式编号',
  `name` varchar(50) DEFAULT NULL COMMENT '支付名称',
  `img` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL COMMENT '二维码',
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb3 COMMENT='支付方式';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `paytype`
--

LOCK TABLES `paytype` WRITE;
/*!40000 ALTER TABLE `paytype` DISABLE KEYS */;
INSERT INTO `paytype` VALUES (1,'微信支付','http://localhost:9090/file/download/ecdc5c7092704c499e73b2ee5342dfce.jpg'),(2,'支付宝','http://localhost:9090/file/download/85ebacc49b014c33b8c5449926c2f215.jpg');
/*!40000 ALTER TABLE `paytype` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `permissions`
--

DROP TABLE IF EXISTS `permissions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `permissions` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '名称',
  `path` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '路径',
  `orders` int DEFAULT '1' COMMENT '顺序',
  `icon` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'grid' COMMENT '图标',
  `page` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '页面路径',
  `auth` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '权限',
  `pid` int DEFAULT NULL COMMENT '父级id',
  `deleted` int DEFAULT '0' COMMENT '逻辑删除',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `type` int DEFAULT NULL COMMENT '类型，1目录  2菜单 3按钮',
  `hide` tinyint(1) DEFAULT '0' COMMENT '是否隐藏',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE KEY `a_d_index` (`auth`,`deleted`) USING BTREE,
  UNIQUE KEY `p_p_d_index` (`path`,`page`,`deleted`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=801 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `permissions`
--

LOCK TABLES `permissions` WRITE;
/*!40000 ALTER TABLE `permissions` DISABLE KEYS */;
INSERT INTO `permissions` VALUES (1,'系统管理','',2,'menu',NULL,NULL,NULL,0,'2024-07-16 20:57:53','2024-07-16 20:57:53',1,1),(3,'用户管理','user',1,'user','User','user.list',1,0,'2024-07-16 20:57:53','2024-07-16 20:57:53',2,0),(4,'用户新增','',1,NULL,'','user.add',3,0,'2024-07-16 20:57:53','2024-07-16 20:57:53',3,0),(8,'用户编辑','',1,NULL,NULL,'user.edit',3,0,'2024-07-16 20:57:53','2024-07-16 20:57:53',3,0),(9,'用户删除',NULL,1,NULL,NULL,'user.delete',3,0,'2024-07-16 20:57:53','2024-07-16 20:57:53',3,0),(10,'角色管理','role',1,'grid','Role','role.list',1,0,'2024-07-16 20:57:53','2024-07-16 20:57:53',2,0),(11,'权限管理','permission',1,'position','Permission','permission.list',1,0,'2024-07-16 20:57:53','2024-07-16 20:57:53',2,0),(12,'首页','home',1,'house','Home',NULL,NULL,0,'2024-07-16 20:57:53','2024-07-16 20:57:53',2,0),(13,'数据字典管理','dict',1,'grid','Dict','dict.list',1,0,'2024-07-16 20:57:53','2024-07-16 20:57:53',2,0),(14,'批量删除',NULL,1,'',NULL,'user.deleteBatch',3,0,'2024-07-16 20:57:53','2024-07-16 20:57:53',3,0),(15,'用户导入',NULL,1,NULL,NULL,'user.import',3,0,'2024-07-16 20:57:53','2024-07-16 20:57:53',3,0),(16,'用户导出',NULL,1,NULL,NULL,'user.export',3,0,'2024-07-16 20:57:53','2024-07-16 20:57:53',3,0),(21,'角色新增',NULL,1,NULL,'','role.add',10,0,'2024-07-16 20:57:53','2024-07-16 20:57:53',3,0),(22,'角色编辑',NULL,1,NULL,NULL,'role.edit',10,0,'2024-07-16 20:57:53','2024-07-16 20:57:53',3,0),(23,'角色删除',NULL,1,NULL,NULL,'role.delete',10,0,'2024-07-16 20:57:53','2024-07-16 20:57:53',3,0),(25,'批量删除',NULL,1,NULL,NULL,'role.deleteBatch',10,0,'2024-07-16 20:57:53','2024-07-16 20:57:53',3,0),(26,'角色导入',NULL,1,NULL,NULL,'role.import',10,0,'2024-07-16 20:57:53','2024-07-16 20:57:53',3,0),(27,'角色导出',NULL,1,NULL,NULL,'role.export',10,0,'2024-07-16 20:57:53','2024-07-16 20:57:53',3,0),(30,'权限新增',NULL,1,NULL,'','permission.add',11,0,'2024-07-16 20:57:53','2024-07-16 20:57:53',3,0),(31,'权限编辑',NULL,1,NULL,NULL,'permission.edit',11,0,'2024-07-16 20:57:53','2024-07-16 20:57:53',3,0),(32,'权限删除',NULL,1,NULL,NULL,'permission.delete',11,0,'2024-07-16 20:57:53','2024-07-16 20:57:53',3,0),(34,'权限导入',NULL,1,NULL,NULL,'permission.import',11,0,'2024-07-16 20:57:53','2024-07-16 20:57:53',3,0),(35,'权限导出',NULL,1,NULL,NULL,'permission.export',11,0,'2024-07-16 20:57:53','2024-07-16 20:57:53',3,0),(37,'数据字典新增',NULL,1,NULL,'','dict.add',13,0,'2024-07-16 20:57:53','2024-07-16 20:57:53',3,0),(38,'数据字典编辑',NULL,1,NULL,NULL,'dict.edit',13,0,'2024-07-16 20:57:53','2024-07-16 20:57:53',3,0),(39,'数据字典删除',NULL,1,NULL,NULL,'dict.delete',13,0,'2024-07-16 20:57:53','2024-07-16 20:57:53',3,0),(40,'批量删除',NULL,1,NULL,NULL,'dict.deleteBatch',13,0,'2024-07-16 20:57:53','2024-07-16 20:57:53',3,0),(41,'数据字典导入',NULL,1,NULL,NULL,'dict.import',13,0,'2024-07-16 20:57:53','2024-07-16 20:57:53',3,0),(42,'数据字典导出',NULL,1,NULL,NULL,'dict.export',13,0,'2024-07-16 20:57:53','2024-07-16 20:57:53',3,0),(186,'数据图表','dashboard',1,'grid','Dashboard',NULL,NULL,186,'2024-07-16 20:57:53','2024-07-16 20:57:53',2,0),(505,'公告管理','notice',1,'comment','Notice',NULL,NULL,0,'2024-07-16 20:57:53','2024-07-16 20:57:53',2,0),(506,'公告查询',NULL,1,'grid',NULL,'notice.list',505,0,'2024-07-16 20:57:53','2024-07-16 20:57:53',3,0),(507,'公告新增',NULL,1,'grid',NULL,'notice.add',505,0,'2024-07-16 20:57:53','2024-07-16 20:57:53',3,0),(508,'公告导入',NULL,1,'grid',NULL,'notice.import',505,0,'2024-07-16 20:57:53','2024-07-16 20:57:53',3,0),(509,'公告导出',NULL,1,'grid',NULL,'notice.export',505,0,'2024-07-16 20:57:53','2024-07-16 20:57:53',3,0),(510,'批量删除',NULL,1,'grid',NULL,'notice.deleteBatch',505,0,'2024-07-16 20:57:53','2024-07-16 20:57:53',3,0),(511,'公告编辑',NULL,1,'grid',NULL,'notice.edit',505,0,'2024-07-16 20:57:53','2024-07-16 20:57:53',3,0),(512,'公告删除',NULL,1,'grid',NULL,'notice.delete',505,0,'2024-07-16 20:57:53','2024-07-16 20:57:53',3,0),(745,'会员管理','members',1,'grid','Members',NULL,NULL,0,'2024-07-16 20:57:53','2024-07-16 20:57:53',2,0),(746,'会员查询',NULL,1,'grid',NULL,'members.list',745,0,'2024-07-16 20:57:53','2024-07-16 20:57:53',3,0),(747,'会员新增',NULL,1,'grid',NULL,'members.add',745,0,'2024-07-16 20:57:53','2024-07-16 20:57:53',3,0),(748,'会员导入',NULL,1,'grid',NULL,'members.import',745,0,'2024-07-16 20:57:53','2024-07-16 20:57:53',3,0),(749,'会员导出',NULL,1,'grid',NULL,'members.export',745,0,'2024-07-16 20:57:53','2024-07-16 20:57:53',3,0),(750,'批量删除',NULL,1,'grid',NULL,'members.deleteBatch',745,0,'2024-07-16 20:57:53','2024-07-16 20:57:53',3,0),(751,'会员编辑',NULL,1,'grid',NULL,'members.edit',745,0,'2024-07-16 20:57:53','2024-07-16 20:57:53',3,0),(752,'会员删除',NULL,1,'grid',NULL,'members.delete',745,0,'2024-07-16 20:57:53','2024-07-16 20:57:53',3,0),(753,'商品分类管理','category',1,'grid','Category',NULL,NULL,0,'2024-07-16 20:57:53','2024-07-16 20:57:53',2,0),(754,'商品分类查询',NULL,1,'grid',NULL,'category.list',753,0,'2024-07-16 20:57:53','2024-07-16 20:57:53',3,0),(755,'商品分类新增',NULL,1,'grid',NULL,'category.add',753,0,'2024-07-16 20:57:53','2024-07-16 20:57:53',3,0),(756,'商品分类导入',NULL,1,'grid',NULL,'category.import',753,0,'2024-07-16 20:57:53','2024-07-16 20:57:53',3,0),(757,'商品分类导出',NULL,1,'grid',NULL,'category.export',753,0,'2024-07-16 20:57:53','2024-07-16 20:57:53',3,0),(758,'批量删除',NULL,1,'grid',NULL,'category.deleteBatch',753,0,'2024-07-16 20:57:53','2024-07-16 20:57:53',3,0),(759,'商品分类编辑',NULL,1,'grid',NULL,'category.edit',753,0,'2024-07-16 20:57:53','2024-07-16 20:57:53',3,0),(760,'商品分类删除',NULL,1,'grid',NULL,'category.delete',753,0,'2024-07-16 20:57:53','2024-07-16 20:57:53',3,0),(761,'商品管理','goods',1,'grid','Goods',NULL,NULL,0,'2024-07-16 20:57:53','2024-07-16 20:57:53',2,0),(762,'商品查询',NULL,1,'grid',NULL,'goods.list',761,0,'2024-07-16 20:57:53','2024-07-16 20:57:53',3,0),(763,'商品新增',NULL,1,'grid',NULL,'goods.add',761,0,'2024-07-16 20:57:53','2024-07-16 20:57:53',3,0),(764,'商品导入',NULL,1,'grid',NULL,'goods.import',761,0,'2024-07-16 20:57:53','2024-07-16 20:57:53',3,0),(765,'商品导出',NULL,1,'grid',NULL,'goods.export',761,0,'2024-07-16 20:57:53','2024-07-16 20:57:53',3,0),(766,'批量删除',NULL,1,'grid',NULL,'goods.deleteBatch',761,0,'2024-07-16 20:57:53','2024-07-16 20:57:53',3,0),(767,'商品编辑',NULL,1,'grid',NULL,'goods.edit',761,0,'2024-07-16 20:57:53','2024-07-16 20:57:53',3,0),(768,'商品删除',NULL,1,'grid',NULL,'goods.delete',761,0,'2024-07-16 20:57:53','2024-07-16 20:57:53',3,0),(769,'购物车管理','shopcart',1,'grid','Shopcart',NULL,NULL,0,'2024-07-16 20:57:53','2024-07-16 20:57:53',2,0),(770,'购物车查询',NULL,1,'grid',NULL,'shopcart.list',769,0,'2024-07-16 20:57:53','2024-07-16 20:57:53',3,0),(771,'购物车新增',NULL,1,'grid',NULL,'shopcart.add',769,0,'2024-07-16 20:57:53','2024-07-16 20:57:53',3,0),(772,'购物车导入',NULL,1,'grid',NULL,'shopcart.import',769,0,'2024-07-16 20:57:53','2024-07-16 20:57:53',3,0),(773,'购物车导出',NULL,1,'grid',NULL,'shopcart.export',769,0,'2024-07-16 20:57:53','2024-07-16 20:57:53',3,0),(774,'批量删除',NULL,1,'grid',NULL,'shopcart.deleteBatch',769,0,'2024-07-16 20:57:53','2024-07-16 20:57:53',3,0),(775,'购物车编辑',NULL,1,'grid',NULL,'shopcart.edit',769,0,'2024-07-16 20:57:53','2024-07-16 20:57:53',3,0),(776,'购物车删除',NULL,1,'grid',NULL,'shopcart.delete',769,0,'2024-07-16 20:57:53','2024-07-16 20:57:53',3,0),(777,'支付方式管理','paytype',1,'grid','Paytype',NULL,NULL,0,'2024-07-16 20:57:53','2024-07-16 20:57:53',2,0),(778,'支付方式查询',NULL,1,'grid',NULL,'paytype.list',777,0,'2024-07-16 20:57:53','2024-07-16 20:57:53',3,0),(779,'支付方式新增',NULL,1,'grid',NULL,'paytype.add',777,0,'2024-07-16 20:57:53','2024-07-16 20:57:53',3,0),(780,'支付方式导入',NULL,1,'grid',NULL,'paytype.import',777,0,'2024-07-16 20:57:53','2024-07-16 20:57:53',3,0),(781,'支付方式导出',NULL,1,'grid',NULL,'paytype.export',777,0,'2024-07-16 20:57:53','2024-07-16 20:57:53',3,0),(782,'批量删除',NULL,1,'grid',NULL,'paytype.deleteBatch',777,0,'2024-07-16 20:57:53','2024-07-16 20:57:53',3,0),(783,'支付方式编辑',NULL,1,'grid',NULL,'paytype.edit',777,0,'2024-07-16 20:57:53','2024-07-16 20:57:53',3,0),(784,'支付方式删除',NULL,1,'grid',NULL,'paytype.delete',777,0,'2024-07-16 20:57:53','2024-07-16 20:57:53',3,0),(785,'订单管理','orders',1,'grid','Orders',NULL,NULL,0,'2024-07-16 20:57:53','2024-07-16 20:57:53',2,0),(786,'订单查询',NULL,1,'grid',NULL,'orders.list',785,0,'2024-07-16 20:57:53','2024-07-16 20:57:53',3,0),(787,'订单新增',NULL,1,'grid',NULL,'orders.add',785,0,'2024-07-16 20:57:53','2024-07-16 20:57:53',3,0),(788,'订单导入',NULL,1,'grid',NULL,'orders.import',785,0,'2024-07-16 20:57:53','2024-07-16 20:57:53',3,0),(789,'订单导出',NULL,1,'grid',NULL,'orders.export',785,0,'2024-07-16 20:57:53','2024-07-16 20:57:53',3,0),(790,'批量删除',NULL,1,'grid',NULL,'orders.deleteBatch',785,0,'2024-07-16 20:57:53','2024-07-16 20:57:53',3,0),(791,'订单编辑',NULL,1,'grid',NULL,'orders.edit',785,0,'2024-07-16 20:57:53','2024-07-16 20:57:53',3,0),(792,'订单删除',NULL,1,'grid',NULL,'orders.delete',785,0,'2024-07-16 20:57:53','2024-07-16 20:57:53',3,0),(793,'轮播图管理','pics',1,'grid','Pics',NULL,NULL,0,'2024-07-16 20:57:53','2024-07-16 20:57:53',2,0),(794,'轮播图查询',NULL,1,'grid',NULL,'pics.list',793,0,'2024-07-16 20:57:53','2024-07-16 20:57:53',3,0),(795,'轮播图新增',NULL,1,'grid',NULL,'pics.add',793,0,'2024-07-16 20:57:53','2024-07-16 20:57:53',3,0),(796,'轮播图导入',NULL,1,'grid',NULL,'pics.import',793,0,'2024-07-16 20:57:53','2024-07-16 20:57:53',3,0),(797,'轮播图导出',NULL,1,'grid',NULL,'pics.export',793,0,'2024-07-16 20:57:53','2024-07-16 20:57:53',3,0),(798,'批量删除',NULL,1,'grid',NULL,'pics.deleteBatch',793,0,'2024-07-16 20:57:53','2024-07-16 20:57:53',3,0),(799,'轮播图编辑',NULL,1,'grid',NULL,'pics.edit',793,0,'2024-07-16 20:57:53','2024-07-16 20:57:53',3,0),(800,'轮播图删除',NULL,1,'grid',NULL,'pics.delete',793,0,'2024-07-16 20:57:53','2024-07-16 20:57:53',3,0);
/*!40000 ALTER TABLE `permissions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pics`
--

DROP TABLE IF EXISTS `pics`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pics` (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '轮播图编号',
  `img` varchar(200) DEFAULT NULL COMMENT '图片',
  `url` varchar(200) DEFAULT NULL COMMENT '链接地址',
  `index_radio` varchar(20) DEFAULT NULL COMMENT '是否首页',
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb3 COMMENT='轮播图';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pics`
--

LOCK TABLES `pics` WRITE;
/*!40000 ALTER TABLE `pics` DISABLE KEYS */;
INSERT INTO `pics` VALUES (5,'http://localhost:9090/file/download/d2b8b9beeb0d454fb22427857ff38014.png','http://www.baidu.com','否'),(6,'http://localhost:9090/file/download/7633e452315440c3bc3b51c20346ade8.png','http://www.baidu.com','是'),(7,'http://localhost:9090/file/download/ca83537c5fb54ce9877792ae7a126011.png','http://www.baidu.com','是');
/*!40000 ALTER TABLE `pics` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rolepermission`
--

DROP TABLE IF EXISTS `rolepermission`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `rolepermission` (
  `id` int NOT NULL AUTO_INCREMENT,
  `role_id` int NOT NULL,
  `permission_id` int NOT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE KEY `role_id` (`role_id`,`permission_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=8158 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rolepermission`
--

LOCK TABLES `rolepermission` WRITE;
/*!40000 ALTER TABLE `rolepermission` DISABLE KEYS */;
INSERT INTO `rolepermission` VALUES (7991,1,1),(7992,1,3),(7993,1,4),(7994,1,8),(7995,1,9),(7996,1,10),(7997,1,11),(7998,1,12),(7999,1,13),(8000,1,14),(8001,1,15),(8002,1,16),(8003,1,21),(8004,1,22),(8005,1,23),(8006,1,25),(8007,1,26),(8008,1,27),(8009,1,30),(8010,1,31),(8011,1,32),(8012,1,34),(8013,1,35),(8014,1,37),(8015,1,38),(8016,1,39),(8017,1,40),(8018,1,41),(8019,1,42),(8020,1,186),(8021,1,505),(8022,1,506),(8023,1,507),(8024,1,508),(8025,1,509),(8026,1,510),(8027,1,511),(8028,1,512),(8029,1,745),(8030,1,746),(8031,1,747),(8032,1,748),(8033,1,749),(8034,1,750),(8035,1,751),(8036,1,752),(8037,1,753),(8038,1,754),(8039,1,755),(8040,1,756),(8041,1,757),(8042,1,758),(8043,1,759),(8044,1,760),(8045,1,761),(8046,1,762),(8047,1,763),(8048,1,764),(8049,1,765),(8050,1,766),(8051,1,767),(8052,1,768),(8053,1,769),(8054,1,770),(8055,1,771),(8056,1,772),(8057,1,773),(8058,1,774),(8059,1,775),(8060,1,776),(8061,1,777),(8062,1,778),(8063,1,779),(8064,1,780),(8065,1,781),(8066,1,782),(8067,1,783),(8068,1,784),(8069,1,785),(8070,1,786),(8071,1,787),(8072,1,788),(8073,1,789),(8074,1,790),(8075,1,791),(8076,1,792),(8077,1,793),(8078,1,794),(8079,1,795),(8080,1,796),(8081,1,797),(8082,1,798),(8083,1,799),(8084,1,800),(4644,3,12),(4645,3,490),(4646,3,491),(4647,3,494),(4648,3,495),(4649,3,496),(5998,5,12),(5999,5,505),(6000,5,506),(6688,6,12),(6686,6,505),(6689,6,506),(6687,6,633),(6690,6,634),(6691,6,639),(6692,6,649),(6693,6,650),(6694,6,651),(6695,6,652),(6696,6,653),(6697,6,654),(6698,6,655),(6699,6,656),(6700,6,673),(6701,6,674),(6702,6,675),(6703,6,676),(6704,6,677),(6705,6,678),(6706,6,679),(6707,6,680),(7389,8,12),(7387,8,505),(7390,8,506),(7388,8,689),(7391,8,690),(7392,8,695),(7393,8,705),(7394,8,706),(7395,8,707),(7396,8,708),(7397,8,709),(7398,8,710),(7399,8,711),(7400,8,712),(7401,8,729),(7402,8,730),(7403,8,731),(7404,8,732),(7405,8,733),(7406,8,734),(7407,8,735),(7408,8,736),(8090,10,12),(8088,10,505),(8091,10,506),(8089,10,745),(8092,10,746),(8093,10,751),(8094,10,761),(8095,10,762),(8096,10,763),(8097,10,764),(8098,10,765),(8099,10,766),(8100,10,767),(8101,10,768),(8102,10,785),(8103,10,786),(8104,10,787),(8105,10,788),(8106,10,789),(8107,10,790),(8108,10,791),(8109,10,792),(8138,16,12),(8136,16,505),(8139,16,506),(8137,16,745),(8140,16,746),(8141,16,751),(8142,16,761),(8143,16,762),(8144,16,763),(8145,16,764),(8146,16,765),(8147,16,766),(8148,16,767),(8149,16,768),(8150,16,785),(8151,16,786),(8152,16,787),(8153,16,788),(8154,16,789),(8155,16,790),(8156,16,791),(8157,16,792);
/*!40000 ALTER TABLE `rolepermission` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `roles`
--

DROP TABLE IF EXISTS `roles`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `roles` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '名称',
  `flag` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '唯一标识',
  `deleted` int DEFAULT '0' COMMENT '逻辑删除',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE KEY `flag_deleted_idnex` (`flag`,`deleted`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=17 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `roles`
--

LOCK TABLES `roles` WRITE;
/*!40000 ALTER TABLE `roles` DISABLE KEYS */;
INSERT INTO `roles` VALUES (1,'管理员','ADMIN',0,'2024-07-16 20:57:53','2024-07-16 20:57:53'),(16,'会员','MEMBERS',0,'2024-07-16 20:57:53','2024-07-16 20:57:53');
/*!40000 ALTER TABLE `roles` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `shopcart`
--

DROP TABLE IF EXISTS `shopcart`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `shopcart` (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '购物车编号',
  `user_id` int DEFAULT NULL COMMENT '卖家',
  `name` varchar(200) DEFAULT NULL COMMENT '购买商品',
  `price` double DEFAULT NULL COMMENT '单价',
  `img` varchar(200) DEFAULT NULL COMMENT '商品图片',
  `biz_user_id` int DEFAULT NULL COMMENT '卖家',
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=136 DEFAULT CHARSET=utf8mb3 COMMENT='购物车';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `shopcart`
--

LOCK TABLES `shopcart` WRITE;
/*!40000 ALTER TABLE `shopcart` DISABLE KEYS */;
INSERT INTO `shopcart` VALUES (134,35,'中性笔',10,'http://localhost:9090/file/download/11876b20fe2b4fe9a7291d66347780b3.jpg',35),(125,25,'新款弹力商务休闲衬衣男',99,'http://localhost:9090/file/download/b923422b35a749408ff1d6e3a2a457f9.png',24),(131,32,'荣耀Play6C 5000mAh大电池',2399,'http://localhost:9090/file/download/87d0e078143d4baab097a4c314b6e835.png',24);
/*!40000 ALTER TABLE `shopcart` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `id` int NOT NULL AUTO_INCREMENT,
  `username` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '用户名',
  `password` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '密码',
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '昵称',
  `email` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '邮箱',
  `address` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '地址',
  `uid` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '用户唯一id',
  `deleted` int NOT NULL DEFAULT '0' COMMENT '逻辑删除 0存在  id删除',
  `create_time` datetime DEFAULT NULL,
  `update_time` datetime DEFAULT NULL,
  `avatar` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '头像',
  `role` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '角色',
  `score` int DEFAULT '0' COMMENT '积分',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE KEY `uid_index` (`uid`) USING BTREE,
  UNIQUE KEY `username_index` (`username`,`deleted`) USING BTREE,
  UNIQUE KEY `email_index` (`email`,`deleted`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=37 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC COMMENT='用户表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'admin','$2a$10$sz5GIsQI162NS90.iuF6KuqUq6VeUb4uXztDDMDlry44Hazid/lhm','管理员','admin@qq.com','广州南沙区','4918ea50c06a458f94878abe741b4f51',0,'2024-07-16 20:57:53','2024-07-16 20:57:53','http://localhost:9090/file/download/ded792ea353f43f49e5bfd8ee3e5afbc.png','ADMIN',0),(24,'2024001','$2a$10$ZzTz6snSrS3HV4oap1MeK.IEBor8QeLXTvfFA0G9Tqg/s1gzUymPm','小猿','xiaoyuan@qq.com','广州南沙区','27993e1476b14f82b16eb789d035c346',0,'2024-07-16 20:57:53','2024-07-16 20:57:53','http://localhost:9090/file/download/6ff4327206fe41efbcc42027172459b5.jpg','MEMBERS',0),(25,'2024002','$2a$10$B5w9v4kj/l3AjmdHpo4TGuv1.62OZBSGrVXaLNogcgNV3lg13mGni','小木','xiaomu@qq.com','广州南沙区','2ffb607fd4e94ed9b668c241e6483a80',0,'2024-07-16 20:57:53','2024-07-16 20:57:53','http://localhost:9090/file/download/fb87259fa00445ed9c6f30c1efc70e70.jpg','MEMBERS',0),(26,'2024003','$2a$10$pZAMPoZgvlWQo454EIkXM.1XpezkTLc5j9O7icHmSdC7nqJD2qE9.','李小花','小花','广州南沙区','5dd14675605c46b8bdbbad4d887bcebd',0,'2024-07-16 20:57:53','2024-07-16 20:57:53','http://localhost:9090/file/download/579434ee92ab4ca38f8471cdd7106681.png','MEMBERS',0),(27,'2025001','$2a$10$TS/IN5ex3u4mw/sNlLJRb.2wIhRbXeVbpWxUcjFS/Z/uV.GBLQn5C','小蜡笔','115969542@qq.com',NULL,'c26eca8387a7446f8cf6bd4f1baf7f42',0,'2025-10-15 13:12:41','2025-10-15 13:12:41',NULL,'MEMBERS',0),(30,'2025002','$2a$10$QyZPWLnkstAXJVX01/Lmie.bleC1O1CIyft290SpReGVHntJhaZVC','小歆歆','6655262@163.com',NULL,'afd4fde69f3b4ff5859eb418e97500e4',0,'2025-10-15 14:05:06','2025-10-15 14:05:06',NULL,'MEMBERS',0),(31,'2023001','$2a$10$fMsf2eaNuPMiRUbiI1gE.O.jqPguS7nb.L5XZBkxUBernmENj5I0a','刘德华','123678@qq.com',NULL,'a7627d4e18d14156aaaaf95a3e0c759f',0,'2025-10-15 15:30:59','2025-10-15 15:30:59',NULL,'MEMBERS',0),(32,'2023002','$2a$10$D79gXgB4Q898xXsJA9CDve1DRVB3Qm7qciH3aJgiVJMbysVT7bEg.','周杰伦','1122567@qq.com',NULL,'68aa9759c3f84c818e8d0e482926dda7',0,'2025-10-15 15:31:40','2025-10-15 15:31:40',NULL,'MEMBERS',0),(33,'2025003','$2a$10$LnY/4DY.gyCbhRdqIDCnUO0kzqq/PS41Rs1O.MltlTBsG.9x7nTAu','系统用户x0mbfm','115868@qq.com',NULL,'b0fdd4c143db4b329d688391d67d7ac7',0,'2025-10-16 00:55:10','2025-10-16 00:55:10',NULL,'MEMBERS',0),(34,'2025005','$2a$10$uoyzBj464KisbHRmvJYwQuPkBOSmjgs4J7WyGKpOKrd/kEevtsaQq','系统用户wx8jp9','113568@qq.com',NULL,'09986613edf144b080782e12a65f5a73',0,'2025-10-16 01:05:35','2025-10-16 01:05:35',NULL,'MEMBERS',0),(35,'2025006','$2a$10$xd1eqiphqGspCqkP43OVU..viRasFshS4zasJdlJlY8nrh/xaQLMa','林小小','11346868@qq.com',NULL,'56b91d8cec3a4cfc824dc0e3ce550fe7',0,'2025-10-16 01:16:11','2025-10-16 01:16:11',NULL,'MEMBERS',0),(36,'2025007','$2a$10$RZuofT2qk7kjXySpjiY88eQ/ojOqBy4b56F/lBPsT98LGM8QtT6Xm','系统用户ohyx2x','65040429@qq.com',NULL,'ce88b0ef1ac4448796d57df0dbd6997c',0,'2025-10-25 10:20:18','2025-10-25 10:20:18',NULL,'MEMBERS',0);
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-01-29  0:50:10
