/*M!999999\- enable the sandbox mode */ 

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;
DROP TABLE IF EXISTS `wp_actionscheduler_actions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_actionscheduler_actions` (
  `action_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `hook` varchar(191) NOT NULL,
  `status` varchar(20) NOT NULL,
  `scheduled_date_gmt` datetime DEFAULT '0000-00-00 00:00:00',
  `scheduled_date_local` datetime DEFAULT '0000-00-00 00:00:00',
  `args` varchar(191) DEFAULT NULL,
  `schedule` longtext DEFAULT NULL,
  `group_id` bigint(20) unsigned NOT NULL DEFAULT 0,
  `attempts` int(11) NOT NULL DEFAULT 0,
  `last_attempt_gmt` datetime DEFAULT '0000-00-00 00:00:00',
  `last_attempt_local` datetime DEFAULT '0000-00-00 00:00:00',
  `claim_id` bigint(20) unsigned NOT NULL DEFAULT 0,
  `extended_args` varchar(8000) DEFAULT NULL,
  `priority` tinyint(3) unsigned NOT NULL DEFAULT 10,
  PRIMARY KEY (`action_id`),
  KEY `hook` (`hook`),
  KEY `status` (`status`),
  KEY `scheduled_date_gmt` (`scheduled_date_gmt`),
  KEY `args` (`args`),
  KEY `group_id` (`group_id`),
  KEY `last_attempt_gmt` (`last_attempt_gmt`),
  KEY `claim_id` (`claim_id`),
  KEY `claim_id_status_scheduled_date_gmt` (`claim_id`,`status`,`scheduled_date_gmt`),
  KEY `hook_status_scheduled_date_gmt` (`hook`(163),`status`,`scheduled_date_gmt`),
  KEY `status_scheduled_date_gmt` (`status`,`scheduled_date_gmt`),
  KEY `claim_id_status_priority_scheduled_date_gmt` (`claim_id`,`status`,`priority`,`scheduled_date_gmt`),
  KEY `status_last_attempt_gmt` (`status`,`last_attempt_gmt`),
  KEY `status_claim_id` (`status`,`claim_id`)
) ENGINE=InnoDB AUTO_INCREMENT=5431 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `wp_actionscheduler_actions` WRITE;
/*!40000 ALTER TABLE `wp_actionscheduler_actions` DISABLE KEYS */;
INSERT INTO `wp_actionscheduler_actions` VALUES
(5090,'woocommerce_geoip_updater','pending','2026-12-14 05:43:55','2026-12-14 05:43:55','[]','O:32:\"ActionScheduler_IntervalSchedule\":5:{s:22:\"\0*\0scheduled_timestamp\";i:1797227035;s:18:\"\0*\0first_timestamp\";i:1776380400;s:13:\"\0*\0recurrence\";i:1296000;s:49:\"\0ActionScheduler_IntervalSchedule\0start_timestamp\";i:1797227035;s:53:\"\0ActionScheduler_IntervalSchedule\0interval_in_seconds\";i:1296000;}',7,0,'0000-00-00 00:00:00','0000-00-00 00:00:00',0,NULL,10),
(5412,'wc_admin_daily_wrapper','pending','2026-12-11 23:25:15','2026-12-11 23:25:15','[]','O:32:\"ActionScheduler_IntervalSchedule\":5:{s:22:\"\0*\0scheduled_timestamp\";i:1797031515;s:18:\"\0*\0first_timestamp\";i:1776379898;s:13:\"\0*\0recurrence\";i:86400;s:49:\"\0ActionScheduler_IntervalSchedule\0start_timestamp\";i:1797031515;s:53:\"\0ActionScheduler_IntervalSchedule\0interval_in_seconds\";i:86400;}',7,0,'0000-00-00 00:00:00','0000-00-00 00:00:00',0,NULL,10),
(5413,'woocommerce_cleanup_personal_data','pending','2026-12-11 23:25:16','2026-12-11 23:25:16','[]','O:32:\"ActionScheduler_IntervalSchedule\":5:{s:22:\"\0*\0scheduled_timestamp\";i:1797031516;s:18:\"\0*\0first_timestamp\";i:1776379908;s:13:\"\0*\0recurrence\";i:86400;s:49:\"\0ActionScheduler_IntervalSchedule\0start_timestamp\";i:1797031516;s:53:\"\0ActionScheduler_IntervalSchedule\0interval_in_seconds\";i:86400;}',7,0,'0000-00-00 00:00:00','0000-00-00 00:00:00',0,NULL,10),
(5414,'woocommerce_cleanup_draft_orders','pending','2026-12-11 23:25:16','2026-12-11 23:25:16','[]','O:32:\"ActionScheduler_IntervalSchedule\":5:{s:22:\"\0*\0scheduled_timestamp\";i:1797031516;s:18:\"\0*\0first_timestamp\";i:1776379770;s:13:\"\0*\0recurrence\";i:86400;s:49:\"\0ActionScheduler_IntervalSchedule\0start_timestamp\";i:1797031516;s:53:\"\0ActionScheduler_IntervalSchedule\0interval_in_seconds\";i:86400;}',5,0,'0000-00-00 00:00:00','0000-00-00 00:00:00',0,NULL,10),
(5415,'woocommerce_scheduled_sales','pending','2026-12-11 23:25:16','2026-12-11 23:25:16','[]','O:32:\"ActionScheduler_IntervalSchedule\":5:{s:22:\"\0*\0scheduled_timestamp\";i:1797031516;s:18:\"\0*\0first_timestamp\";i:1776358800;s:13:\"\0*\0recurrence\";i:86400;s:49:\"\0ActionScheduler_IntervalSchedule\0start_timestamp\";i:1797031516;s:53:\"\0ActionScheduler_IntervalSchedule\0interval_in_seconds\";i:86400;}',7,0,'0000-00-00 00:00:00','0000-00-00 00:00:00',0,NULL,10),
(5416,'woocommerce_cleanup_logs','pending','2026-12-11 23:25:16','2026-12-11 23:25:16','[]','O:32:\"ActionScheduler_IntervalSchedule\":5:{s:22:\"\0*\0scheduled_timestamp\";i:1797031516;s:18:\"\0*\0first_timestamp\";i:1776369600;s:13:\"\0*\0recurrence\";i:86400;s:49:\"\0ActionScheduler_IntervalSchedule\0start_timestamp\";i:1797031516;s:53:\"\0ActionScheduler_IntervalSchedule\0interval_in_seconds\";i:86400;}',7,0,'0000-00-00 00:00:00','0000-00-00 00:00:00',0,NULL,10),
(5417,'woocommerce_cleanup_rate_limits_wrapper','pending','2026-12-11 23:25:16','2026-12-11 23:25:16','[]','O:32:\"ActionScheduler_IntervalSchedule\":5:{s:22:\"\0*\0scheduled_timestamp\";i:1797031516;s:18:\"\0*\0first_timestamp\";i:1776369600;s:13:\"\0*\0recurrence\";i:86400;s:49:\"\0ActionScheduler_IntervalSchedule\0start_timestamp\";i:1797031516;s:53:\"\0ActionScheduler_IntervalSchedule\0interval_in_seconds\";i:86400;}',7,0,'0000-00-00 00:00:00','0000-00-00 00:00:00',0,NULL,10),
(5420,'action_scheduler_run_recurring_actions_schedule_hook','pending','2026-12-11 23:25:16','2026-12-11 23:25:16','[]','O:32:\"ActionScheduler_IntervalSchedule\":5:{s:22:\"\0*\0scheduled_timestamp\";i:1797031516;s:18:\"\0*\0first_timestamp\";i:1776379889;s:13:\"\0*\0recurrence\";i:86400;s:49:\"\0ActionScheduler_IntervalSchedule\0start_timestamp\";i:1797031516;s:53:\"\0ActionScheduler_IntervalSchedule\0interval_in_seconds\";i:86400;}',6,0,'0000-00-00 00:00:00','0000-00-00 00:00:00',0,NULL,20),
(5421,'woocommerce_cleanup_sessions','pending','2026-12-11 11:25:16','2026-12-11 11:25:16','[]','O:32:\"ActionScheduler_IntervalSchedule\":5:{s:22:\"\0*\0scheduled_timestamp\";i:1796988316;s:18:\"\0*\0first_timestamp\";i:1796943600;s:13:\"\0*\0recurrence\";i:43200;s:49:\"\0ActionScheduler_IntervalSchedule\0start_timestamp\";i:1796988316;s:53:\"\0ActionScheduler_IntervalSchedule\0interval_in_seconds\";i:43200;}',7,0,'0000-00-00 00:00:00','0000-00-00 00:00:00',0,NULL,10),
(5427,'woocommerce_refresh_order_count_cache','pending','2026-12-11 18:58:47','2026-12-11 18:58:47','[\"shop_order\"]','O:32:\"ActionScheduler_IntervalSchedule\":5:{s:22:\"\0*\0scheduled_timestamp\";i:1797015527;s:18:\"\0*\0first_timestamp\";i:1776423098;s:13:\"\0*\0recurrence\";i:43200;s:49:\"\0ActionScheduler_IntervalSchedule\0start_timestamp\";i:1797015527;s:53:\"\0ActionScheduler_IntervalSchedule\0interval_in_seconds\";i:43200;}',8,0,'0000-00-00 00:00:00','0000-00-00 00:00:00',0,NULL,10),
(5430,'woocommerce_cancel_unpaid_orders','pending','2026-12-11 09:37:39','2026-12-11 09:37:39','[]','O:30:\"ActionScheduler_SimpleSchedule\":2:{s:22:\"\0*\0scheduled_timestamp\";i:1796981859;s:41:\"\0ActionScheduler_SimpleSchedule\0timestamp\";i:1796981859;}',7,0,'0000-00-00 00:00:00','0000-00-00 00:00:00',0,NULL,10);
/*!40000 ALTER TABLE `wp_actionscheduler_actions` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `wp_actionscheduler_claims`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_actionscheduler_claims` (
  `claim_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `date_created_gmt` datetime DEFAULT '0000-00-00 00:00:00',
  PRIMARY KEY (`claim_id`),
  KEY `date_created_gmt` (`date_created_gmt`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `wp_actionscheduler_claims` WRITE;
/*!40000 ALTER TABLE `wp_actionscheduler_claims` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_actionscheduler_claims` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `wp_actionscheduler_groups`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_actionscheduler_groups` (
  `group_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `slug` varchar(255) NOT NULL,
  PRIMARY KEY (`group_id`),
  KEY `slug` (`slug`(191))
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `wp_actionscheduler_groups` WRITE;
/*!40000 ALTER TABLE `wp_actionscheduler_groups` DISABLE KEYS */;
INSERT INTO `wp_actionscheduler_groups` VALUES
(1,'action-scheduler-migration'),
(2,'wc-admin-data'),
(3,'woocommerce-db-updates'),
(4,'woocommerce-remote-inbox-engine'),
(5,''),
(6,'ActionScheduler'),
(7,'woocommerce'),
(8,'count');
/*!40000 ALTER TABLE `wp_actionscheduler_groups` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `wp_actionscheduler_logs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_actionscheduler_logs` (
  `log_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `action_id` bigint(20) unsigned NOT NULL,
  `message` text NOT NULL,
  `log_date_gmt` datetime DEFAULT '0000-00-00 00:00:00',
  `log_date_local` datetime DEFAULT '0000-00-00 00:00:00',
  PRIMARY KEY (`log_id`),
  KEY `action_id` (`action_id`),
  KEY `log_date_gmt` (`log_date_gmt`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `wp_actionscheduler_logs` WRITE;
/*!40000 ALTER TABLE `wp_actionscheduler_logs` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_actionscheduler_logs` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `wp_commentmeta`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_commentmeta` (
  `meta_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `comment_id` bigint(20) unsigned NOT NULL DEFAULT 0,
  `meta_key` varchar(255) DEFAULT NULL,
  `meta_value` longtext DEFAULT NULL,
  PRIMARY KEY (`meta_id`),
  KEY `comment_id` (`comment_id`),
  KEY `meta_key` (`meta_key`(191))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `wp_commentmeta` WRITE;
/*!40000 ALTER TABLE `wp_commentmeta` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_commentmeta` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `wp_comments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_comments` (
  `comment_ID` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `comment_post_ID` bigint(20) unsigned NOT NULL DEFAULT 0,
  `comment_author` tinytext NOT NULL,
  `comment_author_email` varchar(100) NOT NULL DEFAULT '',
  `comment_author_url` varchar(200) NOT NULL DEFAULT '',
  `comment_author_IP` varchar(100) NOT NULL DEFAULT '',
  `comment_date` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `comment_date_gmt` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `comment_content` text NOT NULL,
  `comment_karma` int(11) NOT NULL DEFAULT 0,
  `comment_approved` varchar(20) NOT NULL DEFAULT '1',
  `comment_agent` varchar(255) NOT NULL DEFAULT '',
  `comment_type` varchar(20) NOT NULL DEFAULT 'comment',
  `comment_parent` bigint(20) unsigned NOT NULL DEFAULT 0,
  `user_id` bigint(20) unsigned NOT NULL DEFAULT 0,
  PRIMARY KEY (`comment_ID`),
  KEY `comment_post_ID` (`comment_post_ID`),
  KEY `comment_approved_date_gmt` (`comment_approved`,`comment_date_gmt`),
  KEY `comment_date_gmt` (`comment_date_gmt`),
  KEY `comment_parent` (`comment_parent`),
  KEY `comment_author_email` (`comment_author_email`(10)),
  KEY `woo_idx_comment_type` (`comment_type`),
  KEY `woo_idx_comment_date_type` (`comment_date_gmt`,`comment_type`,`comment_approved`,`comment_post_ID`),
  KEY `woo_idx_comment_approved_type` (`comment_approved`,`comment_type`,`comment_post_ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `wp_comments` WRITE;
/*!40000 ALTER TABLE `wp_comments` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_comments` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `wp_duplicator_packages`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_duplicator_packages` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(250) NOT NULL,
  `hash` varchar(50) NOT NULL,
  `status` int(11) NOT NULL,
  `created` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `owner` varchar(60) NOT NULL,
  `package` longtext NOT NULL,
  PRIMARY KEY (`id`),
  KEY `hash` (`hash`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `wp_duplicator_packages` WRITE;
/*!40000 ALTER TABLE `wp_duplicator_packages` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_duplicator_packages` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `wp_links`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_links` (
  `link_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `link_url` varchar(255) NOT NULL DEFAULT '',
  `link_name` varchar(255) NOT NULL DEFAULT '',
  `link_image` varchar(255) NOT NULL DEFAULT '',
  `link_target` varchar(25) NOT NULL DEFAULT '',
  `link_description` varchar(255) NOT NULL DEFAULT '',
  `link_visible` varchar(20) NOT NULL DEFAULT 'Y',
  `link_owner` bigint(20) unsigned NOT NULL DEFAULT 1,
  `link_rating` int(11) NOT NULL DEFAULT 0,
  `link_updated` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `link_rel` varchar(255) NOT NULL DEFAULT '',
  `link_notes` mediumtext NOT NULL,
  `link_rss` varchar(255) NOT NULL DEFAULT '',
  PRIMARY KEY (`link_id`),
  KEY `link_visible` (`link_visible`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `wp_links` WRITE;
/*!40000 ALTER TABLE `wp_links` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_links` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `wp_options`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_options` (
  `option_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `option_name` varchar(191) NOT NULL DEFAULT '',
  `option_value` longtext NOT NULL,
  `autoload` varchar(20) NOT NULL DEFAULT 'yes',
  PRIMARY KEY (`option_id`),
  UNIQUE KEY `option_name` (`option_name`),
  KEY `autoload` (`autoload`)
) ENGINE=InnoDB AUTO_INCREMENT=47288 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `wp_options` WRITE;
/*!40000 ALTER TABLE `wp_options` DISABLE KEYS */;
INSERT INTO `wp_options` VALUES
(1,'siteurl','http://localhost:8080/','yes'),
(2,'home','http://localhost:8080/','yes'),
(3,'blogname','Coffee Shop','yes'),
(4,'blogdescription','Website được thiết kế bởi ','yes'),
(5,'users_can_register','0','yes'),
(6,'admin_email','admin@example.com','yes'),
(7,'start_of_week','1','yes'),
(8,'use_balanceTags','0','yes'),
(9,'use_smilies','1','yes'),
(10,'require_name_email','1','yes'),
(11,'comments_notify','1','yes'),
(12,'posts_per_rss','10','yes'),
(13,'rss_use_excerpt','0','yes'),
(14,'mailserver_url','mail.example.com','yes'),
(15,'mailserver_login','login@example.com','yes'),
(16,'mailserver_pass','password','yes'),
(17,'mailserver_port','110','yes'),
(18,'default_category','1','yes'),
(19,'default_comment_status','open','yes'),
(20,'default_ping_status','open','yes'),
(21,'default_pingback_flag','1','yes'),
(22,'posts_per_page','10','yes'),
(23,'date_format','F j, Y','yes'),
(24,'time_format','g:i a','yes'),
(25,'links_updated_date_format','F j, Y g:i a','yes'),
(26,'comment_moderation','0','yes'),
(27,'moderation_notify','1','yes'),
(28,'permalink_structure','/%postname%/','yes'),
(30,'hack_file','0','yes'),
(31,'blog_charset','UTF-8','yes'),
(32,'moderation_keys','','no'),
(34,'category_base','','yes'),
(35,'ping_sites','http://rpc.pingomatic.com/','yes'),
(36,'comment_max_links','2','yes'),
(37,'gmt_offset','7','yes'),
(38,'default_email_category','1','yes'),
(39,'recently_edited','','no'),
(42,'comment_registration','0','yes'),
(43,'html_type','text/html','yes'),
(44,'use_trackback','0','yes'),
(45,'default_role','subscriber','yes'),
(46,'db_version','64486','yes'),
(47,'uploads_use_yearmonth_folders','1','yes'),
(48,'upload_path','','yes'),
(49,'blog_public','0','yes'),
(50,'default_link_category','2','yes'),
(51,'show_on_front','page','yes'),
(52,'tag_base','','yes'),
(53,'show_avatars','1','yes'),
(54,'avatar_rating','G','yes'),
(55,'upload_url_path','','yes'),
(56,'thumbnail_size_w','150','yes'),
(57,'thumbnail_size_h','150','yes'),
(58,'thumbnail_crop','1','yes'),
(59,'medium_size_w','300','yes'),
(60,'medium_size_h','300','yes'),
(61,'avatar_default','mystery','yes'),
(62,'large_size_w','1024','yes'),
(63,'large_size_h','1024','yes'),
(64,'image_default_link_type','file','yes'),
(65,'image_default_size','','yes'),
(66,'image_default_align','','yes'),
(67,'close_comments_for_old_posts','0','yes'),
(68,'close_comments_days_old','14','yes'),
(69,'thread_comments','1','yes'),
(70,'thread_comments_depth','5','yes'),
(71,'page_comments','0','yes'),
(72,'comments_per_page','50','yes'),
(73,'default_comments_page','newest','yes'),
(74,'comment_order','asc','yes'),
(75,'sticky_posts','a:0:{}','yes'),
(76,'widget_categories','a:2:{i:1;a:0:{}s:12:\"_multiwidget\";i:1;}','yes'),
(77,'widget_text','a:2:{i:1;a:0:{}s:12:\"_multiwidget\";i:1;}','yes'),
(78,'widget_rss','a:2:{i:1;a:0:{}s:12:\"_multiwidget\";i:1;}','yes'),
(80,'timezone_string','','yes'),
(81,'page_for_posts','0','yes'),
(82,'page_on_front','11','yes'),
(83,'default_post_format','0','yes'),
(84,'link_manager_enabled','0','yes'),
(85,'finished_splitting_shared_terms','1','yes'),
(86,'site_icon','273','yes'),
(87,'medium_large_size_w','768','yes'),
(88,'medium_large_size_h','0','yes'),
(89,'wp_page_for_privacy_policy','3','yes'),
(90,'show_comments_cookies_opt_in','1','yes'),
(92,'disallowed_keys','','no'),
(93,'comment_previously_approved','1','yes'),
(94,'auto_plugin_theme_update_emails','a:0:{}','no'),
(95,'auto_update_core_dev','enabled','yes'),
(96,'auto_update_core_minor','enabled','yes'),
(97,'auto_update_core_major','enabled','yes'),
(98,'wp_force_deactivated_plugins','a:0:{}','off'),
(99,'initial_db_version','49752','yes'),
(100,'wp_user_roles','a:7:{s:13:\"administrator\";a:2:{s:4:\"name\";s:13:\"Administrator\";s:12:\"capabilities\";a:132:{s:13:\"switch_themes\";b:1;s:11:\"edit_themes\";b:1;s:16:\"activate_plugins\";b:1;s:12:\"edit_plugins\";b:1;s:10:\"edit_users\";b:1;s:10:\"edit_files\";b:1;s:14:\"manage_options\";b:1;s:17:\"moderate_comments\";b:1;s:17:\"manage_categories\";b:1;s:12:\"manage_links\";b:1;s:12:\"upload_files\";b:1;s:6:\"import\";b:1;s:15:\"unfiltered_html\";b:1;s:10:\"edit_posts\";b:1;s:17:\"edit_others_posts\";b:1;s:20:\"edit_published_posts\";b:1;s:13:\"publish_posts\";b:1;s:10:\"edit_pages\";b:1;s:4:\"read\";b:1;s:8:\"level_10\";b:1;s:7:\"level_9\";b:1;s:7:\"level_8\";b:1;s:7:\"level_7\";b:1;s:7:\"level_6\";b:1;s:7:\"level_5\";b:1;s:7:\"level_4\";b:1;s:7:\"level_3\";b:1;s:7:\"level_2\";b:1;s:7:\"level_1\";b:1;s:7:\"level_0\";b:1;s:17:\"edit_others_pages\";b:1;s:20:\"edit_published_pages\";b:1;s:13:\"publish_pages\";b:1;s:12:\"delete_pages\";b:1;s:19:\"delete_others_pages\";b:1;s:22:\"delete_published_pages\";b:1;s:12:\"delete_posts\";b:1;s:19:\"delete_others_posts\";b:1;s:22:\"delete_published_posts\";b:1;s:20:\"delete_private_posts\";b:1;s:18:\"edit_private_posts\";b:1;s:18:\"read_private_posts\";b:1;s:20:\"delete_private_pages\";b:1;s:18:\"edit_private_pages\";b:1;s:18:\"read_private_pages\";b:1;s:12:\"delete_users\";b:1;s:12:\"create_users\";b:1;s:17:\"unfiltered_upload\";b:1;s:14:\"edit_dashboard\";b:1;s:14:\"update_plugins\";b:1;s:14:\"delete_plugins\";b:1;s:15:\"install_plugins\";b:1;s:13:\"update_themes\";b:1;s:14:\"install_themes\";b:1;s:11:\"update_core\";b:1;s:10:\"list_users\";b:1;s:12:\"remove_users\";b:1;s:13:\"promote_users\";b:1;s:18:\"edit_theme_options\";b:1;s:13:\"delete_themes\";b:1;s:6:\"export\";b:1;s:18:\"manage_woocommerce\";b:1;s:24:\"view_woocommerce_reports\";b:1;s:12:\"edit_product\";b:1;s:12:\"read_product\";b:1;s:14:\"delete_product\";b:1;s:13:\"edit_products\";b:1;s:20:\"edit_others_products\";b:1;s:16:\"publish_products\";b:1;s:21:\"read_private_products\";b:1;s:15:\"delete_products\";b:1;s:23:\"delete_private_products\";b:1;s:25:\"delete_published_products\";b:1;s:22:\"delete_others_products\";b:1;s:21:\"edit_private_products\";b:1;s:23:\"edit_published_products\";b:1;s:20:\"manage_product_terms\";b:1;s:18:\"edit_product_terms\";b:1;s:20:\"delete_product_terms\";b:1;s:20:\"assign_product_terms\";b:1;s:15:\"edit_shop_order\";b:1;s:15:\"read_shop_order\";b:1;s:17:\"delete_shop_order\";b:1;s:16:\"edit_shop_orders\";b:1;s:23:\"edit_others_shop_orders\";b:1;s:19:\"publish_shop_orders\";b:1;s:24:\"read_private_shop_orders\";b:1;s:18:\"delete_shop_orders\";b:1;s:26:\"delete_private_shop_orders\";b:1;s:28:\"delete_published_shop_orders\";b:1;s:25:\"delete_others_shop_orders\";b:1;s:24:\"edit_private_shop_orders\";b:1;s:26:\"edit_published_shop_orders\";b:1;s:23:\"manage_shop_order_terms\";b:1;s:21:\"edit_shop_order_terms\";b:1;s:23:\"delete_shop_order_terms\";b:1;s:23:\"assign_shop_order_terms\";b:1;s:16:\"edit_shop_coupon\";b:1;s:16:\"read_shop_coupon\";b:1;s:18:\"delete_shop_coupon\";b:1;s:17:\"edit_shop_coupons\";b:1;s:24:\"edit_others_shop_coupons\";b:1;s:20:\"publish_shop_coupons\";b:1;s:25:\"read_private_shop_coupons\";b:1;s:19:\"delete_shop_coupons\";b:1;s:27:\"delete_private_shop_coupons\";b:1;s:29:\"delete_published_shop_coupons\";b:1;s:26:\"delete_others_shop_coupons\";b:1;s:25:\"edit_private_shop_coupons\";b:1;s:27:\"edit_published_shop_coupons\";b:1;s:24:\"manage_shop_coupon_terms\";b:1;s:22:\"edit_shop_coupon_terms\";b:1;s:24:\"delete_shop_coupon_terms\";b:1;s:24:\"assign_shop_coupon_terms\";b:1;s:16:\"create_customers\";b:1;s:23:\"rank_math_edit_htaccess\";b:1;s:16:\"rank_math_titles\";b:1;s:17:\"rank_math_general\";b:1;s:17:\"rank_math_sitemap\";b:1;s:21:\"rank_math_404_monitor\";b:1;s:22:\"rank_math_link_builder\";b:1;s:22:\"rank_math_redirections\";b:1;s:22:\"rank_math_role_manager\";b:1;s:19:\"rank_math_analytics\";b:1;s:23:\"rank_math_site_analysis\";b:1;s:25:\"rank_math_onpage_analysis\";b:1;s:24:\"rank_math_onpage_general\";b:1;s:25:\"rank_math_onpage_advanced\";b:1;s:24:\"rank_math_onpage_snippet\";b:1;s:23:\"rank_math_onpage_social\";b:1;s:20:\"rank_math_content_ai\";b:1;s:19:\"rank_math_admin_bar\";b:1;}}s:6:\"editor\";a:2:{s:4:\"name\";s:6:\"Editor\";s:12:\"capabilities\";a:39:{s:17:\"moderate_comments\";b:1;s:17:\"manage_categories\";b:1;s:12:\"manage_links\";b:1;s:12:\"upload_files\";b:1;s:15:\"unfiltered_html\";b:1;s:10:\"edit_posts\";b:1;s:17:\"edit_others_posts\";b:1;s:20:\"edit_published_posts\";b:1;s:13:\"publish_posts\";b:1;s:10:\"edit_pages\";b:1;s:4:\"read\";b:1;s:7:\"level_7\";b:1;s:7:\"level_6\";b:1;s:7:\"level_5\";b:1;s:7:\"level_4\";b:1;s:7:\"level_3\";b:1;s:7:\"level_2\";b:1;s:7:\"level_1\";b:1;s:7:\"level_0\";b:1;s:17:\"edit_others_pages\";b:1;s:20:\"edit_published_pages\";b:1;s:13:\"publish_pages\";b:1;s:12:\"delete_pages\";b:1;s:19:\"delete_others_pages\";b:1;s:22:\"delete_published_pages\";b:1;s:12:\"delete_posts\";b:1;s:19:\"delete_others_posts\";b:1;s:22:\"delete_published_posts\";b:1;s:20:\"delete_private_posts\";b:1;s:18:\"edit_private_posts\";b:1;s:18:\"read_private_posts\";b:1;s:20:\"delete_private_pages\";b:1;s:18:\"edit_private_pages\";b:1;s:18:\"read_private_pages\";b:1;s:23:\"rank_math_site_analysis\";b:1;s:25:\"rank_math_onpage_analysis\";b:1;s:24:\"rank_math_onpage_general\";b:1;s:24:\"rank_math_onpage_snippet\";b:1;s:23:\"rank_math_onpage_social\";b:1;}}s:6:\"author\";a:2:{s:4:\"name\";s:6:\"Author\";s:12:\"capabilities\";a:14:{s:12:\"upload_files\";b:1;s:10:\"edit_posts\";b:1;s:20:\"edit_published_posts\";b:1;s:13:\"publish_posts\";b:1;s:4:\"read\";b:1;s:7:\"level_2\";b:1;s:7:\"level_1\";b:1;s:7:\"level_0\";b:1;s:12:\"delete_posts\";b:1;s:22:\"delete_published_posts\";b:1;s:25:\"rank_math_onpage_analysis\";b:1;s:24:\"rank_math_onpage_general\";b:1;s:24:\"rank_math_onpage_snippet\";b:1;s:23:\"rank_math_onpage_social\";b:1;}}s:11:\"contributor\";a:2:{s:4:\"name\";s:11:\"Contributor\";s:12:\"capabilities\";a:5:{s:10:\"edit_posts\";b:1;s:4:\"read\";b:1;s:7:\"level_1\";b:1;s:7:\"level_0\";b:1;s:12:\"delete_posts\";b:1;}}s:10:\"subscriber\";a:2:{s:4:\"name\";s:10:\"Subscriber\";s:12:\"capabilities\";a:2:{s:4:\"read\";b:1;s:7:\"level_0\";b:1;}}s:8:\"customer\";a:2:{s:4:\"name\";s:8:\"Customer\";s:12:\"capabilities\";a:1:{s:4:\"read\";b:1;}}s:12:\"shop_manager\";a:2:{s:4:\"name\";s:12:\"Shop manager\";s:12:\"capabilities\";a:93:{s:7:\"level_9\";b:1;s:7:\"level_8\";b:1;s:7:\"level_7\";b:1;s:7:\"level_6\";b:1;s:7:\"level_5\";b:1;s:7:\"level_4\";b:1;s:7:\"level_3\";b:1;s:7:\"level_2\";b:1;s:7:\"level_1\";b:1;s:7:\"level_0\";b:1;s:4:\"read\";b:1;s:18:\"read_private_pages\";b:1;s:18:\"read_private_posts\";b:1;s:10:\"edit_posts\";b:1;s:10:\"edit_pages\";b:1;s:20:\"edit_published_posts\";b:1;s:20:\"edit_published_pages\";b:1;s:18:\"edit_private_pages\";b:1;s:18:\"edit_private_posts\";b:1;s:17:\"edit_others_posts\";b:1;s:17:\"edit_others_pages\";b:1;s:13:\"publish_posts\";b:1;s:13:\"publish_pages\";b:1;s:12:\"delete_posts\";b:1;s:12:\"delete_pages\";b:1;s:20:\"delete_private_pages\";b:1;s:20:\"delete_private_posts\";b:1;s:22:\"delete_published_pages\";b:1;s:22:\"delete_published_posts\";b:1;s:19:\"delete_others_posts\";b:1;s:19:\"delete_others_pages\";b:1;s:17:\"manage_categories\";b:1;s:12:\"manage_links\";b:1;s:17:\"moderate_comments\";b:1;s:12:\"upload_files\";b:1;s:6:\"export\";b:1;s:6:\"import\";b:1;s:10:\"list_users\";b:1;s:18:\"edit_theme_options\";b:1;s:18:\"manage_woocommerce\";b:1;s:24:\"view_woocommerce_reports\";b:1;s:12:\"edit_product\";b:1;s:12:\"read_product\";b:1;s:14:\"delete_product\";b:1;s:13:\"edit_products\";b:1;s:20:\"edit_others_products\";b:1;s:16:\"publish_products\";b:1;s:21:\"read_private_products\";b:1;s:15:\"delete_products\";b:1;s:23:\"delete_private_products\";b:1;s:25:\"delete_published_products\";b:1;s:22:\"delete_others_products\";b:1;s:21:\"edit_private_products\";b:1;s:23:\"edit_published_products\";b:1;s:20:\"manage_product_terms\";b:1;s:18:\"edit_product_terms\";b:1;s:20:\"delete_product_terms\";b:1;s:20:\"assign_product_terms\";b:1;s:15:\"edit_shop_order\";b:1;s:15:\"read_shop_order\";b:1;s:17:\"delete_shop_order\";b:1;s:16:\"edit_shop_orders\";b:1;s:23:\"edit_others_shop_orders\";b:1;s:19:\"publish_shop_orders\";b:1;s:24:\"read_private_shop_orders\";b:1;s:18:\"delete_shop_orders\";b:1;s:26:\"delete_private_shop_orders\";b:1;s:28:\"delete_published_shop_orders\";b:1;s:25:\"delete_others_shop_orders\";b:1;s:24:\"edit_private_shop_orders\";b:1;s:26:\"edit_published_shop_orders\";b:1;s:23:\"manage_shop_order_terms\";b:1;s:21:\"edit_shop_order_terms\";b:1;s:23:\"delete_shop_order_terms\";b:1;s:23:\"assign_shop_order_terms\";b:1;s:16:\"edit_shop_coupon\";b:1;s:16:\"read_shop_coupon\";b:1;s:18:\"delete_shop_coupon\";b:1;s:17:\"edit_shop_coupons\";b:1;s:24:\"edit_others_shop_coupons\";b:1;s:20:\"publish_shop_coupons\";b:1;s:25:\"read_private_shop_coupons\";b:1;s:19:\"delete_shop_coupons\";b:1;s:27:\"delete_private_shop_coupons\";b:1;s:29:\"delete_published_shop_coupons\";b:1;s:26:\"delete_others_shop_coupons\";b:1;s:25:\"edit_private_shop_coupons\";b:1;s:27:\"edit_published_shop_coupons\";b:1;s:24:\"manage_shop_coupon_terms\";b:1;s:22:\"edit_shop_coupon_terms\";b:1;s:24:\"delete_shop_coupon_terms\";b:1;s:24:\"assign_shop_coupon_terms\";b:1;s:16:\"create_customers\";b:1;}}}','on'),
(101,'fresh_site','0','off'),
(102,'widget_block','a:5:{i:3;a:1:{s:7:\"content\";s:152:\"<!-- wp:group --><div class=\"wp-block-group\"><!-- wp:heading --><h2>Blog mới</h2><!-- /wp:heading --><!-- wp:latest-posts /--></div><!-- /wp:group -->\";}i:4;a:1:{s:7:\"content\";s:230:\"<!-- wp:group --><div class=\"wp-block-group\"><!-- wp:heading --><h2>Bình luận mới</h2><!-- /wp:heading --><!-- wp:latest-comments {\"displayAvatar\":false,\"displayDate\":false,\"displayExcerpt\":false} /--></div><!-- /wp:group -->\";}i:5;a:1:{s:7:\"content\";s:146:\"<!-- wp:group --><div class=\"wp-block-group\"><!-- wp:heading --><h2>Archives</h2><!-- /wp:heading --><!-- wp:archives /--></div><!-- /wp:group -->\";}i:6;a:1:{s:7:\"content\";s:150:\"<!-- wp:group --><div class=\"wp-block-group\"><!-- wp:heading --><h2>Categories</h2><!-- /wp:heading --><!-- wp:categories /--></div><!-- /wp:group -->\";}s:12:\"_multiwidget\";i:1;}','yes'),
(103,'sidebars_widgets','a:7:{s:19:\"wp_inactive_widgets\";a:0:{}s:12:\"sidebar-main\";a:2:{i:0;s:7:\"block-3\";i:1;s:7:\"block-4\";}s:16:\"sidebar-footer-1\";a:2:{i:0;s:7:\"block-5\";i:1;s:7:\"block-6\";}s:16:\"sidebar-footer-2\";a:0:{}s:12:\"shop-sidebar\";a:3:{i:0;s:8:\"search-2\";i:1;s:26:\"woocommerce_price_filter-2\";i:2;s:38:\"woocommerce_recently_viewed_products-2\";}s:15:\"product-sidebar\";a:0:{}s:13:\"array_version\";i:3;}','yes'),
(104,'cron','a:28:{i:1776393348;a:0:{}i:1796978264;a:1:{s:26:\"action_scheduler_run_queue\";a:1:{s:32:\"0d04ed39571b55704c122d726248bbac\";a:3:{s:8:\"schedule\";s:12:\"every_minute\";s:4:\"args\";a:1:{i:0;s:7:\"WP Cron\";}s:8:\"interval\";i:60;}}}i:1796978324;a:1:{s:33:\"wc_admin_process_orders_milestone\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:6:\"hourly\";s:4:\"args\";a:0:{}s:8:\"interval\";i:3600;}}}i:1796978345;a:1:{s:29:\"wc_admin_unsnooze_admin_notes\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:6:\"hourly\";s:4:\"args\";a:0:{}s:8:\"interval\";i:3600;}}}i:1796980263;a:3:{s:20:\"jetpack_v2_heartbeat\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:5:\"daily\";s:4:\"args\";a:0:{}s:8:\"interval\";i:86400;}}s:14:\"wc_admin_daily\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:5:\"daily\";s:4:\"args\";a:0:{}s:8:\"interval\";i:86400;}}s:20:\"jetpack_clean_nonces\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:6:\"hourly\";s:4:\"args\";a:0:{}s:8:\"interval\";i:3600;}}}i:1796980467;a:1:{s:41:\"wp_privacy_personal_data_cleanup_requests\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:5:\"daily\";s:4:\"args\";a:0:{}s:8:\"interval\";i:86400;}}}i:1796981446;a:1:{s:34:\"wp_privacy_delete_old_export_files\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:6:\"hourly\";s:4:\"args\";a:0:{}s:8:\"interval\";i:3600;}}}i:1796984043;a:1:{s:13:\"wpseo-reindex\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:5:\"daily\";s:4:\"args\";a:0:{}s:8:\"interval\";i:86400;}}}i:1796986289;a:1:{s:45:\"woocommerce_marketplace_cron_fetch_promotions\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:10:\"twicedaily\";s:4:\"args\";a:0:{}s:8:\"interval\";i:43200;}}}i:1797008400;a:2:{s:34:\"wp_statistics_record_daily_summary\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:5:\"daily\";s:4:\"args\";a:0:{}s:8:\"interval\";i:86400;}}s:26:\"wp_statistics_dbmaint_hook\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:5:\"daily\";s:4:\"args\";a:0:{}s:8:\"interval\";i:86400;}}}i:1797015239;a:1:{s:21:\"wp_update_user_counts\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:10:\"twicedaily\";s:4:\"args\";a:0:{}s:8:\"interval\";i:43200;}}}i:1797016535;a:3:{s:17:\"wp_update_plugins\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:10:\"twicedaily\";s:4:\"args\";a:0:{}s:8:\"interval\";i:43200;}}s:16:\"wp_update_themes\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:10:\"twicedaily\";s:4:\"args\";a:0:{}s:8:\"interval\";i:43200;}}s:16:\"wp_version_check\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:10:\"twicedaily\";s:4:\"args\";a:0:{}s:8:\"interval\";i:43200;}}}i:1797022781;a:1:{s:35:\"rank_math/content-ai/update_prompts\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:5:\"daily\";s:4:\"args\";a:0:{}s:8:\"interval\";i:86400;}}}i:1797029640;a:1:{s:21:\"ai1wm_storage_cleanup\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:5:\"daily\";s:4:\"args\";a:0:{}s:8:\"interval\";i:86400;}}}i:1797033600;a:2:{s:35:\"rank_math/redirection/clean_trashed\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:5:\"daily\";s:4:\"args\";a:0:{}s:8:\"interval\";i:86400;}}s:30:\"rank_math/links/internal_links\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:5:\"daily\";s:4:\"args\";a:0:{}s:8:\"interval\";i:86400;}}}i:1797039694;a:1:{s:29:\"wp_statistics_daily_cron_hook\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:5:\"daily\";s:4:\"args\";a:0:{}s:8:\"interval\";i:86400;}}}i:1797040089;a:1:{s:25:\"delete_expired_transients\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:5:\"daily\";s:4:\"args\";a:0:{}s:8:\"interval\";i:86400;}}}i:1797041951;a:1:{s:32:\"recovery_mode_clean_expired_keys\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:5:\"daily\";s:4:\"args\";a:0:{}s:8:\"interval\";i:86400;}}}i:1797047855;a:1:{s:19:\"wpseo-reindex-links\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:5:\"daily\";s:4:\"args\";a:0:{}s:8:\"interval\";i:86400;}}}i:1797059744;a:1:{s:19:\"wp_scheduled_delete\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:5:\"daily\";s:4:\"args\";a:0:{}s:8:\"interval\";i:86400;}}}i:1797060684;a:1:{s:30:\"wp_scheduled_auto_draft_delete\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:5:\"daily\";s:4:\"args\";a:0:{}s:8:\"interval\";i:86400;}}}i:1797355392;a:1:{s:30:\"wp_site_health_scheduled_check\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:6:\"weekly\";s:4:\"args\";a:0:{}s:8:\"interval\";i:604800;}}}i:1797466224;a:1:{s:32:\"rank_math/content-ai/update_plan\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:2:{s:8:\"schedule\";b:0;s:4:\"args\";a:0:{}}}}i:1797471694;a:1:{s:31:\"wp_statistics_referrals_db_hook\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:7:\"monthly\";s:4:\"args\";a:0:{}s:8:\"interval\";i:2592000;}}}i:1797474904;a:1:{s:30:\"wp_delete_temp_updater_backups\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:6:\"weekly\";s:4:\"args\";a:0:{}s:8:\"interval\";i:604800;}}}i:1797475122;a:1:{s:40:\"flatsome_instagram_refresh_access_tokens\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:6:\"weekly\";s:4:\"args\";a:0:{}s:8:\"interval\";i:604800;}}}i:1797558094;a:1:{s:35:\"wp_statistics_check_licenses_status\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:6:\"weekly\";s:4:\"args\";a:0:{}s:8:\"interval\";i:604800;}}}s:7:\"version\";i:2;}','on'),
(105,'widget_pages','a:1:{s:12:\"_multiwidget\";i:1;}','yes'),
(106,'widget_calendar','a:1:{s:12:\"_multiwidget\";i:1;}','yes'),
(107,'widget_archives','a:1:{s:12:\"_multiwidget\";i:1;}','yes'),
(108,'widget_media_audio','a:1:{s:12:\"_multiwidget\";i:1;}','yes'),
(109,'widget_media_image','a:1:{s:12:\"_multiwidget\";i:1;}','yes'),
(110,'widget_media_gallery','a:1:{s:12:\"_multiwidget\";i:1;}','yes'),
(111,'widget_media_video','a:1:{s:12:\"_multiwidget\";i:1;}','yes'),
(112,'widget_meta','a:1:{s:12:\"_multiwidget\";i:1;}','yes'),
(113,'widget_search','a:2:{i:2;a:1:{s:5:\"title\";s:11:\"Tìm kiếm\";}s:12:\"_multiwidget\";i:1;}','yes'),
(116,'widget_tag_cloud','a:1:{s:12:\"_multiwidget\";i:1;}','yes'),
(117,'widget_nav_menu','a:1:{s:12:\"_multiwidget\";i:1;}','yes'),
(118,'widget_custom_html','a:1:{s:12:\"_multiwidget\";i:1;}','yes'),
(122,'theme_mods_twentytwentyone','a:2:{s:18:\"custom_css_post_id\";i:-1;s:16:\"sidebars_widgets\";a:2:{s:4:\"time\";i:1627437931;s:4:\"data\";a:3:{s:19:\"wp_inactive_widgets\";a:0:{}s:9:\"sidebar-1\";a:3:{i:0;s:7:\"block-2\";i:1;s:7:\"block-3\";i:2;s:7:\"block-4\";}s:9:\"sidebar-2\";a:2:{i:0;s:7:\"block-5\";i:1;s:7:\"block-6\";}}}}','off'),
(127,'https_detection_errors','a:1:{s:23:\"ssl_verification_failed\";a:1:{i:0;s:36:\"Xác thực SSL không thành công.\";}}','off'),
(134,'WPLANG','vi','yes'),
(139,'current_theme','Đặt tên tùy ý','yes'),
(140,'theme_mods_flatsome','a:32:{i:0;b:0;s:17:\"flatsome_fallback\";i:0;s:20:\"topbar_elements_left\";a:1:{i:0;s:4:\"html\";}s:21:\"topbar_elements_right\";a:3:{i:0;s:7:\"nav-top\";i:1;s:10:\"newsletter\";i:2;s:6:\"social\";}s:20:\"header_elements_left\";a:2:{i:0;s:6:\"search\";i:1;s:3:\"nav\";}s:21:\"header_elements_right\";a:3:{i:0;s:7:\"account\";i:1;s:7:\"divider\";i:2;s:4:\"cart\";}s:27:\"header_elements_bottom_left\";a:0:{}s:29:\"header_elements_bottom_center\";a:0:{}s:28:\"header_elements_bottom_right\";a:0:{}s:27:\"header_mobile_elements_left\";a:1:{i:0;s:9:\"menu-icon\";}s:28:\"header_mobile_elements_right\";a:1:{i:0;s:4:\"cart\";}s:26:\"header_mobile_elements_top\";a:1:{i:0;s:4:\"html\";}s:14:\"mobile_sidebar\";a:7:{i:0;s:11:\"search-form\";i:1;s:3:\"nav\";i:2;s:7:\"account\";i:3;s:10:\"newsletter\";i:4;s:6:\"social\";i:5;s:6:\"html-2\";i:6;s:6:\"html-3\";}s:14:\"product_layout\";s:19:\"right-sidebar-small\";s:23:\"payment_icons_placement\";s:6:\"footer\";s:14:\"follow_twitter\";s:10:\"http://url\";s:15:\"follow_facebook\";s:10:\"http://url\";s:16:\"follow_instagram\";s:10:\"http://url\";s:12:\"follow_email\";s:10:\"your@email\";s:16:\"flatsome_version\";i:3;s:24:\"portfolio_archive_filter\";s:4:\"left\";s:13:\"type_headings\";a:2:{s:11:\"font-family\";s:4:\"Lato\";s:7:\"variant\";s:3:\"700\";}s:10:\"type_texts\";a:2:{s:11:\"font-family\";s:4:\"Lato\";s:7:\"variant\";s:3:\"400\";}s:8:\"type_nav\";a:2:{s:11:\"font-family\";s:4:\"Lato\";s:7:\"variant\";s:3:\"700\";}s:8:\"type_alt\";a:2:{s:11:\"font-family\";s:14:\"Dancing Script\";s:7:\"variant\";s:3:\"400\";}s:14:\"pages_template\";s:7:\"default\";s:11:\"site_loader\";s:0:\"\";s:19:\"flatsome_db_version\";s:6:\"3.14.2\";s:18:\"nav_menu_locations\";a:0:{}s:7:\"backups\";N;s:9:\"smof_init\";s:31:\"Wed, 28 Jul 2021 02:05:32 +0000\";s:16:\"sidebars_widgets\";a:2:{s:4:\"time\";i:1627438226;s:4:\"data\";a:4:{s:19:\"wp_inactive_widgets\";a:0:{}s:12:\"sidebar-main\";a:3:{i:0;s:7:\"block-2\";i:1;s:7:\"block-3\";i:2;s:7:\"block-4\";}s:16:\"sidebar-footer-1\";a:2:{i:0;s:7:\"block-5\";i:1;s:7:\"block-6\";}s:16:\"sidebar-footer-2\";a:0:{}}}}','off'),
(141,'theme_switched','','yes'),
(142,'widget_flatsome_recent_posts','a:1:{s:12:\"_multiwidget\";i:1;}','yes'),
(143,'widget_block_widget','a:1:{s:12:\"_multiwidget\";i:1;}','yes'),
(149,'finished_updating_comment_type','1','yes'),
(159,'fl_has_child_theme','flatsome-child','yes'),
(161,'theme_mods_flatsome-child','a:35:{i:0;b:0;s:17:\"flatsome_fallback\";i:0;s:20:\"topbar_elements_left\";a:1:{i:0;s:4:\"html\";}s:21:\"topbar_elements_right\";a:3:{i:0;s:7:\"nav-top\";i:1;s:10:\"newsletter\";i:2;s:6:\"social\";}s:20:\"header_elements_left\";a:2:{i:0;s:6:\"search\";i:1;s:3:\"nav\";}s:21:\"header_elements_right\";a:3:{i:0;s:7:\"account\";i:1;s:7:\"divider\";i:2;s:4:\"cart\";}s:27:\"header_elements_bottom_left\";a:0:{}s:29:\"header_elements_bottom_center\";a:0:{}s:28:\"header_elements_bottom_right\";a:0:{}s:27:\"header_mobile_elements_left\";a:1:{i:0;s:9:\"menu-icon\";}s:28:\"header_mobile_elements_right\";a:1:{i:0;s:4:\"cart\";}s:26:\"header_mobile_elements_top\";a:1:{i:0;s:4:\"html\";}s:14:\"mobile_sidebar\";a:7:{i:0;s:11:\"search-form\";i:1;s:3:\"nav\";i:2;s:7:\"account\";i:3;s:10:\"newsletter\";i:4;s:6:\"social\";i:5;s:6:\"html-2\";i:6;s:6:\"html-3\";}s:14:\"product_layout\";s:19:\"right-sidebar-small\";s:23:\"payment_icons_placement\";s:6:\"footer\";s:14:\"follow_twitter\";s:10:\"http://url\";s:15:\"follow_facebook\";s:10:\"http://url\";s:16:\"follow_instagram\";s:10:\"http://url\";s:12:\"follow_email\";s:10:\"your@email\";s:16:\"flatsome_version\";i:3;s:24:\"portfolio_archive_filter\";s:4:\"left\";s:13:\"type_headings\";a:2:{s:11:\"font-family\";s:4:\"Lato\";s:7:\"variant\";s:3:\"700\";}s:10:\"type_texts\";a:2:{s:11:\"font-family\";s:4:\"Lato\";s:7:\"variant\";s:3:\"400\";}s:8:\"type_nav\";a:2:{s:11:\"font-family\";s:4:\"Lato\";s:7:\"variant\";s:3:\"700\";}s:8:\"type_alt\";a:2:{s:11:\"font-family\";s:14:\"Dancing Script\";s:7:\"variant\";s:3:\"400\";}s:19:\"flatsome_db_version\";s:6:\"3.14.2\";s:18:\"nav_menu_locations\";a:0:{}s:7:\"backups\";N;s:9:\"smof_init\";s:31:\"Wed, 28 Jul 2021 02:10:29 +0000\";s:18:\"custom_css_post_id\";i:-1;s:14:\"pages_template\";s:7:\"default\";s:11:\"site_loader\";s:0:\"\";s:16:\"sidebars_widgets\";a:2:{s:4:\"time\";i:1634267968;s:4:\"data\";a:4:{s:19:\"wp_inactive_widgets\";a:0:{}s:12:\"sidebar-main\";a:3:{i:0;s:7:\"block-2\";i:1;s:7:\"block-3\";i:2;s:7:\"block-4\";}s:16:\"sidebar-footer-1\";a:2:{i:0;s:7:\"block-5\";i:1;s:7:\"block-6\";}s:16:\"sidebar-footer-2\";a:0:{}}}s:9:\"site_logo\";s:0:\"\";s:16:\"footer_left_text\";s:258:\"\n				© Bản quyền thuộc về Coffee Shop\n				<span style=\"padding-left: 5px;margin-left: 5px;border-left: 1px solid;\">\n					Thiết kế bởi\n					<a style=\"color: #bfbfbf\" target=\"_blank\" href=\"https://khothemewp.vn\">KHOTHEMEWP.VN</a>\n				</span>\n			\";}','off'),
(163,'envato_setup_complete','1627438255','yes'),
(174,'recently_activated','a:3:{s:39:\"woocommerce-currency-switcher/index.php\";i:1776389952;s:43:\"font-awesome-4-menus/n9m-font-awesome-4.php\";i:1776380168;s:24:\"wordpress-seo/wp-seo.php\";i:1776380062;}','off'),
(192,'flatsome_update_cache','a:2:{s:12:\"last_checked\";i:1796973410;s:7:\"version\";s:6:\"3.16.8\";}','yes'),
(2809,'theme_mods_shost-theme','a:160:{i:0;b:0;s:17:\"flatsome_fallback\";i:0;s:20:\"topbar_elements_left\";a:0:{}s:21:\"topbar_elements_right\";a:0:{}s:20:\"header_elements_left\";a:1:{i:0;s:6:\"social\";}s:21:\"header_elements_right\";a:3:{i:0;s:7:\"account\";i:1;s:4:\"cart\";i:2;s:6:\"search\";}s:27:\"header_elements_bottom_left\";a:0:{}s:29:\"header_elements_bottom_center\";a:1:{i:0;s:3:\"nav\";}s:28:\"header_elements_bottom_right\";a:0:{}s:27:\"header_mobile_elements_left\";a:1:{i:0;s:9:\"menu-icon\";}s:28:\"header_mobile_elements_right\";a:1:{i:0;s:4:\"cart\";}s:26:\"header_mobile_elements_top\";a:1:{i:0;s:4:\"html\";}s:14:\"mobile_sidebar\";a:5:{i:0;s:11:\"search-form\";i:1;s:3:\"nav\";i:2;s:7:\"account\";i:3;s:6:\"html-2\";i:4;s:6:\"html-3\";}s:14:\"product_layout\";s:10:\"no-sidebar\";s:23:\"payment_icons_placement\";s:6:\"footer\";s:14:\"follow_twitter\";s:10:\"http://url\";s:15:\"follow_facebook\";s:10:\"http://url\";s:16:\"follow_instagram\";s:10:\"http://url\";s:12:\"follow_email\";s:0:\"\";s:16:\"flatsome_version\";i:3;s:24:\"portfolio_archive_filter\";s:4:\"left\";s:13:\"type_headings\";a:5:{s:11:\"font-family\";s:6:\"Lexend\";s:7:\"variant\";s:3:\"700\";s:11:\"font-backup\";s:0:\"\";s:11:\"font-weight\";i:700;s:10:\"font-style\";s:6:\"normal\";}s:10:\"type_texts\";a:5:{s:11:\"font-family\";s:6:\"Lexend\";s:7:\"variant\";s:7:\"regular\";s:11:\"font-backup\";s:0:\"\";s:11:\"font-weight\";i:400;s:10:\"font-style\";s:6:\"normal\";}s:8:\"type_nav\";a:5:{s:11:\"font-family\";s:6:\"Lexend\";s:7:\"variant\";s:3:\"700\";s:11:\"font-backup\";s:0:\"\";s:11:\"font-weight\";i:700;s:10:\"font-style\";s:6:\"normal\";}s:8:\"type_alt\";a:5:{s:11:\"font-family\";s:6:\"Lexend\";s:7:\"variant\";s:7:\"regular\";s:11:\"font-backup\";s:0:\"\";s:11:\"font-weight\";i:400;s:10:\"font-style\";s:6:\"normal\";}s:14:\"pages_template\";s:7:\"default\";s:11:\"site_loader\";s:0:\"\";s:19:\"flatsome_db_version\";s:6:\"3.16.8\";s:18:\"nav_menu_locations\";a:6:{s:7:\"primary\";i:16;s:14:\"primary_mobile\";i:16;s:6:\"footer\";i:16;s:11:\"top_bar_nav\";i:16;s:10:\"my_account\";i:16;s:8:\"vertical\";i:16;}s:7:\"backups\";N;s:9:\"smof_init\";s:31:\"Fri, 15 Oct 2021 03:19:30 +0000\";s:18:\"custom_css_post_id\";i:216;s:9:\"site_logo\";i:281;s:14:\"site_logo_dark\";i:281;s:10:\"logo_width\";s:3:\"200\";s:12:\"logo_padding\";s:2:\"10\";s:11:\"preset_demo\";s:21:\"header-default-center\";s:22:\"topbar_elements_center\";a:0:{}s:29:\"header_mobile_elements_bottom\";a:0:{}s:13:\"logo_position\";s:6:\"center\";s:11:\"topbar_show\";b:0;s:17:\"header_top_height\";s:2:\"30\";s:12:\"topbar_color\";s:4:\"dark\";s:9:\"topbar_bg\";s:0:\"\";s:13:\"nav_style_top\";s:7:\"divided\";s:12:\"header_width\";s:9:\"container\";s:13:\"header_height\";s:3:\"120\";s:12:\"header_color\";s:4:\"dark\";s:9:\"header_bg\";s:16:\"rgba(0,0,0,0.61)\";s:20:\"header_bg_img_repeat\";s:8:\"repeat-x\";s:17:\"box_shadow_header\";b:0;s:20:\"header_bottom_height\";s:2:\"80\";s:15:\"nav_position_bg\";s:19:\"rgba(241,241,241,0)\";s:16:\"nav_style_bottom\";s:0:\"\";s:15:\"nav_size_bottom\";s:5:\"large\";s:20:\"nav_uppercase_bottom\";b:0;s:18:\"nav_position_color\";s:4:\"dark\";s:21:\"type_nav_bottom_color\";s:0:\"\";s:27:\"type_nav_bottom_color_hover\";s:0:\"\";s:13:\"content_color\";s:5:\"light\";s:13:\"color_primary\";s:7:\"#4d8b55\";s:18:\"account_icon_style\";s:7:\"outline\";s:20:\"header_account_title\";b:0;s:15:\"cart_icon_style\";s:7:\"outline\";s:17:\"header_cart_total\";b:0;s:17:\"header_cart_title\";b:0;s:17:\"search_icon_style\";s:7:\"outline\";s:12:\"follow_style\";s:7:\"outline\";s:10:\"nav_height\";s:2:\"30\";s:17:\"nav_height_sticky\";s:2:\"50\";s:13:\"header_sticky\";b:0;s:16:\"bottombar_sticky\";b:0;s:19:\"html_scripts_header\";s:0:\"\";s:19:\"html_scripts_footer\";s:0:\"\";s:23:\"html_scripts_after_body\";s:0:\"\";s:24:\"html_scripts_before_body\";s:0:\"\";s:15:\"html_custom_css\";s:1248:\".button{\r\n    font-weight: 400;\r\n}\r\n.html .social-icons .button{\r\n    margin: 0 7px !important;\r\n}\r\n.button.icon.is-small {\r\n    border-width: 2px;\r\n}\r\n.nav-dark .is-outline, .nav-dark .social-icons .button.is-outline{\r\n    color: #4d8b55;\r\n    border-color: #4d8b55;\r\n}\r\n.nav-dark .is-outline:hover{\r\n    color: #fff;\r\n}\r\n.btn-dark-color{\r\n    background-color: #151515;\r\n}\r\n.img-circle img{\r\n    border-radius: 50%;\r\n}\r\n.branch-bg{\r\n    background-image: url(/wp-content/uploads/2021/10/branch-bg.png);\r\n    background-position: bottom right;\r\n    background-repeat: no-repeat;\r\n}\r\n.product-bg{\r\n    background-image: url(/wp-content/uploads/2021/11/product-bg-010.png);\r\n    background-position: bottom right;\r\n    background-repeat: no-repeat;\r\n}\r\nul li.bullet-checkmark{\r\n    border-bottom: 0px solid #ececec;\r\n}\r\n.absolute-footer.dark {\r\n    display: none;\r\n}\r\n.related .container-width{\r\n    max-width: 1300px;\r\n}\r\n.section-title-bold span{\r\n    border: 0px solid rgba(0,0,0,.1);\r\n}\r\n.woocommerce-tabs .description_tab, .woocommerce-tabs .reviews_tab{\r\n    font-size: 150%;\r\n}\r\n.widget_price_filter .ui-slider .ui-slider-handle, .widget_price_filter .price_slider_amount .button, .searchform .button.icon {\r\n    background-color: #4d8b55;\r\n}\";s:22:\"html_custom_css_tablet\";s:0:\"\";s:22:\"html_custom_css_mobile\";s:0:\"\";s:17:\"perf_instant_page\";s:1:\"0\";s:21:\"lazy_load_backgrounds\";s:1:\"1\";s:16:\"lazy_load_images\";s:1:\"0\";s:26:\"flatsome_disable_style_css\";s:1:\"0\";s:13:\"disable_emoji\";s:1:\"0\";s:16:\"disable_blockcss\";s:1:\"0\";s:14:\"jquery_migrate\";s:1:\"0\";s:17:\"site_loader_color\";s:5:\"light\";s:14:\"site_loader_bg\";s:0:\"\";s:11:\"live_search\";s:1:\"1\";s:18:\"search_placeholder\";s:0:\"\";s:21:\"search_result_latency\";s:1:\"0\";s:13:\"search_result\";s:1:\"1\";s:19:\"search_result_style\";s:6:\"slider\";s:24:\"search_products_order_by\";s:9:\"relevance\";s:13:\"search_by_sku\";s:1:\"0\";s:21:\"search_by_product_tag\";s:1:\"0\";s:17:\"facebook_accounts\";a:1:{i:0;s:1:\"0\";}s:14:\"google_map_api\";s:39:\"AIzaSyDrUJRAll-JEBxWRh_q51em1EAv6IQ6nOo\";s:16:\"maintenance_mode\";s:1:\"0\";s:29:\"maintenance_mode_admin_notice\";s:1:\"1\";s:21:\"maintenance_mode_page\";s:1:\"0\";s:21:\"maintenance_mode_text\";s:24:\"Please check back soon..\";s:9:\"404_block\";s:1:\"0\";s:8:\"swatches\";s:1:\"0\";s:15:\"disable_reviews\";s:1:\"0\";s:27:\"product_gallery_woocommerce\";s:1:\"0\";s:14:\"html_shop_page\";s:0:\"\";s:9:\"tab_title\";s:0:\"\";s:11:\"tab_content\";s:0:\"\";s:23:\"html_before_add_to_cart\";s:1:\" \";s:22:\"html_after_add_to_cart\";s:0:\"\";s:14:\"html_thank_you\";s:0:\"\";s:12:\"catalog_mode\";s:1:\"0\";s:19:\"catalog_mode_prices\";s:1:\"0\";s:23:\"catalog_mode_sale_badge\";s:1:\"0\";s:19:\"catalog_mode_header\";s:0:\"\";s:20:\"catalog_mode_product\";s:0:\"\";s:21:\"catalog_mode_lightbox\";s:0:\"\";s:24:\"flatsome_infinite_scroll\";s:1:\"0\";s:27:\"infinite_scroll_loader_type\";s:7:\"spinner\";s:26:\"infinite_scroll_loader_img\";s:0:\"\";s:12:\"fl_portfolio\";s:1:\"1\";s:15:\"parallax_mobile\";s:1:\"0\";s:15:\"flatsome_studio\";s:1:\"1\";s:10:\"site_width\";s:4:\"1300\";s:8:\"nav_push\";s:1:\"0\";s:25:\"header_height_transparent\";s:3:\"120\";s:13:\"header_bg_img\";s:62:\"http://localhost:8080/wp-content/uploads/2021/11/footer-bg.jpg\";s:17:\"nav_height_bottom\";s:2:\"80\";s:19:\"product_image_width\";s:1:\"4\";s:17:\"product_info_form\";s:4:\"flat\";s:19:\"header_search_style\";s:8:\"lightbox\";s:24:\"header_search_form_style\";s:4:\"flat\";s:10:\"grid_style\";s:5:\"grid2\";s:15:\"category_shadow\";s:1:\"0\";s:21:\"category_shadow_hover\";s:1:\"0\";s:12:\"footer_block\";s:6:\"footer\";s:16:\"footer_left_text\";s:0:\"\";s:13:\"payment_icons\";a:0:{}s:15:\"product_display\";s:4:\"tabs\";s:18:\"product_tabs_align\";s:6:\"center\";s:15:\"color_secondary\";s:7:\"#000000\";s:14:\"color_checkout\";s:7:\"#4d8b55\";s:18:\"disable_quick_view\";b:1;s:20:\"product_box_category\";b:0;s:22:\"sale_bubble_percentage\";b:1;s:26:\"text_transform_breadcrumbs\";s:4:\"none\";s:22:\"text_transform_buttons\";s:4:\"none\";s:25:\"text_transform_navigation\";s:4:\"none\";s:29:\"text_transform_section_titles\";s:4:\"none\";s:28:\"text_transform_widget_titles\";s:4:\"none\";s:9:\"type_size\";s:3:\"100\";s:16:\"type_size_mobile\";s:3:\"100\";s:18:\"nav_spacing_bottom\";s:5:\"large\";s:18:\"blog_archive_title\";b:0;s:25:\"category_row_count_tablet\";s:1:\"3\";s:19:\"color_regular_price\";s:7:\"#4d8b55\";s:16:\"color_sale_price\";s:7:\"#afafaf\";s:11:\"color_links\";s:7:\"#4d8b55\";s:11:\"topbar_left\";s:96:\"<strong class=\"uppercase\">Add anything here or just remove it...</strong>\n[yaycurrency-switcher]\";}','yes'),
(3277,'widget_recent-posts','a:2:{i:1;a:0:{}s:12:\"_multiwidget\";i:1;}','yes'),
(3280,'widget_recent-comments','a:2:{i:1;a:0:{}s:12:\"_multiwidget\";i:1;}','yes'),
(3286,'wpcf7','a:2:{s:7:\"version\";s:5:\"6.1.5\";s:13:\"bulk_validate\";a:4:{s:9:\"timestamp\";i:1635492123;s:7:\"version\";s:5:\"5.5.2\";s:11:\"count_valid\";i:1;s:13:\"count_invalid\";i:0;}}','yes'),
(3287,'action_scheduler_hybrid_store_demarkation','22','yes'),
(3288,'schema-ActionScheduler_StoreSchema','8.0.1776379825','yes'),
(3289,'schema-ActionScheduler_LoggerSchema','3.0.1635492124','yes'),
(3292,'woocommerce_schema_version','920','yes'),
(3293,'woocommerce_store_address','','yes'),
(3294,'woocommerce_store_address_2','','yes'),
(3295,'woocommerce_store_city','','yes'),
(3296,'woocommerce_default_country','US:CA','yes'),
(3297,'woocommerce_store_postcode','','yes'),
(3298,'woocommerce_allowed_countries','all','yes'),
(3299,'woocommerce_all_except_countries','a:0:{}','yes'),
(3300,'woocommerce_specific_allowed_countries','a:0:{}','yes'),
(3301,'woocommerce_ship_to_countries','','yes'),
(3302,'woocommerce_specific_ship_to_countries','a:0:{}','yes'),
(3303,'woocommerce_default_customer_address','base','yes'),
(3304,'woocommerce_calc_taxes','no','yes'),
(3305,'woocommerce_enable_coupons','yes','yes'),
(3306,'woocommerce_calc_discounts_sequentially','no','no'),
(3307,'woocommerce_currency','VND','yes'),
(3308,'woocommerce_currency_pos','right_space','yes'),
(3309,'woocommerce_price_thousand_sep','.','yes'),
(3310,'woocommerce_price_decimal_sep',',','yes'),
(3311,'woocommerce_price_num_decimals','2','yes'),
(3312,'woocommerce_shop_page_id','23','yes'),
(3313,'woocommerce_cart_redirect_after_add','no','yes'),
(3314,'woocommerce_enable_ajax_add_to_cart','yes','yes'),
(3315,'woocommerce_placeholder_image','22','yes'),
(3316,'woocommerce_weight_unit','kg','yes'),
(3317,'woocommerce_dimension_unit','cm','yes'),
(3318,'woocommerce_enable_reviews','yes','yes'),
(3319,'woocommerce_review_rating_verification_label','yes','no'),
(3320,'woocommerce_review_rating_verification_required','no','no'),
(3321,'woocommerce_enable_review_rating','yes','yes'),
(3322,'woocommerce_review_rating_required','yes','no'),
(3323,'woocommerce_manage_stock','yes','yes'),
(3324,'woocommerce_hold_stock_minutes','60','no'),
(3325,'woocommerce_notify_low_stock','yes','no'),
(3326,'woocommerce_notify_no_stock','yes','no'),
(3327,'woocommerce_stock_email_recipient','admin@example.com','no'),
(3328,'woocommerce_notify_low_stock_amount','2','no'),
(3329,'woocommerce_notify_no_stock_amount','0','yes'),
(3330,'woocommerce_hide_out_of_stock_items','no','yes'),
(3331,'woocommerce_stock_format','','yes'),
(3332,'woocommerce_file_download_method','force','no'),
(3333,'woocommerce_downloads_redirect_fallback_allowed','no','no'),
(3334,'woocommerce_downloads_require_login','no','no'),
(3335,'woocommerce_downloads_grant_access_after_payment','yes','no'),
(3336,'woocommerce_downloads_add_hash_to_filename','yes','yes'),
(3337,'woocommerce_prices_include_tax','no','yes'),
(3338,'woocommerce_tax_based_on','shipping','yes'),
(3339,'woocommerce_shipping_tax_class','inherit','yes'),
(3340,'woocommerce_tax_round_at_subtotal','no','yes'),
(3341,'woocommerce_tax_classes','','yes'),
(3342,'woocommerce_tax_display_shop','excl','yes'),
(3343,'woocommerce_tax_display_cart','excl','yes'),
(3344,'woocommerce_price_display_suffix','','yes'),
(3345,'woocommerce_tax_total_display','itemized','no'),
(3346,'woocommerce_enable_shipping_calc','yes','no'),
(3347,'woocommerce_shipping_cost_requires_address','no','yes'),
(3348,'woocommerce_ship_to_destination','billing','no'),
(3349,'woocommerce_shipping_debug_mode','no','yes'),
(3350,'woocommerce_enable_guest_checkout','yes','no'),
(3351,'woocommerce_enable_checkout_login_reminder','no','no'),
(3352,'woocommerce_enable_signup_and_login_from_checkout','no','no'),
(3353,'woocommerce_enable_myaccount_registration','no','no'),
(3354,'woocommerce_registration_generate_username','yes','no'),
(3355,'woocommerce_registration_generate_password','yes','no'),
(3356,'woocommerce_erasure_request_removes_order_data','no','no'),
(3357,'woocommerce_erasure_request_removes_download_data','no','no'),
(3358,'woocommerce_allow_bulk_remove_personal_data','no','no'),
(3359,'woocommerce_registration_privacy_policy_text','Thông tin cá nhân của bạn sẽ được sử dụng để tăng cường trải nghiệm sử dụng website, để quản lý truy cập vào tài khoản của bạn, và cho các mục đích cụ thể khác được mô tả trong [privacy_policy] của chúng tôi.','yes'),
(3360,'woocommerce_checkout_privacy_policy_text','Thông tin cá nhân của bạn sẽ được sử dụng để xử lý đơn hàng, tăng trải nghiệm sử dụng website, và cho các mục đích cụ thể khác đã được mô tả trong [privacy_policy] của chúng tôi.','yes'),
(3361,'woocommerce_delete_inactive_accounts','a:2:{s:6:\"number\";s:0:\"\";s:4:\"unit\";s:6:\"months\";}','no'),
(3362,'woocommerce_trash_pending_orders','','no'),
(3363,'woocommerce_trash_failed_orders','','no'),
(3364,'woocommerce_trash_cancelled_orders','','no'),
(3365,'woocommerce_anonymize_completed_orders','a:2:{s:6:\"number\";s:0:\"\";s:4:\"unit\";s:6:\"months\";}','no'),
(3366,'woocommerce_email_from_name','Coffee Shop','no'),
(3367,'woocommerce_email_from_address','admin@example.com','no'),
(3368,'woocommerce_email_header_image','','no'),
(3369,'woocommerce_email_footer_text','{site_title} &mdash; Built with {WooCommerce}','no'),
(3370,'woocommerce_email_base_color','#96588a','no'),
(3371,'woocommerce_email_background_color','#f7f7f7','no'),
(3372,'woocommerce_email_body_background_color','#ffffff','no'),
(3373,'woocommerce_email_text_color','#3c3c3c','no'),
(3374,'woocommerce_merchant_email_notifications','no','no'),
(3375,'woocommerce_cart_page_id','24','on'),
(3376,'woocommerce_checkout_page_id','25','on'),
(3377,'woocommerce_myaccount_page_id','26','on'),
(3378,'woocommerce_terms_page_id','','on'),
(3379,'woocommerce_checkout_pay_endpoint','order-pay','yes'),
(3380,'woocommerce_checkout_order_received_endpoint','order-received','yes'),
(3381,'woocommerce_myaccount_add_payment_method_endpoint','add-payment-method','yes'),
(3382,'woocommerce_myaccount_delete_payment_method_endpoint','delete-payment-method','yes'),
(3383,'woocommerce_myaccount_set_default_payment_method_endpoint','set-default-payment-method','yes'),
(3384,'woocommerce_myaccount_orders_endpoint','orders','yes'),
(3385,'woocommerce_myaccount_view_order_endpoint','view-order','yes'),
(3386,'woocommerce_myaccount_downloads_endpoint','downloads','yes'),
(3387,'woocommerce_myaccount_edit_account_endpoint','edit-account','yes'),
(3388,'woocommerce_myaccount_edit_address_endpoint','edit-address','yes'),
(3389,'woocommerce_myaccount_payment_methods_endpoint','payment-methods','yes'),
(3390,'woocommerce_myaccount_lost_password_endpoint','lost-password','yes'),
(3391,'woocommerce_logout_endpoint','customer-logout','yes'),
(3392,'woocommerce_api_enabled','no','yes'),
(3393,'woocommerce_allow_tracking','no','on'),
(3394,'woocommerce_show_marketplace_suggestions','yes','on'),
(3395,'woocommerce_single_image_width','600','yes'),
(3396,'woocommerce_thumbnail_image_width','300','yes'),
(3397,'woocommerce_checkout_highlight_required_fields','yes','yes'),
(3398,'woocommerce_demo_store','no','no'),
(3399,'woocommerce_permalinks','a:5:{s:12:\"product_base\";s:9:\"/san-pham\";s:13:\"category_base\";s:17:\"danh-muc-san-pham\";s:8:\"tag_base\";s:16:\"tu-khoa-san-pham\";s:14:\"attribute_base\";s:0:\"\";s:22:\"use_verbose_page_rules\";b:0;}','yes'),
(3400,'current_theme_supports_woocommerce','yes','yes'),
(3401,'woocommerce_queue_flush_rewrite_rules','no','yes'),
(3404,'default_product_cat','15','yes'),
(3406,'woocommerce_refund_returns_page_id','27','yes'),
(3409,'woocommerce_paypal_settings','a:23:{s:7:\"enabled\";s:2:\"no\";s:5:\"title\";s:6:\"PayPal\";s:11:\"description\";s:120:\"Trả thông qua Paypal; bạn có thể thanh toán với thẻ tín dụng nếu bạn không có tài khoản PayPal.\";s:5:\"email\";s:17:\"admin@example.com\";s:8:\"advanced\";s:0:\"\";s:8:\"testmode\";s:2:\"no\";s:5:\"debug\";s:2:\"no\";s:16:\"ipn_notification\";s:3:\"yes\";s:14:\"receiver_email\";s:17:\"admin@example.com\";s:14:\"identity_token\";s:0:\"\";s:14:\"invoice_prefix\";s:3:\"WC-\";s:13:\"send_shipping\";s:3:\"yes\";s:16:\"address_override\";s:2:\"no\";s:13:\"paymentaction\";s:4:\"sale\";s:9:\"image_url\";s:0:\"\";s:11:\"api_details\";s:0:\"\";s:12:\"api_username\";s:0:\"\";s:12:\"api_password\";s:0:\"\";s:13:\"api_signature\";s:0:\"\";s:20:\"sandbox_api_username\";s:0:\"\";s:20:\"sandbox_api_password\";s:0:\"\";s:21:\"sandbox_api_signature\";s:0:\"\";s:12:\"_should_load\";s:2:\"no\";}','yes'),
(3410,'woocommerce_version','10.7.1','yes'),
(3411,'woocommerce_db_version','10.7.1','yes'),
(3412,'woocommerce_inbox_variant_assignment','9','yes'),
(3417,'action_scheduler_lock_async-request-runner','6b1b34dccc10c7.71341879|1796945176','yes'),
(3418,'woocommerce_admin_notices','a:1:{i:0;s:14:\"template_files\";}','yes'),
(3419,'woocommerce_maxmind_geolocation_settings','a:1:{s:15:\"database_prefix\";s:32:\"cKA37fiKErg1Rv7Rsxc6bBt6foSVxxya\";}','yes'),
(3421,'widget_woocommerce_widget_cart','a:1:{s:12:\"_multiwidget\";i:1;}','yes'),
(3422,'widget_woocommerce_layered_nav_filters','a:1:{s:12:\"_multiwidget\";i:1;}','yes'),
(3423,'widget_woocommerce_layered_nav','a:1:{s:12:\"_multiwidget\";i:1;}','yes'),
(3424,'widget_woocommerce_price_filter','a:2:{i:2;a:1:{s:5:\"title\";s:15:\"Lọc theo giá\";}s:12:\"_multiwidget\";i:1;}','yes'),
(3425,'widget_woocommerce_product_categories','a:1:{s:12:\"_multiwidget\";i:1;}','yes'),
(3426,'widget_woocommerce_product_search','a:1:{s:12:\"_multiwidget\";i:1;}','yes'),
(3427,'widget_woocommerce_product_tag_cloud','a:1:{s:12:\"_multiwidget\";i:1;}','yes'),
(3428,'widget_woocommerce_products','a:1:{s:12:\"_multiwidget\";i:1;}','yes'),
(3429,'widget_woocommerce_recently_viewed_products','a:2:{i:2;a:2:{s:5:\"title\";s:22:\"Sản phẩm vừa xem\";s:6:\"number\";i:10;}s:12:\"_multiwidget\";i:1;}','yes'),
(3430,'widget_woocommerce_top_rated_products','a:1:{s:12:\"_multiwidget\";i:1;}','yes'),
(3431,'widget_woocommerce_recent_reviews','a:1:{s:12:\"_multiwidget\";i:1;}','yes'),
(3432,'widget_woocommerce_rating_filter','a:1:{s:12:\"_multiwidget\";i:1;}','yes'),
(3433,'widget_upsell_widget','a:1:{s:12:\"_multiwidget\";i:1;}','yes'),
(3437,'woocommerce_admin_install_timestamp','1635492130','yes'),
(3438,'wc_remote_inbox_notifications_wca_updated','','off'),
(3440,'wc_remote_inbox_notifications_stored_state','O:8:\"stdClass\":2:{s:22:\"there_were_no_products\";b:1;s:22:\"there_are_now_products\";b:1;}','no'),
(3444,'wc_blocks_surface_cart_checkout_probability','84','yes'),
(3445,'wc_blocks_db_schema_version','260','yes'),
(3446,'woocommerce_meta_box_errors','a:0:{}','yes'),
(3460,'bodhi_svgs_plugin_version','2.5.14','yes'),
(3675,'product_cat_children','a:0:{}','yes'),
(3704,'nav_menu_options','a:2:{i:0;b:0;s:8:\"auto_add\";a:1:{i:0;i:16;}}','off'),
(6522,'woocommerce_analytics_enabled','yes','yes'),
(6525,'woocommerce_onboarding_profile','a:1:{s:9:\"completed\";b:1;}','yes'),
(6540,'woocommerce_admin_version','2.8.0','yes'),
(9141,'user_count','1','no'),
(9142,'db_upgraded','1','on'),
(9163,'swift_performance_plugin_organizer','a:0:{}','yes'),
(9164,'jetpack_active_modules','a:0:{}','yes'),
(9223,'kirki_downloaded_font_files','a:24:{s:92:\"https://fonts.gstatic.com/s/lexend/v17/wlptgwvFAVdoq2_F94zlCfv0bz1WCzsWzLhnfICrCEsAgaSP.woff\";s:130:\"/home/webdemo/domains/test.khothemewp.vn/public_html/wp-content/fonts/lexend/wlptgwvFAVdoq2_F94zlCfv0bz1WCzsWzLhnfICrCEsAgaSP.woff\";s:92:\"https://fonts.gstatic.com/s/lexend/v17/wlptgwvFAVdoq2_F94zlCfv0bz1WCzsWzLlnfICrCEsAgaSP.woff\";s:130:\"/home/webdemo/domains/test.khothemewp.vn/public_html/wp-content/fonts/lexend/wlptgwvFAVdoq2_F94zlCfv0bz1WCzsWzLlnfICrCEsAgaSP.woff\";s:90:\"https://fonts.gstatic.com/s/lexend/v17/wlptgwvFAVdoq2_F94zlCfv0bz1WCzsWzLdnfICrCEsAgQ.woff\";s:128:\"/home/webdemo/domains/test.khothemewp.vn/public_html/wp-content/fonts/lexend/wlptgwvFAVdoq2_F94zlCfv0bz1WCzsWzLdnfICrCEsAgQ.woff\";s:92:\"https://fonts.gstatic.com/s/lexend/v17/wlptgwvFAVdoq2_F94zlCfv0bz1WC9wRzLhnfICrCEsAgaSP.woff\";s:130:\"/home/webdemo/domains/test.khothemewp.vn/public_html/wp-content/fonts/lexend/wlptgwvFAVdoq2_F94zlCfv0bz1WC9wRzLhnfICrCEsAgaSP.woff\";s:92:\"https://fonts.gstatic.com/s/lexend/v17/wlptgwvFAVdoq2_F94zlCfv0bz1WC9wRzLlnfICrCEsAgaSP.woff\";s:130:\"/home/webdemo/domains/test.khothemewp.vn/public_html/wp-content/fonts/lexend/wlptgwvFAVdoq2_F94zlCfv0bz1WC9wRzLlnfICrCEsAgaSP.woff\";s:90:\"https://fonts.gstatic.com/s/lexend/v17/wlptgwvFAVdoq2_F94zlCfv0bz1WC9wRzLdnfICrCEsAgQ.woff\";s:128:\"/home/webdemo/domains/test.khothemewp.vn/public_html/wp-content/fonts/lexend/wlptgwvFAVdoq2_F94zlCfv0bz1WC9wRzLdnfICrCEsAgQ.woff\";s:92:\"https://fonts.gstatic.com/s/lexend/v19/wlptgwvFAVdoq2_F94zlCfv0bz1WCzsWzLhnfICrCEsAgaSP.woff\";s:130:\"/home/webdemo/domains/test.khothemewp.vn/public_html/wp-content/fonts/lexend/wlptgwvFAVdoq2_F94zlCfv0bz1WCzsWzLhnfICrCEsAgaSP.woff\";s:92:\"https://fonts.gstatic.com/s/lexend/v19/wlptgwvFAVdoq2_F94zlCfv0bz1WCzsWzLlnfICrCEsAgaSP.woff\";s:130:\"/home/webdemo/domains/test.khothemewp.vn/public_html/wp-content/fonts/lexend/wlptgwvFAVdoq2_F94zlCfv0bz1WCzsWzLlnfICrCEsAgaSP.woff\";s:90:\"https://fonts.gstatic.com/s/lexend/v19/wlptgwvFAVdoq2_F94zlCfv0bz1WCzsWzLdnfICrCEsAgQ.woff\";s:128:\"/home/webdemo/domains/test.khothemewp.vn/public_html/wp-content/fonts/lexend/wlptgwvFAVdoq2_F94zlCfv0bz1WCzsWzLdnfICrCEsAgQ.woff\";s:92:\"https://fonts.gstatic.com/s/lexend/v19/wlptgwvFAVdoq2_F94zlCfv0bz1WC9wRzLhnfICrCEsAgaSP.woff\";s:130:\"/home/webdemo/domains/test.khothemewp.vn/public_html/wp-content/fonts/lexend/wlptgwvFAVdoq2_F94zlCfv0bz1WC9wRzLhnfICrCEsAgaSP.woff\";s:92:\"https://fonts.gstatic.com/s/lexend/v19/wlptgwvFAVdoq2_F94zlCfv0bz1WC9wRzLlnfICrCEsAgaSP.woff\";s:130:\"/home/webdemo/domains/test.khothemewp.vn/public_html/wp-content/fonts/lexend/wlptgwvFAVdoq2_F94zlCfv0bz1WC9wRzLlnfICrCEsAgaSP.woff\";s:90:\"https://fonts.gstatic.com/s/lexend/v19/wlptgwvFAVdoq2_F94zlCfv0bz1WC9wRzLdnfICrCEsAgQ.woff\";s:128:\"/home/webdemo/domains/test.khothemewp.vn/public_html/wp-content/fonts/lexend/wlptgwvFAVdoq2_F94zlCfv0bz1WC9wRzLdnfICrCEsAgQ.woff\";s:113:\"https://fonts.gstatic.com/l/font?kit=wlptgwvFAVdoq2_F94zlCfv0bz1WCzsWzLhnfICrCEsAgaSP&skey=77476a9438b362c8&v=v26\";s:42:\"/var/www/html/wp-content/fonts/lexend/font\";s:113:\"https://fonts.gstatic.com/l/font?kit=wlptgwvFAVdoq2_F94zlCfv0bz1WCzsWzLlnfICrCEsAgaSP&skey=77476a9438b362c8&v=v26\";s:42:\"/var/www/html/wp-content/fonts/lexend/font\";s:111:\"https://fonts.gstatic.com/l/font?kit=wlptgwvFAVdoq2_F94zlCfv0bz1WCzsWzLdnfICrCEsAgQ&skey=77476a9438b362c8&v=v26\";s:42:\"/var/www/html/wp-content/fonts/lexend/font\";s:113:\"https://fonts.gstatic.com/l/font?kit=wlptgwvFAVdoq2_F94zlCfv0bz1WC9wRzLhnfICrCEsAgaSP&skey=77476a9438b362c8&v=v26\";s:42:\"/var/www/html/wp-content/fonts/lexend/font\";s:113:\"https://fonts.gstatic.com/l/font?kit=wlptgwvFAVdoq2_F94zlCfv0bz1WC9wRzLlnfICrCEsAgaSP&skey=77476a9438b362c8&v=v26\";s:42:\"/var/www/html/wp-content/fonts/lexend/font\";s:111:\"https://fonts.gstatic.com/l/font?kit=wlptgwvFAVdoq2_F94zlCfv0bz1WC9wRzLdnfICrCEsAgQ&skey=77476a9438b362c8&v=v26\";s:42:\"/var/www/html/wp-content/fonts/lexend/font\";s:92:\"https://fonts.gstatic.com/s/lexend/v26/wlptgwvFAVdoq2_F94zlCfv0bz1WCzsWzLhnfICrCEsAgaSP.woff\";s:91:\"/var/www/html/wp-content/fonts/lexend/wlptgwvFAVdoq2_F94zlCfv0bz1WCzsWzLhnfICrCEsAgaSP.woff\";s:92:\"https://fonts.gstatic.com/s/lexend/v26/wlptgwvFAVdoq2_F94zlCfv0bz1WCzsWzLlnfICrCEsAgaSP.woff\";s:91:\"/var/www/html/wp-content/fonts/lexend/wlptgwvFAVdoq2_F94zlCfv0bz1WCzsWzLlnfICrCEsAgaSP.woff\";s:90:\"https://fonts.gstatic.com/s/lexend/v26/wlptgwvFAVdoq2_F94zlCfv0bz1WCzsWzLdnfICrCEsAgQ.woff\";s:89:\"/var/www/html/wp-content/fonts/lexend/wlptgwvFAVdoq2_F94zlCfv0bz1WCzsWzLdnfICrCEsAgQ.woff\";s:92:\"https://fonts.gstatic.com/s/lexend/v26/wlptgwvFAVdoq2_F94zlCfv0bz1WC9wRzLhnfICrCEsAgaSP.woff\";s:91:\"/var/www/html/wp-content/fonts/lexend/wlptgwvFAVdoq2_F94zlCfv0bz1WC9wRzLhnfICrCEsAgaSP.woff\";s:92:\"https://fonts.gstatic.com/s/lexend/v26/wlptgwvFAVdoq2_F94zlCfv0bz1WC9wRzLlnfICrCEsAgaSP.woff\";s:91:\"/var/www/html/wp-content/fonts/lexend/wlptgwvFAVdoq2_F94zlCfv0bz1WC9wRzLlnfICrCEsAgaSP.woff\";s:90:\"https://fonts.gstatic.com/s/lexend/v26/wlptgwvFAVdoq2_F94zlCfv0bz1WC9wRzLdnfICrCEsAgQ.woff\";s:89:\"/var/www/html/wp-content/fonts/lexend/wlptgwvFAVdoq2_F94zlCfv0bz1WC9wRzLdnfICrCEsAgQ.woff\";}','yes'),
(9260,'wp_attachment_pages_enabled','1','yes'),
(9791,'uninstall_plugins','a:4:{i:0;b:0;s:43:\"font-awesome-4-menus/n9m-font-awesome-4.php\";a:2:{i:0;s:15:\"FontAwesomeFour\";i:1;s:23:\"register_uninstall_hook\";}s:24:\"wordpress-seo/wp-seo.php\";s:14:\"__return_false\";s:31:\"wp-statistics/wp-statistics.php\";a:2:{i:0;s:13:\"WP_Statistics\";i:1;s:11:\"uninstaller\";}}','yes'),
(9798,'active_plugins','a:9:{i:0;s:21:\"polylang/polylang.php\";i:1;s:25:\"add-to-any/add-to-any.php\";i:2;s:51:\"all-in-one-wp-migration/all-in-one-wp-migration.php\";i:3;s:36:\"contact-form-7/wp-contact-form-7.php\";i:4;s:30:\"seo-by-rank-math/rank-math.php\";i:5;s:27:\"svg-support/svg-support.php\";i:6;s:27:\"woocommerce/woocommerce.php\";i:7;s:31:\"wp-statistics/wp-statistics.php\";i:8;s:28:\"yaycurrency/yay-currency.php\";}','yes'),
(9804,'template','flatsome','yes'),
(9805,'stylesheet','shost-theme','yes'),
(9813,'theme_mods_az9s-com','a:2:{s:9:\"site_logo\";s:0:\"\";s:16:\"footer_left_text\";s:258:\"\n				© Bản quyền thuộc về Coffee Shop\n				<span style=\"padding-left: 5px;margin-left: 5px;border-left: 1px solid;\">\n					Thiết kế bởi\n					<a style=\"color: #bfbfbf\" target=\"_blank\" href=\"https://khothemewp.vn\">KHOTHEMEWP.VN</a>\n				</span>\n			\";}','off'),
(9814,'theme_mods_web2s-vn','a:2:{s:9:\"site_logo\";s:0:\"\";s:16:\"footer_left_text\";s:258:\"\n				© Bản quyền thuộc về Coffee Shop\n				<span style=\"padding-left: 5px;margin-left: 5px;border-left: 1px solid;\">\n					Thiết kế bởi\n					<a style=\"color: #bfbfbf\" target=\"_blank\" href=\"https://khothemewp.vn\">KHOTHEMEWP.VN</a>\n				</span>\n			\";}','off'),
(9817,'https_migration_required','1','yes'),
(9818,'bodhi_svgs_settings','a:3:{s:22:\"sanitize_svg_front_end\";s:2:\"on\";s:8:\"restrict\";a:1:{i:0;s:13:\"administrator\";}s:24:\"sanitize_on_upload_roles\";a:2:{i:0;s:13:\"administrator\";i:1;s:6:\"editor\";}}','yes'),
(9819,'wc_blocks_use_blockified_product_grid_block_as_template','no','yes'),
(9820,'wc_blocks_version','11.4.9','yes'),
(9821,'jetpack_connection_active_plugins','a:1:{s:11:\"woocommerce\";a:1:{s:4:\"name\";s:11:\"WooCommerce\";}}','yes'),
(9822,'woocommerce_task_list_reminder_bar_hidden','yes','yes'),
(9825,'woocommerce_downloads_deliver_inline','','no'),
(9827,'woocommerce_attribute_lookup_direct_updates','no','yes'),
(9828,'woocommerce_force_ssl_checkout','no','yes'),
(9829,'woocommerce_unforce_ssl_checkout','no','yes'),
(9830,'woocommerce_custom_orders_table_created','yes','yes'),
(9831,'woocommerce_custom_orders_table_enabled','no','yes'),
(9832,'woocommerce_navigation_enabled','no','yes'),
(9834,'woocommerce_feature_product_block_editor_enabled','no','yes'),
(9869,'jetpack_options','a:1:{s:14:\"last_heartbeat\";i:1796895001;}','yes'),
(9870,'wcpay_was_in_use','no','yes'),
(9928,'wp_notes_notify','1','on'),
(9973,'widget_wc_brands_brand_description','a:1:{s:12:\"_multiwidget\";i:1;}','auto'),
(9974,'widget_woocommerce_brand_nav','a:1:{s:12:\"_multiwidget\";i:1;}','auto'),
(9975,'widget_wc_brands_brand_thumbnails','a:1:{s:12:\"_multiwidget\";i:1;}','auto'),
(9979,'woocommerce_order_stats_has_fulfillment_column','no','off'),
(9980,'woocommerce_address_autocomplete_enabled','no','on'),
(9981,'woocommerce_downloads_count_partial','yes','on'),
(9982,'woocommerce_attribute_lookup_optimized_updates','no','on'),
(9983,'woocommerce_product_match_featured_image_by_sku','no','on'),
(9984,'woocommerce_shipping_hide_rates_when_free','no','off'),
(9985,'woocommerce_anonymize_refunded_orders','a:2:{s:6:\"number\";s:0:\"\";s:4:\"unit\";s:6:\"months\";}','off'),
(9986,'woocommerce_email_header_image_width','120','on'),
(9987,'woocommerce_email_header_alignment','left','on'),
(9988,'woocommerce_email_font_family','Helvetica','on'),
(9989,'woocommerce_email_footer_text_color','#3c3c3c','off'),
(9990,'woocommerce_email_auto_sync_with_theme','no','off'),
(9991,'woocommerce_pos_store_address','CA','on'),
(9992,'woocommerce_pos_store_phone','','on'),
(9993,'woocommerce_pos_store_email','admin@example.com','on'),
(9994,'woocommerce_pos_refund_returns_policy','','on'),
(9995,'woocommerce_feature_rate_limit_checkout_enabled','no','on'),
(9996,'woocommerce_feature_order_attribution_enabled','yes','on'),
(9997,'woocommerce_feature_site_visibility_badge_enabled','yes','on'),
(9998,'woocommerce_hpos_datastore_caching_enabled','no','on'),
(9999,'woocommerce_feature_remote_logging_enabled','yes','on'),
(10000,'woocommerce_feature_email_improvements_enabled','no','on'),
(10001,'woocommerce_feature_blueprint_enabled','yes','on'),
(10002,'woocommerce_feature_cost_of_goods_sold_enabled','no','on'),
(10003,'woocommerce_hpos_fts_index_enabled','no','on'),
(10004,'woocommerce_feature_block_email_editor_enabled','no','on'),
(10005,'woocommerce_feature_point_of_sale_enabled','yes','on'),
(10006,'woocommerce_feature_mcp_integration_enabled','no','on'),
(10007,'woocommerce_feature_destroy-empty-sessions_enabled','no','on'),
(10008,'woocommerce_feature_rest_api_caching_enabled','no','on'),
(10009,'woocommerce_feature_product_instance_caching_enabled','no','on'),
(10010,'woocommerce_store_id','d3c36cfa-5ffa-4a1d-a050-1df71032ce55','auto'),
(10011,'woocommerce_remote_variant_assignment','37','auto'),
(10036,'stellarwp_telemetry_last_send','','auto'),
(10037,'stellarwp_telemetry','a:1:{s:7:\"plugins\";a:1:{s:10:\"solid-mail\";a:2:{s:7:\"wp_slug\";s:19:\"wp-smtp/wp-smtp.php\";s:5:\"optin\";b:0;}}}','auto'),
(10038,'stellarwp_telemetry_solid-mail_show_optin','1','auto'),
(10042,'solid_smtp_version','2.2.3','auto'),
(10043,'woocommerce_task_list_hidden_lists','a:0:{}','auto'),
(10049,'wc_downloads_approved_directories_mode','disabled','auto'),
(10062,'product_brand_children','a:0:{}','auto'),
(10071,'woocommerce_show_lys_tour','yes','auto'),
(10072,'woocommerce_coming_soon','no','auto'),
(10076,'woocommerce_feature_reactify-classic-payments-settings_enabled','yes','auto'),
(10077,'woocommerce_feature_fulfillments_enabled','no','on'),
(10078,'woocommerce_feature_push_notifications_enabled','no','on'),
(10079,'woocommerce_feature_agentic_checkout_enabled','no','on'),
(10080,'woocommerce_feature_cart_checkout_blocks_enabled','no','on'),
(10083,'woocommerce_admin_pes_incentive_woopayments_store_had_woopayments','no','auto'),
(10086,'woocommerce_gateway_order','a:6:{s:19:\"_wc_pes_woopayments\";i:0;s:25:\"_wc_pes_paypal_full_stack\";i:1;s:33:\"_wc_offline_payment_methods_group\";i:2;s:4:\"bacs\";i:3;s:6:\"cheque\";i:4;s:3:\"cod\";i:5;}','auto'),
(10100,'yoast_migrations_free','a:1:{s:7:\"version\";s:4:\"27.4\";}','auto'),
(10101,'wpseo','a:124:{s:8:\"tracking\";b:0;s:16:\"toggled_tracking\";b:0;s:22:\"license_server_version\";b:0;s:15:\"ms_defaults_set\";b:0;s:40:\"ignore_search_engines_discouraged_notice\";b:0;s:19:\"indexing_first_time\";b:1;s:16:\"indexing_started\";b:0;s:15:\"indexing_reason\";s:13:\"first_install\";s:29:\"indexables_indexing_completed\";b:0;s:13:\"index_now_key\";s:0:\"\";s:7:\"version\";s:4:\"27.4\";s:16:\"previous_version\";s:0:\"\";s:20:\"disableadvanced_meta\";b:1;s:30:\"enable_headless_rest_endpoints\";b:1;s:17:\"ryte_indexability\";b:0;s:11:\"baiduverify\";s:0:\"\";s:12:\"googleverify\";s:0:\"\";s:8:\"msverify\";s:0:\"\";s:12:\"yandexverify\";s:0:\"\";s:12:\"ahrefsverify\";s:0:\"\";s:9:\"site_type\";s:0:\"\";s:20:\"has_multiple_authors\";s:0:\"\";s:16:\"environment_type\";s:0:\"\";s:23:\"content_analysis_active\";b:1;s:23:\"keyword_analysis_active\";b:1;s:34:\"inclusive_language_analysis_active\";b:0;s:21:\"enable_admin_bar_menu\";b:1;s:26:\"enable_cornerstone_content\";b:1;s:18:\"enable_xml_sitemap\";b:1;s:24:\"enable_text_link_counter\";b:1;s:16:\"enable_index_now\";b:1;s:19:\"enable_ai_generator\";b:1;s:22:\"ai_enabled_pre_default\";b:0;s:22:\"show_onboarding_notice\";b:1;s:18:\"first_activated_on\";i:1776379950;s:13:\"myyoast-oauth\";b:0;s:26:\"semrush_integration_active\";b:1;s:14:\"semrush_tokens\";a:0:{}s:20:\"semrush_country_code\";s:2:\"us\";s:19:\"permalink_structure\";s:0:\"\";s:8:\"home_url\";s:0:\"\";s:18:\"dynamic_permalinks\";b:0;s:17:\"category_base_url\";s:0:\"\";s:12:\"tag_base_url\";s:0:\"\";s:21:\"custom_taxonomy_slugs\";a:0:{}s:29:\"enable_enhanced_slack_sharing\";b:1;s:23:\"enable_metabox_insights\";b:1;s:23:\"enable_link_suggestions\";b:1;s:26:\"algolia_integration_active\";b:0;s:14:\"import_cursors\";a:0:{}s:13:\"workouts_data\";a:1:{s:13:\"configuration\";a:1:{s:13:\"finishedSteps\";a:0:{}}}s:28:\"configuration_finished_steps\";a:0:{}s:36:\"dismiss_configuration_workout_notice\";b:0;s:34:\"dismiss_premium_deactivated_notice\";b:0;s:19:\"importing_completed\";a:0:{}s:26:\"wincher_integration_active\";b:1;s:14:\"wincher_tokens\";a:0:{}s:36:\"wincher_automatically_add_keyphrases\";b:0;s:18:\"wincher_website_id\";s:0:\"\";s:18:\"first_time_install\";b:1;s:34:\"should_redirect_after_install_free\";b:0;s:34:\"activation_redirect_timestamp_free\";i:1776379951;s:18:\"remove_feed_global\";b:0;s:27:\"remove_feed_global_comments\";b:0;s:25:\"remove_feed_post_comments\";b:0;s:19:\"remove_feed_authors\";b:0;s:22:\"remove_feed_categories\";b:0;s:16:\"remove_feed_tags\";b:0;s:29:\"remove_feed_custom_taxonomies\";b:0;s:22:\"remove_feed_post_types\";b:0;s:18:\"remove_feed_search\";b:0;s:21:\"remove_atom_rdf_feeds\";b:0;s:17:\"remove_shortlinks\";b:0;s:21:\"remove_rest_api_links\";b:0;s:20:\"remove_rsd_wlw_links\";b:0;s:19:\"remove_oembed_links\";b:0;s:16:\"remove_generator\";b:0;s:20:\"remove_emoji_scripts\";b:0;s:24:\"remove_powered_by_header\";b:0;s:22:\"remove_pingback_header\";b:0;s:28:\"clean_campaign_tracking_urls\";b:0;s:16:\"clean_permalinks\";b:0;s:32:\"clean_permalinks_extra_variables\";s:0:\"\";s:14:\"search_cleanup\";b:0;s:20:\"search_cleanup_emoji\";b:0;s:23:\"search_cleanup_patterns\";b:0;s:22:\"search_character_limit\";i:50;s:20:\"deny_search_crawling\";b:0;s:21:\"deny_wp_json_crawling\";b:0;s:20:\"deny_adsbot_crawling\";b:0;s:19:\"deny_ccbot_crawling\";b:0;s:29:\"deny_google_extended_crawling\";b:0;s:20:\"deny_gptbot_crawling\";b:0;s:27:\"redirect_search_pretty_urls\";b:0;s:29:\"least_readability_ignore_list\";a:0:{}s:27:\"least_seo_score_ignore_list\";a:0:{}s:23:\"most_linked_ignore_list\";a:0:{}s:24:\"least_linked_ignore_list\";a:0:{}s:28:\"indexables_page_reading_list\";a:5:{i:0;b:0;i:1;b:0;i:2;b:0;i:3;b:0;i:4;b:0;}s:25:\"indexables_overview_state\";s:21:\"dashboard-not-visited\";s:28:\"last_known_public_post_types\";a:5:{i:0;s:4:\"post\";i:1;s:4:\"page\";i:2;s:6:\"blocks\";i:3;s:7:\"product\";i:4;s:13:\"featured_item\";}s:28:\"last_known_public_taxonomies\";a:9:{i:0;s:8:\"category\";i:1;s:8:\"post_tag\";i:2;s:11:\"post_format\";i:3;s:13:\"product_brand\";i:4;s:11:\"product_cat\";i:5;s:11:\"product_tag\";i:6;s:22:\"product_shipping_class\";i:7;s:22:\"featured_item_category\";i:8;s:17:\"featured_item_tag\";}s:23:\"last_known_no_unindexed\";a:2:{s:35:\"wpseo_total_unindexed_general_items\";i:1776379951;s:31:\"wpseo_unindexed_term_link_count\";i:1776379951;}s:14:\"new_post_types\";a:0:{}s:14:\"new_taxonomies\";a:0:{}s:34:\"show_new_content_type_notification\";b:0;s:44:\"site_kit_configuration_permanently_dismissed\";b:0;s:18:\"site_kit_connected\";b:0;s:37:\"site_kit_tracking_setup_widget_loaded\";s:3:\"yes\";s:41:\"site_kit_tracking_first_interaction_stage\";s:7:\"install\";s:40:\"site_kit_tracking_last_interaction_stage\";s:7:\"install\";s:52:\"site_kit_tracking_setup_widget_temporarily_dismissed\";s:2:\"no\";s:52:\"site_kit_tracking_setup_widget_permanently_dismissed\";s:2:\"no\";s:31:\"google_site_kit_feature_enabled\";b:0;s:25:\"ai_free_sparks_started_on\";N;s:15:\"enable_llms_txt\";b:0;s:15:\"last_updated_on\";b:0;s:17:\"default_seo_title\";a:0:{}s:21:\"default_seo_meta_desc\";a:0:{}s:18:\"first_activated_by\";i:1;s:34:\"enable_schema_aggregation_endpoint\";b:0;s:38:\"schema_aggregation_endpoint_enabled_on\";N;s:16:\"enable_task_list\";b:1;s:13:\"enable_schema\";b:1;}','auto'),
(10102,'wpseo_titles','a:232:{s:17:\"forcerewritetitle\";b:0;s:9:\"separator\";s:7:\"sc-dash\";s:16:\"title-home-wpseo\";s:42:\"%%sitename%% %%page%% %%sep%% %%sitedesc%%\";s:18:\"title-author-wpseo\";s:48:\"%%name%%, Tác giả tại %%sitename%% %%page%%\";s:19:\"title-archive-wpseo\";s:38:\"%%date%% %%page%% %%sep%% %%sitename%%\";s:18:\"title-search-wpseo\";s:62:\"Bạn đã tìm %%searchphrase%% %%page%% %%sep%% %%sitename%%\";s:15:\"title-404-wpseo\";s:45:\"Không tìm thấy trang %%sep%% %%sitename%%\";s:25:\"social-title-author-wpseo\";s:8:\"%%name%%\";s:26:\"social-title-archive-wpseo\";s:8:\"%%date%%\";s:31:\"social-description-author-wpseo\";s:0:\"\";s:32:\"social-description-archive-wpseo\";s:0:\"\";s:29:\"social-image-url-author-wpseo\";s:0:\"\";s:30:\"social-image-url-archive-wpseo\";s:0:\"\";s:28:\"social-image-id-author-wpseo\";i:0;s:29:\"social-image-id-archive-wpseo\";i:0;s:19:\"metadesc-home-wpseo\";s:0:\"\";s:21:\"metadesc-author-wpseo\";s:0:\"\";s:22:\"metadesc-archive-wpseo\";s:0:\"\";s:9:\"rssbefore\";s:0:\"\";s:8:\"rssafter\";s:81:\"Bài viết %%POSTLINK%% đã xuất hiện đầu tiên vào ngày %%BLOGLINK%%.\";s:20:\"noindex-author-wpseo\";b:0;s:28:\"noindex-author-noposts-wpseo\";b:1;s:21:\"noindex-archive-wpseo\";b:1;s:14:\"disable-author\";b:0;s:12:\"disable-date\";b:0;s:19:\"disable-post_format\";b:0;s:18:\"disable-attachment\";b:1;s:20:\"breadcrumbs-404crumb\";s:35:\"Lỗi 404: Không tìm thấy trang\";s:29:\"breadcrumbs-display-blog-page\";b:1;s:20:\"breadcrumbs-boldlast\";b:0;s:25:\"breadcrumbs-archiveprefix\";s:14:\"Lưu trữ cho\";s:18:\"breadcrumbs-enable\";b:1;s:16:\"breadcrumbs-home\";s:11:\"Trang chủ\";s:18:\"breadcrumbs-prefix\";s:0:\"\";s:24:\"breadcrumbs-searchprefix\";s:15:\"Bạn đã tìm\";s:15:\"breadcrumbs-sep\";s:2:\"»\";s:12:\"website_name\";s:0:\"\";s:11:\"person_name\";s:0:\"\";s:11:\"person_logo\";s:0:\"\";s:22:\"alternate_website_name\";s:0:\"\";s:12:\"company_logo\";s:0:\"\";s:12:\"company_name\";s:0:\"\";s:22:\"company_alternate_name\";s:0:\"\";s:17:\"company_or_person\";s:7:\"company\";s:25:\"company_or_person_user_id\";b:0;s:17:\"stripcategorybase\";b:0;s:26:\"open_graph_frontpage_title\";s:12:\"%%sitename%%\";s:25:\"open_graph_frontpage_desc\";s:0:\"\";s:26:\"open_graph_frontpage_image\";s:0:\"\";s:24:\"publishing_principles_id\";i:0;s:25:\"ownership_funding_info_id\";i:0;s:29:\"actionable_feedback_policy_id\";i:0;s:21:\"corrections_policy_id\";i:0;s:16:\"ethics_policy_id\";i:0;s:19:\"diversity_policy_id\";i:0;s:28:\"diversity_staffing_report_id\";i:0;s:15:\"org-description\";s:0:\"\";s:9:\"org-email\";s:0:\"\";s:9:\"org-phone\";s:0:\"\";s:14:\"org-legal-name\";s:0:\"\";s:17:\"org-founding-date\";s:0:\"\";s:20:\"org-number-employees\";s:0:\"\";s:10:\"org-vat-id\";s:0:\"\";s:10:\"org-tax-id\";s:0:\"\";s:7:\"org-iso\";s:0:\"\";s:8:\"org-duns\";s:0:\"\";s:11:\"org-leicode\";s:0:\"\";s:9:\"org-naics\";s:0:\"\";s:10:\"title-post\";s:39:\"%%title%% %%page%% %%sep%% %%sitename%%\";s:13:\"metadesc-post\";s:0:\"\";s:12:\"noindex-post\";b:0;s:23:\"display-metabox-pt-post\";b:1;s:23:\"post_types-post-maintax\";i:0;s:21:\"schema-page-type-post\";s:7:\"WebPage\";s:24:\"schema-article-type-post\";s:7:\"Article\";s:17:\"social-title-post\";s:9:\"%%title%%\";s:23:\"social-description-post\";s:0:\"\";s:21:\"social-image-url-post\";s:0:\"\";s:20:\"social-image-id-post\";i:0;s:10:\"title-page\";s:39:\"%%title%% %%page%% %%sep%% %%sitename%%\";s:13:\"metadesc-page\";s:0:\"\";s:12:\"noindex-page\";b:0;s:23:\"display-metabox-pt-page\";b:1;s:23:\"post_types-page-maintax\";i:0;s:21:\"schema-page-type-page\";s:7:\"WebPage\";s:24:\"schema-article-type-page\";s:4:\"None\";s:17:\"social-title-page\";s:9:\"%%title%%\";s:23:\"social-description-page\";s:0:\"\";s:21:\"social-image-url-page\";s:0:\"\";s:20:\"social-image-id-page\";i:0;s:16:\"title-attachment\";s:39:\"%%title%% %%page%% %%sep%% %%sitename%%\";s:19:\"metadesc-attachment\";s:0:\"\";s:18:\"noindex-attachment\";b:0;s:29:\"display-metabox-pt-attachment\";b:1;s:29:\"post_types-attachment-maintax\";i:0;s:27:\"schema-page-type-attachment\";s:7:\"WebPage\";s:30:\"schema-article-type-attachment\";s:4:\"None\";s:12:\"title-blocks\";s:39:\"%%title%% %%page%% %%sep%% %%sitename%%\";s:15:\"metadesc-blocks\";s:0:\"\";s:14:\"noindex-blocks\";b:0;s:25:\"display-metabox-pt-blocks\";b:1;s:25:\"post_types-blocks-maintax\";i:0;s:23:\"schema-page-type-blocks\";s:7:\"WebPage\";s:26:\"schema-article-type-blocks\";s:4:\"None\";s:19:\"social-title-blocks\";s:9:\"%%title%%\";s:25:\"social-description-blocks\";s:0:\"\";s:23:\"social-image-url-blocks\";s:0:\"\";s:22:\"social-image-id-blocks\";i:0;s:13:\"title-product\";s:39:\"%%title%% %%page%% %%sep%% %%sitename%%\";s:16:\"metadesc-product\";s:0:\"\";s:15:\"noindex-product\";b:0;s:26:\"display-metabox-pt-product\";b:1;s:26:\"post_types-product-maintax\";i:0;s:24:\"schema-page-type-product\";s:7:\"WebPage\";s:27:\"schema-article-type-product\";s:4:\"None\";s:20:\"social-title-product\";s:9:\"%%title%%\";s:26:\"social-description-product\";s:0:\"\";s:24:\"social-image-url-product\";s:0:\"\";s:23:\"social-image-id-product\";i:0;s:23:\"title-ptarchive-product\";s:54:\"Lưu trữ %%pt_plural%% %%page%% %%sep%% %%sitename%%\";s:26:\"metadesc-ptarchive-product\";s:0:\"\";s:25:\"bctitle-ptarchive-product\";s:0:\"\";s:25:\"noindex-ptarchive-product\";b:0;s:30:\"social-title-ptarchive-product\";s:24:\"Lưu trữ %%pt_plural%%\";s:36:\"social-description-ptarchive-product\";s:0:\"\";s:34:\"social-image-url-ptarchive-product\";s:0:\"\";s:33:\"social-image-id-ptarchive-product\";i:0;s:19:\"title-featured_item\";s:39:\"%%title%% %%page%% %%sep%% %%sitename%%\";s:22:\"metadesc-featured_item\";s:0:\"\";s:21:\"noindex-featured_item\";b:0;s:32:\"display-metabox-pt-featured_item\";b:1;s:32:\"post_types-featured_item-maintax\";i:0;s:30:\"schema-page-type-featured_item\";s:7:\"WebPage\";s:33:\"schema-article-type-featured_item\";s:4:\"None\";s:26:\"social-title-featured_item\";s:9:\"%%title%%\";s:32:\"social-description-featured_item\";s:0:\"\";s:30:\"social-image-url-featured_item\";s:0:\"\";s:29:\"social-image-id-featured_item\";i:0;s:29:\"title-ptarchive-featured_item\";s:54:\"Lưu trữ %%pt_plural%% %%page%% %%sep%% %%sitename%%\";s:32:\"metadesc-ptarchive-featured_item\";s:0:\"\";s:31:\"bctitle-ptarchive-featured_item\";s:0:\"\";s:31:\"noindex-ptarchive-featured_item\";b:0;s:36:\"social-title-ptarchive-featured_item\";s:24:\"Lưu trữ %%pt_plural%%\";s:42:\"social-description-ptarchive-featured_item\";s:0:\"\";s:40:\"social-image-url-ptarchive-featured_item\";s:0:\"\";s:39:\"social-image-id-ptarchive-featured_item\";i:0;s:18:\"title-tax-category\";s:55:\"Lưu trữ %%term_title%% %%page%% %%sep%% %%sitename%%\";s:21:\"metadesc-tax-category\";s:0:\"\";s:28:\"display-metabox-tax-category\";b:1;s:20:\"noindex-tax-category\";b:0;s:25:\"social-title-tax-category\";s:25:\"Lưu trữ %%term_title%%\";s:31:\"social-description-tax-category\";s:0:\"\";s:29:\"social-image-url-tax-category\";s:0:\"\";s:28:\"social-image-id-tax-category\";i:0;s:26:\"taxonomy-category-ptparent\";i:0;s:18:\"title-tax-post_tag\";s:55:\"Lưu trữ %%term_title%% %%page%% %%sep%% %%sitename%%\";s:21:\"metadesc-tax-post_tag\";s:0:\"\";s:28:\"display-metabox-tax-post_tag\";b:1;s:20:\"noindex-tax-post_tag\";b:0;s:25:\"social-title-tax-post_tag\";s:25:\"Lưu trữ %%term_title%%\";s:31:\"social-description-tax-post_tag\";s:0:\"\";s:29:\"social-image-url-tax-post_tag\";s:0:\"\";s:28:\"social-image-id-tax-post_tag\";i:0;s:26:\"taxonomy-post_tag-ptparent\";i:0;s:21:\"title-tax-post_format\";s:55:\"Lưu trữ %%term_title%% %%page%% %%sep%% %%sitename%%\";s:24:\"metadesc-tax-post_format\";s:0:\"\";s:31:\"display-metabox-tax-post_format\";b:1;s:23:\"noindex-tax-post_format\";b:1;s:28:\"social-title-tax-post_format\";s:25:\"Lưu trữ %%term_title%%\";s:34:\"social-description-tax-post_format\";s:0:\"\";s:32:\"social-image-url-tax-post_format\";s:0:\"\";s:31:\"social-image-id-tax-post_format\";i:0;s:29:\"taxonomy-post_format-ptparent\";i:0;s:23:\"title-tax-product_brand\";s:55:\"Lưu trữ %%term_title%% %%page%% %%sep%% %%sitename%%\";s:26:\"metadesc-tax-product_brand\";s:0:\"\";s:33:\"display-metabox-tax-product_brand\";b:1;s:25:\"noindex-tax-product_brand\";b:0;s:30:\"social-title-tax-product_brand\";s:25:\"Lưu trữ %%term_title%%\";s:36:\"social-description-tax-product_brand\";s:0:\"\";s:34:\"social-image-url-tax-product_brand\";s:0:\"\";s:33:\"social-image-id-tax-product_brand\";i:0;s:31:\"taxonomy-product_brand-ptparent\";i:0;s:21:\"title-tax-product_cat\";s:55:\"Lưu trữ %%term_title%% %%page%% %%sep%% %%sitename%%\";s:24:\"metadesc-tax-product_cat\";s:0:\"\";s:31:\"display-metabox-tax-product_cat\";b:1;s:23:\"noindex-tax-product_cat\";b:0;s:28:\"social-title-tax-product_cat\";s:25:\"Lưu trữ %%term_title%%\";s:34:\"social-description-tax-product_cat\";s:0:\"\";s:32:\"social-image-url-tax-product_cat\";s:0:\"\";s:31:\"social-image-id-tax-product_cat\";i:0;s:29:\"taxonomy-product_cat-ptparent\";i:0;s:21:\"title-tax-product_tag\";s:55:\"Lưu trữ %%term_title%% %%page%% %%sep%% %%sitename%%\";s:24:\"metadesc-tax-product_tag\";s:0:\"\";s:31:\"display-metabox-tax-product_tag\";b:1;s:23:\"noindex-tax-product_tag\";b:0;s:28:\"social-title-tax-product_tag\";s:25:\"Lưu trữ %%term_title%%\";s:34:\"social-description-tax-product_tag\";s:0:\"\";s:32:\"social-image-url-tax-product_tag\";s:0:\"\";s:31:\"social-image-id-tax-product_tag\";i:0;s:29:\"taxonomy-product_tag-ptparent\";i:0;s:32:\"title-tax-product_shipping_class\";s:55:\"Lưu trữ %%term_title%% %%page%% %%sep%% %%sitename%%\";s:35:\"metadesc-tax-product_shipping_class\";s:0:\"\";s:42:\"display-metabox-tax-product_shipping_class\";b:1;s:34:\"noindex-tax-product_shipping_class\";b:0;s:39:\"social-title-tax-product_shipping_class\";s:25:\"Lưu trữ %%term_title%%\";s:45:\"social-description-tax-product_shipping_class\";s:0:\"\";s:43:\"social-image-url-tax-product_shipping_class\";s:0:\"\";s:42:\"social-image-id-tax-product_shipping_class\";i:0;s:40:\"taxonomy-product_shipping_class-ptparent\";i:0;s:32:\"title-tax-featured_item_category\";s:55:\"Lưu trữ %%term_title%% %%page%% %%sep%% %%sitename%%\";s:35:\"metadesc-tax-featured_item_category\";s:0:\"\";s:42:\"display-metabox-tax-featured_item_category\";b:1;s:34:\"noindex-tax-featured_item_category\";b:0;s:39:\"social-title-tax-featured_item_category\";s:25:\"Lưu trữ %%term_title%%\";s:45:\"social-description-tax-featured_item_category\";s:0:\"\";s:43:\"social-image-url-tax-featured_item_category\";s:0:\"\";s:42:\"social-image-id-tax-featured_item_category\";i:0;s:40:\"taxonomy-featured_item_category-ptparent\";i:0;s:27:\"title-tax-featured_item_tag\";s:55:\"Lưu trữ %%term_title%% %%page%% %%sep%% %%sitename%%\";s:30:\"metadesc-tax-featured_item_tag\";s:0:\"\";s:37:\"display-metabox-tax-featured_item_tag\";b:1;s:29:\"noindex-tax-featured_item_tag\";b:0;s:34:\"social-title-tax-featured_item_tag\";s:25:\"Lưu trữ %%term_title%%\";s:40:\"social-description-tax-featured_item_tag\";s:0:\"\";s:38:\"social-image-url-tax-featured_item_tag\";s:0:\"\";s:37:\"social-image-id-tax-featured_item_tag\";i:0;s:35:\"taxonomy-featured_item_tag-ptparent\";i:0;s:14:\"person_logo_id\";i:0;s:15:\"company_logo_id\";i:0;s:17:\"company_logo_meta\";b:0;s:16:\"person_logo_meta\";b:0;s:29:\"open_graph_frontpage_image_id\";i:0;}','auto'),
(10103,'wpseo_social','a:20:{s:13:\"facebook_site\";s:0:\"\";s:13:\"instagram_url\";s:0:\"\";s:12:\"linkedin_url\";s:0:\"\";s:11:\"myspace_url\";s:0:\"\";s:16:\"og_default_image\";s:0:\"\";s:19:\"og_default_image_id\";s:0:\"\";s:18:\"og_frontpage_title\";s:0:\"\";s:17:\"og_frontpage_desc\";s:0:\"\";s:18:\"og_frontpage_image\";s:0:\"\";s:21:\"og_frontpage_image_id\";s:0:\"\";s:9:\"opengraph\";b:1;s:13:\"pinterest_url\";s:0:\"\";s:15:\"pinterestverify\";s:0:\"\";s:7:\"twitter\";b:1;s:12:\"twitter_site\";s:0:\"\";s:17:\"twitter_card_type\";s:19:\"summary_large_image\";s:11:\"youtube_url\";s:0:\"\";s:13:\"wikipedia_url\";s:0:\"\";s:17:\"other_social_urls\";a:0:{}s:12:\"mastodon_url\";s:0:\"\";}','auto'),
(10104,'wpseo_llmstxt','a:7:{s:23:\"llms_txt_selection_mode\";s:4:\"auto\";s:13:\"about_us_page\";i:0;s:12:\"contact_page\";i:0;s:10:\"terms_page\";i:0;s:19:\"privacy_policy_page\";i:0;s:9:\"shop_page\";i:0;s:20:\"other_included_pages\";a:0:{}}','auto'),
(10105,'wpseo_tracking_only','a:3:{s:25:\"task_list_first_opened_on\";s:0:\"\";s:22:\"task_first_actioned_on\";s:0:\"\";s:36:\"frontend_inspector_first_actioned_on\";s:0:\"\";}','auto'),
(10123,'as_has_wp_comment_logs','no','on'),
(10150,'woocommerce_brand_permalink','','auto'),
(10153,'wpseo_llms_txt_content_hash','','auto'),
(10163,'rank_math_known_post_types','a:6:{s:4:\"post\";s:4:\"post\";s:4:\"page\";s:4:\"page\";s:10:\"attachment\";s:10:\"attachment\";s:6:\"blocks\";s:6:\"blocks\";s:7:\"product\";s:7:\"product\";s:13:\"featured_item\";s:13:\"featured_item\";}','auto'),
(10164,'rank_math_modules','a:12:{i:0;s:12:\"link-counter\";i:1;s:9:\"analytics\";i:2;s:12:\"seo-analysis\";i:3;s:7:\"sitemap\";i:4;s:12:\"rich-snippet\";i:5;s:11:\"woocommerce\";i:6;s:10:\"buddypress\";i:7;s:7:\"bbpress\";i:8;s:3:\"acf\";i:9;s:11:\"web-stories\";i:10;s:10:\"content-ai\";i:11;s:16:\"instant-indexing\";}','auto'),
(10165,'rank-math-options-general','a:47:{s:19:\"strip_category_base\";s:3:\"off\";s:24:\"attachment_redirect_urls\";s:2:\"on\";s:27:\"attachment_redirect_default\";s:21:\"http://localhost:8080\";s:23:\"nofollow_external_links\";s:3:\"off\";s:20:\"nofollow_image_links\";s:3:\"off\";s:25:\"new_window_external_links\";s:2:\"on\";s:11:\"add_img_alt\";s:3:\"off\";s:14:\"img_alt_format\";s:11:\" %filename%\";s:13:\"add_img_title\";s:3:\"off\";s:16:\"img_title_format\";s:22:\"%title% %count(title)%\";s:11:\"breadcrumbs\";s:3:\"off\";s:21:\"breadcrumbs_separator\";s:1:\"-\";s:16:\"breadcrumbs_home\";s:2:\"on\";s:22:\"breadcrumbs_home_label\";s:4:\"Home\";s:26:\"breadcrumbs_archive_format\";s:15:\"Archives for %s\";s:25:\"breadcrumbs_search_format\";s:14:\"Results for %s\";s:21:\"breadcrumbs_404_label\";s:25:\"404 Error: page not found\";s:31:\"breadcrumbs_ancestor_categories\";s:3:\"off\";s:21:\"breadcrumbs_blog_page\";s:3:\"off\";s:16:\"404_monitor_mode\";s:6:\"simple\";s:17:\"404_monitor_limit\";i:100;s:35:\"404_monitor_ignore_query_parameters\";s:2:\"on\";s:24:\"redirections_header_code\";s:3:\"301\";s:18:\"redirections_debug\";s:3:\"off\";s:23:\"console_caching_control\";s:2:\"90\";s:21:\"console_email_reports\";s:2:\"on\";s:23:\"console_email_frequency\";s:7:\"monthly\";s:22:\"wc_remove_product_base\";s:3:\"off\";s:23:\"wc_remove_category_base\";s:3:\"off\";s:31:\"wc_remove_category_parent_slugs\";s:3:\"off\";s:18:\"rss_before_content\";s:0:\"\";s:17:\"rss_after_content\";s:0:\"\";s:19:\"wc_remove_generator\";s:2:\"on\";s:24:\"remove_shop_snippet_data\";s:2:\"on\";s:18:\"frontend_seo_score\";s:3:\"off\";s:29:\"frontend_seo_score_post_types\";a:1:{i:0;s:4:\"post\";}s:27:\"frontend_seo_score_position\";s:3:\"top\";s:10:\"setup_mode\";s:8:\"advanced\";s:21:\"content_ai_post_types\";a:5:{i:0;s:4:\"post\";i:1;s:4:\"page\";i:2;s:6:\"blocks\";i:3;s:7:\"product\";i:4;s:13:\"featured_item\";}s:18:\"content_ai_country\";s:3:\"all\";s:15:\"content_ai_tone\";s:6:\"Formal\";s:19:\"content_ai_audience\";s:16:\"General Audience\";s:19:\"content_ai_language\";s:10:\"US English\";s:15:\"analytics_stats\";s:2:\"on\";s:15:\"toc_block_title\";s:17:\"Table of Contents\";s:20:\"toc_block_list_style\";s:2:\"ul\";s:15:\"llms_post_types\";a:5:{i:0;s:4:\"post\";i:1;s:4:\"page\";i:2;s:6:\"blocks\";i:3;s:7:\"product\";i:4;s:13:\"featured_item\";}}','auto'),
(10166,'rank-math-options-titles','a:177:{s:24:\"noindex_empty_taxonomies\";s:2:\"on\";s:15:\"title_separator\";s:1:\"-\";s:17:\"capitalize_titles\";s:3:\"off\";s:17:\"twitter_card_type\";s:19:\"summary_large_image\";s:19:\"knowledgegraph_type\";s:7:\"company\";s:19:\"knowledgegraph_name\";s:11:\"Coffee Shop\";s:12:\"website_name\";s:11:\"Coffee Shop\";s:19:\"local_business_type\";s:12:\"Organization\";s:20:\"local_address_format\";s:43:\"{address} {locality}, {region} {postalcode}\";s:13:\"opening_hours\";a:7:{i:0;a:2:{s:3:\"day\";s:6:\"Monday\";s:4:\"time\";s:11:\"09:00-17:00\";}i:1;a:2:{s:3:\"day\";s:7:\"Tuesday\";s:4:\"time\";s:11:\"09:00-17:00\";}i:2;a:2:{s:3:\"day\";s:9:\"Wednesday\";s:4:\"time\";s:11:\"09:00-17:00\";}i:3;a:2:{s:3:\"day\";s:8:\"Thursday\";s:4:\"time\";s:11:\"09:00-17:00\";}i:4;a:2:{s:3:\"day\";s:6:\"Friday\";s:4:\"time\";s:11:\"09:00-17:00\";}i:5;a:2:{s:3:\"day\";s:8:\"Saturday\";s:4:\"time\";s:11:\"09:00-17:00\";}i:6;a:2:{s:3:\"day\";s:6:\"Sunday\";s:4:\"time\";s:11:\"09:00-17:00\";}}s:20:\"opening_hours_format\";s:3:\"off\";s:14:\"homepage_title\";s:34:\"%sitename% %page% %sep% %sitedesc%\";s:20:\"homepage_description\";s:0:\"\";s:22:\"homepage_custom_robots\";s:3:\"off\";s:23:\"disable_author_archives\";s:3:\"off\";s:15:\"url_author_base\";s:6:\"author\";s:20:\"author_custom_robots\";s:2:\"on\";s:13:\"author_robots\";a:1:{i:0;s:7:\"noindex\";}s:20:\"author_archive_title\";s:30:\"%name% %sep% %sitename% %page%\";s:19:\"author_add_meta_box\";s:2:\"on\";s:21:\"disable_date_archives\";s:2:\"on\";s:18:\"date_archive_title\";s:30:\"%date% %page% %sep% %sitename%\";s:12:\"search_title\";s:38:\"%search_query% %page% %sep% %sitename%\";s:9:\"404_title\";s:31:\"Page Not Found %sep% %sitename%\";s:19:\"date_archive_robots\";a:1:{i:0;s:7:\"noindex\";}s:14:\"noindex_search\";s:2:\"on\";s:24:\"noindex_archive_subpages\";s:3:\"off\";s:26:\"noindex_password_protected\";s:3:\"off\";s:32:\"pt_download_default_rich_snippet\";s:7:\"product\";s:29:\"author_slack_enhanced_sharing\";s:2:\"on\";s:13:\"pt_post_title\";s:24:\"%title% %sep% %sitename%\";s:19:\"pt_post_description\";s:9:\"%excerpt%\";s:14:\"pt_post_robots\";a:1:{i:0;s:5:\"index\";}s:21:\"pt_post_custom_robots\";s:3:\"off\";s:28:\"pt_post_default_rich_snippet\";s:7:\"article\";s:28:\"pt_post_default_article_type\";s:11:\"BlogPosting\";s:28:\"pt_post_default_snippet_name\";s:11:\"%seo_title%\";s:28:\"pt_post_default_snippet_desc\";s:17:\"%seo_description%\";s:30:\"pt_post_slack_enhanced_sharing\";s:2:\"on\";s:17:\"pt_post_ls_use_fk\";s:6:\"titles\";s:20:\"pt_post_add_meta_box\";s:2:\"on\";s:20:\"pt_post_bulk_editing\";s:7:\"editing\";s:24:\"pt_post_link_suggestions\";s:2:\"on\";s:24:\"pt_post_primary_taxonomy\";s:8:\"category\";s:13:\"pt_page_title\";s:24:\"%title% %sep% %sitename%\";s:19:\"pt_page_description\";s:9:\"%excerpt%\";s:14:\"pt_page_robots\";a:1:{i:0;s:5:\"index\";}s:21:\"pt_page_custom_robots\";s:3:\"off\";s:28:\"pt_page_default_rich_snippet\";s:7:\"article\";s:28:\"pt_page_default_article_type\";s:7:\"Article\";s:28:\"pt_page_default_snippet_name\";s:11:\"%seo_title%\";s:28:\"pt_page_default_snippet_desc\";s:17:\"%seo_description%\";s:30:\"pt_page_slack_enhanced_sharing\";s:2:\"on\";s:17:\"pt_page_ls_use_fk\";s:6:\"titles\";s:20:\"pt_page_add_meta_box\";s:2:\"on\";s:20:\"pt_page_bulk_editing\";s:7:\"editing\";s:24:\"pt_page_link_suggestions\";s:2:\"on\";s:19:\"pt_attachment_title\";s:24:\"%title% %sep% %sitename%\";s:25:\"pt_attachment_description\";s:9:\"%excerpt%\";s:20:\"pt_attachment_robots\";a:1:{i:0;s:7:\"noindex\";}s:27:\"pt_attachment_custom_robots\";s:2:\"on\";s:34:\"pt_attachment_default_rich_snippet\";s:3:\"off\";s:34:\"pt_attachment_default_article_type\";s:7:\"Article\";s:34:\"pt_attachment_default_snippet_name\";s:11:\"%seo_title%\";s:34:\"pt_attachment_default_snippet_desc\";s:17:\"%seo_description%\";s:36:\"pt_attachment_slack_enhanced_sharing\";s:3:\"off\";s:26:\"pt_attachment_add_meta_box\";s:3:\"off\";s:15:\"pt_blocks_title\";s:24:\"%title% %sep% %sitename%\";s:21:\"pt_blocks_description\";s:9:\"%excerpt%\";s:16:\"pt_blocks_robots\";a:1:{i:0;s:5:\"index\";}s:23:\"pt_blocks_custom_robots\";s:3:\"off\";s:30:\"pt_blocks_default_rich_snippet\";s:3:\"off\";s:30:\"pt_blocks_default_article_type\";s:7:\"Article\";s:30:\"pt_blocks_default_snippet_name\";s:11:\"%seo_title%\";s:30:\"pt_blocks_default_snippet_desc\";s:17:\"%seo_description%\";s:32:\"pt_blocks_slack_enhanced_sharing\";s:3:\"off\";s:19:\"pt_blocks_ls_use_fk\";s:6:\"titles\";s:22:\"pt_blocks_add_meta_box\";s:2:\"on\";s:22:\"pt_blocks_bulk_editing\";s:7:\"editing\";s:26:\"pt_blocks_link_suggestions\";s:2:\"on\";s:16:\"pt_product_title\";s:24:\"%title% %sep% %sitename%\";s:22:\"pt_product_description\";s:9:\"%excerpt%\";s:17:\"pt_product_robots\";a:1:{i:0;s:5:\"index\";}s:24:\"pt_product_custom_robots\";s:3:\"off\";s:31:\"pt_product_default_rich_snippet\";s:7:\"product\";s:31:\"pt_product_default_article_type\";s:7:\"Article\";s:31:\"pt_product_default_snippet_name\";s:11:\"%seo_title%\";s:31:\"pt_product_default_snippet_desc\";s:17:\"%seo_description%\";s:24:\"pt_product_archive_title\";s:31:\"%title% %page% %sep% %sitename%\";s:33:\"pt_product_slack_enhanced_sharing\";s:2:\"on\";s:20:\"pt_product_ls_use_fk\";s:6:\"titles\";s:23:\"pt_product_add_meta_box\";s:2:\"on\";s:23:\"pt_product_bulk_editing\";s:7:\"editing\";s:27:\"pt_product_link_suggestions\";s:2:\"on\";s:27:\"pt_product_primary_taxonomy\";s:11:\"product_cat\";s:22:\"pt_featured_item_title\";s:24:\"%title% %sep% %sitename%\";s:28:\"pt_featured_item_description\";s:9:\"%excerpt%\";s:23:\"pt_featured_item_robots\";a:1:{i:0;s:5:\"index\";}s:30:\"pt_featured_item_custom_robots\";s:3:\"off\";s:37:\"pt_featured_item_default_rich_snippet\";s:3:\"off\";s:37:\"pt_featured_item_default_article_type\";s:7:\"Article\";s:37:\"pt_featured_item_default_snippet_name\";s:11:\"%seo_title%\";s:37:\"pt_featured_item_default_snippet_desc\";s:17:\"%seo_description%\";s:30:\"pt_featured_item_archive_title\";s:31:\"%title% %page% %sep% %sitename%\";s:39:\"pt_featured_item_slack_enhanced_sharing\";s:3:\"off\";s:26:\"pt_featured_item_ls_use_fk\";s:6:\"titles\";s:29:\"pt_featured_item_add_meta_box\";s:2:\"on\";s:29:\"pt_featured_item_bulk_editing\";s:7:\"editing\";s:33:\"pt_featured_item_link_suggestions\";s:2:\"on\";s:18:\"pt_web-story_title\";s:24:\"%title% %sep% %sitename%\";s:24:\"pt_web-story_description\";s:9:\"%excerpt%\";s:19:\"pt_web-story_robots\";a:1:{i:0;s:5:\"index\";}s:26:\"pt_web-story_custom_robots\";s:3:\"off\";s:33:\"pt_web-story_default_rich_snippet\";s:7:\"article\";s:33:\"pt_web-story_default_article_type\";s:7:\"Article\";s:33:\"pt_web-story_default_snippet_name\";s:11:\"%seo_title%\";s:33:\"pt_web-story_default_snippet_desc\";s:17:\"%seo_description%\";s:35:\"pt_web-story_slack_enhanced_sharing\";s:3:\"off\";s:25:\"pt_web-story_add_meta_box\";s:3:\"off\";s:18:\"tax_category_title\";s:23:\"%term% %sep% %sitename%\";s:19:\"tax_category_robots\";a:1:{i:0;s:5:\"index\";}s:25:\"tax_category_add_meta_box\";s:2:\"on\";s:26:\"tax_category_custom_robots\";s:3:\"off\";s:24:\"tax_category_description\";s:18:\"%term_description%\";s:35:\"tax_category_slack_enhanced_sharing\";s:2:\"on\";s:25:\"tax_category_bulk_editing\";i:0;s:18:\"tax_post_tag_title\";s:23:\"%term% %sep% %sitename%\";s:19:\"tax_post_tag_robots\";a:1:{i:0;s:7:\"noindex\";}s:25:\"tax_post_tag_add_meta_box\";s:3:\"off\";s:26:\"tax_post_tag_custom_robots\";s:2:\"on\";s:24:\"tax_post_tag_description\";s:18:\"%term_description%\";s:35:\"tax_post_tag_slack_enhanced_sharing\";s:2:\"on\";s:25:\"tax_post_tag_bulk_editing\";i:0;s:21:\"tax_post_format_title\";s:23:\"%term% %sep% %sitename%\";s:22:\"tax_post_format_robots\";a:1:{i:0;s:7:\"noindex\";}s:28:\"tax_post_format_add_meta_box\";s:3:\"off\";s:29:\"tax_post_format_custom_robots\";s:2:\"on\";s:27:\"tax_post_format_description\";s:18:\"%term_description%\";s:38:\"tax_post_format_slack_enhanced_sharing\";s:2:\"on\";s:28:\"tax_post_format_bulk_editing\";i:0;s:23:\"tax_product_brand_title\";s:23:\"%term% %sep% %sitename%\";s:24:\"tax_product_brand_robots\";a:1:{i:0;s:5:\"index\";}s:30:\"tax_product_brand_add_meta_box\";s:3:\"off\";s:31:\"tax_product_brand_custom_robots\";s:3:\"off\";s:29:\"tax_product_brand_description\";s:18:\"%term_description%\";s:40:\"tax_product_brand_slack_enhanced_sharing\";s:2:\"on\";s:30:\"tax_product_brand_bulk_editing\";i:0;s:21:\"tax_product_cat_title\";s:23:\"%term% %sep% %sitename%\";s:22:\"tax_product_cat_robots\";a:1:{i:0;s:5:\"index\";}s:28:\"tax_product_cat_add_meta_box\";s:3:\"off\";s:29:\"tax_product_cat_custom_robots\";s:3:\"off\";s:27:\"tax_product_cat_description\";s:18:\"%term_description%\";s:38:\"tax_product_cat_slack_enhanced_sharing\";s:2:\"on\";s:28:\"tax_product_cat_bulk_editing\";i:0;s:21:\"tax_product_tag_title\";s:23:\"%term% %sep% %sitename%\";s:22:\"tax_product_tag_robots\";a:1:{i:0;s:7:\"noindex\";}s:28:\"tax_product_tag_add_meta_box\";s:3:\"off\";s:29:\"tax_product_tag_custom_robots\";s:2:\"on\";s:27:\"tax_product_tag_description\";s:18:\"%term_description%\";s:38:\"tax_product_tag_slack_enhanced_sharing\";s:2:\"on\";s:28:\"tax_product_tag_bulk_editing\";i:0;s:32:\"tax_featured_item_category_title\";s:23:\"%term% %sep% %sitename%\";s:33:\"tax_featured_item_category_robots\";a:1:{i:0;s:5:\"index\";}s:39:\"tax_featured_item_category_add_meta_box\";s:3:\"off\";s:40:\"tax_featured_item_category_custom_robots\";s:3:\"off\";s:38:\"tax_featured_item_category_description\";s:18:\"%term_description%\";s:49:\"tax_featured_item_category_slack_enhanced_sharing\";s:2:\"on\";s:39:\"tax_featured_item_category_bulk_editing\";i:0;s:27:\"tax_featured_item_tag_title\";s:23:\"%term% %sep% %sitename%\";s:28:\"tax_featured_item_tag_robots\";a:1:{i:0;s:5:\"index\";}s:34:\"tax_featured_item_tag_add_meta_box\";s:3:\"off\";s:35:\"tax_featured_item_tag_custom_robots\";s:3:\"off\";s:33:\"tax_featured_item_tag_description\";s:18:\"%term_description%\";s:44:\"tax_featured_item_tag_slack_enhanced_sharing\";s:2:\"on\";s:34:\"tax_featured_item_tag_bulk_editing\";i:0;s:31:\"remove_product_cat_snippet_data\";s:2:\"on\";s:31:\"remove_product_tag_snippet_data\";s:2:\"on\";}','auto'),
(10167,'rank-math-options-sitemap','a:24:{s:14:\"items_per_page\";i:200;s:14:\"include_images\";s:2:\"on\";s:22:\"include_featured_image\";s:3:\"off\";s:13:\"exclude_roles\";a:4:{i:0;s:11:\"contributor\";i:1;s:10:\"subscriber\";i:2;s:8:\"customer\";i:3;s:12:\"shop_manager\";}s:12:\"html_sitemap\";s:2:\"on\";s:20:\"html_sitemap_display\";s:9:\"shortcode\";s:17:\"html_sitemap_sort\";s:9:\"published\";s:23:\"html_sitemap_seo_titles\";s:6:\"titles\";s:15:\"authors_sitemap\";s:2:\"on\";s:15:\"pt_post_sitemap\";s:2:\"on\";s:15:\"pt_page_sitemap\";s:2:\"on\";s:21:\"pt_attachment_sitemap\";s:3:\"off\";s:17:\"pt_blocks_sitemap\";s:2:\"on\";s:18:\"pt_product_sitemap\";s:2:\"on\";s:24:\"pt_featured_item_sitemap\";s:2:\"on\";s:20:\"pt_web-story_sitemap\";s:3:\"off\";s:20:\"tax_category_sitemap\";s:2:\"on\";s:20:\"tax_post_tag_sitemap\";s:3:\"off\";s:23:\"tax_post_format_sitemap\";s:3:\"off\";s:25:\"tax_product_brand_sitemap\";s:3:\"off\";s:23:\"tax_product_cat_sitemap\";s:3:\"off\";s:23:\"tax_product_tag_sitemap\";s:3:\"off\";s:34:\"tax_featured_item_category_sitemap\";s:3:\"off\";s:29:\"tax_featured_item_tag_sitemap\";s:3:\"off\";}','auto'),
(10168,'rank-math-options-instant-indexing','a:2:{s:15:\"bing_post_types\";a:2:{i:0;s:4:\"post\";i:1;s:4:\"page\";}s:16:\"indexnow_api_key\";s:32:\"8e7510f80e9945378f71e31e7d393839\";}','auto'),
(10171,'rank_math_version','1.0.268','auto'),
(10172,'rank_math_db_version','1','auto'),
(10173,'rank_math_install_date','1776405310','auto'),
(10177,'rank_math_registration_skip','1','auto'),
(10178,'rank_math_review_notice_date','1777614915','off'),
(10179,'rank_math_pro_notice_date','1777269315','off'),
(10180,'rank_math_review_posts_converted','1','auto'),
(10186,'ai1wm_status','a:2:{s:4:\"type\";s:8:\"download\";s:7:\"message\";s:347:\"<a href=\"http://localhost:8080/wp-content/ai1wm-backups/istg-click-20260417-055627-j4xpb3r02evl.wpress\" class=\"ai1wm-button-green ai1wm-emphasize ai1wm-button-download\" title=\"localhost:8080\" download=\"istg-click-20260417-055627-j4xpb3r02evl.wpress\">\n							<span>Tải về localhost:8080</span>\n							<em>Kích thước: 207 MB</em>\n							</a>\";}','auto'),
(10189,'jetpack_sync_https_history_site_url','a:1:{i:0;s:5:\"https\";}','auto'),
(10190,'jetpack_private_options','a:0:{}','auto'),
(10230,'rank_math_sitemap_cache_files','a:4:{s:46:\"rank_math_61dcd380063781db557947ac4c3a83b1.xml\";s:4:\"page\";s:46:\"rank_math_c939e21ba525f3d75e798ad81dc5e5a1.xml\";s:7:\"product\";s:46:\"rank_math_d94fe966fd8ec08aa7ec51bca15629b7.xml\";s:6:\"blocks\";s:46:\"rank_math_e79bc2eccb0c5325ce45322dc00f5d46.xml\";s:1:\"1\";}','auto'),
(10232,'rank_math_connect_data','a:6:{s:8:\"username\";s:160:\"QYwRXMarzaMTOra+wmG30zliMEk2WHNUNVh2c2U5SDhmQ3BVU0lBMS9IZUVPNm1qelBWbGc3YVNPSnVTUHIwRkZDZTBMc3Q2MWFwUy81VU5JRzZ2UG13alhGTFI5TkpZSmtBeWJDL0ppWElvblByd0RFcHlIa1Ft\";s:5:\"email\";s:184:\"dLEsrTxMlMmU8FtIISd0HlNBU0MwNG93Q3pyWXg2WFFBOStiMG9nUkRqSjhSSmovdUtzQTF4RmFrbmttL0poR2pKQ3RERXlOOG5kMFhZZ2JhKyt5TEg1MUhXWkdxSGFYMitLMWx4OEZwUWJSV2lFRDh6blBUNkRGck5NeGd1aWZnaGd6MFhvaQ==\";s:7:\"api_key\";s:192:\"Lo61R8Cy4E5OzfZCb84mVEZzZUhERHg2Rnp2R1UvTW5MbjRDL1I5dXFyNVloMkdZMC9RZ2NITHE3UlFWOTl1OXV5R0MwVjRZMUppcVBhL3RxaU5QSUtyeW9reXM5Mi85WmJuY3U2aVFwOFVILzlOUmxxTVNCYm01TlR1bHdEZUVSbWZQeDQ5QUdTNmd5T2ZZ\";s:4:\"plan\";s:144:\"MKqTOJaTsIcYHAm4S+bfkUZsUWNya0d0R2tQOFBmUEM0VmdlRFA5elZOckptSnNMRExoTVh0d2Y5eWZleCtUYzhwSngyRHMraVpjc1YxaW1UekZDY0cwa1hVYTZ5ZXo1MWZxSVZleU9VR289\";s:9:\"connected\";b:1;s:8:\"site_url\";s:21:\"http://localhost:8080\";}','auto'),
(10235,'rank_math_ca_credits','a:3:{s:7:\"credits\";i:750;s:4:\"plan\";s:4:\"free\";s:12:\"refresh_date\";i:1797466164;}','auto'),
(10236,'rank_math_prompts_updated','1','auto'),
(10237,'rank_math_content_ai_prompts','a:130:{i:0;a:4:{s:10:\"PromptIcon\";s:4:\"🎨\";s:10:\"PromptName\";s:21:\"Create Ad for Product\";s:14:\"PromptCategory\";s:15:\"marketing-sales\";s:6:\"Prompt\";s:103:\"Create an ad for [company/product], emphasizing [key feature/benefit], to convince readers to [action].\";}i:1;a:4:{s:10:\"PromptIcon\";s:4:\"📝\";s:10:\"PromptName\";s:23:\"Blog Post - Fix Grammar\";s:14:\"PromptCategory\";s:4:\"blog\";s:6:\"Prompt\";s:133:\"Edit the blog text on [topic or title], ensuring correct grammar, punctuation, and syntax. Improve readability and clarity as needed.\";}i:2;a:4:{s:10:\"PromptIcon\";s:4:\"📰\";s:10:\"PromptName\";s:16:\"Blog Post - News\";s:14:\"PromptCategory\";s:4:\"blog\";s:6:\"Prompt\";s:304:\"Generate a News Article: Provide Details\n \n\n 1. Headline: [Enter headline]\n 2. Date: [Enter date]\n 3. Location: [Enter location]\n 4. Main Event: [Describe event]\n 5. Key Players: [List people involved]\n 6. Impact: [Explain impact]\n 7. Quotes: [Provide quotes]\n 8. Additional Info: [Include other details]\";}i:3;a:4:{s:10:\"PromptIcon\";s:4:\"📚\";s:10:\"PromptName\";s:32:\"Blog Post – Beginner’s guide\";s:14:\"PromptCategory\";s:4:\"blog\";s:6:\"Prompt\";s:146:\"Write a beginner\'s guide blog post on [topic or skill] for new users. The 1000-1500 word post should include practical tips, advice, and examples.\";}i:4;a:4:{s:10:\"PromptIcon\";s:4:\"📖\";s:10:\"PromptName\";s:28:\"Blog Post – Personal story\";s:14:\"PromptCategory\";s:4:\"blog\";s:6:\"Prompt\";s:165:\"Write a 1000-1500 word personal story-style blog post about [topic or event], with relatable anecdotes, reflections, and insights on experiences and lessons learned.\";}i:5;a:4:{s:10:\"PromptIcon\";s:4:\"📝\";s:10:\"PromptName\";s:10:\"Blog Title\";s:14:\"PromptCategory\";s:4:\"blog\";s:6:\"Prompt\";s:78:\"Craft a captivating blog post title on [topic] with these keywords [keywords].\";}i:6;a:4:{s:10:\"PromptIcon\";s:4:\"🚀\";s:10:\"PromptName\";s:24:\"Boost Customer Retention\";s:14:\"PromptCategory\";s:15:\"marketing-sales\";s:6:\"Prompt\";s:73:\"Devise customer success strategies for [company name] to boost retention.\";}i:7;a:4:{s:10:\"PromptIcon\";s:4:\"📚\";s:10:\"PromptName\";s:22:\"Brand Content Strategy\";s:14:\"PromptCategory\";s:4:\"blog\";s:6:\"Prompt\";s:127:\"Create a content strategy for [brand], with blog and social media posts for [time period]. Include topics, ideas, and timeline.\";}i:8;a:4:{s:10:\"PromptIcon\";s:6:\"♻️\";s:10:\"PromptName\";s:26:\"Brand Remarketing Strategy\";s:14:\"PromptCategory\";s:15:\"marketing-sales\";s:6:\"Prompt\";s:135:\"Develop a remarketing plan for [brand_name] to achieve [desired_outcome]. Provide a strategy overview, objectives, and [number] budget.\";}i:9;a:4:{s:10:\"PromptIcon\";s:6:\"✉️\";s:10:\"PromptName\";s:31:\"Captivating Email Subject Lines\";s:14:\"PromptCategory\";s:15:\"marketing-sales\";s:6:\"Prompt\";s:158:\"Create [number] engaging subject lines for [email type] about [product name and description] targeting [specific audience]. Limit each line to [number] words.\";}i:10;a:4:{s:10:\"PromptIcon\";s:4:\"🏆\";s:10:\"PromptName\";s:25:\"Captivating Success Story\";s:14:\"PromptCategory\";s:15:\"marketing-sales\";s:6:\"Prompt\";s:173:\"Write a customer success story for [company name] featuring [customer_name] using [product/service]. Include a clear introduction, body, and conclusion with customer quotes.\";}i:11;a:4:{s:10:\"PromptIcon\";s:4:\"🤝\";s:10:\"PromptName\";s:26:\"Client Concerns Resolution\";s:14:\"PromptCategory\";s:15:\"marketing-sales\";s:6:\"Prompt\";s:92:\"Identify [5] client concerns about [product/service] and provide written responses for each.\";}i:12;a:4:{s:10:\"PromptIcon\";s:4:\"📑\";s:10:\"PromptName\";s:26:\"Client Gathering Blueprint\";s:14:\"PromptCategory\";s:15:\"marketing-sales\";s:6:\"Prompt\";s:121:\"Plan a client gathering at [location] with [number] participants, focusing on [topic/product]. Include budget and agenda.\";}i:13;a:4:{s:10:\"PromptIcon\";s:4:\"📊\";s:10:\"PromptName\";s:21:\"Client Input Analysis\";s:14:\"PromptCategory\";s:15:\"marketing-sales\";s:6:\"Prompt\";s:97:\"Analyze client input on [product/service] for improvement areas. Feedback: [insert feedback here]\";}i:14;a:4:{s:10:\"PromptIcon\";s:11:\"🧑‍💼\";s:10:\"PromptName\";s:26:\"Client Persona Development\";s:14:\"PromptCategory\";s:15:\"marketing-sales\";s:6:\"Prompt\";s:132:\"Create customer personas for [company name] with a market research on [demographic]; summarize their needs, preferences, and values.\";}i:15;a:4:{s:10:\"PromptIcon\";s:4:\"💼\";s:10:\"PromptName\";s:21:\"Client Sales Proposal\";s:14:\"PromptCategory\";s:15:\"marketing-sales\";s:6:\"Prompt\";s:156:\"Create a sales proposal for [client name], highlighting [product advantages], summarizing [expenses], including a project timeline, and anticipated results.\";}i:16;a:4:{s:10:\"PromptIcon\";s:4:\"📞\";s:10:\"PromptName\";s:22:\"Cold Call Sales Script\";s:14:\"PromptCategory\";s:15:\"marketing-sales\";s:6:\"Prompt\";s:101:\"Create a cold call sales script detailing [product] for [prospect] and encouraging a demo scheduling.\";}i:17;a:4:{s:10:\"PromptIcon\";s:4:\"📚\";s:10:\"PromptName\";s:20:\"Company Naming Guide\";s:14:\"PromptCategory\";s:3:\"seo\";s:6:\"Prompt\";s:110:\"Create a naming convention for [company_name] with [number] items: [list_of_items]. Explain each name briefly.\";}i:18;a:4:{s:10:\"PromptIcon\";s:4:\"📰\";s:10:\"PromptName\";s:26:\"Company Newsletters Update\";s:14:\"PromptCategory\";s:15:\"marketing-sales\";s:6:\"Prompt\";s:159:\"Create email newsletters for [company_name] with updates on [product/service] and upcoming [events/promotions]. Include a call to action for reader engagement.\";}i:19;a:4:{s:10:\"PromptIcon\";s:4:\"📊\";s:10:\"PromptName\";s:32:\"Competitive Environment Analysis\";s:14:\"PromptCategory\";s:3:\"seo\";s:6:\"Prompt\";s:128:\"Research the [keyword] competitive landscape, identify the top [number] competitors, and analyze their strengths and weaknesses.\";}i:20;a:4:{s:10:\"PromptIcon\";s:4:\"📊\";s:10:\"PromptName\";s:28:\"Competitor Analysis Overview\";s:14:\"PromptCategory\";s:3:\"seo\";s:6:\"Prompt\";s:173:\"Analyze [competitor name] to identify strengths and weaknesses compared to [company name]. Assess strategies, customer support, pricing, reviews, and other relevant factors.\";}i:21;a:4:{s:10:\"PromptIcon\";s:4:\"📊\";s:10:\"PromptName\";s:27:\"Competitor Pricing Analysis\";s:14:\"PromptCategory\";s:3:\"seo\";s:6:\"Prompt\";s:133:\"Analyze competitor pricing and develop a pricing plan for [product]. Include target audience, market overview, and pricing structure.\";}i:22;a:4:{s:10:\"PromptIcon\";s:7:\"🗓️\";s:10:\"PromptName\";s:25:\"Content Schedule Strategy\";s:14:\"PromptCategory\";s:3:\"seo\";s:6:\"Prompt\";s:114:\"Create a content schedule for [company name]: [number] weekly posts on [social media platform] for [number] weeks.\";}i:23;a:4:{s:10:\"PromptIcon\";s:4:\"📚\";s:10:\"PromptName\";s:23:\"Content Templates Guide\";s:14:\"PromptCategory\";s:3:\"seo\";s:6:\"Prompt\";s:88:\"Create [type of content] templates for [target audience] to efficiently achieve [goals].\";}i:24;a:4:{s:10:\"PromptIcon\";s:4:\"🎂\";s:10:\"PromptName\";s:20:\"Rewrite Conversation\";s:14:\"PromptCategory\";s:3:\"seo\";s:6:\"Prompt\";s:100:\"[name] asked: [Insert Question]\n\nReply: [Insert your reply]\n\nImprove the reply to be [desired tone].\";}i:25;a:4:{s:10:\"PromptIcon\";s:4:\"📝\";s:10:\"PromptName\";s:26:\"Customer Experience Survey\";s:14:\"PromptCategory\";s:15:\"marketing-sales\";s:6:\"Prompt\";s:150:\"Write a survey email to [audience] for rating their experience with [product] on a scale of [1] to [10] and ask them to elaborate on their experience.\";}i:26;a:4:{s:10:\"PromptIcon\";s:4:\"📝\";s:10:\"PromptName\";s:31:\"Customer Feedback Questionnaire\";s:14:\"PromptCategory\";s:15:\"marketing-sales\";s:6:\"Prompt\";s:153:\"Create a [company name] email questionnaire with [10-15] questions for customer feedback on [product/service] satisfaction, preferences, and experiences.\";}i:27;a:4:{s:10:\"PromptIcon\";s:4:\"📝\";s:10:\"PromptName\";s:19:\"Product Description\";s:14:\"PromptCategory\";s:15:\"marketing-sales\";s:6:\"Prompt\";s:142:\"Craft a captivating, concise description for [product name], showcasing its [number] features and benefits. Ensure it\'s easily understandable.\";}i:28;a:4:{s:10:\"PromptIcon\";s:7:\"🛍️\";s:10:\"PromptName\";s:29:\"Customer Journey Interactions\";s:14:\"PromptCategory\";s:15:\"marketing-sales\";s:6:\"Prompt\";s:98:\"Analyze all customer interactions with [company name/description] throughout their entire journey.\";}i:29;a:4:{s:10:\"PromptIcon\";s:4:\"🔄\";s:10:\"PromptName\";s:24:\"Customer Lifecycle Model\";s:14:\"PromptCategory\";s:15:\"marketing-sales\";s:6:\"Prompt\";s:118:\"Create a customer lifecycle model for [company name] illustrating the progression through all stages of their journey.\";}i:30;a:4:{s:10:\"PromptIcon\";s:4:\"📝\";s:10:\"PromptName\";s:25:\"Customer Profile Creation\";s:14:\"PromptCategory\";s:15:\"marketing-sales\";s:6:\"Prompt\";s:106:\"Create customer profiles for [company name] considering [target audience] and summarize their pain points.\";}i:31;a:4:{s:10:\"PromptIcon\";s:4:\"🎯\";s:10:\"PromptName\";s:27:\"Customer Success Strategies\";s:14:\"PromptCategory\";s:15:\"marketing-sales\";s:6:\"Prompt\";s:98:\"Develop customer success strategies for [product/service] to ensure customers use it successfully.\";}i:32;a:4:{s:10:\"PromptIcon\";s:4:\"📞\";s:10:\"PromptName\";s:16:\"Customer Support\";s:14:\"PromptCategory\";s:15:\"marketing-sales\";s:6:\"Prompt\";s:139:\"As a [company name] customer support representative, assist customers with inquiries about [product/service]. Customer question: [Question]\";}i:33;a:4:{s:10:\"PromptIcon\";s:4:\"🚀\";s:10:\"PromptName\";s:29:\"Email Campaign Product Launch\";s:14:\"PromptCategory\";s:15:\"marketing-sales\";s:6:\"Prompt\";s:114:\"Create an email campaign for [target customers] promoting [product launch] with a call to action and website link.\";}i:34;a:4:{s:10:\"PromptIcon\";s:4:\"💌\";s:10:\"PromptName\";s:27:\"Email Invitation Essentials\";s:14:\"PromptCategory\";s:4:\"misc\";s:6:\"Prompt\";s:161:\"Compose an email inviting [company name] to an event on [date] about [topic of event]. Include event details, objectives, and a call to action for participation.\";}i:35;a:4:{s:10:\"PromptIcon\";s:4:\"📧\";s:10:\"PromptName\";s:30:\"Email Lead Generation Campaign\";s:14:\"PromptCategory\";s:15:\"marketing-sales\";s:6:\"Prompt\";s:198:\"Create a [number]-email lead generation campaign targeting [target market] to achieve [goals] and encourage [action to take]. Include a landing page link and a call to action for higher conversions.\";}i:36;a:4:{s:10:\"PromptIcon\";s:4:\"📧\";s:10:\"PromptName\";s:25:\"Email Marketing Blueprint\";s:14:\"PromptCategory\";s:15:\"marketing-sales\";s:6:\"Prompt\";s:168:\"Create an email marketing strategy for [company name] targeting customer [desired action]. Include a catchy subject line and a concise [3-5] sentence promotion summary.\";}i:37;a:4:{s:10:\"PromptIcon\";s:4:\"📧\";s:10:\"PromptName\";s:24:\"Email Outreach Blueprint\";s:14:\"PromptCategory\";s:15:\"marketing-sales\";s:6:\"Prompt\";s:156:\"Create an email outreach strategy for [business] targeting [target audience] to gain clients. Include a schedule, goals, objectives, and [number] platforms.\";}i:38;a:4:{s:10:\"PromptIcon\";s:4:\"📧\";s:10:\"PromptName\";s:24:\"Email Persuasion Mastery\";s:14:\"PromptCategory\";s:15:\"marketing-sales\";s:6:\"Prompt\";s:132:\"Craft a captivating email for the [target audience] that persuades them to perform the [desired action]. Include a [call to action].\";}i:39;a:4:{s:10:\"PromptIcon\";s:4:\"📧\";s:10:\"PromptName\";s:27:\"Email Reactivation Campaign\";s:14:\"PromptCategory\";s:15:\"marketing-sales\";s:6:\"Prompt\";s:146:\"Create a reactivation campaign for an [email list] to encourage [action]. Include an email subject line, [4-6] content sentences, and a clear CTA.\";}i:40;a:4:{s:10:\"PromptIcon\";s:4:\"💍\";s:10:\"PromptName\";s:29:\"Engagement Strategy Blueprint\";s:14:\"PromptCategory\";s:15:\"marketing-sales\";s:6:\"Prompt\";s:196:\"Devise an engagement strategy for [company name] to connect with [target audience] using [specific channels] and [strategies]. Detail the approach and estimate a timeline of [number] weeks/months.\";}i:41;a:4:{s:10:\"PromptIcon\";s:4:\"📝\";s:10:\"PromptName\";s:30:\"Event Evaluation Questionnaire\";s:14:\"PromptCategory\";s:4:\"misc\";s:6:\"Prompt\";s:98:\"Create a questionnaire with [8-10] questions assessing the impact of [event name] on participants.\";}i:42;a:4:{s:10:\"PromptIcon\";s:4:\"📝\";s:10:\"PromptName\";s:19:\"Event Feedback Form\";s:14:\"PromptCategory\";s:4:\"misc\";s:6:\"Prompt\";s:93:\"Create a feedback form for [event name] to gather input on [topics] from [type of attendees].\";}i:43;a:4:{s:10:\"PromptIcon\";s:4:\"📝\";s:10:\"PromptName\";s:18:\"Event Topic Survey\";s:14:\"PromptCategory\";s:4:\"misc\";s:6:\"Prompt\";s:78:\"Survey [target audience] on [topic] preferences. Ensure clear, easy questions.\";}i:44;a:4:{s:10:\"PromptIcon\";s:4:\"📢\";s:10:\"PromptName\";s:25:\"Event Marketing Blueprint\";s:14:\"PromptCategory\";s:15:\"marketing-sales\";s:6:\"Prompt\";s:74:\"Create a marketing strategy for [event] with [details] to achieve [goals].\";}i:45;a:4:{s:10:\"PromptIcon\";s:4:\"📅\";s:10:\"PromptName\";s:25:\"Event Planning Essentials\";s:14:\"PromptCategory\";s:4:\"misc\";s:6:\"Prompt\";s:60:\"List [10] factors for organizing an event like [event type].\";}i:46;a:4:{s:10:\"PromptIcon\";s:4:\"🎉\";s:10:\"PromptName\";s:17:\"Event Poster Text\";s:14:\"PromptCategory\";s:15:\"marketing-sales\";s:6:\"Prompt\";s:116:\"Create poster text for [event name] with essential info: [time], [location], relevant details, and a call-to-action.\";}i:47;a:4:{s:10:\"PromptIcon\";s:4:\"📁\";s:10:\"PromptName\";s:15:\"Event Press Kit\";s:14:\"PromptCategory\";s:15:\"marketing-sales\";s:6:\"Prompt\";s:112:\"Create a press kit for [event name], including essential details (location, date, time) and [pertinent details].\";}i:48;a:4:{s:10:\"PromptIcon\";s:4:\"📰\";s:10:\"PromptName\";s:30:\"Event Press Release Essentials\";s:14:\"PromptCategory\";s:15:\"marketing-sales\";s:6:\"Prompt\";s:103:\"Compose a press release for [event name], including these key components: [list of essential elements].\";}i:49;a:4:{s:10:\"PromptIcon\";s:4:\"📅\";s:10:\"PromptName\";s:16:\"Event Promo Plan\";s:14:\"PromptCategory\";s:15:\"marketing-sales\";s:6:\"Prompt\";s:90:\"Create a promo strategy for [event name] to engage [target audience] and boost attendance.\";}i:50;a:4:{s:10:\"PromptIcon\";s:4:\"🔄\";s:10:\"PromptName\";s:19:\"Event Recap Updates\";s:14:\"PromptCategory\";s:15:\"marketing-sales\";s:6:\"Prompt\";s:130:\"Compose [number] social media summaries of [event name], within [number] characters each. Include relevant hashtags and @mentions.\";}i:51;a:4:{s:10:\"PromptIcon\";s:4:\"📝\";s:10:\"PromptName\";s:28:\"Event Registration Procedure\";s:14:\"PromptCategory\";s:15:\"marketing-sales\";s:6:\"Prompt\";s:169:\"Create a step-by-step procedure for [company name] to collect and store event registration data, including contact details, payment information, and other relevant data.\";}i:52;a:4:{s:10:\"PromptIcon\";s:4:\"📅\";s:10:\"PromptName\";s:22:\"Event Schedule Planner\";s:14:\"PromptCategory\";s:4:\"misc\";s:6:\"Prompt\";s:113:\"Create a schedule for [event name] from [start date] to [end date], including [number] major events with details.\";}i:53;a:4:{s:10:\"PromptIcon\";s:4:\"🎉\";s:10:\"PromptName\";s:24:\"Event Social Media Posts\";s:14:\"PromptCategory\";s:15:\"marketing-sales\";s:6:\"Prompt\";s:124:\"Create [number] social media posts for [event name] on [date and time] at [location]. Include visuals and creative hashtags.\";}i:54;a:4:{s:10:\"PromptIcon\";s:4:\"📧\";s:10:\"PromptName\";s:19:\"Event Summary Email\";s:14:\"PromptCategory\";s:15:\"marketing-sales\";s:6:\"Prompt\";s:152:\"Compose a summary email for [event name] to send to [attendees email]. Include event highlights, participant feedback, and future actions or follow-ups.\";}i:55;a:4:{s:10:\"PromptIcon\";s:7:\"🗣️\";s:10:\"PromptName\";s:23:\"Former Clients Feedback\";s:14:\"PromptCategory\";s:15:\"marketing-sales\";s:6:\"Prompt\";s:115:\"Contact past clients of [company/product] and request they complete a questionnaire about their product experience.\";}i:56;a:4:{s:10:\"PromptIcon\";s:4:\"📧\";s:10:\"PromptName\";s:26:\"Fortnightly Email Campaign\";s:14:\"PromptCategory\";s:15:\"marketing-sales\";s:6:\"Prompt\";s:164:\"Create a 2-week content schedule for [company name]\'s email campaigns with [number] emails featuring [types of content] each. Include A/B testing for subject lines.\";}i:57;a:4:{s:10:\"PromptIcon\";s:4:\"🎯\";s:10:\"PromptName\";s:19:\"Google Ads Creation\";s:14:\"PromptCategory\";s:15:\"marketing-sales\";s:6:\"Prompt\";s:167:\"Create [number] Google ads for [product description] with keyword [keyword]. Headlines: max [30] characters; descriptions: max [90] characters. Present ads in a table.\";}i:58;a:4:{s:10:\"PromptIcon\";s:4:\"🙏\";s:10:\"PromptName\";s:22:\"Gratitude and Guidance\";s:14:\"PromptCategory\";s:15:\"marketing-sales\";s:6:\"Prompt\";s:97:\"Compose a transactional email thanking [name] for buying [product] and giving usage instructions.\";}i:59;a:4:{s:10:\"PromptIcon\";s:4:\"🔍\";s:10:\"PromptName\";s:21:\"Identify Topical Gaps\";s:14:\"PromptCategory\";s:3:\"seo\";s:6:\"Prompt\";s:53:\"Identify topical gaps in this outline:\n[Post Outline]\";}i:60;a:4:{s:10:\"PromptIcon\";s:4:\"🏭\";s:10:\"PromptName\";s:31:\"Industry Communication Analysis\";s:14:\"PromptCategory\";s:15:\"marketing-sales\";s:6:\"Prompt\";s:114:\"Investigate leading communication methods in [industry] and create a distinctive messaging strategy for [company].\";}i:61;a:4:{s:10:\"PromptIcon\";s:4:\"📈\";s:10:\"PromptName\";s:23:\"Industry Trends Summary\";s:14:\"PromptCategory\";s:3:\"seo\";s:6:\"Prompt\";s:88:\"Identify the latest trends in [industry] and summarize top [number] recent developments.\";}i:62;a:4:{s:10:\"PromptIcon\";s:4:\"📊\";s:10:\"PromptName\";s:30:\"Influencer Campaign Evaluation\";s:14:\"PromptCategory\";s:15:\"marketing-sales\";s:6:\"Prompt\";s:131:\"Create a web questionnaire assessing [influencer name]\'s recent campaign performance. Include questions to determine effectiveness.\";}i:63;a:4:{s:10:\"PromptIcon\";s:4:\"📚\";s:10:\"PromptName\";s:30:\"Influencer Campaign Guidelines\";s:14:\"PromptCategory\";s:15:\"marketing-sales\";s:6:\"Prompt\";s:162:\"Create guidelines for an influencer marketing campaign for [company/brand/product], including criteria for influencer selection, objectives, and engagement rules.\";}i:64;a:4:{s:10:\"PromptIcon\";s:4:\"📊\";s:10:\"PromptName\";s:28:\"Influencer Campaign Strategy\";s:14:\"PromptCategory\";s:15:\"marketing-sales\";s:6:\"Prompt\";s:141:\"Develop a content strategy for an influencer campaign representing [brand name]. Plan [number] content pieces and provide a release schedule.\";}i:65;a:4:{s:10:\"PromptIcon\";s:4:\"📚\";s:10:\"PromptName\";s:26:\"Influencer Campaigns Guide\";s:14:\"PromptCategory\";s:15:\"marketing-sales\";s:6:\"Prompt\";s:310:\"Create a concise guide on successful influencer campaign management, focusing on budget allocation, influencer selection, and result tracking. Emphasize target audience understanding and setting clear expectations with influencers. Include examples or case studies, using [number] as a placeholder for figures.\";}i:66;a:4:{s:10:\"PromptIcon\";s:4:\"🤝\";s:10:\"PromptName\";s:33:\"Influencer Collaboration Strategy\";s:14:\"PromptCategory\";s:15:\"marketing-sales\";s:6:\"Prompt\";s:200:\"Create a plan to manage [brand/company] influencer collaborations, considering engaging with [number] influencers, tracking and evaluating their [number] performance, and ensuring ongoing maintenance.\";}i:67;a:4:{s:10:\"PromptIcon\";s:4:\"📋\";s:10:\"PromptName\";s:23:\"Influencer Content Plan\";s:14:\"PromptCategory\";s:15:\"marketing-sales\";s:6:\"Prompt\";s:128:\"Create a [month] content schedule for [influencer name] to increase engagement on [social media platform] and [other platforms].\";}i:68;a:4:{s:10:\"PromptIcon\";s:4:\"📝\";s:10:\"PromptName\";s:30:\"Influencer Endorsement Outline\";s:14:\"PromptCategory\";s:15:\"marketing-sales\";s:6:\"Prompt\";s:150:\"Create a content outline for an influencer endorsing a product, focusing on a specific feature. Include mentioned components and limit to [500] words.\";}i:69;a:4:{s:10:\"PromptIcon\";s:4:\"📢\";s:10:\"PromptName\";s:27:\"Influencer Endorsement Plan\";s:14:\"PromptCategory\";s:15:\"marketing-sales\";s:6:\"Prompt\";s:171:\"Devise a communication strategy for [influencer name] promoting [business name]\'s [product/service]. Determine key messages and establish an endorsement campaign timeline.\";}i:70;a:4:{s:10:\"PromptIcon\";s:4:\"📢\";s:10:\"PromptName\";s:31:\"Influencer Endorsement Strategy\";s:14:\"PromptCategory\";s:15:\"marketing-sales\";s:6:\"Prompt\";s:142:\"Create a payment plan for [influencer name] promoting [brand name] on [social media platform] with growth and performance milestones [number].\";}i:71;a:4:{s:10:\"PromptIcon\";s:4:\"🤝\";s:10:\"PromptName\";s:31:\"Influencer Interaction Strategy\";s:14:\"PromptCategory\";s:15:\"marketing-sales\";s:6:\"Prompt\";s:175:\"Improve influencer engagement on [social media platform] with targeted relationship-building strategies, resonant content creation suggestions, and recommended best practices.\";}i:72;a:4:{s:10:\"PromptIcon\";s:4:\"📚\";s:10:\"PromptName\";s:29:\"Influencer Outreach Blueprint\";s:14:\"PromptCategory\";s:15:\"marketing-sales\";s:6:\"Prompt\";s:177:\"Devise an influencer outreach strategy for [brand name] promoting [product/service] to [target audience]. Include outreach approach, communication framework, and financial plan.\";}i:73;a:4:{s:10:\"PromptIcon\";s:4:\"📱\";s:10:\"PromptName\";s:23:\"Influencer Post Content\";s:14:\"PromptCategory\";s:15:\"marketing-sales\";s:6:\"Prompt\";s:174:\"Craft an engaging influencer post featuring [product/service], incorporating relevant keywords and hashtags for search visibility. Keep the content interesting and appealing.\";}i:74;a:4:{s:10:\"PromptIcon\";s:4:\"📈\";s:10:\"PromptName\";s:29:\"Influencer Promotion Strategy\";s:14:\"PromptCategory\";s:15:\"marketing-sales\";s:6:\"Prompt\";s:97:\"Create a [number]-stage plan for engaging influencers to promote [company/brand] on social media.\";}i:75;a:4:{s:10:\"PromptIcon\";s:4:\"📈\";s:10:\"PromptName\";s:24:\"Influencer Strategy Plan\";s:14:\"PromptCategory\";s:15:\"marketing-sales\";s:6:\"Prompt\";s:151:\"Devise an influencer engagement plan for [brand name] to enhance [measurable objective]. Include [budget], [target audience], and [timeline] specifics.\";}i:76;a:4:{s:10:\"PromptIcon\";s:4:\"📧\";s:10:\"PromptName\";s:20:\"Intro Email Template\";s:14:\"PromptCategory\";s:15:\"marketing-sales\";s:6:\"Prompt\";s:117:\"Compose an intro email to [prospect name] introducing yourself and the [product/service], including a call to action.\";}i:77;a:4:{s:10:\"PromptIcon\";s:4:\"📝\";s:10:\"PromptName\";s:26:\"Keyword Article Guidelines\";s:14:\"PromptCategory\";s:3:\"seo\";s:6:\"Prompt\";s:146:\"Write a [number]-word SEO-friendly article featuring [keyword]. Include it in the title, opening paragraph, and consistently throughout the piece.\";}i:78;a:4:{s:10:\"PromptIcon\";s:4:\"📧\";s:10:\"PromptName\";s:19:\"LinkedIn Cold Email\";s:14:\"PromptCategory\";s:15:\"marketing-sales\";s:6:\"Prompt\";s:166:\"Compose a concise, persuasive cold email to a LinkedIn contact, introducing [product description] and explaining its relevance. Ensure clarity and compelling content.\";}i:79;a:4:{s:10:\"PromptIcon\";s:7:\"🛠️\";s:10:\"PromptName\";s:13:\"List of Tools\";s:14:\"PromptCategory\";s:3:\"seo\";s:6:\"Prompt\";s:87:\"List [number] tools for [specific purpose/task], detailing main features and functions.\";}i:80;a:4:{s:10:\"PromptIcon\";s:4:\"🔍\";s:10:\"PromptName\";s:18:\"Long-tail Keywords\";s:14:\"PromptCategory\";s:3:\"seo\";s:6:\"Prompt\";s:62:\"List long-tail keywords related to the blog post: [Post Title]\";}i:81;a:4:{s:10:\"PromptIcon\";s:7:\"🛍️\";s:10:\"PromptName\";s:24:\"Loyalty Program Creation\";s:14:\"PromptCategory\";s:15:\"marketing-sales\";s:6:\"Prompt\";s:131:\"Design a loyalty program for [company] to incentivize [product] purchases with rewards and discounts, encouraging repeat patronage.\";}i:82;a:4:{s:10:\"PromptIcon\";s:7:\"📽️\";s:10:\"PromptName\";s:31:\"Marketing Video Script Creation\";s:14:\"PromptCategory\";s:15:\"marketing-sales\";s:6:\"Prompt\";s:123:\"Create a [length] marketing video script for [product], promoting brand awareness on social media with a creative approach.\";}i:83;a:4:{s:10:\"PromptIcon\";s:4:\"🔖\";s:10:\"PromptName\";s:18:\"Meta Tag Generator\";s:14:\"PromptCategory\";s:3:\"seo\";s:6:\"Prompt\";s:83:\"Create all essential meta tags for website using: [keywords] and [keyword phrases].\";}i:84;a:4:{s:10:\"PromptIcon\";s:4:\"🔗\";s:10:\"PromptName\";s:28:\"Niche Link Building Strategy\";s:14:\"PromptCategory\";s:3:\"seo\";s:6:\"Prompt\";s:122:\"Devise a link building strategy for [website] in the [niche] sector, targeting [target audience] to boost organic traffic.\";}i:85;a:4:{s:10:\"PromptIcon\";s:4:\"🌱\";s:10:\"PromptName\";s:28:\"Organic Traffic Content Plan\";s:14:\"PromptCategory\";s:3:\"seo\";s:6:\"Prompt\";s:88:\"Create a content plan to boost organic search traffic for [product/service description].\";}i:86;a:4:{s:10:\"PromptIcon\";s:4:\"📣\";s:10:\"PromptName\";s:32:\"Pitch for Influencer Endorsement\";s:14:\"PromptCategory\";s:15:\"marketing-sales\";s:6:\"Prompt\";s:165:\"Craft a persuasive pitch for [influencer name] to endorse [product/service]. Keep it concise, incorporate a clear call-to-action, and highlight partnership benefits.\";}i:87;a:4:{s:10:\"PromptIcon\";s:4:\"💰\";s:10:\"PromptName\";s:23:\"Pricing Models Creation\";s:14:\"PromptCategory\";s:9:\"ecommerce\";s:6:\"Prompt\";s:158:\"Determine optimal pricing models for [product/service] based on market conditions and customer needs. Research market to identify suitable pricing strategies.\";}i:88;a:4:{s:10:\"PromptIcon\";s:7:\"🛍️\";s:10:\"PromptName\";s:21:\"Product Ad Variations\";s:14:\"PromptCategory\";s:15:\"marketing-sales\";s:6:\"Prompt\";s:82:\"Create [number] ad texts for [product name], showcasing its features and benefits.\";}i:89;a:4:{s:10:\"PromptIcon\";s:4:\"🎯\";s:10:\"PromptName\";s:25:\"Product Blog for Audience\";s:14:\"PromptCategory\";s:9:\"ecommerce\";s:6:\"Prompt\";s:122:\"Write a blog article about [product name] for [audience demographic], including relevant keywords and captivating visuals.\";}i:90;a:4:{s:10:\"PromptIcon\";s:4:\"📈\";s:10:\"PromptName\";s:26:\"Product Campaign Blueprint\";s:14:\"PromptCategory\";s:9:\"ecommerce\";s:6:\"Prompt\";s:118:\"Create a [product description] campaign framework with [number] ad groups, each containing [number] relevant keywords.\";}i:91;a:4:{s:10:\"PromptIcon\";s:4:\"📊\";s:10:\"PromptName\";s:24:\"Product Comparison Guide\";s:14:\"PromptCategory\";s:9:\"ecommerce\";s:6:\"Prompt\";s:86:\"Create a detailed, customer-friendly comparison guide for [product 1] and [product 2].\";}i:92;a:4:{s:10:\"PromptIcon\";s:4:\"🤩\";s:10:\"PromptName\";s:24:\"Product Endorsement Post\";s:14:\"PromptCategory\";s:9:\"ecommerce\";s:6:\"Prompt\";s:80:\"Craft a social media post endorsing [product name] in under [number] characters.\";}i:93;a:4:{s:10:\"PromptIcon\";s:4:\"📦\";s:10:\"PromptName\";s:18:\"Product Essentials\";s:14:\"PromptCategory\";s:9:\"ecommerce\";s:6:\"Prompt\";s:182:\"Product Name: [Product Name]\nDescription: [Product Description]\n \n\nCreate a PAS (Problem-Agitate-Solution) Facebook ad copy for the product, including an attention-grabbing headline.\";}i:94;a:4:{s:10:\"PromptIcon\";s:4:\"🔧\";s:10:\"PromptName\";s:25:\"Product FAQs Optimization\";s:14:\"PromptCategory\";s:3:\"seo\";s:6:\"Prompt\";s:128:\"List [number] FAQs about [product name] with detailed answers, incorporating keyword optimization for search engine improvement.\";}i:95;a:4:{s:10:\"PromptIcon\";s:4:\"📝\";s:10:\"PromptName\";s:25:\"Product Feature Breakdown\";s:14:\"PromptCategory\";s:3:\"seo\";s:6:\"Prompt\";s:72:\"List [3-5] features of [product name] with clear, persuasive advantages.\";}i:96;a:4:{s:10:\"PromptIcon\";s:7:\"🛍️\";s:10:\"PromptName\";s:20:\"Product Landing Page\";s:14:\"PromptCategory\";s:4:\"blog\";s:6:\"Prompt\";s:157:\"Create a landing page highlighting [product features], persuading visitors to achieve [conversion goal]. Include a clear call-to-action and optimize for SEO.\";}i:97;a:4:{s:10:\"PromptIcon\";s:4:\"🚀\";s:10:\"PromptName\";s:28:\"Product Launch Press Release\";s:14:\"PromptCategory\";s:3:\"seo\";s:6:\"Prompt\";s:201:\"Compose a press release introducing [product name], a [product description], launching on [launch date]. Detail features, advantages, and benefits for [target audience]. Conclude with a call-to-action.\";}i:98;a:4:{s:10:\"PromptIcon\";s:4:\"🎯\";s:10:\"PromptName\";s:29:\"Product Positioning Statement\";s:14:\"PromptCategory\";s:9:\"ecommerce\";s:6:\"Prompt\";s:145:\"Craft a positioning statement for [product name] highlighting its value and solutions for customer issues, featuring at least [number] advantage.\";}i:99;a:4:{s:10:\"PromptIcon\";s:4:\"📢\";s:10:\"PromptName\";s:31:\"Product Promotion Communication\";s:14:\"PromptCategory\";s:15:\"marketing-sales\";s:6:\"Prompt\";s:116:\"Create a promotional strategy for [product] targeting [target audience] emphasizing its [distinctive selling point].\";}i:100;a:4:{s:10:\"PromptIcon\";s:4:\"🚀\";s:10:\"PromptName\";s:21:\"Product Release Notes\";s:14:\"PromptCategory\";s:15:\"marketing-sales\";s:6:\"Prompt\";s:151:\"Compose release notes for [product name] v[version number] with new features, bug fixes, etc. Include: [bullet point highlights of the product release]\";}i:101;a:4:{s:10:\"PromptIcon\";s:4:\"🚀\";s:10:\"PromptName\";s:24:\"Product Release Strategy\";s:14:\"PromptCategory\";s:15:\"marketing-sales\";s:6:\"Prompt\";s:141:\"Create a release strategy for [product name], detailing key steps and tasks for a successful launch, including a timeline of [number] stages.\";}i:102;a:4:{s:10:\"PromptIcon\";s:4:\"📈\";s:10:\"PromptName\";s:24:\"Product Roadmap Overview\";s:14:\"PromptCategory\";s:4:\"misc\";s:6:\"Prompt\";s:94:\"Create a [product name] roadmap with key milestones and objectives for the next [number] year.\";}i:103;a:4:{s:10:\"PromptIcon\";s:7:\"🛍️\";s:10:\"PromptName\";s:19:\"Product Sales Pitch\";s:14:\"PromptCategory\";s:9:\"ecommerce\";s:6:\"Prompt\";s:120:\"Create a [number]-slide sales presentation for [product name], featuring its benefits, client testimonials, and pricing.\";}i:104;a:4:{s:10:\"PromptIcon\";s:7:\"🛍️\";s:10:\"PromptName\";s:30:\"Product Scenarios for Customer\";s:14:\"PromptCategory\";s:15:\"marketing-sales\";s:6:\"Prompt\";s:82:\"Create three captivating scenarios for [product name] targeting [target customer].\";}i:105;a:4:{s:10:\"PromptIcon\";s:4:\"📚\";s:10:\"PromptName\";s:19:\"Product User Guides\";s:14:\"PromptCategory\";s:15:\"marketing-sales\";s:6:\"Prompt\";s:146:\"Create a step-by-step guide for [product name] covering assembly, installation, setup, usage, and troubleshooting. Include: [list of instructions]\";}i:106;a:4:{s:10:\"PromptIcon\";s:4:\"📚\";s:10:\"PromptName\";s:14:\"Reader Persona\";s:14:\"PromptCategory\";s:3:\"seo\";s:6:\"Prompt\";s:170:\"Create a reader persona for [target audience] to guide content and marketing for [company name], including demographics, interests, and pain points. Represent in a table.\";}i:107;a:4:{s:10:\"PromptIcon\";s:4:\"💼\";s:10:\"PromptName\";s:26:\"Sales Playbook Accelerator\";s:14:\"PromptCategory\";s:15:\"marketing-sales\";s:6:\"Prompt\";s:163:\"Create sales playbooks for expediting deal closures on [the product/service]. Include best practices, strategies, and techniques for effective prospect engagement.\";}i:108;a:4:{s:10:\"PromptIcon\";s:4:\"📊\";s:10:\"PromptName\";s:27:\"Sales Presentation Creation\";s:14:\"PromptCategory\";s:15:\"marketing-sales\";s:6:\"Prompt\";s:221:\"Create a sales presentation for [product name] emphasizing its features, advantages, and unique selling points.\n \n\nList [number] common questions about [keyword] and answer each, following SERP and rich result guidelines.\";}i:109;a:4:{s:10:\"PromptIcon\";s:4:\"💼\";s:10:\"PromptName\";s:25:\"Sales Procedure Blueprint\";s:14:\"PromptCategory\";s:15:\"marketing-sales\";s:6:\"Prompt\";s:79:\"Create a sales procedure for [business name] with these steps: [list of steps].\";}i:110;a:4:{s:10:\"PromptIcon\";s:4:\"📊\";s:10:\"PromptName\";s:24:\"Sales Prospects Analysis\";s:14:\"PromptCategory\";s:15:\"marketing-sales\";s:6:\"Prompt\";s:124:\"Identify [3] sales prospects for [business] in [location]. Describe each, their potential clients, and relevant information.\";}i:111;a:4:{s:10:\"PromptIcon\";s:4:\"📝\";s:10:\"PromptName\";s:19:\"SEO Content Outline\";s:14:\"PromptCategory\";s:3:\"seo\";s:6:\"Prompt\";s:41:\"Create an SEO content outline for [topic]\";}i:112;a:4:{s:10:\"PromptIcon\";s:4:\"📣\";s:10:\"PromptName\";s:18:\"Social Media Promo\";s:14:\"PromptCategory\";s:15:\"marketing-sales\";s:6:\"Prompt\";s:65:\"Create [number] social media posts promoting: [blog post summary]\";}i:113;a:4:{s:10:\"PromptIcon\";s:4:\"🎶\";s:10:\"PromptName\";s:11:\"Song Lyrics\";s:14:\"PromptCategory\";s:4:\"misc\";s:6:\"Prompt\";s:67:\"Compose [topic] song lyrics in the style of [popular music artist].\";}i:114;a:4:{s:10:\"PromptIcon\";s:4:\"📦\";s:10:\"PromptName\";s:29:\"Sponsorship Packages Creation\";s:14:\"PromptCategory\";s:4:\"misc\";s:6:\"Prompt\";s:83:\"Create sponsorship packages for [event name] with these details: [package details].\";}i:115;a:4:{s:10:\"PromptIcon\";s:4:\"🎯\";s:10:\"PromptName\";s:26:\"Target Audience Web Habits\";s:14:\"PromptCategory\";s:15:\"marketing-sales\";s:6:\"Prompt\";s:97:\"Analyze internet habits of [target audience] for improved understanding of needs and preferences.\";}i:116;a:4:{s:10:\"PromptIcon\";s:4:\"🎯\";s:10:\"PromptName\";s:21:\"Target Customer Study\";s:14:\"PromptCategory\";s:15:\"marketing-sales\";s:6:\"Prompt\";s:121:\"Identify [number] target customer groups for [product name and description] and explain why these segments are important.\";}i:117;a:4:{s:10:\"PromptIcon\";s:4:\"🎯\";s:10:\"PromptName\";s:28:\"Target Groups Identification\";s:14:\"PromptCategory\";s:15:\"marketing-sales\";s:6:\"Prompt\";s:72:\"Identify [number] target groups for [product/service] and describe each.\";}i:118;a:4:{s:10:\"PromptIcon\";s:4:\"🧩\";s:10:\"PromptName\";s:28:\"Identify Customer Challenges\";s:14:\"PromptCategory\";s:15:\"marketing-sales\";s:6:\"Prompt\";s:116:\"Identify three challenges customers face using [product/service] and explain how your product resolves these issues.\";}i:119;a:4:{s:10:\"PromptIcon\";s:4:\"🔝\";s:10:\"PromptName\";s:23:\"Top 5 Customer Features\";s:14:\"PromptCategory\";s:3:\"seo\";s:6:\"Prompt\";s:108:\"Identify the top [number] desired features in [category] and assess their alignment with [product] features.\";}i:120;a:4:{s:10:\"PromptIcon\";s:4:\"📚\";s:10:\"PromptName\";s:11:\"Topic Ideas\";s:14:\"PromptCategory\";s:3:\"seo\";s:6:\"Prompt\";s:78:\"Generate [number] content ideas for [topic], appealing to the target audience.\";}i:121;a:4:{s:10:\"PromptIcon\";s:4:\"🔍\";s:10:\"PromptName\";s:11:\"User Intent\";s:14:\"PromptCategory\";s:3:\"seo\";s:6:\"Prompt\";s:50:\"Determine user\'s intention with keyword: [Keyword]\";}i:122;a:4:{s:10:\"PromptIcon\";s:4:\"📊\";s:10:\"PromptName\";s:31:\"Webinar for Prospective Clients\";s:14:\"PromptCategory\";s:15:\"marketing-sales\";s:6:\"Prompt\";s:145:\"Create a webinar showcasing [product description] for potential clients, discussing relevant topics and presenting data on features and benefits.\";}i:123;a:4:{s:10:\"PromptIcon\";s:4:\"🌐\";s:10:\"PromptName\";s:24:\"Website Content Creation\";s:14:\"PromptCategory\";s:4:\"blog\";s:6:\"Prompt\";s:168:\"Create content for [product name] website, showcasing [key features] and emphasizing unique customer benefits. Present the product to resonate with the target audience.\";}i:124;a:4:{s:10:\"PromptIcon\";s:4:\"📝\";s:10:\"PromptName\";s:23:\"Well Researched Article\";s:14:\"PromptCategory\";s:4:\"blog\";s:6:\"Prompt\";s:107:\"Write a well-researched, informative article on [topic] with valuable insights and information for readers.\";}i:125;a:4:{s:10:\"PromptIcon\";s:4:\"📝\";s:10:\"PromptName\";s:19:\"Wordy Post Creation\";s:14:\"PromptCategory\";s:4:\"blog\";s:6:\"Prompt\";s:98:\"Compose a [number]-word [topic] post for [social media platform] with an image and call to action.\";}i:126;a:4:{s:10:\"PromptIcon\";s:6:\"✔️\";s:10:\"PromptName\";s:23:\"Create an SEO Checklist\";s:14:\"PromptCategory\";s:3:\"seo\";s:6:\"Prompt\";s:130:\"Can you provide a checklist in table format for coming up with content ideas and writing SEO-friendly content in [my niche] niche?\";}i:127;a:4:{s:10:\"PromptIcon\";s:4:\"🔍\";s:10:\"PromptName\";s:19:\"Brainstorm Keywords\";s:14:\"PromptCategory\";s:3:\"seo\";s:6:\"Prompt\";s:54:\"What are some keywords related to [my niche or topic]?\";}i:128;a:4:{s:10:\"PromptIcon\";s:4:\"🔍\";s:10:\"PromptName\";s:23:\"Find Secondary Keywords\";s:14:\"PromptCategory\";s:3:\"seo\";s:6:\"Prompt\";s:133:\"I am writing a blog post about [primary keyword]. What sub-topics should I include? Rank them from 1 to 100 based on their popularity\";}i:129;a:4:{s:10:\"PromptIcon\";s:4:\"📝\";s:10:\"PromptName\";s:24:\"Monthly Content Calendar\";s:14:\"PromptCategory\";s:4:\"blog\";s:6:\"Prompt\";s:274:\"Help me create a content schedule for my blog to rank for specific long-tail keywords related to my target keyword. Use search intent-based topics and clickbait-style titles. Organize them in a calendar table with each week separated. Target keyword: [insert focus keyword].\";}}','auto'),
(10245,'rank_math_content_ai_outputs','a:1:{i:0;a:2:{s:3:\"key\";s:5:\"Write\";s:6:\"output\";s:155:\"That\'s fantastic! I\'m so glad to hear that you\'re feeling this way. It\'s always great to celebrate the good moments in life. Keep embracing the positivity!\";}}','off'),
(10262,'polylang','a:15:{s:10:\"force_lang\";i:1;s:7:\"domains\";a:0:{}s:12:\"hide_default\";b:1;s:7:\"rewrite\";b:1;s:13:\"redirect_lang\";b:0;s:7:\"browser\";b:0;s:13:\"media_support\";b:1;s:10:\"post_types\";a:0:{}s:10:\"taxonomies\";a:0:{}s:4:\"sync\";a:0:{}s:12:\"default_lang\";s:2:\"vi\";s:9:\"nav_menus\";a:1:{s:11:\"shost-theme\";a:6:{s:7:\"primary\";a:2:{s:2:\"en\";i:16;s:2:\"vi\";i:16;}s:14:\"primary_mobile\";a:2:{s:2:\"en\";i:16;s:2:\"vi\";i:16;}s:6:\"footer\";a:2:{s:2:\"en\";i:16;s:2:\"vi\";i:16;}s:11:\"top_bar_nav\";a:2:{s:2:\"en\";i:16;s:2:\"vi\";i:16;}s:10:\"my_account\";a:2:{s:2:\"en\";i:16;s:2:\"vi\";i:16;}s:8:\"vertical\";a:2:{s:2:\"en\";i:16;s:2:\"vi\";i:16;}}}s:16:\"first_activation\";i:1776384869;s:16:\"previous_version\";s:0:\"\";s:7:\"version\";s:5:\"3.8.2\";}','auto'),
(10263,'pll_language_from_content_available','no','auto'),
(10264,'polylang_wpml_strings','a:0:{}','auto'),
(10265,'pll_language_taxonomies','a:0:{}','auto'),
(10267,'widget_polylang','a:1:{s:12:\"_multiwidget\";i:1;}','auto'),
(10268,'rewrite_rules','a:474:{s:24:\"^wc-auth/v([1]{1})/(.*)?\";s:63:\"index.php?wc-auth-version=$matches[1]&wc-auth-route=$matches[2]\";s:21:\"^wc/file/transient/?$\";s:33:\"index.php?wc-transient-file-name=\";s:24:\"^wc/file/transient/(.+)$\";s:44:\"index.php?wc-transient-file-name=$matches[1]\";s:22:\"^wc-api/v([1-3]{1})/?$\";s:51:\"index.php?wc-api-version=$matches[1]&wc-api-route=/\";s:24:\"^wc-api/v([1-3]{1})(.*)?\";s:61:\"index.php?wc-api-version=$matches[1]&wc-api-route=$matches[2]\";s:19:\"sitemap_index\\.xml$\";s:19:\"index.php?sitemap=1\";s:31:\"([^/]+?)-sitemap([0-9]+)?\\.xml$\";s:51:\"index.php?sitemap=$matches[1]&sitemap_n=$matches[2]\";s:24:\"([a-z]+)?-?sitemap\\.xsl$\";s:25:\"index.php?xsl=$matches[1]\";s:11:\"cua-hang/?$\";s:27:\"index.php?post_type=product\";s:41:\"cua-hang/feed/(feed|rdf|rss|rss2|atom)/?$\";s:44:\"index.php?post_type=product&feed=$matches[1]\";s:36:\"cua-hang/(feed|rdf|rss|rss2|atom)/?$\";s:44:\"index.php?post_type=product&feed=$matches[1]\";s:28:\"cua-hang/page/([0-9]{1,})/?$\";s:45:\"index.php?post_type=product&paged=$matches[1]\";s:11:\"^wp-json/?$\";s:22:\"index.php?rest_route=/\";s:14:\"^wp-json/(.*)?\";s:33:\"index.php?rest_route=/$matches[1]\";s:21:\"^index.php/wp-json/?$\";s:22:\"index.php?rest_route=/\";s:24:\"^index.php/wp-json/(.*)?\";s:33:\"index.php?rest_route=/$matches[1]\";s:17:\"^wp-sitemap\\.xml$\";s:23:\"index.php?sitemap=index\";s:53:\"^(en)/wp-sitemap-([a-z]+?)-([a-z\\d_-]+?)-(\\d+?)\\.xml$\";s:92:\"index.php?lang=$matches[1]&sitemap=$matches[2]&sitemap-subtype=$matches[3]&paged=$matches[4]\";s:48:\"^wp-sitemap-([a-z]+?)-([a-z\\d_-]+?)-(\\d+?)\\.xml$\";s:75:\"index.php?sitemap=$matches[1]&sitemap-subtype=$matches[2]&paged=$matches[3]\";s:39:\"^(en)/wp-sitemap-([a-z]+?)-(\\d+?)\\.xml$\";s:64:\"index.php?lang=$matches[1]&sitemap=$matches[2]&paged=$matches[3]\";s:34:\"^wp-sitemap-([a-z]+?)-(\\d+?)\\.xml$\";s:47:\"index.php?sitemap=$matches[1]&paged=$matches[2]\";s:15:\"^checkout-link$\";s:28:\"index.php?checkout-link=true\";s:22:\"yay-currency-manage/?$\";s:39:\"index.php?post_type=yay-currency-manage\";s:52:\"yay-currency-manage/feed/(feed|rdf|rss|rss2|atom)/?$\";s:56:\"index.php?post_type=yay-currency-manage&feed=$matches[1]\";s:47:\"yay-currency-manage/(feed|rdf|rss|rss2|atom)/?$\";s:56:\"index.php?post_type=yay-currency-manage&feed=$matches[1]\";s:39:\"yay-currency-manage/page/([0-9]{1,})/?$\";s:57:\"index.php?post_type=yay-currency-manage&paged=$matches[1]\";s:21:\"(en)/featured_item/?$\";s:50:\"index.php?lang=$matches[1]&post_type=featured_item\";s:16:\"featured_item/?$\";s:41:\"index.php?lang=vi&post_type=featured_item\";s:51:\"(en)/featured_item/feed/(feed|rdf|rss|rss2|atom)/?$\";s:67:\"index.php?lang=$matches[1]&post_type=featured_item&feed=$matches[2]\";s:46:\"featured_item/feed/(feed|rdf|rss|rss2|atom)/?$\";s:58:\"index.php?lang=vi&post_type=featured_item&feed=$matches[1]\";s:46:\"(en)/featured_item/(feed|rdf|rss|rss2|atom)/?$\";s:67:\"index.php?lang=$matches[1]&post_type=featured_item&feed=$matches[2]\";s:41:\"featured_item/(feed|rdf|rss|rss2|atom)/?$\";s:58:\"index.php?lang=vi&post_type=featured_item&feed=$matches[1]\";s:38:\"(en)/featured_item/page/([0-9]{1,})/?$\";s:68:\"index.php?lang=$matches[1]&post_type=featured_item&paged=$matches[2]\";s:33:\"featured_item/page/([0-9]{1,})/?$\";s:59:\"index.php?lang=vi&post_type=featured_item&paged=$matches[1]\";s:37:\"(en)/blocks/.+?/attachment/([^/]+)/?$\";s:49:\"index.php?lang=$matches[1]&attachment=$matches[2]\";s:32:\"blocks/.+?/attachment/([^/]+)/?$\";s:32:\"index.php?attachment=$matches[1]\";s:47:\"(en)/blocks/.+?/attachment/([^/]+)/trackback/?$\";s:54:\"index.php?lang=$matches[1]&attachment=$matches[2]&tb=1\";s:42:\"blocks/.+?/attachment/([^/]+)/trackback/?$\";s:37:\"index.php?attachment=$matches[1]&tb=1\";s:67:\"(en)/blocks/.+?/attachment/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:66:\"index.php?lang=$matches[1]&attachment=$matches[2]&feed=$matches[3]\";s:62:\"blocks/.+?/attachment/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:62:\"(en)/blocks/.+?/attachment/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:66:\"index.php?lang=$matches[1]&attachment=$matches[2]&feed=$matches[3]\";s:57:\"blocks/.+?/attachment/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:62:\"(en)/blocks/.+?/attachment/([^/]+)/comment-page-([0-9]{1,})/?$\";s:67:\"index.php?lang=$matches[1]&attachment=$matches[2]&cpage=$matches[3]\";s:57:\"blocks/.+?/attachment/([^/]+)/comment-page-([0-9]{1,})/?$\";s:50:\"index.php?attachment=$matches[1]&cpage=$matches[2]\";s:43:\"(en)/blocks/.+?/attachment/([^/]+)/embed/?$\";s:60:\"index.php?lang=$matches[1]&attachment=$matches[2]&embed=true\";s:38:\"blocks/.+?/attachment/([^/]+)/embed/?$\";s:43:\"index.php?attachment=$matches[1]&embed=true\";s:26:\"(en)/blocks/(.+?)/embed/?$\";s:56:\"index.php?lang=$matches[1]&blocks=$matches[2]&embed=true\";s:21:\"blocks/(.+?)/embed/?$\";s:39:\"index.php?blocks=$matches[1]&embed=true\";s:30:\"(en)/blocks/(.+?)/trackback/?$\";s:50:\"index.php?lang=$matches[1]&blocks=$matches[2]&tb=1\";s:25:\"blocks/(.+?)/trackback/?$\";s:33:\"index.php?blocks=$matches[1]&tb=1\";s:38:\"(en)/blocks/(.+?)/page/?([0-9]{1,})/?$\";s:63:\"index.php?lang=$matches[1]&blocks=$matches[2]&paged=$matches[3]\";s:33:\"blocks/(.+?)/page/?([0-9]{1,})/?$\";s:46:\"index.php?blocks=$matches[1]&paged=$matches[2]\";s:45:\"(en)/blocks/(.+?)/comment-page-([0-9]{1,})/?$\";s:63:\"index.php?lang=$matches[1]&blocks=$matches[2]&cpage=$matches[3]\";s:40:\"blocks/(.+?)/comment-page-([0-9]{1,})/?$\";s:46:\"index.php?blocks=$matches[1]&cpage=$matches[2]\";s:46:\"(en)/blocks/(.+?)/wc/file/transient(/(.*))?/?$\";s:75:\"index.php?lang=$matches[1]&blocks=$matches[2]&wc/file/transient=$matches[4]\";s:41:\"blocks/(.+?)/wc/file/transient(/(.*))?/?$\";s:58:\"index.php?blocks=$matches[1]&wc/file/transient=$matches[3]\";s:35:\"(en)/blocks/(.+?)/wc-api(/(.*))?/?$\";s:64:\"index.php?lang=$matches[1]&blocks=$matches[2]&wc-api=$matches[4]\";s:30:\"blocks/(.+?)/wc-api(/(.*))?/?$\";s:47:\"index.php?blocks=$matches[1]&wc-api=$matches[3]\";s:52:\"(en)/blocks/.+?/([^/]+)/wc/file/transient(/(.*))?/?$\";s:79:\"index.php?lang=$matches[1]&attachment=$matches[2]&wc/file/transient=$matches[4]\";s:47:\"blocks/.+?/([^/]+)/wc/file/transient(/(.*))?/?$\";s:62:\"index.php?attachment=$matches[1]&wc/file/transient=$matches[3]\";s:63:\"(en)/blocks/.+?/attachment/([^/]+)/wc/file/transient(/(.*))?/?$\";s:79:\"index.php?lang=$matches[1]&attachment=$matches[2]&wc/file/transient=$matches[4]\";s:58:\"blocks/.+?/attachment/([^/]+)/wc/file/transient(/(.*))?/?$\";s:62:\"index.php?attachment=$matches[1]&wc/file/transient=$matches[3]\";s:41:\"(en)/blocks/.+?/([^/]+)/wc-api(/(.*))?/?$\";s:68:\"index.php?lang=$matches[1]&attachment=$matches[2]&wc-api=$matches[4]\";s:36:\"blocks/.+?/([^/]+)/wc-api(/(.*))?/?$\";s:51:\"index.php?attachment=$matches[1]&wc-api=$matches[3]\";s:52:\"(en)/blocks/.+?/attachment/([^/]+)/wc-api(/(.*))?/?$\";s:68:\"index.php?lang=$matches[1]&attachment=$matches[2]&wc-api=$matches[4]\";s:47:\"blocks/.+?/attachment/([^/]+)/wc-api(/(.*))?/?$\";s:51:\"index.php?attachment=$matches[1]&wc-api=$matches[3]\";s:34:\"(en)/blocks/(.+?)(?:/([0-9]+))?/?$\";s:62:\"index.php?lang=$matches[1]&blocks=$matches[2]&page=$matches[3]\";s:29:\"blocks/(.+?)(?:/([0-9]+))?/?$\";s:45:\"index.php?blocks=$matches[1]&page=$matches[2]\";s:52:\"(en)/category/(.+?)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:69:\"index.php?lang=$matches[1]&category_name=$matches[2]&feed=$matches[3]\";s:47:\"category/(.+?)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:52:\"index.php?category_name=$matches[1]&feed=$matches[2]\";s:47:\"(en)/category/(.+?)/(feed|rdf|rss|rss2|atom)/?$\";s:69:\"index.php?lang=$matches[1]&category_name=$matches[2]&feed=$matches[3]\";s:42:\"category/(.+?)/(feed|rdf|rss|rss2|atom)/?$\";s:52:\"index.php?category_name=$matches[1]&feed=$matches[2]\";s:28:\"(en)/category/(.+?)/embed/?$\";s:63:\"index.php?lang=$matches[1]&category_name=$matches[2]&embed=true\";s:23:\"category/(.+?)/embed/?$\";s:46:\"index.php?category_name=$matches[1]&embed=true\";s:40:\"(en)/category/(.+?)/page/?([0-9]{1,})/?$\";s:70:\"index.php?lang=$matches[1]&category_name=$matches[2]&paged=$matches[3]\";s:35:\"category/(.+?)/page/?([0-9]{1,})/?$\";s:53:\"index.php?category_name=$matches[1]&paged=$matches[2]\";s:48:\"(en)/category/(.+?)/wc/file/transient(/(.*))?/?$\";s:82:\"index.php?lang=$matches[1]&category_name=$matches[2]&wc/file/transient=$matches[4]\";s:43:\"category/(.+?)/wc/file/transient(/(.*))?/?$\";s:65:\"index.php?category_name=$matches[1]&wc/file/transient=$matches[3]\";s:37:\"(en)/category/(.+?)/wc-api(/(.*))?/?$\";s:71:\"index.php?lang=$matches[1]&category_name=$matches[2]&wc-api=$matches[4]\";s:32:\"category/(.+?)/wc-api(/(.*))?/?$\";s:54:\"index.php?category_name=$matches[1]&wc-api=$matches[3]\";s:22:\"(en)/category/(.+?)/?$\";s:52:\"index.php?lang=$matches[1]&category_name=$matches[2]\";s:17:\"category/(.+?)/?$\";s:35:\"index.php?category_name=$matches[1]\";s:49:\"(en)/tag/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:59:\"index.php?lang=$matches[1]&tag=$matches[2]&feed=$matches[3]\";s:44:\"tag/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:42:\"index.php?tag=$matches[1]&feed=$matches[2]\";s:44:\"(en)/tag/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:59:\"index.php?lang=$matches[1]&tag=$matches[2]&feed=$matches[3]\";s:39:\"tag/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:42:\"index.php?tag=$matches[1]&feed=$matches[2]\";s:25:\"(en)/tag/([^/]+)/embed/?$\";s:53:\"index.php?lang=$matches[1]&tag=$matches[2]&embed=true\";s:20:\"tag/([^/]+)/embed/?$\";s:36:\"index.php?tag=$matches[1]&embed=true\";s:37:\"(en)/tag/([^/]+)/page/?([0-9]{1,})/?$\";s:60:\"index.php?lang=$matches[1]&tag=$matches[2]&paged=$matches[3]\";s:32:\"tag/([^/]+)/page/?([0-9]{1,})/?$\";s:43:\"index.php?tag=$matches[1]&paged=$matches[2]\";s:45:\"(en)/tag/([^/]+)/wc/file/transient(/(.*))?/?$\";s:72:\"index.php?lang=$matches[1]&tag=$matches[2]&wc/file/transient=$matches[4]\";s:40:\"tag/([^/]+)/wc/file/transient(/(.*))?/?$\";s:55:\"index.php?tag=$matches[1]&wc/file/transient=$matches[3]\";s:34:\"(en)/tag/([^/]+)/wc-api(/(.*))?/?$\";s:61:\"index.php?lang=$matches[1]&tag=$matches[2]&wc-api=$matches[4]\";s:29:\"tag/([^/]+)/wc-api(/(.*))?/?$\";s:44:\"index.php?tag=$matches[1]&wc-api=$matches[3]\";s:19:\"(en)/tag/([^/]+)/?$\";s:42:\"index.php?lang=$matches[1]&tag=$matches[2]\";s:14:\"tag/([^/]+)/?$\";s:25:\"index.php?tag=$matches[1]\";s:50:\"(en)/type/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:67:\"index.php?lang=$matches[1]&post_format=$matches[2]&feed=$matches[3]\";s:45:\"type/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:58:\"index.php?lang=vi&post_format=$matches[1]&feed=$matches[2]\";s:45:\"(en)/type/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:67:\"index.php?lang=$matches[1]&post_format=$matches[2]&feed=$matches[3]\";s:40:\"type/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:58:\"index.php?lang=vi&post_format=$matches[1]&feed=$matches[2]\";s:26:\"(en)/type/([^/]+)/embed/?$\";s:61:\"index.php?lang=$matches[1]&post_format=$matches[2]&embed=true\";s:21:\"type/([^/]+)/embed/?$\";s:52:\"index.php?lang=vi&post_format=$matches[1]&embed=true\";s:38:\"(en)/type/([^/]+)/page/?([0-9]{1,})/?$\";s:68:\"index.php?lang=$matches[1]&post_format=$matches[2]&paged=$matches[3]\";s:33:\"type/([^/]+)/page/?([0-9]{1,})/?$\";s:59:\"index.php?lang=vi&post_format=$matches[1]&paged=$matches[2]\";s:20:\"(en)/type/([^/]+)/?$\";s:50:\"index.php?lang=$matches[1]&post_format=$matches[2]\";s:15:\"type/([^/]+)/?$\";s:41:\"index.php?lang=vi&post_format=$matches[1]\";s:62:\"(en)/block_categories/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:86:\"index.php?lang=$matches[1]&taxonomy=block_categories&term=$matches[2]&feed=$matches[3]\";s:57:\"block_categories/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:69:\"index.php?taxonomy=block_categories&term=$matches[1]&feed=$matches[2]\";s:57:\"(en)/block_categories/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:86:\"index.php?lang=$matches[1]&taxonomy=block_categories&term=$matches[2]&feed=$matches[3]\";s:52:\"block_categories/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:69:\"index.php?taxonomy=block_categories&term=$matches[1]&feed=$matches[2]\";s:38:\"(en)/block_categories/([^/]+)/embed/?$\";s:80:\"index.php?lang=$matches[1]&taxonomy=block_categories&term=$matches[2]&embed=true\";s:33:\"block_categories/([^/]+)/embed/?$\";s:63:\"index.php?taxonomy=block_categories&term=$matches[1]&embed=true\";s:50:\"(en)/block_categories/([^/]+)/page/?([0-9]{1,})/?$\";s:87:\"index.php?lang=$matches[1]&taxonomy=block_categories&term=$matches[2]&paged=$matches[3]\";s:45:\"block_categories/([^/]+)/page/?([0-9]{1,})/?$\";s:70:\"index.php?taxonomy=block_categories&term=$matches[1]&paged=$matches[2]\";s:32:\"(en)/block_categories/([^/]+)/?$\";s:69:\"index.php?lang=$matches[1]&taxonomy=block_categories&term=$matches[2]\";s:27:\"block_categories/([^/]+)/?$\";s:52:\"index.php?taxonomy=block_categories&term=$matches[1]\";s:50:\"thuong-hieu/(.+?)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:52:\"index.php?product_brand=$matches[1]&feed=$matches[2]\";s:45:\"thuong-hieu/(.+?)/(feed|rdf|rss|rss2|atom)/?$\";s:52:\"index.php?product_brand=$matches[1]&feed=$matches[2]\";s:26:\"thuong-hieu/(.+?)/embed/?$\";s:46:\"index.php?product_brand=$matches[1]&embed=true\";s:38:\"thuong-hieu/(.+?)/page/?([0-9]{1,})/?$\";s:53:\"index.php?product_brand=$matches[1]&paged=$matches[2]\";s:20:\"thuong-hieu/(.+?)/?$\";s:35:\"index.php?product_brand=$matches[1]\";s:56:\"danh-muc-san-pham/(.+?)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:50:\"index.php?product_cat=$matches[1]&feed=$matches[2]\";s:51:\"danh-muc-san-pham/(.+?)/(feed|rdf|rss|rss2|atom)/?$\";s:50:\"index.php?product_cat=$matches[1]&feed=$matches[2]\";s:32:\"danh-muc-san-pham/(.+?)/embed/?$\";s:44:\"index.php?product_cat=$matches[1]&embed=true\";s:44:\"danh-muc-san-pham/(.+?)/page/?([0-9]{1,})/?$\";s:51:\"index.php?product_cat=$matches[1]&paged=$matches[2]\";s:26:\"danh-muc-san-pham/(.+?)/?$\";s:33:\"index.php?product_cat=$matches[1]\";s:57:\"tu-khoa-san-pham/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:50:\"index.php?product_tag=$matches[1]&feed=$matches[2]\";s:52:\"tu-khoa-san-pham/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:50:\"index.php?product_tag=$matches[1]&feed=$matches[2]\";s:33:\"tu-khoa-san-pham/([^/]+)/embed/?$\";s:44:\"index.php?product_tag=$matches[1]&embed=true\";s:45:\"tu-khoa-san-pham/([^/]+)/page/?([0-9]{1,})/?$\";s:51:\"index.php?product_tag=$matches[1]&paged=$matches[2]\";s:27:\"tu-khoa-san-pham/([^/]+)/?$\";s:33:\"index.php?product_tag=$matches[1]\";s:36:\"san-pham/[^/]+/attachment/([^/]+)/?$\";s:32:\"index.php?attachment=$matches[1]\";s:46:\"san-pham/[^/]+/attachment/([^/]+)/trackback/?$\";s:37:\"index.php?attachment=$matches[1]&tb=1\";s:66:\"san-pham/[^/]+/attachment/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:61:\"san-pham/[^/]+/attachment/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:61:\"san-pham/[^/]+/attachment/([^/]+)/comment-page-([0-9]{1,})/?$\";s:50:\"index.php?attachment=$matches[1]&cpage=$matches[2]\";s:42:\"san-pham/[^/]+/attachment/([^/]+)/embed/?$\";s:43:\"index.php?attachment=$matches[1]&embed=true\";s:25:\"san-pham/([^/]+)/embed/?$\";s:40:\"index.php?product=$matches[1]&embed=true\";s:29:\"san-pham/([^/]+)/trackback/?$\";s:34:\"index.php?product=$matches[1]&tb=1\";s:49:\"san-pham/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:46:\"index.php?product=$matches[1]&feed=$matches[2]\";s:44:\"san-pham/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:46:\"index.php?product=$matches[1]&feed=$matches[2]\";s:37:\"san-pham/([^/]+)/page/?([0-9]{1,})/?$\";s:47:\"index.php?product=$matches[1]&paged=$matches[2]\";s:44:\"san-pham/([^/]+)/comment-page-([0-9]{1,})/?$\";s:47:\"index.php?product=$matches[1]&cpage=$matches[2]\";s:45:\"san-pham/([^/]+)/wc/file/transient(/(.*))?/?$\";s:59:\"index.php?product=$matches[1]&wc/file/transient=$matches[3]\";s:34:\"san-pham/([^/]+)/wc-api(/(.*))?/?$\";s:48:\"index.php?product=$matches[1]&wc-api=$matches[3]\";s:51:\"san-pham/[^/]+/([^/]+)/wc/file/transient(/(.*))?/?$\";s:62:\"index.php?attachment=$matches[1]&wc/file/transient=$matches[3]\";s:62:\"san-pham/[^/]+/attachment/([^/]+)/wc/file/transient(/(.*))?/?$\";s:62:\"index.php?attachment=$matches[1]&wc/file/transient=$matches[3]\";s:40:\"san-pham/[^/]+/([^/]+)/wc-api(/(.*))?/?$\";s:51:\"index.php?attachment=$matches[1]&wc-api=$matches[3]\";s:51:\"san-pham/[^/]+/attachment/([^/]+)/wc-api(/(.*))?/?$\";s:51:\"index.php?attachment=$matches[1]&wc-api=$matches[3]\";s:33:\"san-pham/([^/]+)(?:/([0-9]+))?/?$\";s:46:\"index.php?product=$matches[1]&page=$matches[2]\";s:25:\"san-pham/[^/]+/([^/]+)/?$\";s:32:\"index.php?attachment=$matches[1]\";s:35:\"san-pham/[^/]+/([^/]+)/trackback/?$\";s:37:\"index.php?attachment=$matches[1]&tb=1\";s:55:\"san-pham/[^/]+/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:50:\"san-pham/[^/]+/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:50:\"san-pham/[^/]+/([^/]+)/comment-page-([0-9]{1,})/?$\";s:50:\"index.php?attachment=$matches[1]&cpage=$matches[2]\";s:31:\"san-pham/[^/]+/([^/]+)/embed/?$\";s:43:\"index.php?attachment=$matches[1]&embed=true\";s:47:\"yay-currency-manage/[^/]+/attachment/([^/]+)/?$\";s:32:\"index.php?attachment=$matches[1]\";s:57:\"yay-currency-manage/[^/]+/attachment/([^/]+)/trackback/?$\";s:37:\"index.php?attachment=$matches[1]&tb=1\";s:77:\"yay-currency-manage/[^/]+/attachment/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:72:\"yay-currency-manage/[^/]+/attachment/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:72:\"yay-currency-manage/[^/]+/attachment/([^/]+)/comment-page-([0-9]{1,})/?$\";s:50:\"index.php?attachment=$matches[1]&cpage=$matches[2]\";s:53:\"yay-currency-manage/[^/]+/attachment/([^/]+)/embed/?$\";s:43:\"index.php?attachment=$matches[1]&embed=true\";s:36:\"yay-currency-manage/([^/]+)/embed/?$\";s:52:\"index.php?yay-currency-manage=$matches[1]&embed=true\";s:40:\"yay-currency-manage/([^/]+)/trackback/?$\";s:46:\"index.php?yay-currency-manage=$matches[1]&tb=1\";s:60:\"yay-currency-manage/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:58:\"index.php?yay-currency-manage=$matches[1]&feed=$matches[2]\";s:55:\"yay-currency-manage/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:58:\"index.php?yay-currency-manage=$matches[1]&feed=$matches[2]\";s:48:\"yay-currency-manage/([^/]+)/page/?([0-9]{1,})/?$\";s:59:\"index.php?yay-currency-manage=$matches[1]&paged=$matches[2]\";s:55:\"yay-currency-manage/([^/]+)/comment-page-([0-9]{1,})/?$\";s:59:\"index.php?yay-currency-manage=$matches[1]&cpage=$matches[2]\";s:56:\"yay-currency-manage/([^/]+)/wc/file/transient(/(.*))?/?$\";s:71:\"index.php?yay-currency-manage=$matches[1]&wc/file/transient=$matches[3]\";s:45:\"yay-currency-manage/([^/]+)/wc-api(/(.*))?/?$\";s:60:\"index.php?yay-currency-manage=$matches[1]&wc-api=$matches[3]\";s:62:\"yay-currency-manage/[^/]+/([^/]+)/wc/file/transient(/(.*))?/?$\";s:62:\"index.php?attachment=$matches[1]&wc/file/transient=$matches[3]\";s:73:\"yay-currency-manage/[^/]+/attachment/([^/]+)/wc/file/transient(/(.*))?/?$\";s:62:\"index.php?attachment=$matches[1]&wc/file/transient=$matches[3]\";s:51:\"yay-currency-manage/[^/]+/([^/]+)/wc-api(/(.*))?/?$\";s:51:\"index.php?attachment=$matches[1]&wc-api=$matches[3]\";s:62:\"yay-currency-manage/[^/]+/attachment/([^/]+)/wc-api(/(.*))?/?$\";s:51:\"index.php?attachment=$matches[1]&wc-api=$matches[3]\";s:44:\"yay-currency-manage/([^/]+)(?:/([0-9]+))?/?$\";s:58:\"index.php?yay-currency-manage=$matches[1]&page=$matches[2]\";s:36:\"yay-currency-manage/[^/]+/([^/]+)/?$\";s:32:\"index.php?attachment=$matches[1]\";s:46:\"yay-currency-manage/[^/]+/([^/]+)/trackback/?$\";s:37:\"index.php?attachment=$matches[1]&tb=1\";s:66:\"yay-currency-manage/[^/]+/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:61:\"yay-currency-manage/[^/]+/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:61:\"yay-currency-manage/[^/]+/([^/]+)/comment-page-([0-9]{1,})/?$\";s:50:\"index.php?attachment=$matches[1]&cpage=$matches[2]\";s:42:\"yay-currency-manage/[^/]+/([^/]+)/embed/?$\";s:43:\"index.php?attachment=$matches[1]&embed=true\";s:46:\"(en)/featured_item/[^/]+/attachment/([^/]+)/?$\";s:49:\"index.php?lang=$matches[1]&attachment=$matches[2]\";s:41:\"featured_item/[^/]+/attachment/([^/]+)/?$\";s:32:\"index.php?attachment=$matches[1]\";s:56:\"(en)/featured_item/[^/]+/attachment/([^/]+)/trackback/?$\";s:54:\"index.php?lang=$matches[1]&attachment=$matches[2]&tb=1\";s:51:\"featured_item/[^/]+/attachment/([^/]+)/trackback/?$\";s:37:\"index.php?attachment=$matches[1]&tb=1\";s:76:\"(en)/featured_item/[^/]+/attachment/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:66:\"index.php?lang=$matches[1]&attachment=$matches[2]&feed=$matches[3]\";s:71:\"featured_item/[^/]+/attachment/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:71:\"(en)/featured_item/[^/]+/attachment/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:66:\"index.php?lang=$matches[1]&attachment=$matches[2]&feed=$matches[3]\";s:66:\"featured_item/[^/]+/attachment/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:71:\"(en)/featured_item/[^/]+/attachment/([^/]+)/comment-page-([0-9]{1,})/?$\";s:67:\"index.php?lang=$matches[1]&attachment=$matches[2]&cpage=$matches[3]\";s:66:\"featured_item/[^/]+/attachment/([^/]+)/comment-page-([0-9]{1,})/?$\";s:50:\"index.php?attachment=$matches[1]&cpage=$matches[2]\";s:52:\"(en)/featured_item/[^/]+/attachment/([^/]+)/embed/?$\";s:60:\"index.php?lang=$matches[1]&attachment=$matches[2]&embed=true\";s:47:\"featured_item/[^/]+/attachment/([^/]+)/embed/?$\";s:43:\"index.php?attachment=$matches[1]&embed=true\";s:35:\"(en)/featured_item/([^/]+)/embed/?$\";s:63:\"index.php?lang=$matches[1]&featured_item=$matches[2]&embed=true\";s:30:\"featured_item/([^/]+)/embed/?$\";s:46:\"index.php?featured_item=$matches[1]&embed=true\";s:39:\"(en)/featured_item/([^/]+)/trackback/?$\";s:57:\"index.php?lang=$matches[1]&featured_item=$matches[2]&tb=1\";s:34:\"featured_item/([^/]+)/trackback/?$\";s:40:\"index.php?featured_item=$matches[1]&tb=1\";s:59:\"(en)/featured_item/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:69:\"index.php?lang=$matches[1]&featured_item=$matches[2]&feed=$matches[3]\";s:54:\"featured_item/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:52:\"index.php?featured_item=$matches[1]&feed=$matches[2]\";s:54:\"(en)/featured_item/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:69:\"index.php?lang=$matches[1]&featured_item=$matches[2]&feed=$matches[3]\";s:49:\"featured_item/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:52:\"index.php?featured_item=$matches[1]&feed=$matches[2]\";s:47:\"(en)/featured_item/([^/]+)/page/?([0-9]{1,})/?$\";s:70:\"index.php?lang=$matches[1]&featured_item=$matches[2]&paged=$matches[3]\";s:42:\"featured_item/([^/]+)/page/?([0-9]{1,})/?$\";s:53:\"index.php?featured_item=$matches[1]&paged=$matches[2]\";s:54:\"(en)/featured_item/([^/]+)/comment-page-([0-9]{1,})/?$\";s:70:\"index.php?lang=$matches[1]&featured_item=$matches[2]&cpage=$matches[3]\";s:49:\"featured_item/([^/]+)/comment-page-([0-9]{1,})/?$\";s:53:\"index.php?featured_item=$matches[1]&cpage=$matches[2]\";s:55:\"(en)/featured_item/([^/]+)/wc/file/transient(/(.*))?/?$\";s:82:\"index.php?lang=$matches[1]&featured_item=$matches[2]&wc/file/transient=$matches[4]\";s:50:\"featured_item/([^/]+)/wc/file/transient(/(.*))?/?$\";s:65:\"index.php?featured_item=$matches[1]&wc/file/transient=$matches[3]\";s:44:\"(en)/featured_item/([^/]+)/wc-api(/(.*))?/?$\";s:71:\"index.php?lang=$matches[1]&featured_item=$matches[2]&wc-api=$matches[4]\";s:39:\"featured_item/([^/]+)/wc-api(/(.*))?/?$\";s:54:\"index.php?featured_item=$matches[1]&wc-api=$matches[3]\";s:61:\"(en)/featured_item/[^/]+/([^/]+)/wc/file/transient(/(.*))?/?$\";s:79:\"index.php?lang=$matches[1]&attachment=$matches[2]&wc/file/transient=$matches[4]\";s:56:\"featured_item/[^/]+/([^/]+)/wc/file/transient(/(.*))?/?$\";s:62:\"index.php?attachment=$matches[1]&wc/file/transient=$matches[3]\";s:72:\"(en)/featured_item/[^/]+/attachment/([^/]+)/wc/file/transient(/(.*))?/?$\";s:79:\"index.php?lang=$matches[1]&attachment=$matches[2]&wc/file/transient=$matches[4]\";s:67:\"featured_item/[^/]+/attachment/([^/]+)/wc/file/transient(/(.*))?/?$\";s:62:\"index.php?attachment=$matches[1]&wc/file/transient=$matches[3]\";s:50:\"(en)/featured_item/[^/]+/([^/]+)/wc-api(/(.*))?/?$\";s:68:\"index.php?lang=$matches[1]&attachment=$matches[2]&wc-api=$matches[4]\";s:45:\"featured_item/[^/]+/([^/]+)/wc-api(/(.*))?/?$\";s:51:\"index.php?attachment=$matches[1]&wc-api=$matches[3]\";s:61:\"(en)/featured_item/[^/]+/attachment/([^/]+)/wc-api(/(.*))?/?$\";s:68:\"index.php?lang=$matches[1]&attachment=$matches[2]&wc-api=$matches[4]\";s:56:\"featured_item/[^/]+/attachment/([^/]+)/wc-api(/(.*))?/?$\";s:51:\"index.php?attachment=$matches[1]&wc-api=$matches[3]\";s:43:\"(en)/featured_item/([^/]+)(?:/([0-9]+))?/?$\";s:69:\"index.php?lang=$matches[1]&featured_item=$matches[2]&page=$matches[3]\";s:38:\"featured_item/([^/]+)(?:/([0-9]+))?/?$\";s:52:\"index.php?featured_item=$matches[1]&page=$matches[2]\";s:35:\"(en)/featured_item/[^/]+/([^/]+)/?$\";s:49:\"index.php?lang=$matches[1]&attachment=$matches[2]\";s:30:\"featured_item/[^/]+/([^/]+)/?$\";s:32:\"index.php?attachment=$matches[1]\";s:45:\"(en)/featured_item/[^/]+/([^/]+)/trackback/?$\";s:54:\"index.php?lang=$matches[1]&attachment=$matches[2]&tb=1\";s:40:\"featured_item/[^/]+/([^/]+)/trackback/?$\";s:37:\"index.php?attachment=$matches[1]&tb=1\";s:65:\"(en)/featured_item/[^/]+/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:66:\"index.php?lang=$matches[1]&attachment=$matches[2]&feed=$matches[3]\";s:60:\"featured_item/[^/]+/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:60:\"(en)/featured_item/[^/]+/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:66:\"index.php?lang=$matches[1]&attachment=$matches[2]&feed=$matches[3]\";s:55:\"featured_item/[^/]+/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:60:\"(en)/featured_item/[^/]+/([^/]+)/comment-page-([0-9]{1,})/?$\";s:67:\"index.php?lang=$matches[1]&attachment=$matches[2]&cpage=$matches[3]\";s:55:\"featured_item/[^/]+/([^/]+)/comment-page-([0-9]{1,})/?$\";s:50:\"index.php?attachment=$matches[1]&cpage=$matches[2]\";s:41:\"(en)/featured_item/[^/]+/([^/]+)/embed/?$\";s:60:\"index.php?lang=$matches[1]&attachment=$matches[2]&embed=true\";s:36:\"featured_item/[^/]+/([^/]+)/embed/?$\";s:43:\"index.php?attachment=$matches[1]&embed=true\";s:68:\"(en)/featured_item_category/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:78:\"index.php?lang=$matches[1]&featured_item_category=$matches[2]&feed=$matches[3]\";s:63:\"featured_item_category/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:61:\"index.php?featured_item_category=$matches[1]&feed=$matches[2]\";s:63:\"(en)/featured_item_category/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:78:\"index.php?lang=$matches[1]&featured_item_category=$matches[2]&feed=$matches[3]\";s:58:\"featured_item_category/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:61:\"index.php?featured_item_category=$matches[1]&feed=$matches[2]\";s:44:\"(en)/featured_item_category/([^/]+)/embed/?$\";s:72:\"index.php?lang=$matches[1]&featured_item_category=$matches[2]&embed=true\";s:39:\"featured_item_category/([^/]+)/embed/?$\";s:55:\"index.php?featured_item_category=$matches[1]&embed=true\";s:56:\"(en)/featured_item_category/([^/]+)/page/?([0-9]{1,})/?$\";s:79:\"index.php?lang=$matches[1]&featured_item_category=$matches[2]&paged=$matches[3]\";s:51:\"featured_item_category/([^/]+)/page/?([0-9]{1,})/?$\";s:62:\"index.php?featured_item_category=$matches[1]&paged=$matches[2]\";s:38:\"(en)/featured_item_category/([^/]+)/?$\";s:61:\"index.php?lang=$matches[1]&featured_item_category=$matches[2]\";s:33:\"featured_item_category/([^/]+)/?$\";s:44:\"index.php?featured_item_category=$matches[1]\";s:58:\"featured_item_tag/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:56:\"index.php?featured_item_tag=$matches[1]&feed=$matches[2]\";s:53:\"featured_item_tag/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:56:\"index.php?featured_item_tag=$matches[1]&feed=$matches[2]\";s:34:\"featured_item_tag/([^/]+)/embed/?$\";s:50:\"index.php?featured_item_tag=$matches[1]&embed=true\";s:46:\"featured_item_tag/([^/]+)/page/?([0-9]{1,})/?$\";s:57:\"index.php?featured_item_tag=$matches[1]&paged=$matches[2]\";s:28:\"featured_item_tag/([^/]+)/?$\";s:39:\"index.php?featured_item_tag=$matches[1]\";s:12:\"robots\\.txt$\";s:18:\"index.php?robots=1\";s:13:\"favicon\\.ico$\";s:19:\"index.php?favicon=1\";s:12:\"sitemap\\.xml\";s:23:\"index.php?sitemap=index\";s:48:\".*wp-(atom|rdf|rss|rss2|feed|commentsrss2)\\.php$\";s:18:\"index.php?feed=old\";s:20:\".*wp-app\\.php(/.*)?$\";s:19:\"index.php?error=403\";s:18:\".*wp-register.php$\";s:23:\"index.php?register=true\";s:9:\"random/?$\";s:18:\"index.php?random=1\";s:24:\"random/author/([^/]+)/?$\";s:42:\"index.php?author_name=$matches[1]&random=1\";s:24:\"random/category/(.+?)/?$\";s:44:\"index.php?category_name=$matches[1]&random=1\";s:21:\"random/tag/([^/]+)/?$\";s:34:\"index.php?tag=$matches[1]&random=1\";s:22:\"random/type/([^/]+)/?$\";s:42:\"index.php?post_format=$matches[1]&random=1\";s:27:\"random/thuong-hieu/(.+?)/?$\";s:44:\"index.php?product_brand=$matches[1]&random=1\";s:33:\"random/danh-muc-san-pham/(.+?)/?$\";s:42:\"index.php?product_cat=$matches[1]&random=1\";s:34:\"random/tu-khoa-san-pham/([^/]+)/?$\";s:42:\"index.php?product_tag=$matches[1]&random=1\";s:40:\"random/featured_item_category/([^/]+)/?$\";s:53:\"index.php?featured_item_category=$matches[1]&random=1\";s:35:\"random/featured_item_tag/([^/]+)/?$\";s:48:\"index.php?featured_item_tag=$matches[1]&random=1\";s:18:\"random/cua-hang/?$\";s:36:\"index.php?post_type=product&random=1\";s:28:\"(en)/random/featured_item/?$\";s:59:\"index.php?lang=$matches[1]&post_type=featured_item&random=1\";s:23:\"random/featured_item/?$\";s:50:\"index.php?lang=vi&post_type=featured_item&random=1\";s:37:\"(en)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:44:\"index.php?lang=$matches[1]&&feed=$matches[2]\";s:32:\"feed/(feed|rdf|rss|rss2|atom)/?$\";s:35:\"index.php?lang=vi&&feed=$matches[1]\";s:32:\"(en)/(feed|rdf|rss|rss2|atom)/?$\";s:44:\"index.php?lang=$matches[1]&&feed=$matches[2]\";s:27:\"(feed|rdf|rss|rss2|atom)/?$\";s:35:\"index.php?lang=vi&&feed=$matches[1]\";s:13:\"(en)/embed/?$\";s:38:\"index.php?lang=$matches[1]&&embed=true\";s:8:\"embed/?$\";s:29:\"index.php?lang=vi&&embed=true\";s:25:\"(en)/page/?([0-9]{1,})/?$\";s:45:\"index.php?lang=$matches[1]&&paged=$matches[2]\";s:20:\"page/?([0-9]{1,})/?$\";s:36:\"index.php?lang=vi&&paged=$matches[1]\";s:32:\"(en)/comment-page-([0-9]{1,})/?$\";s:56:\"index.php?lang=$matches[1]&&page_id=11&cpage=$matches[2]\";s:27:\"comment-page-([0-9]{1,})/?$\";s:47:\"index.php?lang=vi&&page_id=11&cpage=$matches[1]\";s:33:\"(en)/wc/file/transient(/(.*))?/?$\";s:57:\"index.php?lang=$matches[1]&&wc/file/transient=$matches[3]\";s:28:\"wc/file/transient(/(.*))?/?$\";s:48:\"index.php?lang=vi&&wc/file/transient=$matches[2]\";s:22:\"(en)/wc-api(/(.*))?/?$\";s:46:\"index.php?lang=$matches[1]&&wc-api=$matches[3]\";s:17:\"wc-api(/(.*))?/?$\";s:37:\"index.php?lang=vi&&wc-api=$matches[2]\";s:7:\"(en)/?$\";s:26:\"index.php?lang=$matches[1]\";s:46:\"(en)/comments/feed/(feed|rdf|rss|rss2|atom)/?$\";s:59:\"index.php?lang=$matches[1]&&feed=$matches[2]&withcomments=1\";s:41:\"comments/feed/(feed|rdf|rss|rss2|atom)/?$\";s:50:\"index.php?lang=vi&&feed=$matches[1]&withcomments=1\";s:41:\"(en)/comments/(feed|rdf|rss|rss2|atom)/?$\";s:59:\"index.php?lang=$matches[1]&&feed=$matches[2]&withcomments=1\";s:36:\"comments/(feed|rdf|rss|rss2|atom)/?$\";s:50:\"index.php?lang=vi&&feed=$matches[1]&withcomments=1\";s:22:\"(en)/comments/embed/?$\";s:38:\"index.php?lang=$matches[1]&&embed=true\";s:17:\"comments/embed/?$\";s:29:\"index.php?lang=vi&&embed=true\";s:42:\"(en)/comments/wc/file/transient(/(.*))?/?$\";s:57:\"index.php?lang=$matches[1]&&wc/file/transient=$matches[3]\";s:37:\"comments/wc/file/transient(/(.*))?/?$\";s:48:\"index.php?lang=vi&&wc/file/transient=$matches[2]\";s:31:\"(en)/comments/wc-api(/(.*))?/?$\";s:46:\"index.php?lang=$matches[1]&&wc-api=$matches[3]\";s:26:\"comments/wc-api(/(.*))?/?$\";s:37:\"index.php?lang=vi&&wc-api=$matches[2]\";s:49:\"(en)/search/(.+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:57:\"index.php?lang=$matches[1]&s=$matches[2]&feed=$matches[3]\";s:44:\"search/(.+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:48:\"index.php?lang=vi&s=$matches[1]&feed=$matches[2]\";s:44:\"(en)/search/(.+)/(feed|rdf|rss|rss2|atom)/?$\";s:57:\"index.php?lang=$matches[1]&s=$matches[2]&feed=$matches[3]\";s:39:\"search/(.+)/(feed|rdf|rss|rss2|atom)/?$\";s:48:\"index.php?lang=vi&s=$matches[1]&feed=$matches[2]\";s:25:\"(en)/search/(.+)/embed/?$\";s:51:\"index.php?lang=$matches[1]&s=$matches[2]&embed=true\";s:20:\"search/(.+)/embed/?$\";s:42:\"index.php?lang=vi&s=$matches[1]&embed=true\";s:37:\"(en)/search/(.+)/page/?([0-9]{1,})/?$\";s:58:\"index.php?lang=$matches[1]&s=$matches[2]&paged=$matches[3]\";s:32:\"search/(.+)/page/?([0-9]{1,})/?$\";s:49:\"index.php?lang=vi&s=$matches[1]&paged=$matches[2]\";s:45:\"(en)/search/(.+)/wc/file/transient(/(.*))?/?$\";s:70:\"index.php?lang=$matches[1]&s=$matches[2]&wc/file/transient=$matches[4]\";s:40:\"search/(.+)/wc/file/transient(/(.*))?/?$\";s:61:\"index.php?lang=vi&s=$matches[1]&wc/file/transient=$matches[3]\";s:34:\"(en)/search/(.+)/wc-api(/(.*))?/?$\";s:59:\"index.php?lang=$matches[1]&s=$matches[2]&wc-api=$matches[4]\";s:29:\"search/(.+)/wc-api(/(.*))?/?$\";s:50:\"index.php?lang=vi&s=$matches[1]&wc-api=$matches[3]\";s:19:\"(en)/search/(.+)/?$\";s:40:\"index.php?lang=$matches[1]&s=$matches[2]\";s:14:\"search/(.+)/?$\";s:31:\"index.php?lang=vi&s=$matches[1]\";s:52:\"(en)/author/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:67:\"index.php?lang=$matches[1]&author_name=$matches[2]&feed=$matches[3]\";s:47:\"author/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:58:\"index.php?lang=vi&author_name=$matches[1]&feed=$matches[2]\";s:47:\"(en)/author/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:67:\"index.php?lang=$matches[1]&author_name=$matches[2]&feed=$matches[3]\";s:42:\"author/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:58:\"index.php?lang=vi&author_name=$matches[1]&feed=$matches[2]\";s:28:\"(en)/author/([^/]+)/embed/?$\";s:61:\"index.php?lang=$matches[1]&author_name=$matches[2]&embed=true\";s:23:\"author/([^/]+)/embed/?$\";s:52:\"index.php?lang=vi&author_name=$matches[1]&embed=true\";s:40:\"(en)/author/([^/]+)/page/?([0-9]{1,})/?$\";s:68:\"index.php?lang=$matches[1]&author_name=$matches[2]&paged=$matches[3]\";s:35:\"author/([^/]+)/page/?([0-9]{1,})/?$\";s:59:\"index.php?lang=vi&author_name=$matches[1]&paged=$matches[2]\";s:48:\"(en)/author/([^/]+)/wc/file/transient(/(.*))?/?$\";s:80:\"index.php?lang=$matches[1]&author_name=$matches[2]&wc/file/transient=$matches[4]\";s:43:\"author/([^/]+)/wc/file/transient(/(.*))?/?$\";s:71:\"index.php?lang=vi&author_name=$matches[1]&wc/file/transient=$matches[3]\";s:37:\"(en)/author/([^/]+)/wc-api(/(.*))?/?$\";s:69:\"index.php?lang=$matches[1]&author_name=$matches[2]&wc-api=$matches[4]\";s:32:\"author/([^/]+)/wc-api(/(.*))?/?$\";s:60:\"index.php?lang=vi&author_name=$matches[1]&wc-api=$matches[3]\";s:22:\"(en)/author/([^/]+)/?$\";s:50:\"index.php?lang=$matches[1]&author_name=$matches[2]\";s:17:\"author/([^/]+)/?$\";s:41:\"index.php?lang=vi&author_name=$matches[1]\";s:74:\"(en)/([0-9]{4})/([0-9]{1,2})/([0-9]{1,2})/feed/(feed|rdf|rss|rss2|atom)/?$\";s:97:\"index.php?lang=$matches[1]&year=$matches[2]&monthnum=$matches[3]&day=$matches[4]&feed=$matches[5]\";s:69:\"([0-9]{4})/([0-9]{1,2})/([0-9]{1,2})/feed/(feed|rdf|rss|rss2|atom)/?$\";s:88:\"index.php?lang=vi&year=$matches[1]&monthnum=$matches[2]&day=$matches[3]&feed=$matches[4]\";s:69:\"(en)/([0-9]{4})/([0-9]{1,2})/([0-9]{1,2})/(feed|rdf|rss|rss2|atom)/?$\";s:97:\"index.php?lang=$matches[1]&year=$matches[2]&monthnum=$matches[3]&day=$matches[4]&feed=$matches[5]\";s:64:\"([0-9]{4})/([0-9]{1,2})/([0-9]{1,2})/(feed|rdf|rss|rss2|atom)/?$\";s:88:\"index.php?lang=vi&year=$matches[1]&monthnum=$matches[2]&day=$matches[3]&feed=$matches[4]\";s:50:\"(en)/([0-9]{4})/([0-9]{1,2})/([0-9]{1,2})/embed/?$\";s:91:\"index.php?lang=$matches[1]&year=$matches[2]&monthnum=$matches[3]&day=$matches[4]&embed=true\";s:45:\"([0-9]{4})/([0-9]{1,2})/([0-9]{1,2})/embed/?$\";s:82:\"index.php?lang=vi&year=$matches[1]&monthnum=$matches[2]&day=$matches[3]&embed=true\";s:62:\"(en)/([0-9]{4})/([0-9]{1,2})/([0-9]{1,2})/page/?([0-9]{1,})/?$\";s:98:\"index.php?lang=$matches[1]&year=$matches[2]&monthnum=$matches[3]&day=$matches[4]&paged=$matches[5]\";s:57:\"([0-9]{4})/([0-9]{1,2})/([0-9]{1,2})/page/?([0-9]{1,})/?$\";s:89:\"index.php?lang=vi&year=$matches[1]&monthnum=$matches[2]&day=$matches[3]&paged=$matches[4]\";s:70:\"(en)/([0-9]{4})/([0-9]{1,2})/([0-9]{1,2})/wc/file/transient(/(.*))?/?$\";s:110:\"index.php?lang=$matches[1]&year=$matches[2]&monthnum=$matches[3]&day=$matches[4]&wc/file/transient=$matches[6]\";s:65:\"([0-9]{4})/([0-9]{1,2})/([0-9]{1,2})/wc/file/transient(/(.*))?/?$\";s:101:\"index.php?lang=vi&year=$matches[1]&monthnum=$matches[2]&day=$matches[3]&wc/file/transient=$matches[5]\";s:59:\"(en)/([0-9]{4})/([0-9]{1,2})/([0-9]{1,2})/wc-api(/(.*))?/?$\";s:99:\"index.php?lang=$matches[1]&year=$matches[2]&monthnum=$matches[3]&day=$matches[4]&wc-api=$matches[6]\";s:54:\"([0-9]{4})/([0-9]{1,2})/([0-9]{1,2})/wc-api(/(.*))?/?$\";s:90:\"index.php?lang=vi&year=$matches[1]&monthnum=$matches[2]&day=$matches[3]&wc-api=$matches[5]\";s:44:\"(en)/([0-9]{4})/([0-9]{1,2})/([0-9]{1,2})/?$\";s:80:\"index.php?lang=$matches[1]&year=$matches[2]&monthnum=$matches[3]&day=$matches[4]\";s:39:\"([0-9]{4})/([0-9]{1,2})/([0-9]{1,2})/?$\";s:71:\"index.php?lang=vi&year=$matches[1]&monthnum=$matches[2]&day=$matches[3]\";s:61:\"(en)/([0-9]{4})/([0-9]{1,2})/feed/(feed|rdf|rss|rss2|atom)/?$\";s:81:\"index.php?lang=$matches[1]&year=$matches[2]&monthnum=$matches[3]&feed=$matches[4]\";s:56:\"([0-9]{4})/([0-9]{1,2})/feed/(feed|rdf|rss|rss2|atom)/?$\";s:72:\"index.php?lang=vi&year=$matches[1]&monthnum=$matches[2]&feed=$matches[3]\";s:56:\"(en)/([0-9]{4})/([0-9]{1,2})/(feed|rdf|rss|rss2|atom)/?$\";s:81:\"index.php?lang=$matches[1]&year=$matches[2]&monthnum=$matches[3]&feed=$matches[4]\";s:51:\"([0-9]{4})/([0-9]{1,2})/(feed|rdf|rss|rss2|atom)/?$\";s:72:\"index.php?lang=vi&year=$matches[1]&monthnum=$matches[2]&feed=$matches[3]\";s:37:\"(en)/([0-9]{4})/([0-9]{1,2})/embed/?$\";s:75:\"index.php?lang=$matches[1]&year=$matches[2]&monthnum=$matches[3]&embed=true\";s:32:\"([0-9]{4})/([0-9]{1,2})/embed/?$\";s:66:\"index.php?lang=vi&year=$matches[1]&monthnum=$matches[2]&embed=true\";s:49:\"(en)/([0-9]{4})/([0-9]{1,2})/page/?([0-9]{1,})/?$\";s:82:\"index.php?lang=$matches[1]&year=$matches[2]&monthnum=$matches[3]&paged=$matches[4]\";s:44:\"([0-9]{4})/([0-9]{1,2})/page/?([0-9]{1,})/?$\";s:73:\"index.php?lang=vi&year=$matches[1]&monthnum=$matches[2]&paged=$matches[3]\";s:57:\"(en)/([0-9]{4})/([0-9]{1,2})/wc/file/transient(/(.*))?/?$\";s:94:\"index.php?lang=$matches[1]&year=$matches[2]&monthnum=$matches[3]&wc/file/transient=$matches[5]\";s:52:\"([0-9]{4})/([0-9]{1,2})/wc/file/transient(/(.*))?/?$\";s:85:\"index.php?lang=vi&year=$matches[1]&monthnum=$matches[2]&wc/file/transient=$matches[4]\";s:46:\"(en)/([0-9]{4})/([0-9]{1,2})/wc-api(/(.*))?/?$\";s:83:\"index.php?lang=$matches[1]&year=$matches[2]&monthnum=$matches[3]&wc-api=$matches[5]\";s:41:\"([0-9]{4})/([0-9]{1,2})/wc-api(/(.*))?/?$\";s:74:\"index.php?lang=vi&year=$matches[1]&monthnum=$matches[2]&wc-api=$matches[4]\";s:31:\"(en)/([0-9]{4})/([0-9]{1,2})/?$\";s:64:\"index.php?lang=$matches[1]&year=$matches[2]&monthnum=$matches[3]\";s:26:\"([0-9]{4})/([0-9]{1,2})/?$\";s:55:\"index.php?lang=vi&year=$matches[1]&monthnum=$matches[2]\";s:48:\"(en)/([0-9]{4})/feed/(feed|rdf|rss|rss2|atom)/?$\";s:60:\"index.php?lang=$matches[1]&year=$matches[2]&feed=$matches[3]\";s:43:\"([0-9]{4})/feed/(feed|rdf|rss|rss2|atom)/?$\";s:51:\"index.php?lang=vi&year=$matches[1]&feed=$matches[2]\";s:43:\"(en)/([0-9]{4})/(feed|rdf|rss|rss2|atom)/?$\";s:60:\"index.php?lang=$matches[1]&year=$matches[2]&feed=$matches[3]\";s:38:\"([0-9]{4})/(feed|rdf|rss|rss2|atom)/?$\";s:51:\"index.php?lang=vi&year=$matches[1]&feed=$matches[2]\";s:24:\"(en)/([0-9]{4})/embed/?$\";s:54:\"index.php?lang=$matches[1]&year=$matches[2]&embed=true\";s:19:\"([0-9]{4})/embed/?$\";s:45:\"index.php?lang=vi&year=$matches[1]&embed=true\";s:36:\"(en)/([0-9]{4})/page/?([0-9]{1,})/?$\";s:61:\"index.php?lang=$matches[1]&year=$matches[2]&paged=$matches[3]\";s:31:\"([0-9]{4})/page/?([0-9]{1,})/?$\";s:52:\"index.php?lang=vi&year=$matches[1]&paged=$matches[2]\";s:44:\"(en)/([0-9]{4})/wc/file/transient(/(.*))?/?$\";s:73:\"index.php?lang=$matches[1]&year=$matches[2]&wc/file/transient=$matches[4]\";s:39:\"([0-9]{4})/wc/file/transient(/(.*))?/?$\";s:64:\"index.php?lang=vi&year=$matches[1]&wc/file/transient=$matches[3]\";s:33:\"(en)/([0-9]{4})/wc-api(/(.*))?/?$\";s:62:\"index.php?lang=$matches[1]&year=$matches[2]&wc-api=$matches[4]\";s:28:\"([0-9]{4})/wc-api(/(.*))?/?$\";s:53:\"index.php?lang=vi&year=$matches[1]&wc-api=$matches[3]\";s:18:\"(en)/([0-9]{4})/?$\";s:43:\"index.php?lang=$matches[1]&year=$matches[2]\";s:13:\"([0-9]{4})/?$\";s:34:\"index.php?lang=vi&year=$matches[1]\";s:32:\"(en)/.?.+?/attachment/([^/]+)/?$\";s:49:\"index.php?lang=$matches[1]&attachment=$matches[2]\";s:27:\".?.+?/attachment/([^/]+)/?$\";s:32:\"index.php?attachment=$matches[1]\";s:42:\"(en)/.?.+?/attachment/([^/]+)/trackback/?$\";s:54:\"index.php?lang=$matches[1]&attachment=$matches[2]&tb=1\";s:37:\".?.+?/attachment/([^/]+)/trackback/?$\";s:37:\"index.php?attachment=$matches[1]&tb=1\";s:62:\"(en)/.?.+?/attachment/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:66:\"index.php?lang=$matches[1]&attachment=$matches[2]&feed=$matches[3]\";s:57:\".?.+?/attachment/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:57:\"(en)/.?.+?/attachment/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:66:\"index.php?lang=$matches[1]&attachment=$matches[2]&feed=$matches[3]\";s:52:\".?.+?/attachment/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:57:\"(en)/.?.+?/attachment/([^/]+)/comment-page-([0-9]{1,})/?$\";s:67:\"index.php?lang=$matches[1]&attachment=$matches[2]&cpage=$matches[3]\";s:52:\".?.+?/attachment/([^/]+)/comment-page-([0-9]{1,})/?$\";s:50:\"index.php?attachment=$matches[1]&cpage=$matches[2]\";s:38:\"(en)/.?.+?/attachment/([^/]+)/embed/?$\";s:60:\"index.php?lang=$matches[1]&attachment=$matches[2]&embed=true\";s:33:\".?.+?/attachment/([^/]+)/embed/?$\";s:43:\"index.php?attachment=$matches[1]&embed=true\";s:21:\"(en)/(.?.+?)/embed/?$\";s:58:\"index.php?lang=$matches[1]&pagename=$matches[2]&embed=true\";s:16:\"(.?.+?)/embed/?$\";s:41:\"index.php?pagename=$matches[1]&embed=true\";s:25:\"(en)/(.?.+?)/trackback/?$\";s:52:\"index.php?lang=$matches[1]&pagename=$matches[2]&tb=1\";s:20:\"(.?.+?)/trackback/?$\";s:35:\"index.php?pagename=$matches[1]&tb=1\";s:45:\"(en)/(.?.+?)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:64:\"index.php?lang=$matches[1]&pagename=$matches[2]&feed=$matches[3]\";s:40:\"(.?.+?)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:47:\"index.php?pagename=$matches[1]&feed=$matches[2]\";s:40:\"(en)/(.?.+?)/(feed|rdf|rss|rss2|atom)/?$\";s:64:\"index.php?lang=$matches[1]&pagename=$matches[2]&feed=$matches[3]\";s:35:\"(.?.+?)/(feed|rdf|rss|rss2|atom)/?$\";s:47:\"index.php?pagename=$matches[1]&feed=$matches[2]\";s:33:\"(en)/(.?.+?)/page/?([0-9]{1,})/?$\";s:65:\"index.php?lang=$matches[1]&pagename=$matches[2]&paged=$matches[3]\";s:28:\"(.?.+?)/page/?([0-9]{1,})/?$\";s:48:\"index.php?pagename=$matches[1]&paged=$matches[2]\";s:40:\"(en)/(.?.+?)/comment-page-([0-9]{1,})/?$\";s:65:\"index.php?lang=$matches[1]&pagename=$matches[2]&cpage=$matches[3]\";s:35:\"(.?.+?)/comment-page-([0-9]{1,})/?$\";s:48:\"index.php?pagename=$matches[1]&cpage=$matches[2]\";s:41:\"(en)/(.?.+?)/wc/file/transient(/(.*))?/?$\";s:77:\"index.php?lang=$matches[1]&pagename=$matches[2]&wc/file/transient=$matches[4]\";s:36:\"(.?.+?)/wc/file/transient(/(.*))?/?$\";s:60:\"index.php?pagename=$matches[1]&wc/file/transient=$matches[3]\";s:30:\"(en)/(.?.+?)/wc-api(/(.*))?/?$\";s:66:\"index.php?lang=$matches[1]&pagename=$matches[2]&wc-api=$matches[4]\";s:25:\"(.?.+?)/wc-api(/(.*))?/?$\";s:49:\"index.php?pagename=$matches[1]&wc-api=$matches[3]\";s:33:\"(en)/(.?.+?)/order-pay(/(.*))?/?$\";s:69:\"index.php?lang=$matches[1]&pagename=$matches[2]&order-pay=$matches[4]\";s:28:\"(.?.+?)/order-pay(/(.*))?/?$\";s:52:\"index.php?pagename=$matches[1]&order-pay=$matches[3]\";s:38:\"(en)/(.?.+?)/order-received(/(.*))?/?$\";s:74:\"index.php?lang=$matches[1]&pagename=$matches[2]&order-received=$matches[4]\";s:33:\"(.?.+?)/order-received(/(.*))?/?$\";s:57:\"index.php?pagename=$matches[1]&order-received=$matches[3]\";s:30:\"(en)/(.?.+?)/orders(/(.*))?/?$\";s:66:\"index.php?lang=$matches[1]&pagename=$matches[2]&orders=$matches[4]\";s:25:\"(.?.+?)/orders(/(.*))?/?$\";s:49:\"index.php?pagename=$matches[1]&orders=$matches[3]\";s:34:\"(en)/(.?.+?)/view-order(/(.*))?/?$\";s:70:\"index.php?lang=$matches[1]&pagename=$matches[2]&view-order=$matches[4]\";s:29:\"(.?.+?)/view-order(/(.*))?/?$\";s:53:\"index.php?pagename=$matches[1]&view-order=$matches[3]\";s:33:\"(en)/(.?.+?)/downloads(/(.*))?/?$\";s:69:\"index.php?lang=$matches[1]&pagename=$matches[2]&downloads=$matches[4]\";s:28:\"(.?.+?)/downloads(/(.*))?/?$\";s:52:\"index.php?pagename=$matches[1]&downloads=$matches[3]\";s:36:\"(en)/(.?.+?)/edit-account(/(.*))?/?$\";s:72:\"index.php?lang=$matches[1]&pagename=$matches[2]&edit-account=$matches[4]\";s:31:\"(.?.+?)/edit-account(/(.*))?/?$\";s:55:\"index.php?pagename=$matches[1]&edit-account=$matches[3]\";s:36:\"(en)/(.?.+?)/edit-address(/(.*))?/?$\";s:72:\"index.php?lang=$matches[1]&pagename=$matches[2]&edit-address=$matches[4]\";s:31:\"(.?.+?)/edit-address(/(.*))?/?$\";s:55:\"index.php?pagename=$matches[1]&edit-address=$matches[3]\";s:39:\"(en)/(.?.+?)/payment-methods(/(.*))?/?$\";s:75:\"index.php?lang=$matches[1]&pagename=$matches[2]&payment-methods=$matches[4]\";s:34:\"(.?.+?)/payment-methods(/(.*))?/?$\";s:58:\"index.php?pagename=$matches[1]&payment-methods=$matches[3]\";s:37:\"(en)/(.?.+?)/lost-password(/(.*))?/?$\";s:73:\"index.php?lang=$matches[1]&pagename=$matches[2]&lost-password=$matches[4]\";s:32:\"(.?.+?)/lost-password(/(.*))?/?$\";s:56:\"index.php?pagename=$matches[1]&lost-password=$matches[3]\";s:39:\"(en)/(.?.+?)/customer-logout(/(.*))?/?$\";s:75:\"index.php?lang=$matches[1]&pagename=$matches[2]&customer-logout=$matches[4]\";s:34:\"(.?.+?)/customer-logout(/(.*))?/?$\";s:58:\"index.php?pagename=$matches[1]&customer-logout=$matches[3]\";s:42:\"(en)/(.?.+?)/add-payment-method(/(.*))?/?$\";s:78:\"index.php?lang=$matches[1]&pagename=$matches[2]&add-payment-method=$matches[4]\";s:37:\"(.?.+?)/add-payment-method(/(.*))?/?$\";s:61:\"index.php?pagename=$matches[1]&add-payment-method=$matches[3]\";s:45:\"(en)/(.?.+?)/delete-payment-method(/(.*))?/?$\";s:81:\"index.php?lang=$matches[1]&pagename=$matches[2]&delete-payment-method=$matches[4]\";s:40:\"(.?.+?)/delete-payment-method(/(.*))?/?$\";s:64:\"index.php?pagename=$matches[1]&delete-payment-method=$matches[3]\";s:50:\"(en)/(.?.+?)/set-default-payment-method(/(.*))?/?$\";s:86:\"index.php?lang=$matches[1]&pagename=$matches[2]&set-default-payment-method=$matches[4]\";s:45:\"(.?.+?)/set-default-payment-method(/(.*))?/?$\";s:69:\"index.php?pagename=$matches[1]&set-default-payment-method=$matches[3]\";s:47:\"(en)/.?.+?/([^/]+)/wc/file/transient(/(.*))?/?$\";s:79:\"index.php?lang=$matches[1]&attachment=$matches[2]&wc/file/transient=$matches[4]\";s:42:\".?.+?/([^/]+)/wc/file/transient(/(.*))?/?$\";s:62:\"index.php?attachment=$matches[1]&wc/file/transient=$matches[3]\";s:58:\"(en)/.?.+?/attachment/([^/]+)/wc/file/transient(/(.*))?/?$\";s:79:\"index.php?lang=$matches[1]&attachment=$matches[2]&wc/file/transient=$matches[4]\";s:53:\".?.+?/attachment/([^/]+)/wc/file/transient(/(.*))?/?$\";s:62:\"index.php?attachment=$matches[1]&wc/file/transient=$matches[3]\";s:36:\"(en)/.?.+?/([^/]+)/wc-api(/(.*))?/?$\";s:68:\"index.php?lang=$matches[1]&attachment=$matches[2]&wc-api=$matches[4]\";s:31:\".?.+?/([^/]+)/wc-api(/(.*))?/?$\";s:51:\"index.php?attachment=$matches[1]&wc-api=$matches[3]\";s:47:\"(en)/.?.+?/attachment/([^/]+)/wc-api(/(.*))?/?$\";s:68:\"index.php?lang=$matches[1]&attachment=$matches[2]&wc-api=$matches[4]\";s:42:\".?.+?/attachment/([^/]+)/wc-api(/(.*))?/?$\";s:51:\"index.php?attachment=$matches[1]&wc-api=$matches[3]\";s:29:\"(en)/(.?.+?)(?:/([0-9]+))?/?$\";s:64:\"index.php?lang=$matches[1]&pagename=$matches[2]&page=$matches[3]\";s:24:\"(.?.+?)(?:/([0-9]+))?/?$\";s:47:\"index.php?pagename=$matches[1]&page=$matches[2]\";s:32:\"(en)/[^/]+/attachment/([^/]+)/?$\";s:49:\"index.php?lang=$matches[1]&attachment=$matches[2]\";s:27:\"[^/]+/attachment/([^/]+)/?$\";s:32:\"index.php?attachment=$matches[1]\";s:42:\"(en)/[^/]+/attachment/([^/]+)/trackback/?$\";s:54:\"index.php?lang=$matches[1]&attachment=$matches[2]&tb=1\";s:37:\"[^/]+/attachment/([^/]+)/trackback/?$\";s:37:\"index.php?attachment=$matches[1]&tb=1\";s:62:\"(en)/[^/]+/attachment/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:66:\"index.php?lang=$matches[1]&attachment=$matches[2]&feed=$matches[3]\";s:57:\"[^/]+/attachment/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:57:\"(en)/[^/]+/attachment/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:66:\"index.php?lang=$matches[1]&attachment=$matches[2]&feed=$matches[3]\";s:52:\"[^/]+/attachment/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:57:\"(en)/[^/]+/attachment/([^/]+)/comment-page-([0-9]{1,})/?$\";s:67:\"index.php?lang=$matches[1]&attachment=$matches[2]&cpage=$matches[3]\";s:52:\"[^/]+/attachment/([^/]+)/comment-page-([0-9]{1,})/?$\";s:50:\"index.php?attachment=$matches[1]&cpage=$matches[2]\";s:38:\"(en)/[^/]+/attachment/([^/]+)/embed/?$\";s:60:\"index.php?lang=$matches[1]&attachment=$matches[2]&embed=true\";s:33:\"[^/]+/attachment/([^/]+)/embed/?$\";s:43:\"index.php?attachment=$matches[1]&embed=true\";s:21:\"(en)/([^/]+)/embed/?$\";s:54:\"index.php?lang=$matches[1]&name=$matches[2]&embed=true\";s:16:\"([^/]+)/embed/?$\";s:37:\"index.php?name=$matches[1]&embed=true\";s:25:\"(en)/([^/]+)/trackback/?$\";s:48:\"index.php?lang=$matches[1]&name=$matches[2]&tb=1\";s:20:\"([^/]+)/trackback/?$\";s:31:\"index.php?name=$matches[1]&tb=1\";s:45:\"(en)/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:60:\"index.php?lang=$matches[1]&name=$matches[2]&feed=$matches[3]\";s:40:\"([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:43:\"index.php?name=$matches[1]&feed=$matches[2]\";s:40:\"(en)/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:60:\"index.php?lang=$matches[1]&name=$matches[2]&feed=$matches[3]\";s:35:\"([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:43:\"index.php?name=$matches[1]&feed=$matches[2]\";s:33:\"(en)/([^/]+)/page/?([0-9]{1,})/?$\";s:61:\"index.php?lang=$matches[1]&name=$matches[2]&paged=$matches[3]\";s:28:\"([^/]+)/page/?([0-9]{1,})/?$\";s:44:\"index.php?name=$matches[1]&paged=$matches[2]\";s:40:\"(en)/([^/]+)/comment-page-([0-9]{1,})/?$\";s:61:\"index.php?lang=$matches[1]&name=$matches[2]&cpage=$matches[3]\";s:35:\"([^/]+)/comment-page-([0-9]{1,})/?$\";s:44:\"index.php?name=$matches[1]&cpage=$matches[2]\";s:41:\"(en)/([^/]+)/wc/file/transient(/(.*))?/?$\";s:73:\"index.php?lang=$matches[1]&name=$matches[2]&wc/file/transient=$matches[4]\";s:36:\"([^/]+)/wc/file/transient(/(.*))?/?$\";s:56:\"index.php?name=$matches[1]&wc/file/transient=$matches[3]\";s:30:\"(en)/([^/]+)/wc-api(/(.*))?/?$\";s:62:\"index.php?lang=$matches[1]&name=$matches[2]&wc-api=$matches[4]\";s:25:\"([^/]+)/wc-api(/(.*))?/?$\";s:45:\"index.php?name=$matches[1]&wc-api=$matches[3]\";s:47:\"(en)/[^/]+/([^/]+)/wc/file/transient(/(.*))?/?$\";s:79:\"index.php?lang=$matches[1]&attachment=$matches[2]&wc/file/transient=$matches[4]\";s:42:\"[^/]+/([^/]+)/wc/file/transient(/(.*))?/?$\";s:62:\"index.php?attachment=$matches[1]&wc/file/transient=$matches[3]\";s:58:\"(en)/[^/]+/attachment/([^/]+)/wc/file/transient(/(.*))?/?$\";s:79:\"index.php?lang=$matches[1]&attachment=$matches[2]&wc/file/transient=$matches[4]\";s:53:\"[^/]+/attachment/([^/]+)/wc/file/transient(/(.*))?/?$\";s:62:\"index.php?attachment=$matches[1]&wc/file/transient=$matches[3]\";s:36:\"(en)/[^/]+/([^/]+)/wc-api(/(.*))?/?$\";s:68:\"index.php?lang=$matches[1]&attachment=$matches[2]&wc-api=$matches[4]\";s:31:\"[^/]+/([^/]+)/wc-api(/(.*))?/?$\";s:51:\"index.php?attachment=$matches[1]&wc-api=$matches[3]\";s:47:\"(en)/[^/]+/attachment/([^/]+)/wc-api(/(.*))?/?$\";s:68:\"index.php?lang=$matches[1]&attachment=$matches[2]&wc-api=$matches[4]\";s:42:\"[^/]+/attachment/([^/]+)/wc-api(/(.*))?/?$\";s:51:\"index.php?attachment=$matches[1]&wc-api=$matches[3]\";s:29:\"(en)/([^/]+)(?:/([0-9]+))?/?$\";s:60:\"index.php?lang=$matches[1]&name=$matches[2]&page=$matches[3]\";s:24:\"([^/]+)(?:/([0-9]+))?/?$\";s:43:\"index.php?name=$matches[1]&page=$matches[2]\";s:21:\"(en)/[^/]+/([^/]+)/?$\";s:49:\"index.php?lang=$matches[1]&attachment=$matches[2]\";s:16:\"[^/]+/([^/]+)/?$\";s:32:\"index.php?attachment=$matches[1]\";s:31:\"(en)/[^/]+/([^/]+)/trackback/?$\";s:54:\"index.php?lang=$matches[1]&attachment=$matches[2]&tb=1\";s:26:\"[^/]+/([^/]+)/trackback/?$\";s:37:\"index.php?attachment=$matches[1]&tb=1\";s:51:\"(en)/[^/]+/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:66:\"index.php?lang=$matches[1]&attachment=$matches[2]&feed=$matches[3]\";s:46:\"[^/]+/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:46:\"(en)/[^/]+/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:66:\"index.php?lang=$matches[1]&attachment=$matches[2]&feed=$matches[3]\";s:41:\"[^/]+/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:46:\"(en)/[^/]+/([^/]+)/comment-page-([0-9]{1,})/?$\";s:67:\"index.php?lang=$matches[1]&attachment=$matches[2]&cpage=$matches[3]\";s:41:\"[^/]+/([^/]+)/comment-page-([0-9]{1,})/?$\";s:50:\"index.php?attachment=$matches[1]&cpage=$matches[2]\";s:27:\"(en)/[^/]+/([^/]+)/embed/?$\";s:60:\"index.php?lang=$matches[1]&attachment=$matches[2]&embed=true\";s:22:\"[^/]+/([^/]+)/embed/?$\";s:43:\"index.php?attachment=$matches[1]&embed=true\";}','auto'),
(10272,'category_children','a:0:{}','auto'),
(10274,'rank_math_indexnow_log','a:29:{i:0;a:5:{s:3:\"url\";s:40:\"http://localhost:8080/trang-chu-english/\";s:6:\"status\";i:202;s:17:\"manual_submission\";b:0;s:7:\"message\";s:2:\"OK\";s:4:\"time\";i:1776384934;}i:1;a:5:{s:3:\"url\";s:49:\"http://localhost:8080/en/chinh-sach-doi-tra-hang/\";s:6:\"status\";i:200;s:17:\"manual_submission\";b:0;s:7:\"message\";s:2:\"OK\";s:4:\"time\";i:1776385005;}i:2;a:5:{s:3:\"url\";s:30:\"http://localhost:8080/en/shop/\";s:6:\"status\";i:200;s:17:\"manual_submission\";b:0;s:7:\"message\";s:2:\"OK\";s:4:\"time\";i:1776385061;}i:3;a:5:{s:3:\"url\";s:37:\"http://localhost:8080/refund_returns/\";s:6:\"status\";i:200;s:17:\"manual_submission\";b:0;s:7:\"message\";s:2:\"OK\";s:4:\"time\";i:1776385108;}i:4;a:5:{s:3:\"url\";s:30:\"http://localhost:8080/en/shop/\";s:6:\"status\";i:200;s:17:\"manual_submission\";b:0;s:7:\"message\";s:2:\"OK\";s:4:\"time\";i:1776385134;}i:5;a:5:{s:3:\"url\";s:30:\"http://localhost:8080/en/shop/\";s:6:\"status\";i:200;s:17:\"manual_submission\";b:0;s:7:\"message\";s:2:\"OK\";s:4:\"time\";i:1776385177;}i:6;a:5:{s:3:\"url\";s:37:\"http://localhost:8080/refund_returns/\";s:6:\"status\";i:200;s:17:\"manual_submission\";b:0;s:7:\"message\";s:2:\"OK\";s:4:\"time\";i:1776385253;}i:7;a:5:{s:3:\"url\";s:49:\"http://localhost:8080/en/chinh-sach-doi-tra-hang/\";s:6:\"status\";i:200;s:17:\"manual_submission\";b:0;s:7:\"message\";s:2:\"OK\";s:4:\"time\";i:1776385283;}i:8;a:5:{s:3:\"url\";s:31:\"http://localhost:8080/cua-hang/\";s:6:\"status\";i:200;s:17:\"manual_submission\";b:0;s:7:\"message\";s:2:\"OK\";s:4:\"time\";i:1776385312;}i:9;a:5:{s:3:\"url\";s:31:\"http://localhost:8080/cua-hang/\";s:6:\"status\";i:200;s:17:\"manual_submission\";b:0;s:7:\"message\";s:2:\"OK\";s:4:\"time\";i:1776385351;}i:10;a:5:{s:3:\"url\";s:22:\"http://localhost:8080/\";s:6:\"status\";i:200;s:17:\"manual_submission\";b:0;s:7:\"message\";s:2:\"OK\";s:4:\"time\";i:1776385403;}i:11;a:5:{s:3:\"url\";s:33:\"http://localhost:8080/en/account/\";s:6:\"status\";i:200;s:17:\"manual_submission\";b:0;s:7:\"message\";s:2:\"OK\";s:4:\"time\";i:1776385479;}i:12;a:5:{s:3:\"url\";s:30:\"http://localhost:8080/en/shop/\";s:6:\"status\";i:200;s:17:\"manual_submission\";b:0;s:7:\"message\";s:2:\"OK\";s:4:\"time\";i:1776385519;}i:13;a:5:{s:3:\"url\";s:39:\"http://localhost:8080/en/shopping-cart/\";s:6:\"status\";i:200;s:17:\"manual_submission\";b:0;s:7:\"message\";s:2:\"OK\";s:4:\"time\";i:1776385592;}i:14;a:5:{s:3:\"url\";s:38:\"http://localhost:8080/en/introduction/\";s:6:\"status\";i:200;s:17:\"manual_submission\";b:0;s:7:\"message\";s:2:\"OK\";s:4:\"time\";i:1776385657;}i:15;a:5:{s:3:\"url\";s:33:\"http://localhost:8080/en/contact/\";s:6:\"status\";i:200;s:17:\"manual_submission\";b:0;s:7:\"message\";s:2:\"OK\";s:4:\"time\";i:1776385741;}i:16;a:5:{s:3:\"url\";s:33:\"http://localhost:8080/en/payment/\";s:6:\"status\";i:200;s:17:\"manual_submission\";b:0;s:7:\"message\";s:2:\"OK\";s:4:\"time\";i:1776385777;}i:17;a:5:{s:3:\"url\";s:33:\"http://localhost:8080/en/account/\";s:6:\"status\";i:200;s:17:\"manual_submission\";b:0;s:7:\"message\";s:2:\"OK\";s:4:\"time\";i:1776386211;}i:18;a:5:{s:3:\"url\";s:33:\"http://localhost:8080/en/contact/\";s:6:\"status\";i:200;s:17:\"manual_submission\";b:0;s:7:\"message\";s:2:\"OK\";s:4:\"time\";i:1776386217;}i:19;a:5:{s:3:\"url\";s:30:\"http://localhost:8080/en/shop/\";s:6:\"status\";i:200;s:17:\"manual_submission\";b:0;s:7:\"message\";s:2:\"OK\";s:4:\"time\";i:1776386222;}i:20;a:5:{s:3:\"url\";s:38:\"http://localhost:8080/en/introduction/\";s:6:\"status\";i:200;s:17:\"manual_submission\";b:0;s:7:\"message\";s:2:\"OK\";s:4:\"time\";i:1776386228;}i:21;a:5:{s:3:\"url\";s:33:\"http://localhost:8080/en/payment/\";s:6:\"status\";i:200;s:17:\"manual_submission\";b:0;s:7:\"message\";s:2:\"OK\";s:4:\"time\";i:1776386234;}i:22;a:5:{s:3:\"url\";s:49:\"http://localhost:8080/en/chinh-sach-doi-tra-hang/\";s:6:\"status\";i:200;s:17:\"manual_submission\";b:0;s:7:\"message\";s:2:\"OK\";s:4:\"time\";i:1776386239;}i:23;a:5:{s:3:\"url\";s:39:\"http://localhost:8080/en/shopping-cart/\";s:6:\"status\";i:200;s:17:\"manual_submission\";b:0;s:7:\"message\";s:2:\"OK\";s:4:\"time\";i:1776386244;}i:24;a:5:{s:3:\"url\";s:43:\"http://localhost:8080/en/trang-chu-english/\";s:6:\"status\";i:200;s:17:\"manual_submission\";b:0;s:7:\"message\";s:2:\"OK\";s:4:\"time\";i:1776386250;}i:25;a:5:{s:3:\"url\";s:22:\"http://localhost:8080/\";s:6:\"status\";i:200;s:17:\"manual_submission\";b:0;s:7:\"message\";s:2:\"OK\";s:4:\"time\";i:1776386306;}i:26;a:5:{s:3:\"url\";s:22:\"http://localhost:8080/\";s:6:\"status\";i:200;s:17:\"manual_submission\";b:0;s:7:\"message\";s:2:\"OK\";s:4:\"time\";i:1776386442;}i:27;a:5:{s:3:\"url\";s:26:\"http://localhost:8080/map/\";s:6:\"status\";i:200;s:17:\"manual_submission\";b:0;s:7:\"message\";s:2:\"OK\";s:4:\"time\";i:1776387178;}i:28;a:5:{s:3:\"url\";s:26:\"http://localhost:8080/map/\";s:6:\"status\";i:200;s:17:\"manual_submission\";b:0;s:7:\"message\";s:2:\"OK\";s:4:\"time\";i:1776387472;}}','off'),
(10278,'pll_dismissed_notices','a:1:{i:0;s:6:\"wizard\";}','auto'),
(10281,'rank_math_content_ai_viewed','1','off'),
(10339,'woocommerce_payments_provider_state_snapshots','a:0:{}','off'),
(10340,'woocommerce_bacs_settings','a:11:{s:7:\"enabled\";s:3:\"yes\";s:5:\"title\";s:42:\"Chuyển khoản ngân hàng trực tiếp\";s:11:\"description\";s:292:\"Thực hiện thanh toán trực tiếp vào tài khoản ngân hàng của chúng tôi. Vui lòng sử dụng ID Đơn hàng của bạn làm tham chiếu thanh toán. Đơn hàng của bạn sẽ không được vận chuyển cho đến khi tiền đã vào tài khoản của chúng tôi.\";s:12:\"instructions\";s:0:\"\";s:15:\"account_details\";s:0:\"\";s:12:\"account_name\";s:0:\"\";s:14:\"account_number\";s:0:\"\";s:9:\"sort_code\";s:0:\"\";s:9:\"bank_name\";s:0:\"\";s:4:\"iban\";s:0:\"\";s:3:\"bic\";s:0:\"\";}','on'),
(10341,'woocommerce_cheque_settings','a:4:{s:7:\"enabled\";s:3:\"yes\";s:5:\"title\";s:22:\"Kiểm tra thanh toán\";s:11:\"description\";s:187:\"Vui lòng gửi séc đến Tên cửa hàng, Đường phố của cửa hàng, Thị trấn của cửa hàng, Tiểu bang / Quận của cửa hàng, Mã bưu chính của cửa hàng.\";s:12:\"instructions\";s:0:\"\";}','on'),
(10342,'woocommerce_cod_settings','a:6:{s:7:\"enabled\";s:3:\"yes\";s:5:\"title\";s:28:\"Thanh toán khi nhận hàng\";s:11:\"description\";s:34:\"Trả tiền mặt khi giao hàng.\";s:12:\"instructions\";s:34:\"Trả tiền mặt khi giao hàng.\";s:18:\"enable_for_methods\";a:1:{i:0;s:13:\"free_shipping\";}s:18:\"enable_for_virtual\";s:3:\"yes\";}','on'),
(10372,'woocs_first_activation','1','auto'),
(10373,'woocs_drop_down_view','ddslick','auto'),
(10374,'woocs_currencies_aggregator','yahoo','auto'),
(10375,'woocs_aggregator_key','','auto'),
(10376,'woocs_welcome_currency','VND','auto'),
(10377,'woocs_is_multiple_allowed','1','auto'),
(10378,'woocs_is_fixed_enabled','0','auto'),
(10379,'woocs_is_fixed_shipping','0','auto'),
(10380,'woocs_is_fixed_coupon','0','auto'),
(10381,'woocs_is_fixed_user_role','0','auto'),
(10382,'woocs_force_pay_bygeoip_rules','0','auto'),
(10383,'woocs_is_geoip_manipulation','0','auto'),
(10384,'woocs_collect_statistic','0','auto'),
(10385,'woocs_show_top_button','0','auto'),
(10386,'woocs_activate_page_list','','auto'),
(10387,'woocs_activate_page_list_reverse','0','auto'),
(10388,'woocs_show_flags','1','auto'),
(10389,'woocs_special_ajax_mode','0','auto'),
(10390,'woocs_show_money_signs','1','auto'),
(10391,'woocs_customer_signs','','auto'),
(10392,'woocs_customer_price_format','','auto'),
(10393,'woocs_currencies_rate_auto_update','min1','auto'),
(10394,'woocs_rate_auto_update_email','1','auto'),
(10395,'woocs_storage','transient','auto'),
(10396,'woocs_geo_rules','','auto'),
(10397,'woocs_payments_rule_enabled','0','auto'),
(10398,'woocs_payment_control','0','auto'),
(10399,'woocs_payments_rules','','auto'),
(10400,'woocs_disable_reset_currency_bots','0','auto'),
(10401,'woocs_schema_in_current_currency','0','auto'),
(10402,'woocs_hide_cents','1','auto'),
(10403,'woocs_hide_on_front','1','auto'),
(10404,'woocs_rate_plus','1','auto'),
(10405,'woocs_decimals','a:0:{}','auto'),
(10406,'woocs_separators','a:0:{}','auto'),
(10407,'woocs_price_info','0','auto'),
(10408,'woocs_no_cents','','auto'),
(10409,'woocs_restrike_on_checkout_page','0','auto'),
(10410,'woocs_shop_is_cached','0','auto'),
(10411,'woocs_shop_is_cached_preloader','0','auto'),
(10412,'woocs_show_approximate_amount','0','auto'),
(10413,'woocs_show_approximate_price','1','auto'),
(10414,'woocs_is_auto_switcher','0','auto'),
(10415,'woocs_auto_switcher_skin','classic_blocks','auto'),
(10416,'woocs_auto_switcher_side','left','auto'),
(10417,'woocs_auto_switcher_top_margin','100px','auto'),
(10418,'woocs_auto_switcher_color','#222222','auto'),
(10419,'woocs_auto_switcher_hover_color','#3b5998','auto'),
(10420,'woocs_auto_switcher_basic_field','__CODE__ __SIGN__','auto'),
(10421,'woocs_auto_switcher_additional_field','__DESCR__','auto'),
(10422,'woocs_auto_switcher_show_page','','auto'),
(10423,'woocs_auto_switcher_hide_page','','auto'),
(10424,'woocs_auto_switcher_mobile_show','0','auto'),
(10425,'woocs_storage_server','localhost','auto'),
(10426,'woocs_storage_port','11211','auto'),
(10427,'woocs_geoip_profiles_data','a:1:{s:22:\"woocs_profile_def_p777\";a:2:{s:4:\"name\";s:12:\"EU countries\";s:4:\"data\";a:27:{i:0;s:2:\"AT\";i:1;s:2:\"BE\";i:2;s:2:\"BG\";i:3;s:2:\"CY\";i:4;s:2:\"CZ\";i:5;s:2:\"DE\";i:6;s:2:\"DK\";i:7;s:2:\"EE\";i:8;s:2:\"ES\";i:9;s:2:\"FI\";i:10;s:2:\"FR\";i:11;s:2:\"GR\";i:12;s:2:\"HR\";i:13;s:2:\"HU\";i:14;s:2:\"IE\";i:15;s:2:\"IT\";i:16;s:2:\"LT\";i:17;s:2:\"LU\";i:18;s:2:\"LV\";i:19;s:2:\"MT\";i:20;s:2:\"NL\";i:21;s:2:\"PO\";i:22;s:2:\"PT\";i:23;s:2:\"RO\";i:24;s:2:\"SE\";i:25;s:2:\"SI\";i:26;s:2:\"SK\";}}}','auto'),
(10431,'widget_woocs_selector','a:1:{s:12:\"_multiwidget\";i:1;}','auto'),
(10432,'widget_woocs_rates','a:1:{s:12:\"_multiwidget\";i:1;}','auto'),
(10433,'widget_woocs_converter','a:1:{s:12:\"_multiwidget\";i:1;}','auto'),
(10434,'woocs_version','1.4.6','auto'),
(10435,'woocs_alert','a:2:{s:23:\"woocommerce_bulk_editor\";s:0:\"\";s:20:\"woot_products_tables\";s:0:\"\";}','off'),
(10436,'woocs_woo_version','10.7.0','auto'),
(10437,'woocs_later_rate_alert','1776560467','auto'),
(10439,'woocommerce_admin_dismissed_try_email_improvements_modal','yes','auto'),
(10440,'woocommerce_task_list_tracked_completed_tasks','a:4:{i:0;s:8:\"products\";i:1;s:8:\"payments\";i:2;s:17:\"launch-your-store\";i:3;s:15:\"customize-store\";}','auto'),
(10447,'woocs_rate_floor','a:2:{s:3:\"USD\";s:0:\"\";s:3:\"VND\";s:0:\"\";}','off'),
(10448,'woocs_rate_ceiling','a:2:{s:3:\"USD\";s:0:\"\";s:3:\"VND\";s:0:\"\";}','off'),
(10449,'woocs','a:2:{s:3:\"USD\";a:12:{s:4:\"name\";s:3:\"USD\";s:4:\"rate\";d:3.8008362025721E-5;s:6:\"symbol\";s:5:\"&#36;\";s:8:\"position\";s:5:\"right\";s:9:\"is_etalon\";i:1;s:10:\"hide_cents\";i:0;s:13:\"hide_on_front\";i:0;s:9:\"rate_plus\";s:0:\"\";s:8:\"decimals\";i:2;s:10:\"separators\";s:1:\"1\";s:11:\"description\";s:56:\"change the rate and this description to the right values\";s:4:\"flag\";s:86:\"http://localhost:8080/wp-content/plugins/woocommerce-currency-switcher/img/no_flag.png\";}s:3:\"VND\";a:12:{s:4:\"name\";s:3:\"VND\";s:4:\"rate\";d:26310;s:6:\"symbol\";s:7:\"&#8363;\";s:8:\"position\";s:10:\"left_space\";s:9:\"is_etalon\";i:0;s:10:\"hide_cents\";i:0;s:13:\"hide_on_front\";i:0;s:9:\"rate_plus\";s:0:\"\";s:8:\"decimals\";i:2;s:10:\"separators\";s:1:\"1\";s:11:\"description\";s:0:\"\";s:4:\"flag\";s:86:\"http://localhost:8080/wp-content/plugins/woocommerce-currency-switcher/img/no_flag.png\";}}','auto'),
(10450,'woocs_rates_wpcron','a:1:{s:25:\"woocs_update_rates_wpcron\";a:3:{s:10:\"start_time\";i:1776389940;s:4:\"next\";i:1776390000;s:10:\"recurrence\";i:60;}}','auto'),
(10458,'woocommerce_admin_customize_store_completed','yes','auto'),
(10478,'yay_currency_orders_synced_to_base','yes','auto'),
(10481,'widget_yay_currency_widget','a:1:{s:12:\"_multiwidget\";i:1;}','auto'),
(10500,'yay_currency_checkout_different_currency','0','auto'),
(10501,'yay_currency_show_single_product_page','1','auto'),
(10502,'yay_currency_switcher_position_on_single_product_page','after_description','auto'),
(10503,'yay_currency_show_flag_in_switcher','1','auto'),
(10504,'yay_currency_show_currency_name_in_switcher','1','auto'),
(10505,'yay_currency_show_currency_symbol_in_switcher','1','auto'),
(10506,'yay_currency_show_currency_code_in_switcher','1','auto'),
(10507,'yay_currency_switcher_size','medium','auto'),
(10508,'yay_currency_currency_unit_type','symbol','auto'),
(10509,'isShowRecommendations','1','auto'),
(10515,'yay_currency_show_flag_in_menu_item','1','auto'),
(10516,'yay_currency_show_currency_name_in_menu_item','1','auto'),
(10517,'yay_currency_show_currency_symbol_in_menu_item','1','auto'),
(10518,'yay_currency_show_currency_code_in_menu_item','1','auto'),
(10519,'yay_currency_menu_item_size','small','auto'),
(10553,'action_scheduler_migration_status','complete','auto'),
(10559,'wp_statistics_is_fresh','1','auto'),
(10560,'wp_statistics_installation_time','1776390093','auto'),
(10561,'wp_statistics_db','a:3:{s:5:\"check\";b:0;s:8:\"migrated\";b:1;s:7:\"version\";s:7:\"14.16.6\";}','auto'),
(10562,'wp_statistics_jobs','a:6:{s:34:\"visitor_columns_migrator_initiated\";b:1;s:28:\"word_count_process_initiated\";b:1;s:30:\"update_geoip_process_initiated\";b:1;s:39:\"update_source_channel_process_initiated\";b:1;s:39:\"summary_totals_data_migration_initiated\";b:1;s:17:\"licenses_migrated\";b:1;}','auto'),
(10563,'wp_statistics','a:39:{s:9:\"robotlist\";s:0:\"\";s:23:\"query_params_allow_list\";s:77:\"ref\nsource\nutm_source\nutm_medium\nutm_campaign\nutm_content\nutm_term\nutm_id\ns\np\";s:13:\"anonymize_ips\";b:1;s:8:\"hash_ips\";b:1;s:5:\"geoip\";b:1;s:5:\"pages\";b:1;s:8:\"menu_bar\";b:1;s:11:\"coefficient\";i:1;s:10:\"email_list\";s:17:\"admin@example.com\";s:16:\"use_cache_plugin\";b:1;s:11:\"time_report\";s:1:\"0\";s:11:\"send_report\";s:4:\"mail\";s:18:\"geoip_license_type\";s:10:\"js-deliver\";s:17:\"geoip_license_key\";s:0:\"\";s:29:\"geoip_dbip_license_key_option\";s:0:\"\";s:14:\"content_report\";s:0:\"\";s:25:\"email_free_content_header\";s:0:\"\";s:25:\"email_free_content_footer\";s:0:\"\";s:12:\"update_geoip\";b:1;s:13:\"privacy_audit\";b:1;s:8:\"store_ua\";b:0;s:18:\"anonymous_tracking\";b:0;s:12:\"do_not_track\";b:0;s:21:\"exclude_administrator\";b:1;s:8:\"map_type\";s:6:\"jqvmap\";s:9:\"ip_method\";s:10:\"sequential\";s:17:\"exclude_loginpage\";b:1;s:12:\"exclude_404s\";b:0;s:13:\"exclude_feeds\";b:1;s:21:\"schedule_dbmaint_days\";s:3:\"180\";s:22:\"charts_previous_period\";b:1;s:17:\"attribution_model\";s:11:\"first-touch\";s:31:\"geoip_location_detection_method\";s:7:\"maxmind\";s:24:\"delete_data_on_uninstall\";b:0;s:20:\"share_anonymous_data\";b:0;s:21:\"display_notifications\";b:1;s:20:\"word_count_analytics\";b:1;s:29:\"show_privacy_issues_in_report\";b:0;s:13:\"last_geoip_dl\";i:1776390171;}','auto'),
(10564,'wp_statistics_plugin_version','14.16.6','auto'),
(10566,'widget_wp_statistics_widget','a:1:{s:12:\"_multiwidget\";i:1;}','auto'),
(10567,'wp_statistics_privacy_status','a:1:{s:12:\"visitors_log\";s:15:\"action_required\";}','auto'),
(10573,'wp_statistics_notifications','a:3:{s:4:\"data\";a:7:{i:0;a:14:{s:2:\"id\";i:23;s:5:\"title\";s:29:\"New Add-on: Marketing is Here\";s:4:\"icon\";s:14:\"\"\\ud83c\\udfaf\"\";s:11:\"description\";s:166:\"\"<p>Track campaigns, connect to Google Search Console, and set custom goals, now included in your Premium plan. Install the new Marketing add-on for free today.<\\/p>\"\";s:14:\"primary_button\";a:2:{s:5:\"title\";s:11:\"Install Now\";s:3:\"url\";s:50:\"{baseUrl}/wp-admin/admin.php?page=wps_plugins_page\";}s:16:\"secondary_button\";a:2:{s:5:\"title\";s:10:\"Learn More\";s:3:\"url\";s:159:\"https://wp-statistics.com/2025/07/introducing-the-marketing-add-on-gsc-campaigns-goals-more/?utm_source=wp-statistics&utm_medium=link&utm_campaign=notification\";}s:16:\"background_color\";s:7:\"inherit\";s:11:\"plugin_name\";s:13:\"WP Statistics\";s:12:\"activated_at\";s:16:\"2025-07-23T06:00\";s:10:\"expires_at\";N;s:9:\"starts_at\";s:20:\"2025-07-23T06:00:00Z\";s:7:\"ends_at\";N;s:10:\"extra_data\";a:0:{}s:4:\"tags\";a:1:{i:0;s:10:\"is-premium\";}}i:1;a:14:{s:2:\"id\";i:22;s:5:\"title\";s:32:\"Introducing the Marketing Add-on\";s:4:\"icon\";s:14:\"\"\\u2600\\ufe0f\"\";s:11:\"description\";s:108:\"\"Connect to Google Search Console, track custom events and goals, and get insights from your UTM campaigns.\"\";s:14:\"primary_button\";a:2:{s:5:\"title\";s:10:\"Learn More\";s:3:\"url\";s:159:\"https://wp-statistics.com/2025/07/introducing-the-marketing-add-on-gsc-campaigns-goals-more/?utm_source=wp-statistics&utm_medium=link&utm_campaign=notification\";}s:16:\"secondary_button\";a:2:{s:5:\"title\";s:16:\"View Add-on Page\";s:3:\"url\";s:125:\"https://wp-statistics.com/add-ons/wp-statistics-marketing/?utm_source=wp-statistics&utm_medium=link&utm_campaign=notification\";}s:16:\"background_color\";s:7:\"inherit\";s:11:\"plugin_name\";s:13:\"WP Statistics\";s:12:\"activated_at\";s:16:\"2025-07-23T05:51\";s:10:\"expires_at\";N;s:9:\"starts_at\";s:20:\"2025-07-23T05:51:00Z\";s:7:\"ends_at\";N;s:10:\"extra_data\";a:0:{}s:4:\"tags\";a:1:{i:0;s:10:\"no-premium\";}}i:2;a:14:{s:2:\"id\";i:21;s:5:\"title\";s:28:\"WP Statistics 14.15 is here!\";s:4:\"icon\";s:14:\"\"\\ud83d\\ude80\"\";s:11:\"description\";s:135:\"\"New Visitor, Page, and Device Overview reports, plus a fresh look for your reports and other improvements. Take a look at what\'s new.\"\";s:14:\"primary_button\";a:2:{s:5:\"title\";s:17:\"View What’s New\";s:3:\"url\";s:122:\"https://wp-statistics.com/release/wp-statistics-v14-15/?utm_source=wp-statistics&utm_medium=link&utm_campaign=notification\";}s:16:\"secondary_button\";a:2:{s:5:\"title\";s:17:\"Suggest a Feature\";s:3:\"url\";s:52:\"https://feedback.veronalabs.com/boards/wp-statistics\";}s:16:\"background_color\";s:7:\"inherit\";s:11:\"plugin_name\";s:13:\"WP Statistics\";s:12:\"activated_at\";s:16:\"2025-07-23T05:47\";s:10:\"expires_at\";N;s:9:\"starts_at\";s:20:\"2025-07-23T05:47:00Z\";s:7:\"ends_at\";N;s:10:\"extra_data\";a:0:{}s:4:\"tags\";a:0:{}}i:3;a:14:{s:2:\"id\";i:7;s:5:\"title\";s:23:\"Data Plus v2.6 is live!\";s:4:\"icon\";s:14:\"\"\\u2600\\ufe0f\"\";s:11:\"description\";s:168:\"\"<p>Upgrade now to get Entry &amp; Exit Page reports, the new Top Source Categories widget, and layout fixes\\u2014all designed to sharpen your insights instantly.<\\/p>\"\";s:14:\"primary_button\";a:2:{s:5:\"title\";s:16:\"Update Data Plus\";s:3:\"url\";s:34:\"{baseUrl}/wp-admin/update-core.php\";}s:16:\"secondary_button\";a:2:{s:5:\"title\";s:19:\"View full changelog\";s:3:\"url\";s:116:\"https://wp-statistics.com/release/data-plus-v2-6/?utm_source=wp-statistics&utm_medium=link&utm_campaign=notification\";}s:16:\"background_color\";s:7:\"inherit\";s:11:\"plugin_name\";s:13:\"WP Statistics\";s:12:\"activated_at\";s:16:\"2025-06-04T07:18\";s:10:\"expires_at\";N;s:9:\"starts_at\";s:20:\"2025-06-04T07:18:00Z\";s:7:\"ends_at\";N;s:10:\"extra_data\";a:0:{}s:4:\"tags\";a:1:{i:0;s:19:\"has-addon-data-plus\";}}i:4;a:14:{s:2:\"id\";i:5;s:5:\"title\";s:37:\"Tell Us Your Next Must‑Have Feature\";s:4:\"icon\";s:20:\"\"\\ud83d\\uddf3\\ufe0f\"\";s:11:\"description\";s:129:\"\"<p>We just opened a public board where you can post ideas and vote on others. Help shape the future of WP\\u202fStatistics.<\\/p>\"\";s:14:\"primary_button\";a:2:{s:5:\"title\";s:13:\"Share an idea\";s:3:\"url\";s:52:\"https://feedback.veronalabs.com/boards/wp-statistics\";}s:16:\"secondary_button\";a:2:{s:5:\"title\";s:20:\"View current roadmap\";s:3:\"url\";s:85:\"https://feedback.veronalabs.com/roadmap?board_id=38731933-8393-42f7-96ca-0c610632e8b3\";}s:16:\"background_color\";s:7:\"inherit\";s:11:\"plugin_name\";s:13:\"WP Statistics\";s:12:\"activated_at\";s:16:\"2025-05-06T14:04\";s:10:\"expires_at\";N;s:9:\"starts_at\";s:20:\"2025-05-06T14:04:00Z\";s:7:\"ends_at\";N;s:10:\"extra_data\";a:0:{}s:4:\"tags\";a:0:{}}i:5;a:14:{s:2:\"id\";i:4;s:5:\"title\";s:51:\"New: See Exactly Which Links and Files Perform Best\";s:4:\"icon\";s:20:\"\"\\ud83d\\udd0d\\ufe0f\"\";s:11:\"description\";s:139:\"\"<p>You can now explore detailed reports for your tracked links and downloads \\u2014 broken down by browser, country, time, and more.<\\/p>\"\";s:14:\"primary_button\";a:2:{s:5:\"title\";s:18:\"See Your Top Links\";s:3:\"url\";s:63:\"{baseUrl}/wp-admin/admin.php?page=wps_link_tracker_page&tab=top\";}s:16:\"secondary_button\";a:2:{s:5:\"title\";s:16:\"Learn What\'s New\";s:3:\"url\";s:155:\"https://wp-statistics.com/2025/05/detailed-link-download-reports-available-in-data-plus/?utm_source=wp-statistics&utm_medium=link&utm_campaign=notification\";}s:16:\"background_color\";s:7:\"inherit\";s:11:\"plugin_name\";s:13:\"WP Statistics\";s:12:\"activated_at\";s:16:\"2025-05-06T13:57\";s:10:\"expires_at\";N;s:9:\"starts_at\";s:20:\"2025-05-06T13:57:00Z\";s:7:\"ends_at\";N;s:10:\"extra_data\";a:0:{}s:4:\"tags\";a:1:{i:0;s:19:\"has-addon-data-plus\";}}i:6;a:14:{s:2:\"id\";i:1;s:5:\"title\";s:46:\"Stay Informed with WP Statistics Notifications\";s:4:\"icon\";s:14:\"\"\\ud83d\\udce2\"\";s:11:\"description\";s:205:\"\"Get the latest updates, feature releases, important announcements, and expert tips right here.\\r\\n\\r\\nNew in WP Statistics 14.13: Notifications Sidebar \\u2013 so you never miss an important update again!\"\";s:14:\"primary_button\";a:2:{s:5:\"title\";s:16:\"See What’s New\";s:3:\"url\";s:132:\"https://wp-statistics.com/2025/03/introducing-wp-statistics-14-13?utm_source=wp-statistics&utm_medium=link&utm_campaign=notification\";}s:16:\"secondary_button\";a:2:{s:5:\"title\";N;s:3:\"url\";N;}s:16:\"background_color\";s:7:\"inherit\";s:11:\"plugin_name\";s:13:\"WP Statistics\";s:12:\"activated_at\";s:16:\"2025-03-30T23:40\";s:10:\"expires_at\";N;s:9:\"starts_at\";s:20:\"2025-03-30T23:40:00Z\";s:7:\"ends_at\";N;s:10:\"extra_data\";a:0:{}s:4:\"tags\";a:0:{}}}s:5:\"links\";a:4:{s:5:\"first\";s:138:\"https://connect.wp-statistics.com/api/v1/notifications?per_page=20&plugin_slug=wp-statistics&sortby=activated_at-desc&status=active&page=1\";s:4:\"last\";s:138:\"https://connect.wp-statistics.com/api/v1/notifications?per_page=20&plugin_slug=wp-statistics&sortby=activated_at-desc&status=active&page=1\";s:4:\"prev\";N;s:4:\"next\";N;}s:4:\"meta\";a:8:{s:12:\"current_page\";i:1;s:4:\"from\";i:1;s:9:\"last_page\";i:1;s:5:\"links\";a:3:{i:0;a:4:{s:3:\"url\";N;s:5:\"label\";s:16:\"&laquo; Previous\";s:4:\"page\";N;s:6:\"active\";b:0;}i:1;a:4:{s:3:\"url\";s:138:\"https://connect.wp-statistics.com/api/v1/notifications?per_page=20&plugin_slug=wp-statistics&sortby=activated_at-desc&status=active&page=1\";s:5:\"label\";s:1:\"1\";s:4:\"page\";i:1;s:6:\"active\";b:1;}i:2;a:4:{s:3:\"url\";N;s:5:\"label\";s:12:\"Next &raquo;\";s:4:\"page\";N;s:6:\"active\";b:0;}}s:4:\"path\";s:54:\"https://connect.wp-statistics.com/api/v1/notifications\";s:8:\"per_page\";i:20;s:2:\"to\";i:7;s:5:\"total\";i:7;}}','auto'),
(10574,'wp_statistics_marketing_campaigns','a:3:{s:4:\"data\";a:0:{}s:5:\"links\";a:4:{s:5:\"first\";s:145:\"https://connect.wp-statistics.com/api/v1/marketing-campaigns?per_page=100&plugin_slug=wp-statistics&sortby=activated_at-desc&status=active&page=1\";s:4:\"last\";s:145:\"https://connect.wp-statistics.com/api/v1/marketing-campaigns?per_page=100&plugin_slug=wp-statistics&sortby=activated_at-desc&status=active&page=1\";s:4:\"prev\";N;s:4:\"next\";N;}s:4:\"meta\";a:8:{s:12:\"current_page\";i:1;s:4:\"from\";N;s:9:\"last_page\";i:1;s:5:\"links\";a:3:{i:0;a:4:{s:3:\"url\";N;s:5:\"label\";s:16:\"&laquo; Previous\";s:4:\"page\";N;s:6:\"active\";b:0;}i:1;a:4:{s:3:\"url\";s:145:\"https://connect.wp-statistics.com/api/v1/marketing-campaigns?per_page=100&plugin_slug=wp-statistics&sortby=activated_at-desc&status=active&page=1\";s:5:\"label\";s:1:\"1\";s:4:\"page\";i:1;s:6:\"active\";b:1;}i:2;a:4:{s:3:\"url\";N;s:5:\"label\";s:12:\"Next &raquo;\";s:4:\"page\";N;s:6:\"active\";b:0;}}s:4:\"path\";s:60:\"https://connect.wp-statistics.com/api/v1/marketing-campaigns\";s:8:\"per_page\";i:100;s:2:\"to\";N;s:5:\"total\";i:0;}}','auto'),
(10579,'wp_statistics_queue_background_process','a:2:{s:15:\"completed_steps\";a:2:{i:0;s:22:\"updateRobotListSetting\";i:1;s:22:\"updateRealTimeInterval\";}s:9:\"completed\";b:1;}','auto'),
(10580,'wp_statistics_user_modals','a:1:{i:1;a:1:{s:15:\"welcome-premium\";a:2:{s:12:\"times_opened\";i:1;s:11:\"last_opened\";s:19:\"2026-04-17 01:41:48\";}}}','auto'),
(10617,'widget_a2a_share_save_widget','a:1:{s:12:\"_multiwidget\";i:1;}','auto'),
(10618,'widget_a2a_follow_widget','a:1:{s:12:\"_multiwidget\";i:1;}','auto'),
(10625,'addtoany_options','a:36:{s:8:\"position\";s:6:\"bottom\";s:30:\"display_in_posts_on_front_page\";s:1:\"1\";s:33:\"display_in_posts_on_archive_pages\";s:1:\"1\";s:19:\"display_in_excerpts\";s:1:\"1\";s:16:\"display_in_posts\";s:1:\"1\";s:16:\"display_in_pages\";s:1:\"1\";s:22:\"display_in_attachments\";s:1:\"1\";s:15:\"display_in_feed\";s:1:\"1\";s:9:\"icon_size\";s:2:\"32\";s:7:\"icon_bg\";s:8:\"original\";s:13:\"icon_bg_color\";s:7:\"#2a2a2a\";s:7:\"icon_fg\";s:8:\"original\";s:13:\"icon_fg_color\";s:7:\"#ffffff\";s:6:\"button\";s:10:\"A2A_SVG_32\";s:13:\"button_custom\";s:0:\"\";s:17:\"button_show_count\";s:2:\"-1\";s:6:\"header\";s:0:\"\";s:23:\"additional_js_variables\";s:0:\"\";s:14:\"additional_css\";s:0:\"\";s:12:\"custom_icons\";s:2:\"-1\";s:16:\"custom_icons_url\";s:1:\"/\";s:17:\"custom_icons_type\";s:3:\"png\";s:18:\"custom_icons_width\";s:0:\"\";s:19:\"custom_icons_height\";s:0:\"\";s:5:\"cache\";s:2:\"-1\";s:21:\"display_in_cpt_blocks\";s:1:\"1\";s:22:\"display_in_cpt_product\";s:1:\"1\";s:28:\"display_in_cpt_featured_item\";s:1:\"1\";s:11:\"button_text\";s:5:\"Share\";s:25:\"special_pinterest_options\";a:1:{s:10:\"show_count\";s:2:\"-1\";}s:15:\"active_services\";a:38:{i:0;s:8:\"facebook\";i:1;s:8:\"mastodon\";i:2;s:5:\"email\";i:3;s:9:\"pinterest\";i:4;s:7:\"bluesky\";i:5;s:8:\"whatsapp\";i:6;s:6:\"tumblr\";i:7;s:6:\"reddit\";i:8;s:8:\"linkedin\";i:9;s:16:\"amazon_wish_list\";i:10;s:8:\"aol_mail\";i:11;s:9:\"balatarin\";i:12;s:9:\"bibsonomy\";i:13;s:7:\"blogger\";i:14;s:9:\"blogmarks\";i:15;s:12:\"bookmarks_fr\";i:16;s:6:\"buffer\";i:17;s:6:\"douban\";i:18;s:5:\"diigo\";i:19;s:7:\"box_net\";i:20;s:4:\"digg\";i:21;s:8:\"diaspora\";i:22;s:8:\"diary_ru\";i:23;s:9:\"copy_link\";i:24;s:8:\"draugiem\";i:25;s:8:\"evernote\";i:26;s:4:\"fark\";i:27;s:9:\"flipboard\";i:28;s:5:\"folkd\";i:29;s:12:\"google_gmail\";i:30;s:10:\"instapaper\";i:31;s:5:\"houzz\";i:32;s:6:\"hatena\";i:33;s:11:\"hacker_news\";i:34;s:4:\"line\";i:35;s:18:\"facebook_messenger\";i:36;s:13:\"odnoklassniki\";i:37;s:6:\"trello\";}s:29:\"special_facebook_like_options\";a:2:{s:10:\"show_count\";s:2:\"-1\";s:4:\"verb\";s:4:\"like\";}s:29:\"special_twitter_tweet_options\";a:1:{s:10:\"show_count\";s:2:\"-1\";}s:29:\"special_pinterest_pin_options\";a:1:{s:10:\"show_count\";s:2:\"-1\";}s:22:\"special_tumblr_options\";a:1:{s:10:\"show_count\";s:2:\"-1\";}s:22:\"special_reddit_options\";a:1:{s:10:\"show_count\";s:2:\"-1\";}}','auto'),
(10713,'ai1wm_updater','a:0:{}','auto'),
(12220,'rank_math_pro_notice_added','1','off'),
(12941,'rank_math_review_notice_added','1','off'),
(16415,'jetpack_connection_xmlrpc_errors','a:1:{s:18:\"no_possible_tokens\";a:1:{i:0;a:7:{s:10:\"error_code\";s:18:\"no_possible_tokens\";s:7:\"user_id\";s:1:\"0\";s:13:\"error_message\";s:19:\"No blog token found\";s:10:\"error_data\";a:7:{s:5:\"token\";s:36:\"IBEhaZJAY!5EM5A^^MS($R$nD$zs@N*L:1:0\";s:9:\"timestamp\";s:10:\"1795051660\";s:5:\"nonce\";s:10:\"y17H3n64pc\";s:9:\"body_hash\";s:28:\"pdst++8gjpsEsdzTGdS19+YN3g4=\";s:6:\"method\";s:4:\"POST\";s:3:\"url\";s:232:\"localhost:8080/?for=jetpack&jetpack=comms&token=IBEhaZJAY%215EM5A%5E%5EMS%28%24R%24nD%24zs%40N%2AL%3A1%3A0&timestamp=1795051660&nonce=y17H3n64pc&body-hash=pdst%2B%2B8gjpsEsdzTGdS19%2BYN3g4%3D&signature=MaWVTE48R26zrcAhZbCk4sR3ZEU%3D\";s:9:\"signature\";s:28:\"MaWVTE48R26zrcAhZbCk4sR3ZEU=\";}s:9:\"timestamp\";i:1795051662;s:5:\"nonce\";s:10:\"GJ0Rc2T0IS\";s:10:\"error_type\";s:6:\"xmlrpc\";}}}','auto'),
(44895,'rank_math_notifications','a:0:{}','auto'),
(46822,'wp_random_base','','on'),
(47281,'woocommerce_attribute_lookup_enabled','yes','auto');
/*!40000 ALTER TABLE `wp_options` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `wp_postmeta`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_postmeta` (
  `meta_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `post_id` bigint(20) unsigned NOT NULL DEFAULT 0,
  `meta_key` varchar(255) DEFAULT NULL,
  `meta_value` longtext DEFAULT NULL,
  PRIMARY KEY (`meta_id`),
  KEY `post_id` (`post_id`),
  KEY `meta_key` (`meta_key`(191))
) ENGINE=InnoDB AUTO_INCREMENT=825 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `wp_postmeta` WRITE;
/*!40000 ALTER TABLE `wp_postmeta` DISABLE KEYS */;
INSERT INTO `wp_postmeta` VALUES
(19,11,'_edit_lock','1776386307:1'),
(20,11,'_edit_last','1'),
(21,11,'_footer','normal'),
(26,21,'_form','<div class=\"form-flat\">\n    [text* your-name  placeholder \"Tên khách hàng\"]\n    [email* your-email  placeholder \"Địa chỉ Email\"] \n    [text* your-subject  placeholder \"Tiêu để Email\"] </label>\n    [textarea your-message  placeholder \"Nội dung liên hệ\"]\n[submit \"Gửi liên hệ\"]\n</div>'),
(27,21,'_mail','a:9:{s:6:\"active\";b:1;s:7:\"subject\";s:30:\"[_site_title] \"[your-subject]\"\";s:6:\"sender\";s:37:\"[_site_title] <wordpress@example.com>\";s:9:\"recipient\";s:19:\"[_site_admin_email]\";s:4:\"body\";s:217:\"Gửi đến từ: [your-name] <[your-email]>\nTiêu đề: [your-subject]\n\nNội dung thông điệp:\n[your-message]\n\n-- \nEmail này được gửi đến từ form liên hệ của website [_site_title] ([_site_url])\";s:18:\"additional_headers\";s:22:\"Reply-To: [your-email]\";s:11:\"attachments\";s:0:\"\";s:8:\"use_html\";b:0;s:13:\"exclude_blank\";b:0;}'),
(28,21,'_mail_2','a:9:{s:6:\"active\";b:0;s:7:\"subject\";s:30:\"[_site_title] \"[your-subject]\"\";s:6:\"sender\";s:37:\"[_site_title] <wordpress@example.com>\";s:9:\"recipient\";s:12:\"[your-email]\";s:4:\"body\";s:142:\"Nội dung thông điệp:\n[your-message]\n\n-- \nEmail này được gửi đến từ form liên hệ của website [_site_title] ([_site_url])\";s:18:\"additional_headers\";s:29:\"Reply-To: [_site_admin_email]\";s:11:\"attachments\";s:0:\"\";s:8:\"use_html\";b:0;s:13:\"exclude_blank\";b:0;}'),
(29,21,'_messages','a:22:{s:12:\"mail_sent_ok\";s:53:\"Xin cảm ơn, form đã được gửi thành công.\";s:12:\"mail_sent_ng\";s:118:\"Có lỗi xảy ra trong quá trình gửi. Xin vui lòng thử lại hoặc liên hệ người quản trị website.\";s:16:\"validation_error\";s:86:\"Có một hoặc nhiều mục nhập có lỗi. Vui lòng kiểm tra và thử lại.\";s:4:\"spam\";s:118:\"Có lỗi xảy ra trong quá trình gửi. Xin vui lòng thử lại hoặc liên hệ người quản trị website.\";s:12:\"accept_terms\";s:67:\"Bạn phải chấp nhận điều khoản trước khi gửi form.\";s:16:\"invalid_required\";s:28:\"Mục này là bắt buộc.\";s:16:\"invalid_too_long\";s:36:\"Nhập quá số kí tự cho phép.\";s:17:\"invalid_too_short\";s:44:\"Nhập ít hơn số kí tự tối thiểu.\";s:13:\"upload_failed\";s:36:\"Tải file lên không thành công.\";s:24:\"upload_file_type_invalid\";s:69:\"Bạn không được phép tải lên file theo định dạng này.\";s:21:\"upload_file_too_large\";s:31:\"File kích thước quá lớn.\";s:23:\"upload_failed_php_error\";s:36:\"Tải file lên không thành công.\";s:12:\"invalid_date\";s:46:\"Định dạng ngày tháng không hợp lệ.\";s:14:\"date_too_early\";s:58:\"Ngày này trước ngày sớm nhất được cho phép.\";s:13:\"date_too_late\";s:54:\"Ngày này quá ngày gần nhất được cho phép.\";s:14:\"invalid_number\";s:38:\"Định dạng số không hợp lệ.\";s:16:\"number_too_small\";s:48:\"Con số nhỏ hơn số nhỏ nhất cho phép.\";s:16:\"number_too_large\";s:48:\"Con số lớn hơn số lớn nhất cho phép.\";s:23:\"quiz_answer_not_correct\";s:30:\"Câu trả lời chưa đúng.\";s:13:\"invalid_email\";s:38:\"Địa chỉ e-mail không hợp lệ.\";s:11:\"invalid_url\";s:22:\"URL không hợp lệ.\";s:11:\"invalid_tel\";s:39:\"Số điện thoại không hợp lệ.\";}'),
(31,21,'_locale','vi'),
(32,22,'_wp_attached_file','woocommerce-placeholder.png'),
(33,22,'_wp_attachment_metadata','a:5:{s:5:\"width\";i:1200;s:6:\"height\";i:1200;s:4:\"file\";s:27:\"woocommerce-placeholder.png\";s:5:\"sizes\";a:7:{s:21:\"woocommerce_thumbnail\";a:5:{s:4:\"file\";s:35:\"woocommerce-placeholder-300x300.png\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:9:\"image/png\";s:9:\"uncropped\";b:0;}s:29:\"woocommerce_gallery_thumbnail\";a:4:{s:4:\"file\";s:35:\"woocommerce-placeholder-100x100.png\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:9:\"image/png\";}s:18:\"woocommerce_single\";a:4:{s:4:\"file\";s:35:\"woocommerce-placeholder-600x600.png\";s:5:\"width\";i:600;s:6:\"height\";i:600;s:9:\"mime-type\";s:9:\"image/png\";}s:6:\"medium\";a:4:{s:4:\"file\";s:35:\"woocommerce-placeholder-300x300.png\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:9:\"image/png\";}s:5:\"large\";a:4:{s:4:\"file\";s:37:\"woocommerce-placeholder-1024x1024.png\";s:5:\"width\";i:1024;s:6:\"height\";i:1024;s:9:\"mime-type\";s:9:\"image/png\";}s:9:\"thumbnail\";a:4:{s:4:\"file\";s:35:\"woocommerce-placeholder-150x150.png\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:9:\"image/png\";}s:12:\"medium_large\";a:4:{s:4:\"file\";s:35:\"woocommerce-placeholder-768x768.png\";s:5:\"width\";i:768;s:6:\"height\";i:768;s:9:\"mime-type\";s:9:\"image/png\";}}s:10:\"image_meta\";a:12:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}}}'),
(34,28,'_wp_attached_file','2021/10/logo-demo-coffee-shop.svg'),
(45,33,'_wp_attached_file','2021/10/top_BG.jpg'),
(46,33,'_wp_attachment_metadata','a:5:{s:5:\"width\";i:1920;s:6:\"height\";i:1280;s:4:\"file\";s:18:\"2021/10/top_BG.jpg\";s:5:\"sizes\";a:11:{s:6:\"medium\";a:4:{s:4:\"file\";s:18:\"top_BG-300x200.jpg\";s:5:\"width\";i:300;s:6:\"height\";i:200;s:9:\"mime-type\";s:10:\"image/jpeg\";}s:5:\"large\";a:4:{s:4:\"file\";s:19:\"top_BG-1024x683.jpg\";s:5:\"width\";i:1024;s:6:\"height\";i:683;s:9:\"mime-type\";s:10:\"image/jpeg\";}s:9:\"thumbnail\";a:4:{s:4:\"file\";s:18:\"top_BG-150x150.jpg\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:10:\"image/jpeg\";}s:12:\"medium_large\";a:4:{s:4:\"file\";s:18:\"top_BG-768x512.jpg\";s:5:\"width\";i:768;s:6:\"height\";i:512;s:9:\"mime-type\";s:10:\"image/jpeg\";}s:9:\"1536x1536\";a:4:{s:4:\"file\";s:20:\"top_BG-1536x1024.jpg\";s:5:\"width\";i:1536;s:6:\"height\";i:1024;s:9:\"mime-type\";s:10:\"image/jpeg\";}s:21:\"woocommerce_thumbnail\";a:5:{s:4:\"file\";s:18:\"top_BG-300x300.jpg\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/jpeg\";s:9:\"uncropped\";b:0;}s:18:\"woocommerce_single\";a:4:{s:4:\"file\";s:18:\"top_BG-600x400.jpg\";s:5:\"width\";i:600;s:6:\"height\";i:400;s:9:\"mime-type\";s:10:\"image/jpeg\";}s:29:\"woocommerce_gallery_thumbnail\";a:4:{s:4:\"file\";s:18:\"top_BG-100x100.jpg\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:10:\"image/jpeg\";}s:12:\"shop_catalog\";a:4:{s:4:\"file\";s:18:\"top_BG-300x300.jpg\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/jpeg\";}s:11:\"shop_single\";a:4:{s:4:\"file\";s:18:\"top_BG-600x400.jpg\";s:5:\"width\";i:600;s:6:\"height\";i:400;s:9:\"mime-type\";s:10:\"image/jpeg\";}s:14:\"shop_thumbnail\";a:4:{s:4:\"file\";s:18:\"top_BG-100x100.jpg\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:10:\"image/jpeg\";}}s:10:\"image_meta\";a:12:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}}}'),
(47,11,'_wp_page_template','page-transparent-header-light.php'),
(65,46,'_wp_attached_file','2021/10/coffee-bean.png'),
(66,46,'_wp_attachment_metadata','a:5:{s:5:\"width\";i:774;s:6:\"height\";i:609;s:4:\"file\";s:23:\"2021/10/coffee-bean.png\";s:5:\"sizes\";a:9:{s:6:\"medium\";a:4:{s:4:\"file\";s:23:\"coffee-bean-300x236.png\";s:5:\"width\";i:300;s:6:\"height\";i:236;s:9:\"mime-type\";s:9:\"image/png\";}s:9:\"thumbnail\";a:4:{s:4:\"file\";s:23:\"coffee-bean-150x150.png\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:9:\"image/png\";}s:12:\"medium_large\";a:4:{s:4:\"file\";s:23:\"coffee-bean-768x604.png\";s:5:\"width\";i:768;s:6:\"height\";i:604;s:9:\"mime-type\";s:9:\"image/png\";}s:21:\"woocommerce_thumbnail\";a:5:{s:4:\"file\";s:23:\"coffee-bean-300x300.png\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:9:\"image/png\";s:9:\"uncropped\";b:0;}s:18:\"woocommerce_single\";a:4:{s:4:\"file\";s:23:\"coffee-bean-600x472.png\";s:5:\"width\";i:600;s:6:\"height\";i:472;s:9:\"mime-type\";s:9:\"image/png\";}s:29:\"woocommerce_gallery_thumbnail\";a:4:{s:4:\"file\";s:23:\"coffee-bean-100x100.png\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:9:\"image/png\";}s:12:\"shop_catalog\";a:4:{s:4:\"file\";s:23:\"coffee-bean-300x300.png\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:9:\"image/png\";}s:11:\"shop_single\";a:4:{s:4:\"file\";s:23:\"coffee-bean-600x472.png\";s:5:\"width\";i:600;s:6:\"height\";i:472;s:9:\"mime-type\";s:9:\"image/png\";}s:14:\"shop_thumbnail\";a:4:{s:4:\"file\";s:23:\"coffee-bean-100x100.png\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:9:\"image/png\";}}s:10:\"image_meta\";a:12:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}}}'),
(67,53,'_wp_attached_file','2021/10/leaves_pattern_010.png'),
(68,53,'_wp_attachment_metadata','a:5:{s:5:\"width\";i:1500;s:6:\"height\";i:500;s:4:\"file\";s:30:\"2021/10/leaves_pattern_010.png\";s:5:\"sizes\";a:10:{s:6:\"medium\";a:4:{s:4:\"file\";s:30:\"leaves_pattern_010-300x100.png\";s:5:\"width\";i:300;s:6:\"height\";i:100;s:9:\"mime-type\";s:9:\"image/png\";}s:5:\"large\";a:4:{s:4:\"file\";s:31:\"leaves_pattern_010-1024x341.png\";s:5:\"width\";i:1024;s:6:\"height\";i:341;s:9:\"mime-type\";s:9:\"image/png\";}s:9:\"thumbnail\";a:4:{s:4:\"file\";s:30:\"leaves_pattern_010-150x150.png\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:9:\"image/png\";}s:12:\"medium_large\";a:4:{s:4:\"file\";s:30:\"leaves_pattern_010-768x256.png\";s:5:\"width\";i:768;s:6:\"height\";i:256;s:9:\"mime-type\";s:9:\"image/png\";}s:21:\"woocommerce_thumbnail\";a:5:{s:4:\"file\";s:30:\"leaves_pattern_010-300x300.png\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:9:\"image/png\";s:9:\"uncropped\";b:0;}s:18:\"woocommerce_single\";a:4:{s:4:\"file\";s:30:\"leaves_pattern_010-600x200.png\";s:5:\"width\";i:600;s:6:\"height\";i:200;s:9:\"mime-type\";s:9:\"image/png\";}s:29:\"woocommerce_gallery_thumbnail\";a:4:{s:4:\"file\";s:30:\"leaves_pattern_010-100x100.png\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:9:\"image/png\";}s:12:\"shop_catalog\";a:4:{s:4:\"file\";s:30:\"leaves_pattern_010-300x300.png\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:9:\"image/png\";}s:11:\"shop_single\";a:4:{s:4:\"file\";s:30:\"leaves_pattern_010-600x200.png\";s:5:\"width\";i:600;s:6:\"height\";i:200;s:9:\"mime-type\";s:9:\"image/png\";}s:14:\"shop_thumbnail\";a:4:{s:4:\"file\";s:30:\"leaves_pattern_010-100x100.png\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:9:\"image/png\";}}s:10:\"image_meta\";a:12:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}}}'),
(71,63,'_wp_attached_file','2021/10/shape_about.jpg'),
(72,63,'_wp_attachment_metadata','a:5:{s:5:\"width\";i:600;s:6:\"height\";i:573;s:4:\"file\";s:23:\"2021/10/shape_about.jpg\";s:5:\"sizes\";a:6:{s:6:\"medium\";a:4:{s:4:\"file\";s:23:\"shape_about-300x287.jpg\";s:5:\"width\";i:300;s:6:\"height\";i:287;s:9:\"mime-type\";s:10:\"image/jpeg\";}s:9:\"thumbnail\";a:4:{s:4:\"file\";s:23:\"shape_about-150x150.jpg\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:10:\"image/jpeg\";}s:21:\"woocommerce_thumbnail\";a:5:{s:4:\"file\";s:23:\"shape_about-300x300.jpg\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/jpeg\";s:9:\"uncropped\";b:0;}s:29:\"woocommerce_gallery_thumbnail\";a:4:{s:4:\"file\";s:23:\"shape_about-100x100.jpg\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:10:\"image/jpeg\";}s:12:\"shop_catalog\";a:4:{s:4:\"file\";s:23:\"shape_about-300x300.jpg\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/jpeg\";}s:14:\"shop_thumbnail\";a:4:{s:4:\"file\";s:23:\"shape_about-100x100.jpg\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:10:\"image/jpeg\";}}s:10:\"image_meta\";a:12:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}}}'),
(73,68,'_wp_attached_file','2021/10/paper_bg.jpg'),
(74,68,'_wp_attachment_metadata','a:5:{s:5:\"width\";i:1920;s:6:\"height\";i:1280;s:4:\"file\";s:20:\"2021/10/paper_bg.jpg\";s:5:\"sizes\";a:11:{s:6:\"medium\";a:4:{s:4:\"file\";s:20:\"paper_bg-300x200.jpg\";s:5:\"width\";i:300;s:6:\"height\";i:200;s:9:\"mime-type\";s:10:\"image/jpeg\";}s:5:\"large\";a:4:{s:4:\"file\";s:21:\"paper_bg-1024x683.jpg\";s:5:\"width\";i:1024;s:6:\"height\";i:683;s:9:\"mime-type\";s:10:\"image/jpeg\";}s:9:\"thumbnail\";a:4:{s:4:\"file\";s:20:\"paper_bg-150x150.jpg\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:10:\"image/jpeg\";}s:12:\"medium_large\";a:4:{s:4:\"file\";s:20:\"paper_bg-768x512.jpg\";s:5:\"width\";i:768;s:6:\"height\";i:512;s:9:\"mime-type\";s:10:\"image/jpeg\";}s:9:\"1536x1536\";a:4:{s:4:\"file\";s:22:\"paper_bg-1536x1024.jpg\";s:5:\"width\";i:1536;s:6:\"height\";i:1024;s:9:\"mime-type\";s:10:\"image/jpeg\";}s:21:\"woocommerce_thumbnail\";a:5:{s:4:\"file\";s:20:\"paper_bg-300x300.jpg\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/jpeg\";s:9:\"uncropped\";b:0;}s:18:\"woocommerce_single\";a:4:{s:4:\"file\";s:20:\"paper_bg-600x400.jpg\";s:5:\"width\";i:600;s:6:\"height\";i:400;s:9:\"mime-type\";s:10:\"image/jpeg\";}s:29:\"woocommerce_gallery_thumbnail\";a:4:{s:4:\"file\";s:20:\"paper_bg-100x100.jpg\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:10:\"image/jpeg\";}s:12:\"shop_catalog\";a:4:{s:4:\"file\";s:20:\"paper_bg-300x300.jpg\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/jpeg\";}s:11:\"shop_single\";a:4:{s:4:\"file\";s:20:\"paper_bg-600x400.jpg\";s:5:\"width\";i:600;s:6:\"height\";i:400;s:9:\"mime-type\";s:10:\"image/jpeg\";}s:14:\"shop_thumbnail\";a:4:{s:4:\"file\";s:20:\"paper_bg-100x100.jpg\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:10:\"image/jpeg\";}}s:10:\"image_meta\";a:12:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}}}'),
(75,70,'_wp_attached_file','2021/10/01_coffee.jpg'),
(76,70,'_wp_attachment_metadata','a:5:{s:5:\"width\";i:800;s:6:\"height\";i:800;s:4:\"file\";s:21:\"2021/10/01_coffee.jpg\";s:5:\"sizes\";a:9:{s:6:\"medium\";a:4:{s:4:\"file\";s:21:\"01_coffee-300x300.jpg\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/jpeg\";}s:9:\"thumbnail\";a:4:{s:4:\"file\";s:21:\"01_coffee-150x150.jpg\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:10:\"image/jpeg\";}s:12:\"medium_large\";a:4:{s:4:\"file\";s:21:\"01_coffee-768x768.jpg\";s:5:\"width\";i:768;s:6:\"height\";i:768;s:9:\"mime-type\";s:10:\"image/jpeg\";}s:21:\"woocommerce_thumbnail\";a:5:{s:4:\"file\";s:21:\"01_coffee-300x300.jpg\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/jpeg\";s:9:\"uncropped\";b:0;}s:18:\"woocommerce_single\";a:4:{s:4:\"file\";s:21:\"01_coffee-600x600.jpg\";s:5:\"width\";i:600;s:6:\"height\";i:600;s:9:\"mime-type\";s:10:\"image/jpeg\";}s:29:\"woocommerce_gallery_thumbnail\";a:4:{s:4:\"file\";s:21:\"01_coffee-100x100.jpg\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:10:\"image/jpeg\";}s:12:\"shop_catalog\";a:4:{s:4:\"file\";s:21:\"01_coffee-300x300.jpg\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/jpeg\";}s:11:\"shop_single\";a:4:{s:4:\"file\";s:21:\"01_coffee-600x600.jpg\";s:5:\"width\";i:600;s:6:\"height\";i:600;s:9:\"mime-type\";s:10:\"image/jpeg\";}s:14:\"shop_thumbnail\";a:4:{s:4:\"file\";s:21:\"01_coffee-100x100.jpg\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:10:\"image/jpeg\";}}s:10:\"image_meta\";a:12:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}}}'),
(77,73,'_wp_attached_file','2021/10/02_coffee.jpg'),
(78,73,'_wp_attachment_metadata','a:5:{s:5:\"width\";i:800;s:6:\"height\";i:800;s:4:\"file\";s:21:\"2021/10/02_coffee.jpg\";s:5:\"sizes\";a:9:{s:6:\"medium\";a:4:{s:4:\"file\";s:21:\"02_coffee-300x300.jpg\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/jpeg\";}s:9:\"thumbnail\";a:4:{s:4:\"file\";s:21:\"02_coffee-150x150.jpg\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:10:\"image/jpeg\";}s:12:\"medium_large\";a:4:{s:4:\"file\";s:21:\"02_coffee-768x768.jpg\";s:5:\"width\";i:768;s:6:\"height\";i:768;s:9:\"mime-type\";s:10:\"image/jpeg\";}s:21:\"woocommerce_thumbnail\";a:5:{s:4:\"file\";s:21:\"02_coffee-300x300.jpg\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/jpeg\";s:9:\"uncropped\";b:0;}s:18:\"woocommerce_single\";a:4:{s:4:\"file\";s:21:\"02_coffee-600x600.jpg\";s:5:\"width\";i:600;s:6:\"height\";i:600;s:9:\"mime-type\";s:10:\"image/jpeg\";}s:29:\"woocommerce_gallery_thumbnail\";a:4:{s:4:\"file\";s:21:\"02_coffee-100x100.jpg\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:10:\"image/jpeg\";}s:12:\"shop_catalog\";a:4:{s:4:\"file\";s:21:\"02_coffee-300x300.jpg\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/jpeg\";}s:11:\"shop_single\";a:4:{s:4:\"file\";s:21:\"02_coffee-600x600.jpg\";s:5:\"width\";i:600;s:6:\"height\";i:600;s:9:\"mime-type\";s:10:\"image/jpeg\";}s:14:\"shop_thumbnail\";a:4:{s:4:\"file\";s:21:\"02_coffee-100x100.jpg\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:10:\"image/jpeg\";}}s:10:\"image_meta\";a:12:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}}}'),
(79,74,'_wp_attached_file','2021/10/03_coffee.jpg'),
(80,74,'_wp_attachment_metadata','a:5:{s:5:\"width\";i:800;s:6:\"height\";i:800;s:4:\"file\";s:21:\"2021/10/03_coffee.jpg\";s:5:\"sizes\";a:9:{s:6:\"medium\";a:4:{s:4:\"file\";s:21:\"03_coffee-300x300.jpg\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/jpeg\";}s:9:\"thumbnail\";a:4:{s:4:\"file\";s:21:\"03_coffee-150x150.jpg\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:10:\"image/jpeg\";}s:12:\"medium_large\";a:4:{s:4:\"file\";s:21:\"03_coffee-768x768.jpg\";s:5:\"width\";i:768;s:6:\"height\";i:768;s:9:\"mime-type\";s:10:\"image/jpeg\";}s:21:\"woocommerce_thumbnail\";a:5:{s:4:\"file\";s:21:\"03_coffee-300x300.jpg\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/jpeg\";s:9:\"uncropped\";b:0;}s:18:\"woocommerce_single\";a:4:{s:4:\"file\";s:21:\"03_coffee-600x600.jpg\";s:5:\"width\";i:600;s:6:\"height\";i:600;s:9:\"mime-type\";s:10:\"image/jpeg\";}s:29:\"woocommerce_gallery_thumbnail\";a:4:{s:4:\"file\";s:21:\"03_coffee-100x100.jpg\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:10:\"image/jpeg\";}s:12:\"shop_catalog\";a:4:{s:4:\"file\";s:21:\"03_coffee-300x300.jpg\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/jpeg\";}s:11:\"shop_single\";a:4:{s:4:\"file\";s:21:\"03_coffee-600x600.jpg\";s:5:\"width\";i:600;s:6:\"height\";i:600;s:9:\"mime-type\";s:10:\"image/jpeg\";}s:14:\"shop_thumbnail\";a:4:{s:4:\"file\";s:21:\"03_coffee-100x100.jpg\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:10:\"image/jpeg\";}}s:10:\"image_meta\";a:12:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}}}'),
(81,75,'_wp_attached_file','2021/10/04_coffee.jpg'),
(82,75,'_wp_attachment_metadata','a:5:{s:5:\"width\";i:800;s:6:\"height\";i:800;s:4:\"file\";s:21:\"2021/10/04_coffee.jpg\";s:5:\"sizes\";a:9:{s:6:\"medium\";a:4:{s:4:\"file\";s:21:\"04_coffee-300x300.jpg\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/jpeg\";}s:9:\"thumbnail\";a:4:{s:4:\"file\";s:21:\"04_coffee-150x150.jpg\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:10:\"image/jpeg\";}s:12:\"medium_large\";a:4:{s:4:\"file\";s:21:\"04_coffee-768x768.jpg\";s:5:\"width\";i:768;s:6:\"height\";i:768;s:9:\"mime-type\";s:10:\"image/jpeg\";}s:21:\"woocommerce_thumbnail\";a:5:{s:4:\"file\";s:21:\"04_coffee-300x300.jpg\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/jpeg\";s:9:\"uncropped\";b:0;}s:18:\"woocommerce_single\";a:4:{s:4:\"file\";s:21:\"04_coffee-600x600.jpg\";s:5:\"width\";i:600;s:6:\"height\";i:600;s:9:\"mime-type\";s:10:\"image/jpeg\";}s:29:\"woocommerce_gallery_thumbnail\";a:4:{s:4:\"file\";s:21:\"04_coffee-100x100.jpg\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:10:\"image/jpeg\";}s:12:\"shop_catalog\";a:4:{s:4:\"file\";s:21:\"04_coffee-300x300.jpg\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/jpeg\";}s:11:\"shop_single\";a:4:{s:4:\"file\";s:21:\"04_coffee-600x600.jpg\";s:5:\"width\";i:600;s:6:\"height\";i:600;s:9:\"mime-type\";s:10:\"image/jpeg\";}s:14:\"shop_thumbnail\";a:4:{s:4:\"file\";s:21:\"04_coffee-100x100.jpg\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:10:\"image/jpeg\";}}s:10:\"image_meta\";a:12:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}}}'),
(83,79,'_wp_attached_file','2021/10/aroma_photo_01.jpg'),
(84,79,'_wp_attachment_metadata','a:5:{s:5:\"width\";i:1280;s:6:\"height\";i:1600;s:4:\"file\";s:26:\"2021/10/aroma_photo_01.jpg\";s:5:\"sizes\";a:11:{s:6:\"medium\";a:4:{s:4:\"file\";s:26:\"aroma_photo_01-240x300.jpg\";s:5:\"width\";i:240;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/jpeg\";}s:5:\"large\";a:4:{s:4:\"file\";s:27:\"aroma_photo_01-819x1024.jpg\";s:5:\"width\";i:819;s:6:\"height\";i:1024;s:9:\"mime-type\";s:10:\"image/jpeg\";}s:9:\"thumbnail\";a:4:{s:4:\"file\";s:26:\"aroma_photo_01-150x150.jpg\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:10:\"image/jpeg\";}s:12:\"medium_large\";a:4:{s:4:\"file\";s:26:\"aroma_photo_01-768x960.jpg\";s:5:\"width\";i:768;s:6:\"height\";i:960;s:9:\"mime-type\";s:10:\"image/jpeg\";}s:9:\"1536x1536\";a:4:{s:4:\"file\";s:28:\"aroma_photo_01-1229x1536.jpg\";s:5:\"width\";i:1229;s:6:\"height\";i:1536;s:9:\"mime-type\";s:10:\"image/jpeg\";}s:21:\"woocommerce_thumbnail\";a:5:{s:4:\"file\";s:26:\"aroma_photo_01-300x300.jpg\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/jpeg\";s:9:\"uncropped\";b:0;}s:18:\"woocommerce_single\";a:4:{s:4:\"file\";s:26:\"aroma_photo_01-600x750.jpg\";s:5:\"width\";i:600;s:6:\"height\";i:750;s:9:\"mime-type\";s:10:\"image/jpeg\";}s:29:\"woocommerce_gallery_thumbnail\";a:4:{s:4:\"file\";s:26:\"aroma_photo_01-100x100.jpg\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:10:\"image/jpeg\";}s:12:\"shop_catalog\";a:4:{s:4:\"file\";s:26:\"aroma_photo_01-300x300.jpg\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/jpeg\";}s:11:\"shop_single\";a:4:{s:4:\"file\";s:26:\"aroma_photo_01-600x750.jpg\";s:5:\"width\";i:600;s:6:\"height\";i:750;s:9:\"mime-type\";s:10:\"image/jpeg\";}s:14:\"shop_thumbnail\";a:4:{s:4:\"file\";s:26:\"aroma_photo_01-100x100.jpg\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:10:\"image/jpeg\";}}s:10:\"image_meta\";a:12:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}}}'),
(85,80,'_wp_attached_file','2021/10/aroma_photo_02.jpg'),
(86,80,'_wp_attachment_metadata','a:5:{s:5:\"width\";i:1280;s:6:\"height\";i:1600;s:4:\"file\";s:26:\"2021/10/aroma_photo_02.jpg\";s:5:\"sizes\";a:11:{s:6:\"medium\";a:4:{s:4:\"file\";s:26:\"aroma_photo_02-240x300.jpg\";s:5:\"width\";i:240;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/jpeg\";}s:5:\"large\";a:4:{s:4:\"file\";s:27:\"aroma_photo_02-819x1024.jpg\";s:5:\"width\";i:819;s:6:\"height\";i:1024;s:9:\"mime-type\";s:10:\"image/jpeg\";}s:9:\"thumbnail\";a:4:{s:4:\"file\";s:26:\"aroma_photo_02-150x150.jpg\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:10:\"image/jpeg\";}s:12:\"medium_large\";a:4:{s:4:\"file\";s:26:\"aroma_photo_02-768x960.jpg\";s:5:\"width\";i:768;s:6:\"height\";i:960;s:9:\"mime-type\";s:10:\"image/jpeg\";}s:9:\"1536x1536\";a:4:{s:4:\"file\";s:28:\"aroma_photo_02-1229x1536.jpg\";s:5:\"width\";i:1229;s:6:\"height\";i:1536;s:9:\"mime-type\";s:10:\"image/jpeg\";}s:21:\"woocommerce_thumbnail\";a:5:{s:4:\"file\";s:26:\"aroma_photo_02-300x300.jpg\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/jpeg\";s:9:\"uncropped\";b:0;}s:18:\"woocommerce_single\";a:4:{s:4:\"file\";s:26:\"aroma_photo_02-600x750.jpg\";s:5:\"width\";i:600;s:6:\"height\";i:750;s:9:\"mime-type\";s:10:\"image/jpeg\";}s:29:\"woocommerce_gallery_thumbnail\";a:4:{s:4:\"file\";s:26:\"aroma_photo_02-100x100.jpg\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:10:\"image/jpeg\";}s:12:\"shop_catalog\";a:4:{s:4:\"file\";s:26:\"aroma_photo_02-300x300.jpg\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/jpeg\";}s:11:\"shop_single\";a:4:{s:4:\"file\";s:26:\"aroma_photo_02-600x750.jpg\";s:5:\"width\";i:600;s:6:\"height\";i:750;s:9:\"mime-type\";s:10:\"image/jpeg\";}s:14:\"shop_thumbnail\";a:4:{s:4:\"file\";s:26:\"aroma_photo_02-100x100.jpg\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:10:\"image/jpeg\";}}s:10:\"image_meta\";a:12:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}}}'),
(87,90,'_wp_attached_file','2021/10/branch-bg.png'),
(88,90,'_wp_attachment_metadata','a:5:{s:5:\"width\";i:383;s:6:\"height\";i:590;s:4:\"file\";s:21:\"2021/10/branch-bg.png\";s:5:\"sizes\";a:6:{s:6:\"medium\";a:4:{s:4:\"file\";s:21:\"branch-bg-195x300.png\";s:5:\"width\";i:195;s:6:\"height\";i:300;s:9:\"mime-type\";s:9:\"image/png\";}s:9:\"thumbnail\";a:4:{s:4:\"file\";s:21:\"branch-bg-150x150.png\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:9:\"image/png\";}s:21:\"woocommerce_thumbnail\";a:5:{s:4:\"file\";s:21:\"branch-bg-300x300.png\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:9:\"image/png\";s:9:\"uncropped\";b:0;}s:29:\"woocommerce_gallery_thumbnail\";a:4:{s:4:\"file\";s:21:\"branch-bg-100x100.png\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:9:\"image/png\";}s:12:\"shop_catalog\";a:4:{s:4:\"file\";s:21:\"branch-bg-300x300.png\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:9:\"image/png\";}s:14:\"shop_thumbnail\";a:4:{s:4:\"file\";s:21:\"branch-bg-100x100.png\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:9:\"image/png\";}}s:10:\"image_meta\";a:12:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}}}'),
(89,95,'_wp_attached_file','2021/10/CUP_collage.jpg'),
(90,95,'_wp_attachment_metadata','a:5:{s:5:\"width\";i:1510;s:6:\"height\";i:1280;s:4:\"file\";s:23:\"2021/10/CUP_collage.jpg\";s:5:\"sizes\";a:10:{s:6:\"medium\";a:4:{s:4:\"file\";s:23:\"CUP_collage-300x254.jpg\";s:5:\"width\";i:300;s:6:\"height\";i:254;s:9:\"mime-type\";s:10:\"image/jpeg\";}s:5:\"large\";a:4:{s:4:\"file\";s:24:\"CUP_collage-1024x868.jpg\";s:5:\"width\";i:1024;s:6:\"height\";i:868;s:9:\"mime-type\";s:10:\"image/jpeg\";}s:9:\"thumbnail\";a:4:{s:4:\"file\";s:23:\"CUP_collage-150x150.jpg\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:10:\"image/jpeg\";}s:12:\"medium_large\";a:4:{s:4:\"file\";s:23:\"CUP_collage-768x651.jpg\";s:5:\"width\";i:768;s:6:\"height\";i:651;s:9:\"mime-type\";s:10:\"image/jpeg\";}s:21:\"woocommerce_thumbnail\";a:5:{s:4:\"file\";s:23:\"CUP_collage-300x300.jpg\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/jpeg\";s:9:\"uncropped\";b:0;}s:18:\"woocommerce_single\";a:4:{s:4:\"file\";s:23:\"CUP_collage-600x509.jpg\";s:5:\"width\";i:600;s:6:\"height\";i:509;s:9:\"mime-type\";s:10:\"image/jpeg\";}s:29:\"woocommerce_gallery_thumbnail\";a:4:{s:4:\"file\";s:23:\"CUP_collage-100x100.jpg\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:10:\"image/jpeg\";}s:12:\"shop_catalog\";a:4:{s:4:\"file\";s:23:\"CUP_collage-300x300.jpg\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/jpeg\";}s:11:\"shop_single\";a:4:{s:4:\"file\";s:23:\"CUP_collage-600x509.jpg\";s:5:\"width\";i:600;s:6:\"height\";i:509;s:9:\"mime-type\";s:10:\"image/jpeg\";}s:14:\"shop_thumbnail\";a:4:{s:4:\"file\";s:23:\"CUP_collage-100x100.jpg\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:10:\"image/jpeg\";}}s:10:\"image_meta\";a:12:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}}}'),
(101,105,'_wp_attached_file','2021/11/icon-1.jpg'),
(102,105,'_wp_attachment_metadata','a:5:{s:5:\"width\";i:100;s:6:\"height\";i:100;s:4:\"file\";s:18:\"2021/11/icon-1.jpg\";s:5:\"sizes\";a:2:{s:29:\"woocommerce_gallery_thumbnail\";a:4:{s:4:\"file\";s:18:\"icon-1-100x100.jpg\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:10:\"image/jpeg\";}s:14:\"shop_thumbnail\";a:4:{s:4:\"file\";s:18:\"icon-1-100x100.jpg\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:10:\"image/jpeg\";}}s:10:\"image_meta\";a:12:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"1\";s:8:\"keywords\";a:0:{}}}'),
(103,106,'_wp_attached_file','2021/11/icon-6.jpg'),
(104,106,'_wp_attachment_metadata','a:5:{s:5:\"width\";i:100;s:6:\"height\";i:100;s:4:\"file\";s:18:\"2021/11/icon-6.jpg\";s:5:\"sizes\";a:2:{s:29:\"woocommerce_gallery_thumbnail\";a:4:{s:4:\"file\";s:18:\"icon-6-100x100.jpg\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:10:\"image/jpeg\";}s:14:\"shop_thumbnail\";a:4:{s:4:\"file\";s:18:\"icon-6-100x100.jpg\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:10:\"image/jpeg\";}}s:10:\"image_meta\";a:12:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"1\";s:8:\"keywords\";a:0:{}}}'),
(105,107,'_wp_attached_file','2021/11/icon-5.jpg'),
(106,107,'_wp_attachment_metadata','a:5:{s:5:\"width\";i:100;s:6:\"height\";i:100;s:4:\"file\";s:18:\"2021/11/icon-5.jpg\";s:5:\"sizes\";a:2:{s:29:\"woocommerce_gallery_thumbnail\";a:4:{s:4:\"file\";s:18:\"icon-5-100x100.jpg\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:10:\"image/jpeg\";}s:14:\"shop_thumbnail\";a:4:{s:4:\"file\";s:18:\"icon-5-100x100.jpg\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:10:\"image/jpeg\";}}s:10:\"image_meta\";a:12:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"1\";s:8:\"keywords\";a:0:{}}}'),
(107,108,'_wp_attached_file','2021/11/icon-4.jpg'),
(108,108,'_wp_attachment_metadata','a:5:{s:5:\"width\";i:100;s:6:\"height\";i:100;s:4:\"file\";s:18:\"2021/11/icon-4.jpg\";s:5:\"sizes\";a:2:{s:29:\"woocommerce_gallery_thumbnail\";a:4:{s:4:\"file\";s:18:\"icon-4-100x100.jpg\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:10:\"image/jpeg\";}s:14:\"shop_thumbnail\";a:4:{s:4:\"file\";s:18:\"icon-4-100x100.jpg\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:10:\"image/jpeg\";}}s:10:\"image_meta\";a:12:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"1\";s:8:\"keywords\";a:0:{}}}'),
(109,109,'_wp_attached_file','2021/11/icon-3.jpg'),
(110,109,'_wp_attachment_metadata','a:5:{s:5:\"width\";i:100;s:6:\"height\";i:100;s:4:\"file\";s:18:\"2021/11/icon-3.jpg\";s:5:\"sizes\";a:2:{s:29:\"woocommerce_gallery_thumbnail\";a:4:{s:4:\"file\";s:18:\"icon-3-100x100.jpg\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:10:\"image/jpeg\";}s:14:\"shop_thumbnail\";a:4:{s:4:\"file\";s:18:\"icon-3-100x100.jpg\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:10:\"image/jpeg\";}}s:10:\"image_meta\";a:12:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"1\";s:8:\"keywords\";a:0:{}}}'),
(111,110,'_wp_attached_file','2021/11/icon-2.jpg'),
(112,110,'_wp_attachment_metadata','a:5:{s:5:\"width\";i:100;s:6:\"height\";i:100;s:4:\"file\";s:18:\"2021/11/icon-2.jpg\";s:5:\"sizes\";a:2:{s:29:\"woocommerce_gallery_thumbnail\";a:4:{s:4:\"file\";s:18:\"icon-2-100x100.jpg\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:10:\"image/jpeg\";}s:14:\"shop_thumbnail\";a:4:{s:4:\"file\";s:18:\"icon-2-100x100.jpg\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:10:\"image/jpeg\";}}s:10:\"image_meta\";a:12:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"1\";s:8:\"keywords\";a:0:{}}}'),
(113,118,'_wp_attached_file','2021/11/grow-video-bg.jpg'),
(114,118,'_wp_attachment_metadata','a:5:{s:5:\"width\";i:1920;s:6:\"height\";i:971;s:4:\"file\";s:25:\"2021/11/grow-video-bg.jpg\";s:5:\"sizes\";a:11:{s:6:\"medium\";a:4:{s:4:\"file\";s:25:\"grow-video-bg-300x152.jpg\";s:5:\"width\";i:300;s:6:\"height\";i:152;s:9:\"mime-type\";s:10:\"image/jpeg\";}s:5:\"large\";a:4:{s:4:\"file\";s:26:\"grow-video-bg-1024x518.jpg\";s:5:\"width\";i:1024;s:6:\"height\";i:518;s:9:\"mime-type\";s:10:\"image/jpeg\";}s:9:\"thumbnail\";a:4:{s:4:\"file\";s:25:\"grow-video-bg-150x150.jpg\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:10:\"image/jpeg\";}s:12:\"medium_large\";a:4:{s:4:\"file\";s:25:\"grow-video-bg-768x388.jpg\";s:5:\"width\";i:768;s:6:\"height\";i:388;s:9:\"mime-type\";s:10:\"image/jpeg\";}s:9:\"1536x1536\";a:4:{s:4:\"file\";s:26:\"grow-video-bg-1536x777.jpg\";s:5:\"width\";i:1536;s:6:\"height\";i:777;s:9:\"mime-type\";s:10:\"image/jpeg\";}s:21:\"woocommerce_thumbnail\";a:5:{s:4:\"file\";s:25:\"grow-video-bg-300x300.jpg\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/jpeg\";s:9:\"uncropped\";b:0;}s:18:\"woocommerce_single\";a:4:{s:4:\"file\";s:25:\"grow-video-bg-600x303.jpg\";s:5:\"width\";i:600;s:6:\"height\";i:303;s:9:\"mime-type\";s:10:\"image/jpeg\";}s:29:\"woocommerce_gallery_thumbnail\";a:4:{s:4:\"file\";s:25:\"grow-video-bg-100x100.jpg\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:10:\"image/jpeg\";}s:12:\"shop_catalog\";a:4:{s:4:\"file\";s:25:\"grow-video-bg-300x300.jpg\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/jpeg\";}s:11:\"shop_single\";a:4:{s:4:\"file\";s:25:\"grow-video-bg-600x303.jpg\";s:5:\"width\";i:600;s:6:\"height\";i:303;s:9:\"mime-type\";s:10:\"image/jpeg\";}s:14:\"shop_thumbnail\";a:4:{s:4:\"file\";s:25:\"grow-video-bg-100x100.jpg\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:10:\"image/jpeg\";}}s:10:\"image_meta\";a:12:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}}}'),
(115,121,'_wp_attached_file','2021/11/green_parallax.jpg'),
(116,121,'_wp_attachment_metadata','a:5:{s:5:\"width\";i:1920;s:6:\"height\";i:1338;s:4:\"file\";s:26:\"2021/11/green_parallax.jpg\";s:5:\"sizes\";a:11:{s:6:\"medium\";a:4:{s:4:\"file\";s:26:\"green_parallax-300x209.jpg\";s:5:\"width\";i:300;s:6:\"height\";i:209;s:9:\"mime-type\";s:10:\"image/jpeg\";}s:5:\"large\";a:4:{s:4:\"file\";s:27:\"green_parallax-1024x714.jpg\";s:5:\"width\";i:1024;s:6:\"height\";i:714;s:9:\"mime-type\";s:10:\"image/jpeg\";}s:9:\"thumbnail\";a:4:{s:4:\"file\";s:26:\"green_parallax-150x150.jpg\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:10:\"image/jpeg\";}s:12:\"medium_large\";a:4:{s:4:\"file\";s:26:\"green_parallax-768x535.jpg\";s:5:\"width\";i:768;s:6:\"height\";i:535;s:9:\"mime-type\";s:10:\"image/jpeg\";}s:9:\"1536x1536\";a:4:{s:4:\"file\";s:28:\"green_parallax-1536x1070.jpg\";s:5:\"width\";i:1536;s:6:\"height\";i:1070;s:9:\"mime-type\";s:10:\"image/jpeg\";}s:21:\"woocommerce_thumbnail\";a:5:{s:4:\"file\";s:26:\"green_parallax-300x300.jpg\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/jpeg\";s:9:\"uncropped\";b:0;}s:18:\"woocommerce_single\";a:4:{s:4:\"file\";s:26:\"green_parallax-600x418.jpg\";s:5:\"width\";i:600;s:6:\"height\";i:418;s:9:\"mime-type\";s:10:\"image/jpeg\";}s:29:\"woocommerce_gallery_thumbnail\";a:4:{s:4:\"file\";s:26:\"green_parallax-100x100.jpg\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:10:\"image/jpeg\";}s:12:\"shop_catalog\";a:4:{s:4:\"file\";s:26:\"green_parallax-300x300.jpg\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/jpeg\";}s:11:\"shop_single\";a:4:{s:4:\"file\";s:26:\"green_parallax-600x418.jpg\";s:5:\"width\";i:600;s:6:\"height\";i:418;s:9:\"mime-type\";s:10:\"image/jpeg\";}s:14:\"shop_thumbnail\";a:4:{s:4:\"file\";s:26:\"green_parallax-100x100.jpg\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:10:\"image/jpeg\";}}s:10:\"image_meta\";a:12:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}}}'),
(117,130,'_wp_attached_file','2021/11/product-alternative.jpg'),
(118,130,'_wp_attachment_metadata','a:5:{s:5:\"width\";i:666;s:6:\"height\";i:691;s:4:\"file\";s:31:\"2021/11/product-alternative.jpg\";s:5:\"sizes\";a:8:{s:6:\"medium\";a:4:{s:4:\"file\";s:31:\"product-alternative-289x300.jpg\";s:5:\"width\";i:289;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/jpeg\";}s:9:\"thumbnail\";a:4:{s:4:\"file\";s:31:\"product-alternative-150x150.jpg\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:10:\"image/jpeg\";}s:21:\"woocommerce_thumbnail\";a:5:{s:4:\"file\";s:31:\"product-alternative-300x300.jpg\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/jpeg\";s:9:\"uncropped\";b:0;}s:18:\"woocommerce_single\";a:4:{s:4:\"file\";s:31:\"product-alternative-600x623.jpg\";s:5:\"width\";i:600;s:6:\"height\";i:623;s:9:\"mime-type\";s:10:\"image/jpeg\";}s:29:\"woocommerce_gallery_thumbnail\";a:4:{s:4:\"file\";s:31:\"product-alternative-100x100.jpg\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:10:\"image/jpeg\";}s:12:\"shop_catalog\";a:4:{s:4:\"file\";s:31:\"product-alternative-300x300.jpg\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/jpeg\";}s:11:\"shop_single\";a:4:{s:4:\"file\";s:31:\"product-alternative-600x623.jpg\";s:5:\"width\";i:600;s:6:\"height\";i:623;s:9:\"mime-type\";s:10:\"image/jpeg\";}s:14:\"shop_thumbnail\";a:4:{s:4:\"file\";s:31:\"product-alternative-100x100.jpg\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:10:\"image/jpeg\";}}s:10:\"image_meta\";a:12:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}}}'),
(120,141,'_edit_last','1'),
(121,141,'_edit_lock','1635737144:1'),
(122,141,'wc_productdata_options','a:1:{i:0;a:10:{s:14:\"_product_block\";s:1:\"0\";s:12:\"_top_content\";s:0:\"\";s:15:\"_bottom_content\";s:0:\"\";s:11:\"_bubble_new\";s:0:\"\";s:12:\"_bubble_text\";s:0:\"\";s:17:\"_custom_tab_title\";s:0:\"\";s:11:\"_custom_tab\";s:0:\"\";s:14:\"_product_video\";s:0:\"\";s:19:\"_product_video_size\";s:0:\"\";s:24:\"_product_video_placement\";s:0:\"\";}}'),
(123,141,'total_sales','0'),
(124,141,'_tax_status','taxable'),
(125,141,'_tax_class',''),
(126,141,'_manage_stock','no'),
(127,141,'_backorders','no'),
(128,141,'_sold_individually','no'),
(129,141,'_virtual','no'),
(130,141,'_downloadable','no'),
(131,141,'_download_limit','-1'),
(132,141,'_download_expiry','-1'),
(133,141,'_stock',NULL),
(134,141,'_stock_status','instock'),
(135,141,'_wc_average_rating','0'),
(136,141,'_wc_review_count','0'),
(137,141,'_product_version','5.8.0'),
(138,142,'_wp_attached_file','2021/11/product-new-01.jpg'),
(139,142,'_wp_attachment_metadata','a:5:{s:5:\"width\";i:600;s:6:\"height\";i:852;s:4:\"file\";s:26:\"2021/11/product-new-01.jpg\";s:5:\"sizes\";a:6:{s:6:\"medium\";a:4:{s:4:\"file\";s:26:\"product-new-01-211x300.jpg\";s:5:\"width\";i:211;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/jpeg\";}s:9:\"thumbnail\";a:4:{s:4:\"file\";s:26:\"product-new-01-150x150.jpg\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:10:\"image/jpeg\";}s:21:\"woocommerce_thumbnail\";a:5:{s:4:\"file\";s:26:\"product-new-01-300x300.jpg\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/jpeg\";s:9:\"uncropped\";b:0;}s:29:\"woocommerce_gallery_thumbnail\";a:4:{s:4:\"file\";s:26:\"product-new-01-100x100.jpg\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:10:\"image/jpeg\";}s:12:\"shop_catalog\";a:4:{s:4:\"file\";s:26:\"product-new-01-300x300.jpg\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/jpeg\";}s:14:\"shop_thumbnail\";a:4:{s:4:\"file\";s:26:\"product-new-01-100x100.jpg\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:10:\"image/jpeg\";}}s:10:\"image_meta\";a:12:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}}}'),
(140,143,'_wp_attached_file','2021/11/product-new-02.jpg'),
(141,143,'_wp_attachment_metadata','a:5:{s:5:\"width\";i:600;s:6:\"height\";i:852;s:4:\"file\";s:26:\"2021/11/product-new-02.jpg\";s:5:\"sizes\";a:6:{s:6:\"medium\";a:4:{s:4:\"file\";s:26:\"product-new-02-211x300.jpg\";s:5:\"width\";i:211;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/jpeg\";}s:9:\"thumbnail\";a:4:{s:4:\"file\";s:26:\"product-new-02-150x150.jpg\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:10:\"image/jpeg\";}s:21:\"woocommerce_thumbnail\";a:5:{s:4:\"file\";s:26:\"product-new-02-300x300.jpg\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/jpeg\";s:9:\"uncropped\";b:0;}s:29:\"woocommerce_gallery_thumbnail\";a:4:{s:4:\"file\";s:26:\"product-new-02-100x100.jpg\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:10:\"image/jpeg\";}s:12:\"shop_catalog\";a:4:{s:4:\"file\";s:26:\"product-new-02-300x300.jpg\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/jpeg\";}s:14:\"shop_thumbnail\";a:4:{s:4:\"file\";s:26:\"product-new-02-100x100.jpg\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:10:\"image/jpeg\";}}s:10:\"image_meta\";a:12:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}}}'),
(142,144,'_wp_attached_file','2021/11/product-new-03.jpg'),
(143,144,'_wp_attachment_metadata','a:5:{s:5:\"width\";i:600;s:6:\"height\";i:852;s:4:\"file\";s:26:\"2021/11/product-new-03.jpg\";s:5:\"sizes\";a:6:{s:6:\"medium\";a:4:{s:4:\"file\";s:26:\"product-new-03-211x300.jpg\";s:5:\"width\";i:211;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/jpeg\";}s:9:\"thumbnail\";a:4:{s:4:\"file\";s:26:\"product-new-03-150x150.jpg\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:10:\"image/jpeg\";}s:21:\"woocommerce_thumbnail\";a:5:{s:4:\"file\";s:26:\"product-new-03-300x300.jpg\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/jpeg\";s:9:\"uncropped\";b:0;}s:29:\"woocommerce_gallery_thumbnail\";a:4:{s:4:\"file\";s:26:\"product-new-03-100x100.jpg\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:10:\"image/jpeg\";}s:12:\"shop_catalog\";a:4:{s:4:\"file\";s:26:\"product-new-03-300x300.jpg\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/jpeg\";}s:14:\"shop_thumbnail\";a:4:{s:4:\"file\";s:26:\"product-new-03-100x100.jpg\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:10:\"image/jpeg\";}}s:10:\"image_meta\";a:12:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}}}'),
(144,145,'_wp_attached_file','2021/11/product-new-04.jpg'),
(145,145,'_wp_attachment_metadata','a:5:{s:5:\"width\";i:600;s:6:\"height\";i:852;s:4:\"file\";s:26:\"2021/11/product-new-04.jpg\";s:5:\"sizes\";a:6:{s:6:\"medium\";a:4:{s:4:\"file\";s:26:\"product-new-04-211x300.jpg\";s:5:\"width\";i:211;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/jpeg\";}s:9:\"thumbnail\";a:4:{s:4:\"file\";s:26:\"product-new-04-150x150.jpg\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:10:\"image/jpeg\";}s:21:\"woocommerce_thumbnail\";a:5:{s:4:\"file\";s:26:\"product-new-04-300x300.jpg\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/jpeg\";s:9:\"uncropped\";b:0;}s:29:\"woocommerce_gallery_thumbnail\";a:4:{s:4:\"file\";s:26:\"product-new-04-100x100.jpg\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:10:\"image/jpeg\";}s:12:\"shop_catalog\";a:4:{s:4:\"file\";s:26:\"product-new-04-300x300.jpg\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/jpeg\";}s:14:\"shop_thumbnail\";a:4:{s:4:\"file\";s:26:\"product-new-04-100x100.jpg\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:10:\"image/jpeg\";}}s:10:\"image_meta\";a:12:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}}}'),
(146,146,'_wp_attached_file','2021/11/product-new-05.jpg'),
(147,146,'_wp_attachment_metadata','a:5:{s:5:\"width\";i:600;s:6:\"height\";i:852;s:4:\"file\";s:26:\"2021/11/product-new-05.jpg\";s:5:\"sizes\";a:6:{s:6:\"medium\";a:4:{s:4:\"file\";s:26:\"product-new-05-211x300.jpg\";s:5:\"width\";i:211;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/jpeg\";}s:9:\"thumbnail\";a:4:{s:4:\"file\";s:26:\"product-new-05-150x150.jpg\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:10:\"image/jpeg\";}s:21:\"woocommerce_thumbnail\";a:5:{s:4:\"file\";s:26:\"product-new-05-300x300.jpg\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/jpeg\";s:9:\"uncropped\";b:0;}s:29:\"woocommerce_gallery_thumbnail\";a:4:{s:4:\"file\";s:26:\"product-new-05-100x100.jpg\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:10:\"image/jpeg\";}s:12:\"shop_catalog\";a:4:{s:4:\"file\";s:26:\"product-new-05-300x300.jpg\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/jpeg\";}s:14:\"shop_thumbnail\";a:4:{s:4:\"file\";s:26:\"product-new-05-100x100.jpg\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:10:\"image/jpeg\";}}s:10:\"image_meta\";a:12:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}}}'),
(148,147,'_wp_attached_file','2021/11/product-new-06.jpg'),
(149,147,'_wp_attachment_metadata','a:5:{s:5:\"width\";i:600;s:6:\"height\";i:852;s:4:\"file\";s:26:\"2021/11/product-new-06.jpg\";s:5:\"sizes\";a:6:{s:6:\"medium\";a:4:{s:4:\"file\";s:26:\"product-new-06-211x300.jpg\";s:5:\"width\";i:211;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/jpeg\";}s:9:\"thumbnail\";a:4:{s:4:\"file\";s:26:\"product-new-06-150x150.jpg\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:10:\"image/jpeg\";}s:21:\"woocommerce_thumbnail\";a:5:{s:4:\"file\";s:26:\"product-new-06-300x300.jpg\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/jpeg\";s:9:\"uncropped\";b:0;}s:29:\"woocommerce_gallery_thumbnail\";a:4:{s:4:\"file\";s:26:\"product-new-06-100x100.jpg\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:10:\"image/jpeg\";}s:12:\"shop_catalog\";a:4:{s:4:\"file\";s:26:\"product-new-06-300x300.jpg\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/jpeg\";}s:14:\"shop_thumbnail\";a:4:{s:4:\"file\";s:26:\"product-new-06-100x100.jpg\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:10:\"image/jpeg\";}}s:10:\"image_meta\";a:12:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}}}'),
(150,141,'_thumbnail_id','147'),
(151,141,'_regular_price','250000'),
(152,141,'_price','250000'),
(153,148,'_wp_attached_file','2021/11/inner_header.jpg'),
(154,148,'_wp_attachment_metadata','a:5:{s:5:\"width\";i:1920;s:6:\"height\";i:1090;s:4:\"file\";s:24:\"2021/11/inner_header.jpg\";s:5:\"sizes\";a:11:{s:6:\"medium\";a:4:{s:4:\"file\";s:24:\"inner_header-300x170.jpg\";s:5:\"width\";i:300;s:6:\"height\";i:170;s:9:\"mime-type\";s:10:\"image/jpeg\";}s:5:\"large\";a:4:{s:4:\"file\";s:25:\"inner_header-1024x581.jpg\";s:5:\"width\";i:1024;s:6:\"height\";i:581;s:9:\"mime-type\";s:10:\"image/jpeg\";}s:9:\"thumbnail\";a:4:{s:4:\"file\";s:24:\"inner_header-150x150.jpg\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:10:\"image/jpeg\";}s:12:\"medium_large\";a:4:{s:4:\"file\";s:24:\"inner_header-768x436.jpg\";s:5:\"width\";i:768;s:6:\"height\";i:436;s:9:\"mime-type\";s:10:\"image/jpeg\";}s:9:\"1536x1536\";a:4:{s:4:\"file\";s:25:\"inner_header-1536x872.jpg\";s:5:\"width\";i:1536;s:6:\"height\";i:872;s:9:\"mime-type\";s:10:\"image/jpeg\";}s:21:\"woocommerce_thumbnail\";a:5:{s:4:\"file\";s:24:\"inner_header-300x300.jpg\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/jpeg\";s:9:\"uncropped\";b:0;}s:18:\"woocommerce_single\";a:4:{s:4:\"file\";s:24:\"inner_header-600x341.jpg\";s:5:\"width\";i:600;s:6:\"height\";i:341;s:9:\"mime-type\";s:10:\"image/jpeg\";}s:29:\"woocommerce_gallery_thumbnail\";a:4:{s:4:\"file\";s:24:\"inner_header-100x100.jpg\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:10:\"image/jpeg\";}s:12:\"shop_catalog\";a:4:{s:4:\"file\";s:24:\"inner_header-300x300.jpg\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/jpeg\";}s:11:\"shop_single\";a:4:{s:4:\"file\";s:24:\"inner_header-600x341.jpg\";s:5:\"width\";i:600;s:6:\"height\";i:341;s:9:\"mime-type\";s:10:\"image/jpeg\";}s:14:\"shop_thumbnail\";a:4:{s:4:\"file\";s:24:\"inner_header-100x100.jpg\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:10:\"image/jpeg\";}}s:10:\"image_meta\";a:12:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}}}'),
(168,156,'_wp_attached_file','2021/11/coldbrew-09-09_3e8a8c0b50dd477ab1735a725f09f8b4.webp'),
(169,156,'_wp_attachment_metadata','a:5:{s:5:\"width\";i:1000;s:6:\"height\";i:325;s:4:\"file\";s:60:\"2021/11/coldbrew-09-09_3e8a8c0b50dd477ab1735a725f09f8b4.webp\";s:5:\"sizes\";a:9:{s:6:\"medium\";a:4:{s:4:\"file\";s:59:\"coldbrew-09-09_3e8a8c0b50dd477ab1735a725f09f8b4-300x98.webp\";s:5:\"width\";i:300;s:6:\"height\";i:98;s:9:\"mime-type\";s:10:\"image/webp\";}s:9:\"thumbnail\";a:4:{s:4:\"file\";s:60:\"coldbrew-09-09_3e8a8c0b50dd477ab1735a725f09f8b4-150x150.webp\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:10:\"image/webp\";}s:12:\"medium_large\";a:4:{s:4:\"file\";s:60:\"coldbrew-09-09_3e8a8c0b50dd477ab1735a725f09f8b4-768x250.webp\";s:5:\"width\";i:768;s:6:\"height\";i:250;s:9:\"mime-type\";s:10:\"image/webp\";}s:21:\"woocommerce_thumbnail\";a:5:{s:4:\"file\";s:60:\"coldbrew-09-09_3e8a8c0b50dd477ab1735a725f09f8b4-300x300.webp\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/webp\";s:9:\"uncropped\";b:0;}s:18:\"woocommerce_single\";a:4:{s:4:\"file\";s:60:\"coldbrew-09-09_3e8a8c0b50dd477ab1735a725f09f8b4-600x195.webp\";s:5:\"width\";i:600;s:6:\"height\";i:195;s:9:\"mime-type\";s:10:\"image/webp\";}s:29:\"woocommerce_gallery_thumbnail\";a:4:{s:4:\"file\";s:60:\"coldbrew-09-09_3e8a8c0b50dd477ab1735a725f09f8b4-100x100.webp\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:10:\"image/webp\";}s:12:\"shop_catalog\";a:4:{s:4:\"file\";s:60:\"coldbrew-09-09_3e8a8c0b50dd477ab1735a725f09f8b4-300x300.webp\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/webp\";}s:11:\"shop_single\";a:4:{s:4:\"file\";s:60:\"coldbrew-09-09_3e8a8c0b50dd477ab1735a725f09f8b4-600x195.webp\";s:5:\"width\";i:600;s:6:\"height\";i:195;s:9:\"mime-type\";s:10:\"image/webp\";}s:14:\"shop_thumbnail\";a:4:{s:4:\"file\";s:60:\"coldbrew-09-09_3e8a8c0b50dd477ab1735a725f09f8b4-100x100.webp\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:10:\"image/webp\";}}s:10:\"image_meta\";a:12:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}}}'),
(171,157,'_regular_price','240000'),
(172,157,'total_sales','0'),
(173,157,'_tax_status','taxable'),
(174,157,'_tax_class',''),
(175,157,'_manage_stock','no'),
(176,157,'_backorders','no'),
(177,157,'_sold_individually','no'),
(178,157,'_virtual','no'),
(179,157,'_downloadable','no'),
(180,157,'_download_limit','-1'),
(181,157,'_download_expiry','-1'),
(182,157,'_thumbnail_id','145'),
(183,157,'_stock',NULL),
(184,157,'_stock_status','instock'),
(185,157,'_wc_average_rating','0'),
(186,157,'_wc_review_count','0'),
(187,157,'_product_version','5.8.0'),
(188,157,'_price','240000'),
(190,157,'wc_productdata_options','a:1:{i:0;a:10:{s:14:\"_product_block\";s:1:\"0\";s:12:\"_top_content\";s:0:\"\";s:15:\"_bottom_content\";s:0:\"\";s:11:\"_bubble_new\";s:0:\"\";s:12:\"_bubble_text\";s:0:\"\";s:17:\"_custom_tab_title\";s:0:\"\";s:11:\"_custom_tab\";s:0:\"\";s:14:\"_product_video\";s:0:\"\";s:19:\"_product_video_size\";s:0:\"\";s:24:\"_product_video_placement\";s:0:\"\";}}'),
(191,157,'_edit_lock','1635737215:1'),
(192,157,'_edit_last','1'),
(194,158,'_regular_price','280000'),
(195,158,'total_sales','0'),
(196,158,'_tax_status','taxable'),
(197,158,'_tax_class',''),
(198,158,'_manage_stock','no'),
(199,158,'_backorders','no'),
(200,158,'_sold_individually','no'),
(201,158,'_virtual','no'),
(202,158,'_downloadable','no'),
(203,158,'_download_limit','-1'),
(204,158,'_download_expiry','-1'),
(205,158,'_thumbnail_id','143'),
(206,158,'_stock',NULL),
(207,158,'_stock_status','instock'),
(208,158,'_wc_average_rating','5.00'),
(209,158,'_wc_review_count','2'),
(210,158,'_product_version','10.7.0'),
(211,158,'_price','280000'),
(214,158,'wc_productdata_options','a:1:{i:0;a:10:{s:14:\"_product_block\";s:1:\"0\";s:12:\"_top_content\";s:0:\"\";s:15:\"_bottom_content\";s:0:\"\";s:11:\"_bubble_new\";s:0:\"\";s:12:\"_bubble_text\";s:0:\"\";s:17:\"_custom_tab_title\";s:0:\"\";s:11:\"_custom_tab\";s:0:\"\";s:14:\"_product_video\";s:0:\"\";s:19:\"_product_video_size\";s:0:\"\";s:24:\"_product_video_placement\";s:0:\"\";}}'),
(215,158,'_edit_lock','1635737255:1'),
(216,158,'_edit_last','1'),
(218,159,'_regular_price','220000'),
(219,159,'total_sales','0'),
(220,159,'_tax_status','taxable'),
(221,159,'_tax_class',''),
(222,159,'_manage_stock','no'),
(223,159,'_backorders','no'),
(224,159,'_sold_individually','no'),
(225,159,'_virtual','no'),
(226,159,'_downloadable','no'),
(227,159,'_download_limit','-1'),
(228,159,'_download_expiry','-1'),
(229,159,'_thumbnail_id','142'),
(230,159,'_stock',NULL),
(231,159,'_stock_status','instock'),
(232,159,'_wc_average_rating','0'),
(233,159,'_wc_review_count','0'),
(234,159,'_product_version','5.8.0'),
(235,159,'_price','220000'),
(239,159,'wc_productdata_options','a:1:{i:0;a:10:{s:14:\"_product_block\";s:1:\"0\";s:12:\"_top_content\";s:0:\"\";s:15:\"_bottom_content\";s:0:\"\";s:11:\"_bubble_new\";s:0:\"\";s:12:\"_bubble_text\";s:0:\"\";s:17:\"_custom_tab_title\";s:0:\"\";s:11:\"_custom_tab\";s:0:\"\";s:14:\"_product_video\";s:0:\"\";s:19:\"_product_video_size\";s:0:\"\";s:24:\"_product_video_placement\";s:0:\"\";}}'),
(240,159,'_edit_lock','1635737312:1'),
(241,159,'_edit_last','1'),
(243,160,'_regular_price','250000'),
(244,160,'total_sales','0'),
(245,160,'_tax_status','taxable'),
(246,160,'_tax_class',''),
(247,160,'_manage_stock','no'),
(248,160,'_backorders','no'),
(249,160,'_sold_individually','no'),
(250,160,'_virtual','no'),
(251,160,'_downloadable','no'),
(252,160,'_download_limit','-1'),
(253,160,'_download_expiry','-1'),
(254,160,'_thumbnail_id','146'),
(255,160,'_stock',NULL),
(256,160,'_stock_status','instock'),
(257,160,'_wc_average_rating','0'),
(258,160,'_wc_review_count','0'),
(259,160,'_product_version','5.8.0'),
(260,160,'_price','250000'),
(265,160,'wc_productdata_options','a:1:{i:0;a:10:{s:14:\"_product_block\";s:1:\"0\";s:12:\"_top_content\";s:0:\"\";s:15:\"_bottom_content\";s:0:\"\";s:11:\"_bubble_new\";s:0:\"\";s:12:\"_bubble_text\";s:0:\"\";s:17:\"_custom_tab_title\";s:0:\"\";s:11:\"_custom_tab\";s:0:\"\";s:14:\"_product_video\";s:0:\"\";s:19:\"_product_video_size\";s:0:\"\";s:24:\"_product_video_placement\";s:0:\"\";}}'),
(266,160,'_edit_lock','1635737353:1'),
(267,160,'_edit_last','1'),
(269,161,'_regular_price','250000'),
(270,161,'total_sales','0'),
(271,161,'_tax_status','taxable'),
(272,161,'_tax_class',''),
(273,161,'_manage_stock','no'),
(274,161,'_backorders','no'),
(275,161,'_sold_individually','no'),
(276,161,'_virtual','no'),
(277,161,'_downloadable','no'),
(278,161,'_download_limit','-1'),
(279,161,'_download_expiry','-1'),
(280,161,'_thumbnail_id','162'),
(281,161,'_stock',NULL),
(282,161,'_stock_status','instock'),
(283,161,'_wc_average_rating','0'),
(284,161,'_wc_review_count','0'),
(285,161,'_product_version','5.8.0'),
(286,161,'_price','250000'),
(292,161,'wc_productdata_options','a:1:{i:0;a:10:{s:14:\"_product_block\";s:1:\"0\";s:12:\"_top_content\";s:0:\"\";s:15:\"_bottom_content\";s:0:\"\";s:11:\"_bubble_new\";s:0:\"\";s:12:\"_bubble_text\";s:0:\"\";s:17:\"_custom_tab_title\";s:0:\"\";s:11:\"_custom_tab\";s:0:\"\";s:14:\"_product_video\";s:0:\"\";s:19:\"_product_video_size\";s:0:\"\";s:24:\"_product_video_placement\";s:0:\"\";}}'),
(293,161,'_edit_lock','1635737417:1'),
(294,162,'_wp_attached_file','2021/11/product-new-07.jpg'),
(295,162,'_wp_attachment_metadata','a:5:{s:5:\"width\";i:600;s:6:\"height\";i:852;s:4:\"file\";s:26:\"2021/11/product-new-07.jpg\";s:5:\"sizes\";a:6:{s:6:\"medium\";a:4:{s:4:\"file\";s:26:\"product-new-07-211x300.jpg\";s:5:\"width\";i:211;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/jpeg\";}s:9:\"thumbnail\";a:4:{s:4:\"file\";s:26:\"product-new-07-150x150.jpg\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:10:\"image/jpeg\";}s:21:\"woocommerce_thumbnail\";a:5:{s:4:\"file\";s:26:\"product-new-07-300x300.jpg\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/jpeg\";s:9:\"uncropped\";b:0;}s:29:\"woocommerce_gallery_thumbnail\";a:4:{s:4:\"file\";s:26:\"product-new-07-100x100.jpg\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:10:\"image/jpeg\";}s:12:\"shop_catalog\";a:4:{s:4:\"file\";s:26:\"product-new-07-300x300.jpg\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/jpeg\";}s:14:\"shop_thumbnail\";a:4:{s:4:\"file\";s:26:\"product-new-07-100x100.jpg\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:10:\"image/jpeg\";}}s:10:\"image_meta\";a:12:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}}}'),
(296,161,'_edit_last','1'),
(298,163,'_regular_price','210000'),
(299,163,'total_sales','0'),
(300,163,'_tax_status','taxable'),
(301,163,'_tax_class',''),
(302,163,'_manage_stock','no'),
(303,163,'_backorders','no'),
(304,163,'_sold_individually','no'),
(305,163,'_virtual','no'),
(306,163,'_downloadable','no'),
(307,163,'_download_limit','-1'),
(308,163,'_download_expiry','-1'),
(309,163,'_thumbnail_id','144'),
(310,163,'_stock',NULL),
(311,163,'_stock_status','instock'),
(312,163,'_wc_average_rating','0'),
(313,163,'_wc_review_count','0'),
(314,163,'_product_version','5.8.0'),
(315,163,'_price','210000'),
(322,163,'wc_productdata_options','a:1:{i:0;a:10:{s:14:\"_product_block\";s:1:\"0\";s:12:\"_top_content\";s:0:\"\";s:15:\"_bottom_content\";s:0:\"\";s:11:\"_bubble_new\";s:0:\"\";s:12:\"_bubble_text\";s:0:\"\";s:17:\"_custom_tab_title\";s:0:\"\";s:11:\"_custom_tab\";s:0:\"\";s:14:\"_product_video\";s:0:\"\";s:19:\"_product_video_size\";s:0:\"\";s:24:\"_product_video_placement\";s:0:\"\";}}'),
(323,163,'_edit_lock','1635737582:1'),
(324,163,'_edit_last','1'),
(327,168,'_wp_attached_file','2021/11/product-bg-010.png'),
(328,168,'_wp_attachment_metadata','a:5:{s:5:\"width\";i:515;s:6:\"height\";i:620;s:4:\"file\";s:26:\"2021/11/product-bg-010.png\";s:5:\"sizes\";a:6:{s:6:\"medium\";a:4:{s:4:\"file\";s:26:\"product-bg-010-249x300.png\";s:5:\"width\";i:249;s:6:\"height\";i:300;s:9:\"mime-type\";s:9:\"image/png\";}s:9:\"thumbnail\";a:4:{s:4:\"file\";s:26:\"product-bg-010-150x150.png\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:9:\"image/png\";}s:21:\"woocommerce_thumbnail\";a:5:{s:4:\"file\";s:26:\"product-bg-010-300x300.png\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:9:\"image/png\";s:9:\"uncropped\";b:0;}s:29:\"woocommerce_gallery_thumbnail\";a:4:{s:4:\"file\";s:26:\"product-bg-010-100x100.png\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:9:\"image/png\";}s:12:\"shop_catalog\";a:4:{s:4:\"file\";s:26:\"product-bg-010-300x300.png\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:9:\"image/png\";}s:14:\"shop_thumbnail\";a:4:{s:4:\"file\";s:26:\"product-bg-010-100x100.png\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:9:\"image/png\";}}s:10:\"image_meta\";a:12:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}}}'),
(330,172,'_edit_last','1'),
(331,172,'_edit_lock','1635739245:1'),
(334,175,'_wp_attached_file','2021/11/footer-bg.jpg'),
(335,175,'_wp_attachment_metadata','a:5:{s:5:\"width\";i:1920;s:6:\"height\";i:1280;s:4:\"file\";s:21:\"2021/11/footer-bg.jpg\";s:5:\"sizes\";a:11:{s:6:\"medium\";a:4:{s:4:\"file\";s:21:\"footer-bg-300x200.jpg\";s:5:\"width\";i:300;s:6:\"height\";i:200;s:9:\"mime-type\";s:10:\"image/jpeg\";}s:5:\"large\";a:4:{s:4:\"file\";s:22:\"footer-bg-1024x683.jpg\";s:5:\"width\";i:1024;s:6:\"height\";i:683;s:9:\"mime-type\";s:10:\"image/jpeg\";}s:9:\"thumbnail\";a:4:{s:4:\"file\";s:21:\"footer-bg-150x150.jpg\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:10:\"image/jpeg\";}s:12:\"medium_large\";a:4:{s:4:\"file\";s:21:\"footer-bg-768x512.jpg\";s:5:\"width\";i:768;s:6:\"height\";i:512;s:9:\"mime-type\";s:10:\"image/jpeg\";}s:9:\"1536x1536\";a:4:{s:4:\"file\";s:23:\"footer-bg-1536x1024.jpg\";s:5:\"width\";i:1536;s:6:\"height\";i:1024;s:9:\"mime-type\";s:10:\"image/jpeg\";}s:21:\"woocommerce_thumbnail\";a:5:{s:4:\"file\";s:21:\"footer-bg-300x300.jpg\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/jpeg\";s:9:\"uncropped\";b:0;}s:18:\"woocommerce_single\";a:4:{s:4:\"file\";s:21:\"footer-bg-600x400.jpg\";s:5:\"width\";i:600;s:6:\"height\";i:400;s:9:\"mime-type\";s:10:\"image/jpeg\";}s:29:\"woocommerce_gallery_thumbnail\";a:4:{s:4:\"file\";s:21:\"footer-bg-100x100.jpg\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:10:\"image/jpeg\";}s:12:\"shop_catalog\";a:4:{s:4:\"file\";s:21:\"footer-bg-300x300.jpg\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/jpeg\";}s:11:\"shop_single\";a:4:{s:4:\"file\";s:21:\"footer-bg-600x400.jpg\";s:5:\"width\";i:600;s:6:\"height\";i:400;s:9:\"mime-type\";s:10:\"image/jpeg\";}s:14:\"shop_thumbnail\";a:4:{s:4:\"file\";s:21:\"footer-bg-100x100.jpg\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:10:\"image/jpeg\";}}s:10:\"image_meta\";a:12:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}}}'),
(336,172,'_thumbnail_id',''),
(337,179,'_wp_attached_file','2021/11/map-icon.png'),
(338,179,'_wp_attachment_metadata','a:5:{s:5:\"width\";i:240;s:6:\"height\";i:240;s:4:\"file\";s:20:\"2021/11/map-icon.png\";s:5:\"sizes\";a:3:{s:9:\"thumbnail\";a:4:{s:4:\"file\";s:20:\"map-icon-150x150.png\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:9:\"image/png\";}s:29:\"woocommerce_gallery_thumbnail\";a:4:{s:4:\"file\";s:20:\"map-icon-100x100.png\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:9:\"image/png\";}s:14:\"shop_thumbnail\";a:4:{s:4:\"file\";s:20:\"map-icon-100x100.png\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:9:\"image/png\";}}s:10:\"image_meta\";a:12:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}}}'),
(339,180,'_wp_attached_file','2021/11/phone-icon.png'),
(340,180,'_wp_attachment_metadata','a:5:{s:5:\"width\";i:240;s:6:\"height\";i:240;s:4:\"file\";s:22:\"2021/11/phone-icon.png\";s:5:\"sizes\";a:3:{s:9:\"thumbnail\";a:4:{s:4:\"file\";s:22:\"phone-icon-150x150.png\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:9:\"image/png\";}s:29:\"woocommerce_gallery_thumbnail\";a:4:{s:4:\"file\";s:22:\"phone-icon-100x100.png\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:9:\"image/png\";}s:14:\"shop_thumbnail\";a:4:{s:4:\"file\";s:22:\"phone-icon-100x100.png\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:9:\"image/png\";}}s:10:\"image_meta\";a:12:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}}}'),
(345,190,'_form','<div class=\"form-flat\">\n      [email* your-email placeholder \"Nhập địa chỉ Email\"]\n      [acceptance acceptance-146  optional] Tôi đã đọc & đồng ý với các điều khoản [/acceptance]\n      [submit class:button primary \"Đăng ký\"]\n    </div>'),
(346,190,'_mail','a:9:{s:6:\"active\";b:1;s:7:\"subject\";s:30:\"[_site_title] \"[your-subject]\"\";s:6:\"sender\";s:37:\"[_site_title] <wordpress@example.com>\";s:9:\"recipient\";s:19:\"[_site_admin_email]\";s:4:\"body\";s:217:\"Gửi đến từ: [your-name] <[your-email]>\nTiêu đề: [your-subject]\n\nNội dung thông điệp:\n[your-message]\n\n-- \nEmail này được gửi đến từ form liên hệ của website [_site_title] ([_site_url])\";s:18:\"additional_headers\";s:22:\"Reply-To: [your-email]\";s:11:\"attachments\";s:0:\"\";s:8:\"use_html\";b:0;s:13:\"exclude_blank\";b:0;}'),
(347,190,'_mail_2','a:9:{s:6:\"active\";b:0;s:7:\"subject\";s:30:\"[_site_title] \"[your-subject]\"\";s:6:\"sender\";s:37:\"[_site_title] <wordpress@example.com>\";s:9:\"recipient\";s:12:\"[your-email]\";s:4:\"body\";s:142:\"Nội dung thông điệp:\n[your-message]\n\n-- \nEmail này được gửi đến từ form liên hệ của website [_site_title] ([_site_url])\";s:18:\"additional_headers\";s:29:\"Reply-To: [_site_admin_email]\";s:11:\"attachments\";s:0:\"\";s:8:\"use_html\";b:0;s:13:\"exclude_blank\";b:0;}'),
(348,190,'_messages','a:22:{s:12:\"mail_sent_ok\";s:53:\"Xin cảm ơn, form đã được gửi thành công.\";s:12:\"mail_sent_ng\";s:118:\"Có lỗi xảy ra trong quá trình gửi. Xin vui lòng thử lại hoặc liên hệ người quản trị website.\";s:16:\"validation_error\";s:86:\"Có một hoặc nhiều mục nhập có lỗi. Vui lòng kiểm tra và thử lại.\";s:4:\"spam\";s:118:\"Có lỗi xảy ra trong quá trình gửi. Xin vui lòng thử lại hoặc liên hệ người quản trị website.\";s:12:\"accept_terms\";s:67:\"Bạn phải chấp nhận điều khoản trước khi gửi form.\";s:16:\"invalid_required\";s:28:\"Mục này là bắt buộc.\";s:16:\"invalid_too_long\";s:36:\"Nhập quá số kí tự cho phép.\";s:17:\"invalid_too_short\";s:44:\"Nhập ít hơn số kí tự tối thiểu.\";s:13:\"upload_failed\";s:36:\"Tải file lên không thành công.\";s:24:\"upload_file_type_invalid\";s:69:\"Bạn không được phép tải lên file theo định dạng này.\";s:21:\"upload_file_too_large\";s:31:\"File kích thước quá lớn.\";s:23:\"upload_failed_php_error\";s:36:\"Tải file lên không thành công.\";s:12:\"invalid_date\";s:46:\"Định dạng ngày tháng không hợp lệ.\";s:14:\"date_too_early\";s:58:\"Ngày này trước ngày sớm nhất được cho phép.\";s:13:\"date_too_late\";s:54:\"Ngày này quá ngày gần nhất được cho phép.\";s:14:\"invalid_number\";s:38:\"Định dạng số không hợp lệ.\";s:16:\"number_too_small\";s:48:\"Con số nhỏ hơn số nhỏ nhất cho phép.\";s:16:\"number_too_large\";s:48:\"Con số lớn hơn số lớn nhất cho phép.\";s:23:\"quiz_answer_not_correct\";s:30:\"Câu trả lời chưa đúng.\";s:13:\"invalid_email\";s:38:\"Địa chỉ e-mail không hợp lệ.\";s:11:\"invalid_url\";s:22:\"URL không hợp lệ.\";s:11:\"invalid_tel\";s:39:\"Số điện thoại không hợp lệ.\";}'),
(349,190,'_additional_settings',''),
(350,190,'_locale','vi'),
(369,203,'_edit_last','1'),
(370,203,'_footer','normal'),
(371,203,'_wp_page_template','page-blank.php'),
(372,203,'_edit_lock','1635741273:1'),
(377,206,'_edit_last','1'),
(378,206,'_footer','normal'),
(379,206,'_wp_page_template','page-blank.php'),
(380,206,'_edit_lock','1635741286:1'),
(381,208,'_menu_item_type','post_type'),
(382,208,'_menu_item_menu_item_parent','0'),
(383,208,'_menu_item_object_id','11'),
(384,208,'_menu_item_object','page'),
(385,208,'_menu_item_target',''),
(386,208,'_menu_item_classes','a:1:{i:0;s:0:\"\";}'),
(387,208,'_menu_item_xfn',''),
(388,208,'_menu_item_url',''),
(390,209,'_menu_item_type','post_type'),
(391,209,'_menu_item_menu_item_parent','0'),
(392,209,'_menu_item_object_id','203'),
(393,209,'_menu_item_object','page'),
(394,209,'_menu_item_target',''),
(395,209,'_menu_item_classes','a:1:{i:0;s:0:\"\";}'),
(396,209,'_menu_item_xfn',''),
(397,209,'_menu_item_url',''),
(399,210,'_menu_item_type','post_type'),
(400,210,'_menu_item_menu_item_parent','0'),
(401,210,'_menu_item_object_id','206'),
(402,210,'_menu_item_object','page'),
(403,210,'_menu_item_target',''),
(404,210,'_menu_item_classes','a:1:{i:0;s:0:\"\";}'),
(405,210,'_menu_item_xfn',''),
(406,210,'_menu_item_url',''),
(408,211,'_menu_item_type','post_type'),
(409,211,'_menu_item_menu_item_parent','0'),
(410,211,'_menu_item_object_id','23'),
(411,211,'_menu_item_object','page'),
(412,211,'_menu_item_target',''),
(413,211,'_menu_item_classes','a:1:{i:0;s:0:\"\";}'),
(414,211,'_menu_item_xfn',''),
(415,211,'_menu_item_url',''),
(417,208,'_menu_item_design','default'),
(418,208,'_menu_item_width',''),
(419,208,'_menu_item_height',''),
(420,208,'_menu_item_block',''),
(421,208,'_menu_item_behavior','hover'),
(422,208,'_menu_item_icon-type','media'),
(423,208,'_menu_item_icon-id',''),
(424,208,'_menu_item_icon-width',''),
(425,208,'_menu_item_icon-height',''),
(426,208,'_menu_item_icon-html',''),
(427,209,'_menu_item_design','default'),
(428,209,'_menu_item_width',''),
(429,209,'_menu_item_height',''),
(430,209,'_menu_item_block',''),
(431,209,'_menu_item_behavior','hover'),
(432,209,'_menu_item_icon-type','media'),
(433,209,'_menu_item_icon-id',''),
(434,209,'_menu_item_icon-width',''),
(435,209,'_menu_item_icon-height',''),
(436,209,'_menu_item_icon-html',''),
(437,211,'_menu_item_design','default'),
(438,211,'_menu_item_width',''),
(439,211,'_menu_item_height',''),
(440,211,'_menu_item_block',''),
(441,211,'_menu_item_behavior','hover'),
(442,211,'_menu_item_icon-type','media'),
(443,211,'_menu_item_icon-id',''),
(444,211,'_menu_item_icon-width',''),
(445,211,'_menu_item_icon-height',''),
(446,211,'_menu_item_icon-html',''),
(447,210,'_menu_item_design','default'),
(448,210,'_menu_item_width',''),
(449,210,'_menu_item_height',''),
(450,210,'_menu_item_block',''),
(451,210,'_menu_item_behavior','hover'),
(452,210,'_menu_item_icon-type','media'),
(453,210,'_menu_item_icon-id',''),
(454,210,'_menu_item_icon-width',''),
(455,210,'_menu_item_icon-height',''),
(456,210,'_menu_item_icon-html',''),
(463,219,'_wp_attached_file','2021/11/coffee-smoke.png'),
(464,219,'_wp_attachment_metadata','a:5:{s:5:\"width\";i:635;s:6:\"height\";i:826;s:4:\"file\";s:24:\"2021/11/coffee-smoke.png\";s:5:\"sizes\";a:8:{s:6:\"medium\";a:4:{s:4:\"file\";s:24:\"coffee-smoke-231x300.png\";s:5:\"width\";i:231;s:6:\"height\";i:300;s:9:\"mime-type\";s:9:\"image/png\";}s:9:\"thumbnail\";a:4:{s:4:\"file\";s:24:\"coffee-smoke-150x150.png\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:9:\"image/png\";}s:21:\"woocommerce_thumbnail\";a:5:{s:4:\"file\";s:24:\"coffee-smoke-300x300.png\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:9:\"image/png\";s:9:\"uncropped\";b:0;}s:18:\"woocommerce_single\";a:4:{s:4:\"file\";s:24:\"coffee-smoke-600x780.png\";s:5:\"width\";i:600;s:6:\"height\";i:780;s:9:\"mime-type\";s:9:\"image/png\";}s:29:\"woocommerce_gallery_thumbnail\";a:4:{s:4:\"file\";s:24:\"coffee-smoke-100x100.png\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:9:\"image/png\";}s:12:\"shop_catalog\";a:4:{s:4:\"file\";s:24:\"coffee-smoke-300x300.png\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:9:\"image/png\";}s:11:\"shop_single\";a:4:{s:4:\"file\";s:24:\"coffee-smoke-600x780.png\";s:5:\"width\";i:600;s:6:\"height\";i:780;s:9:\"mime-type\";s:9:\"image/png\";}s:14:\"shop_thumbnail\";a:4:{s:4:\"file\";s:24:\"coffee-smoke-100x100.png\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:9:\"image/png\";}}s:10:\"image_meta\";a:12:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}}}'),
(465,221,'_wp_attached_file','2021/11/stack-line-1.png'),
(466,221,'_wp_attachment_metadata','a:5:{s:5:\"width\";i:120;s:6:\"height\";i:120;s:4:\"file\";s:24:\"2021/11/stack-line-1.png\";s:5:\"sizes\";a:2:{s:29:\"woocommerce_gallery_thumbnail\";a:4:{s:4:\"file\";s:24:\"stack-line-1-100x100.png\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:9:\"image/png\";}s:14:\"shop_thumbnail\";a:4:{s:4:\"file\";s:24:\"stack-line-1-100x100.png\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:9:\"image/png\";}}s:10:\"image_meta\";a:12:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}}}'),
(467,221,'_flatsome_studio_id','21295'),
(468,222,'_wp_attached_file','2021/11/toa-heftiba-4xe-yVFJCvw-unsplash-1.jpg'),
(469,222,'_wp_attachment_metadata','a:5:{s:5:\"width\";i:1000;s:6:\"height\";i:1500;s:4:\"file\";s:46:\"2021/11/toa-heftiba-4xe-yVFJCvw-unsplash-1.jpg\";s:5:\"sizes\";a:10:{s:6:\"medium\";a:4:{s:4:\"file\";s:46:\"toa-heftiba-4xe-yVFJCvw-unsplash-1-200x300.jpg\";s:5:\"width\";i:200;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/jpeg\";}s:5:\"large\";a:4:{s:4:\"file\";s:47:\"toa-heftiba-4xe-yVFJCvw-unsplash-1-683x1024.jpg\";s:5:\"width\";i:683;s:6:\"height\";i:1024;s:9:\"mime-type\";s:10:\"image/jpeg\";}s:9:\"thumbnail\";a:4:{s:4:\"file\";s:46:\"toa-heftiba-4xe-yVFJCvw-unsplash-1-150x150.jpg\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:10:\"image/jpeg\";}s:12:\"medium_large\";a:4:{s:4:\"file\";s:47:\"toa-heftiba-4xe-yVFJCvw-unsplash-1-768x1152.jpg\";s:5:\"width\";i:768;s:6:\"height\";i:1152;s:9:\"mime-type\";s:10:\"image/jpeg\";}s:21:\"woocommerce_thumbnail\";a:5:{s:4:\"file\";s:46:\"toa-heftiba-4xe-yVFJCvw-unsplash-1-300x300.jpg\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/jpeg\";s:9:\"uncropped\";b:0;}s:18:\"woocommerce_single\";a:4:{s:4:\"file\";s:46:\"toa-heftiba-4xe-yVFJCvw-unsplash-1-600x900.jpg\";s:5:\"width\";i:600;s:6:\"height\";i:900;s:9:\"mime-type\";s:10:\"image/jpeg\";}s:29:\"woocommerce_gallery_thumbnail\";a:4:{s:4:\"file\";s:46:\"toa-heftiba-4xe-yVFJCvw-unsplash-1-100x100.jpg\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:10:\"image/jpeg\";}s:12:\"shop_catalog\";a:4:{s:4:\"file\";s:46:\"toa-heftiba-4xe-yVFJCvw-unsplash-1-300x300.jpg\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/jpeg\";}s:11:\"shop_single\";a:4:{s:4:\"file\";s:46:\"toa-heftiba-4xe-yVFJCvw-unsplash-1-600x900.jpg\";s:5:\"width\";i:600;s:6:\"height\";i:900;s:9:\"mime-type\";s:10:\"image/jpeg\";}s:14:\"shop_thumbnail\";a:4:{s:4:\"file\";s:46:\"toa-heftiba-4xe-yVFJCvw-unsplash-1-100x100.jpg\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:10:\"image/jpeg\";}}s:10:\"image_meta\";a:12:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}}}'),
(470,222,'_flatsome_studio_id','21640'),
(471,223,'_wp_attached_file','2021/11/group-line-1.png'),
(472,223,'_wp_attachment_metadata','a:5:{s:5:\"width\";i:96;s:6:\"height\";i:96;s:4:\"file\";s:24:\"2021/11/group-line-1.png\";s:5:\"sizes\";a:0:{}s:10:\"image_meta\";a:12:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}}}'),
(473,223,'_flatsome_studio_id','21834'),
(474,203,'_thumbnail_id',''),
(475,225,'_wp_attached_file','2021/11/brooke-cagle-BPydhzPfC8I-unsplash-1.jpg'),
(476,225,'_wp_attachment_metadata','a:5:{s:5:\"width\";i:1500;s:6:\"height\";i:1000;s:4:\"file\";s:47:\"2021/11/brooke-cagle-BPydhzPfC8I-unsplash-1.jpg\";s:5:\"sizes\";a:10:{s:6:\"medium\";a:4:{s:4:\"file\";s:47:\"brooke-cagle-BPydhzPfC8I-unsplash-1-300x200.jpg\";s:5:\"width\";i:300;s:6:\"height\";i:200;s:9:\"mime-type\";s:10:\"image/jpeg\";}s:5:\"large\";a:4:{s:4:\"file\";s:48:\"brooke-cagle-BPydhzPfC8I-unsplash-1-1024x683.jpg\";s:5:\"width\";i:1024;s:6:\"height\";i:683;s:9:\"mime-type\";s:10:\"image/jpeg\";}s:9:\"thumbnail\";a:4:{s:4:\"file\";s:47:\"brooke-cagle-BPydhzPfC8I-unsplash-1-150x150.jpg\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:10:\"image/jpeg\";}s:12:\"medium_large\";a:4:{s:4:\"file\";s:47:\"brooke-cagle-BPydhzPfC8I-unsplash-1-768x512.jpg\";s:5:\"width\";i:768;s:6:\"height\";i:512;s:9:\"mime-type\";s:10:\"image/jpeg\";}s:21:\"woocommerce_thumbnail\";a:5:{s:4:\"file\";s:47:\"brooke-cagle-BPydhzPfC8I-unsplash-1-300x300.jpg\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/jpeg\";s:9:\"uncropped\";b:0;}s:18:\"woocommerce_single\";a:4:{s:4:\"file\";s:47:\"brooke-cagle-BPydhzPfC8I-unsplash-1-600x400.jpg\";s:5:\"width\";i:600;s:6:\"height\";i:400;s:9:\"mime-type\";s:10:\"image/jpeg\";}s:29:\"woocommerce_gallery_thumbnail\";a:4:{s:4:\"file\";s:47:\"brooke-cagle-BPydhzPfC8I-unsplash-1-100x100.jpg\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:10:\"image/jpeg\";}s:12:\"shop_catalog\";a:4:{s:4:\"file\";s:47:\"brooke-cagle-BPydhzPfC8I-unsplash-1-300x300.jpg\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/jpeg\";}s:11:\"shop_single\";a:4:{s:4:\"file\";s:47:\"brooke-cagle-BPydhzPfC8I-unsplash-1-600x400.jpg\";s:5:\"width\";i:600;s:6:\"height\";i:400;s:9:\"mime-type\";s:10:\"image/jpeg\";}s:14:\"shop_thumbnail\";a:4:{s:4:\"file\";s:47:\"brooke-cagle-BPydhzPfC8I-unsplash-1-100x100.jpg\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:10:\"image/jpeg\";}}s:10:\"image_meta\";a:12:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}}}'),
(477,225,'_flatsome_studio_id','21683'),
(478,229,'_menu_item_type','taxonomy'),
(479,229,'_menu_item_menu_item_parent','0'),
(480,229,'_menu_item_object_id','1'),
(481,229,'_menu_item_object','category'),
(482,229,'_menu_item_target',''),
(483,229,'_menu_item_classes','a:1:{i:0;s:0:\"\";}'),
(484,229,'_menu_item_xfn',''),
(485,229,'_menu_item_url',''),
(487,229,'_menu_item_design','default'),
(488,229,'_menu_item_width',''),
(489,229,'_menu_item_height',''),
(490,229,'_menu_item_block',''),
(491,229,'_menu_item_behavior','hover'),
(492,229,'_menu_item_icon-type','media'),
(493,229,'_menu_item_icon-id',''),
(494,229,'_menu_item_icon-width',''),
(495,229,'_menu_item_icon-height',''),
(496,229,'_menu_item_icon-html',''),
(497,232,'_wp_attached_file','2021/11/Frame-1-1.png'),
(498,232,'_wp_attachment_metadata','a:5:{s:5:\"width\";i:798;s:6:\"height\";i:470;s:4:\"file\";s:21:\"2021/11/Frame-1-1.png\";s:5:\"sizes\";a:9:{s:6:\"medium\";a:4:{s:4:\"file\";s:21:\"Frame-1-1-300x177.png\";s:5:\"width\";i:300;s:6:\"height\";i:177;s:9:\"mime-type\";s:9:\"image/png\";}s:9:\"thumbnail\";a:4:{s:4:\"file\";s:21:\"Frame-1-1-150x150.png\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:9:\"image/png\";}s:12:\"medium_large\";a:4:{s:4:\"file\";s:21:\"Frame-1-1-768x452.png\";s:5:\"width\";i:768;s:6:\"height\";i:452;s:9:\"mime-type\";s:9:\"image/png\";}s:21:\"woocommerce_thumbnail\";a:5:{s:4:\"file\";s:21:\"Frame-1-1-300x300.png\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:9:\"image/png\";s:9:\"uncropped\";b:0;}s:18:\"woocommerce_single\";a:4:{s:4:\"file\";s:21:\"Frame-1-1-600x353.png\";s:5:\"width\";i:600;s:6:\"height\";i:353;s:9:\"mime-type\";s:9:\"image/png\";}s:29:\"woocommerce_gallery_thumbnail\";a:4:{s:4:\"file\";s:21:\"Frame-1-1-100x100.png\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:9:\"image/png\";}s:12:\"shop_catalog\";a:4:{s:4:\"file\";s:21:\"Frame-1-1-300x300.png\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:9:\"image/png\";}s:11:\"shop_single\";a:4:{s:4:\"file\";s:21:\"Frame-1-1-600x353.png\";s:5:\"width\";i:600;s:6:\"height\";i:353;s:9:\"mime-type\";s:9:\"image/png\";}s:14:\"shop_thumbnail\";a:4:{s:4:\"file\";s:21:\"Frame-1-1-100x100.png\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:9:\"image/png\";}}s:10:\"image_meta\";a:12:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}}}'),
(499,232,'_flatsome_studio_id','21079'),
(500,233,'_wp_attached_file','2021/11/Frame-2-1.png'),
(501,233,'_wp_attachment_metadata','a:5:{s:5:\"width\";i:798;s:6:\"height\";i:470;s:4:\"file\";s:21:\"2021/11/Frame-2-1.png\";s:5:\"sizes\";a:9:{s:6:\"medium\";a:4:{s:4:\"file\";s:21:\"Frame-2-1-300x177.png\";s:5:\"width\";i:300;s:6:\"height\";i:177;s:9:\"mime-type\";s:9:\"image/png\";}s:9:\"thumbnail\";a:4:{s:4:\"file\";s:21:\"Frame-2-1-150x150.png\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:9:\"image/png\";}s:12:\"medium_large\";a:4:{s:4:\"file\";s:21:\"Frame-2-1-768x452.png\";s:5:\"width\";i:768;s:6:\"height\";i:452;s:9:\"mime-type\";s:9:\"image/png\";}s:21:\"woocommerce_thumbnail\";a:5:{s:4:\"file\";s:21:\"Frame-2-1-300x300.png\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:9:\"image/png\";s:9:\"uncropped\";b:0;}s:18:\"woocommerce_single\";a:4:{s:4:\"file\";s:21:\"Frame-2-1-600x353.png\";s:5:\"width\";i:600;s:6:\"height\";i:353;s:9:\"mime-type\";s:9:\"image/png\";}s:29:\"woocommerce_gallery_thumbnail\";a:4:{s:4:\"file\";s:21:\"Frame-2-1-100x100.png\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:9:\"image/png\";}s:12:\"shop_catalog\";a:4:{s:4:\"file\";s:21:\"Frame-2-1-300x300.png\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:9:\"image/png\";}s:11:\"shop_single\";a:4:{s:4:\"file\";s:21:\"Frame-2-1-600x353.png\";s:5:\"width\";i:600;s:6:\"height\";i:353;s:9:\"mime-type\";s:9:\"image/png\";}s:14:\"shop_thumbnail\";a:4:{s:4:\"file\";s:21:\"Frame-2-1-100x100.png\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:9:\"image/png\";}}s:10:\"image_meta\";a:12:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}}}'),
(502,233,'_flatsome_studio_id','21080'),
(503,234,'_wp_attached_file','2021/11/Frame-3-1.png'),
(504,234,'_wp_attachment_metadata','a:5:{s:5:\"width\";i:798;s:6:\"height\";i:470;s:4:\"file\";s:21:\"2021/11/Frame-3-1.png\";s:5:\"sizes\";a:9:{s:6:\"medium\";a:4:{s:4:\"file\";s:21:\"Frame-3-1-300x177.png\";s:5:\"width\";i:300;s:6:\"height\";i:177;s:9:\"mime-type\";s:9:\"image/png\";}s:9:\"thumbnail\";a:4:{s:4:\"file\";s:21:\"Frame-3-1-150x150.png\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:9:\"image/png\";}s:12:\"medium_large\";a:4:{s:4:\"file\";s:21:\"Frame-3-1-768x452.png\";s:5:\"width\";i:768;s:6:\"height\";i:452;s:9:\"mime-type\";s:9:\"image/png\";}s:21:\"woocommerce_thumbnail\";a:5:{s:4:\"file\";s:21:\"Frame-3-1-300x300.png\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:9:\"image/png\";s:9:\"uncropped\";b:0;}s:18:\"woocommerce_single\";a:4:{s:4:\"file\";s:21:\"Frame-3-1-600x353.png\";s:5:\"width\";i:600;s:6:\"height\";i:353;s:9:\"mime-type\";s:9:\"image/png\";}s:29:\"woocommerce_gallery_thumbnail\";a:4:{s:4:\"file\";s:21:\"Frame-3-1-100x100.png\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:9:\"image/png\";}s:12:\"shop_catalog\";a:4:{s:4:\"file\";s:21:\"Frame-3-1-300x300.png\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:9:\"image/png\";}s:11:\"shop_single\";a:4:{s:4:\"file\";s:21:\"Frame-3-1-600x353.png\";s:5:\"width\";i:600;s:6:\"height\";i:353;s:9:\"mime-type\";s:9:\"image/png\";}s:14:\"shop_thumbnail\";a:4:{s:4:\"file\";s:21:\"Frame-3-1-100x100.png\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:9:\"image/png\";}}s:10:\"image_meta\";a:12:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}}}'),
(505,234,'_flatsome_studio_id','21081'),
(506,235,'_wp_attached_file','2021/11/Frame-4-1.png'),
(507,235,'_wp_attachment_metadata','a:5:{s:5:\"width\";i:798;s:6:\"height\";i:470;s:4:\"file\";s:21:\"2021/11/Frame-4-1.png\";s:5:\"sizes\";a:9:{s:6:\"medium\";a:4:{s:4:\"file\";s:21:\"Frame-4-1-300x177.png\";s:5:\"width\";i:300;s:6:\"height\";i:177;s:9:\"mime-type\";s:9:\"image/png\";}s:9:\"thumbnail\";a:4:{s:4:\"file\";s:21:\"Frame-4-1-150x150.png\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:9:\"image/png\";}s:12:\"medium_large\";a:4:{s:4:\"file\";s:21:\"Frame-4-1-768x452.png\";s:5:\"width\";i:768;s:6:\"height\";i:452;s:9:\"mime-type\";s:9:\"image/png\";}s:21:\"woocommerce_thumbnail\";a:5:{s:4:\"file\";s:21:\"Frame-4-1-300x300.png\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:9:\"image/png\";s:9:\"uncropped\";b:0;}s:18:\"woocommerce_single\";a:4:{s:4:\"file\";s:21:\"Frame-4-1-600x353.png\";s:5:\"width\";i:600;s:6:\"height\";i:353;s:9:\"mime-type\";s:9:\"image/png\";}s:29:\"woocommerce_gallery_thumbnail\";a:4:{s:4:\"file\";s:21:\"Frame-4-1-100x100.png\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:9:\"image/png\";}s:12:\"shop_catalog\";a:4:{s:4:\"file\";s:21:\"Frame-4-1-300x300.png\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:9:\"image/png\";}s:11:\"shop_single\";a:4:{s:4:\"file\";s:21:\"Frame-4-1-600x353.png\";s:5:\"width\";i:600;s:6:\"height\";i:353;s:9:\"mime-type\";s:9:\"image/png\";}s:14:\"shop_thumbnail\";a:4:{s:4:\"file\";s:21:\"Frame-4-1-100x100.png\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:9:\"image/png\";}}s:10:\"image_meta\";a:12:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}}}'),
(508,235,'_flatsome_studio_id','21082'),
(509,236,'_wp_attached_file','2021/11/Frame-5-1.png'),
(510,236,'_wp_attachment_metadata','a:5:{s:5:\"width\";i:798;s:6:\"height\";i:470;s:4:\"file\";s:21:\"2021/11/Frame-5-1.png\";s:5:\"sizes\";a:9:{s:6:\"medium\";a:4:{s:4:\"file\";s:21:\"Frame-5-1-300x177.png\";s:5:\"width\";i:300;s:6:\"height\";i:177;s:9:\"mime-type\";s:9:\"image/png\";}s:9:\"thumbnail\";a:4:{s:4:\"file\";s:21:\"Frame-5-1-150x150.png\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:9:\"image/png\";}s:12:\"medium_large\";a:4:{s:4:\"file\";s:21:\"Frame-5-1-768x452.png\";s:5:\"width\";i:768;s:6:\"height\";i:452;s:9:\"mime-type\";s:9:\"image/png\";}s:21:\"woocommerce_thumbnail\";a:5:{s:4:\"file\";s:21:\"Frame-5-1-300x300.png\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:9:\"image/png\";s:9:\"uncropped\";b:0;}s:18:\"woocommerce_single\";a:4:{s:4:\"file\";s:21:\"Frame-5-1-600x353.png\";s:5:\"width\";i:600;s:6:\"height\";i:353;s:9:\"mime-type\";s:9:\"image/png\";}s:29:\"woocommerce_gallery_thumbnail\";a:4:{s:4:\"file\";s:21:\"Frame-5-1-100x100.png\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:9:\"image/png\";}s:12:\"shop_catalog\";a:4:{s:4:\"file\";s:21:\"Frame-5-1-300x300.png\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:9:\"image/png\";}s:11:\"shop_single\";a:4:{s:4:\"file\";s:21:\"Frame-5-1-600x353.png\";s:5:\"width\";i:600;s:6:\"height\";i:353;s:9:\"mime-type\";s:9:\"image/png\";}s:14:\"shop_thumbnail\";a:4:{s:4:\"file\";s:21:\"Frame-5-1-100x100.png\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:9:\"image/png\";}}s:10:\"image_meta\";a:12:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}}}'),
(511,236,'_flatsome_studio_id','21083'),
(512,237,'_wp_attached_file','2021/11/Frame-6-1.png'),
(513,237,'_wp_attachment_metadata','a:5:{s:5:\"width\";i:798;s:6:\"height\";i:470;s:4:\"file\";s:21:\"2021/11/Frame-6-1.png\";s:5:\"sizes\";a:9:{s:6:\"medium\";a:4:{s:4:\"file\";s:21:\"Frame-6-1-300x177.png\";s:5:\"width\";i:300;s:6:\"height\";i:177;s:9:\"mime-type\";s:9:\"image/png\";}s:9:\"thumbnail\";a:4:{s:4:\"file\";s:21:\"Frame-6-1-150x150.png\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:9:\"image/png\";}s:12:\"medium_large\";a:4:{s:4:\"file\";s:21:\"Frame-6-1-768x452.png\";s:5:\"width\";i:768;s:6:\"height\";i:452;s:9:\"mime-type\";s:9:\"image/png\";}s:21:\"woocommerce_thumbnail\";a:5:{s:4:\"file\";s:21:\"Frame-6-1-300x300.png\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:9:\"image/png\";s:9:\"uncropped\";b:0;}s:18:\"woocommerce_single\";a:4:{s:4:\"file\";s:21:\"Frame-6-1-600x353.png\";s:5:\"width\";i:600;s:6:\"height\";i:353;s:9:\"mime-type\";s:9:\"image/png\";}s:29:\"woocommerce_gallery_thumbnail\";a:4:{s:4:\"file\";s:21:\"Frame-6-1-100x100.png\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:9:\"image/png\";}s:12:\"shop_catalog\";a:4:{s:4:\"file\";s:21:\"Frame-6-1-300x300.png\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:9:\"image/png\";}s:11:\"shop_single\";a:4:{s:4:\"file\";s:21:\"Frame-6-1-600x353.png\";s:5:\"width\";i:600;s:6:\"height\";i:353;s:9:\"mime-type\";s:9:\"image/png\";}s:14:\"shop_thumbnail\";a:4:{s:4:\"file\";s:21:\"Frame-6-1-100x100.png\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:9:\"image/png\";}}s:10:\"image_meta\";a:12:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}}}'),
(514,237,'_flatsome_studio_id','21084'),
(515,206,'_thumbnail_id',''),
(516,21,'_additional_settings',''),
(517,242,'_wp_attached_file','2021/11/light-map-icon.png'),
(518,242,'_wp_attachment_metadata','a:5:{s:5:\"width\";i:240;s:6:\"height\";i:240;s:4:\"file\";s:26:\"2021/11/light-map-icon.png\";s:5:\"sizes\";a:3:{s:9:\"thumbnail\";a:4:{s:4:\"file\";s:26:\"light-map-icon-150x150.png\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:9:\"image/png\";}s:29:\"woocommerce_gallery_thumbnail\";a:4:{s:4:\"file\";s:26:\"light-map-icon-100x100.png\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:9:\"image/png\";}s:14:\"shop_thumbnail\";a:4:{s:4:\"file\";s:26:\"light-map-icon-100x100.png\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:9:\"image/png\";}}s:10:\"image_meta\";a:12:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}}}'),
(519,243,'_wp_attached_file','2021/11/light-phone-icon.png'),
(520,243,'_wp_attachment_metadata','a:5:{s:5:\"width\";i:240;s:6:\"height\";i:240;s:4:\"file\";s:28:\"2021/11/light-phone-icon.png\";s:5:\"sizes\";a:3:{s:9:\"thumbnail\";a:4:{s:4:\"file\";s:28:\"light-phone-icon-150x150.png\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:9:\"image/png\";}s:29:\"woocommerce_gallery_thumbnail\";a:4:{s:4:\"file\";s:28:\"light-phone-icon-100x100.png\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:9:\"image/png\";}s:14:\"shop_thumbnail\";a:4:{s:4:\"file\";s:28:\"light-phone-icon-100x100.png\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:9:\"image/png\";}}s:10:\"image_meta\";a:12:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}}}'),
(521,244,'_wp_attached_file','2021/11/light-mail-fill.png'),
(522,244,'_wp_attachment_metadata','a:5:{s:5:\"width\";i:120;s:6:\"height\";i:120;s:4:\"file\";s:27:\"2021/11/light-mail-fill.png\";s:5:\"sizes\";a:2:{s:29:\"woocommerce_gallery_thumbnail\";a:4:{s:4:\"file\";s:27:\"light-mail-fill-100x100.png\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:9:\"image/png\";}s:14:\"shop_thumbnail\";a:4:{s:4:\"file\";s:27:\"light-mail-fill-100x100.png\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:9:\"image/png\";}}s:10:\"image_meta\";a:12:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}}}'),
(539,273,'_wp_attached_file','2021/11/cropped-group-line-1.png'),
(540,273,'_wp_attachment_context','site-icon'),
(541,273,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:512;s:6:\"height\";i:512;s:4:\"file\";s:32:\"2021/11/cropped-group-line-1.png\";s:8:\"filesize\";i:13005;s:5:\"sizes\";a:10:{s:6:\"medium\";a:5:{s:4:\"file\";s:32:\"cropped-group-line-1-300x300.png\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:15224;}s:9:\"thumbnail\";a:5:{s:4:\"file\";s:32:\"cropped-group-line-1-150x150.png\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:9088;}s:21:\"woocommerce_thumbnail\";a:6:{s:4:\"file\";s:32:\"cropped-group-line-1-300x300.png\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:15224;s:9:\"uncropped\";b:0;}s:29:\"woocommerce_gallery_thumbnail\";a:5:{s:4:\"file\";s:32:\"cropped-group-line-1-100x100.png\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:5629;}s:12:\"shop_catalog\";a:5:{s:4:\"file\";s:32:\"cropped-group-line-1-300x300.png\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:15224;}s:14:\"shop_thumbnail\";a:5:{s:4:\"file\";s:32:\"cropped-group-line-1-100x100.png\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:5629;}s:13:\"site_icon-270\";a:5:{s:4:\"file\";s:32:\"cropped-group-line-1-270x270.png\";s:5:\"width\";i:270;s:6:\"height\";i:270;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:14396;}s:13:\"site_icon-192\";a:5:{s:4:\"file\";s:32:\"cropped-group-line-1-192x192.png\";s:5:\"width\";i:192;s:6:\"height\";i:192;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:10036;}s:13:\"site_icon-180\";a:5:{s:4:\"file\";s:32:\"cropped-group-line-1-180x180.png\";s:5:\"width\";i:180;s:6:\"height\";i:180;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:10618;}s:12:\"site_icon-32\";a:5:{s:4:\"file\";s:30:\"cropped-group-line-1-32x32.png\";s:5:\"width\";i:32;s:6:\"height\";i:32;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:1244;}}s:10:\"image_meta\";a:12:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}}}'),
(546,281,'_wp_attached_file','2023/11/arabica-coffee-hand-written-lett-removebg-preview.png'),
(547,281,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:491;s:6:\"height\";i:508;s:4:\"file\";s:61:\"2023/11/arabica-coffee-hand-written-lett-removebg-preview.png\";s:8:\"filesize\";i:119737;s:5:\"sizes\";a:6:{s:6:\"medium\";a:5:{s:4:\"file\";s:61:\"arabica-coffee-hand-written-lett-removebg-preview-290x300.png\";s:5:\"width\";i:290;s:6:\"height\";i:300;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:57271;}s:9:\"thumbnail\";a:5:{s:4:\"file\";s:61:\"arabica-coffee-hand-written-lett-removebg-preview-150x150.png\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:21294;}s:21:\"woocommerce_thumbnail\";a:6:{s:4:\"file\";s:61:\"arabica-coffee-hand-written-lett-removebg-preview-300x300.png\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:59985;s:9:\"uncropped\";b:0;}s:29:\"woocommerce_gallery_thumbnail\";a:5:{s:4:\"file\";s:61:\"arabica-coffee-hand-written-lett-removebg-preview-100x100.png\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:11266;}s:12:\"shop_catalog\";a:5:{s:4:\"file\";s:61:\"arabica-coffee-hand-written-lett-removebg-preview-300x300.png\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:59985;}s:14:\"shop_thumbnail\";a:5:{s:4:\"file\";s:61:\"arabica-coffee-hand-written-lett-removebg-preview-100x100.png\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:11266;}}s:10:\"image_meta\";a:12:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}}}'),
(551,21,'_hash','51464b805769c059143d770c9dbb7abd42db2369'),
(552,190,'_hash','e033d9205ebc7f8b56b43a951e01fe53da80bc22'),
(553,206,'rank_math_internal_links_processed','1'),
(554,203,'rank_math_internal_links_processed','1'),
(555,172,'rank_math_internal_links_processed','1'),
(556,163,'rank_math_internal_links_processed','1'),
(557,161,'rank_math_internal_links_processed','1'),
(558,288,'_edit_lock','1776384760:1'),
(566,27,'_edit_lock','1776392117:1'),
(573,27,'rank_math_seo_score','4'),
(574,27,'_edit_last','1'),
(575,27,'_footer','normal'),
(576,27,'_wp_page_template','default'),
(577,27,'rank_math_internal_links_processed','1'),
(578,23,'_edit_lock','1776388316:1'),
(579,23,'rank_math_seo_score','7'),
(580,23,'_edit_last','1'),
(581,23,'_footer','normal'),
(582,23,'rank_math_internal_links_processed','1'),
(583,11,'rank_math_seo_score','20'),
(584,11,'rank_math_internal_links_processed','1'),
(617,27,'rank_math_lock_modified_date','1'),
(618,23,'rank_math_lock_modified_date','1'),
(644,316,'_menu_item_type','custom'),
(645,316,'_menu_item_menu_item_parent','0'),
(646,316,'_menu_item_object_id','316'),
(647,316,'_menu_item_object','custom'),
(648,316,'_menu_item_target',''),
(649,316,'_menu_item_classes','a:1:{i:0;s:0:\"\";}'),
(650,316,'_menu_item_xfn',''),
(651,316,'_menu_item_url','#pll_switcher'),
(653,208,'_wp_old_date','2021-11-01'),
(654,209,'_wp_old_date','2021-11-01'),
(655,211,'_wp_old_date','2021-11-01'),
(656,229,'_wp_old_date','2021-11-01'),
(657,210,'_wp_old_date','2021-11-01'),
(658,316,'_menu_item_design','default'),
(659,316,'_menu_item_width',''),
(660,316,'_menu_item_height',''),
(661,316,'_menu_item_block',''),
(662,316,'_menu_item_behavior','hover'),
(663,316,'_menu_item_icon-type','media'),
(664,316,'_menu_item_icon-id',''),
(665,316,'_menu_item_icon-width',''),
(666,316,'_menu_item_icon-height',''),
(667,316,'_menu_item_icon-html',''),
(668,316,'_pll_menu_item','a:6:{s:22:\"hide_if_no_translation\";i:0;s:12:\"hide_current\";i:0;s:10:\"force_home\";i:0;s:10:\"show_flags\";i:0;s:10:\"show_names\";i:1;s:8:\"dropdown\";i:0;}'),
(669,318,'_oembed_6d0a4665ea1d6f4eb5d63ceffaf5f6c4','{{unknown}}'),
(670,318,'_edit_last','1'),
(671,318,'_edit_lock','1776387332:1'),
(672,318,'rank_math_internal_links_processed','1'),
(673,318,'rank_math_seo_score','7'),
(674,318,'_footer','normal'),
(675,318,'_wp_page_template','default'),
(676,320,'_menu_item_type','post_type'),
(677,320,'_menu_item_menu_item_parent','0'),
(678,320,'_menu_item_object_id','318'),
(679,320,'_menu_item_object','page'),
(680,320,'_menu_item_target',''),
(681,320,'_menu_item_classes','a:1:{i:0;s:0:\"\";}'),
(682,320,'_menu_item_xfn',''),
(683,320,'_menu_item_url',''),
(684,318,'_oembed_311892c33d663dcfa3c1d1770bebab5f','{{unknown}}'),
(685,318,'_oembed_56a57c5b6e50ddd9d42e8f73e23be0f0','{{unknown}}'),
(704,326,'_menu_item_type',''),
(705,326,'_menu_item_menu_item_parent','0'),
(706,326,'_menu_item_object_id','-1'),
(707,326,'_menu_item_object',''),
(708,326,'_menu_item_target',''),
(709,326,'_menu_item_classes','a:1:{i:0;s:21:\"yay-currency-dropdown\";}'),
(710,326,'_menu_item_xfn',''),
(711,326,'_menu_item_url',''),
(731,320,'_menu_item_design','default'),
(732,320,'_menu_item_width',''),
(733,320,'_menu_item_height',''),
(734,320,'_menu_item_block',''),
(735,320,'_menu_item_behavior','hover'),
(736,320,'_menu_item_icon-type','media'),
(737,320,'_menu_item_icon-id',''),
(738,320,'_menu_item_icon-width',''),
(739,320,'_menu_item_icon-height',''),
(740,320,'_menu_item_icon-html',''),
(741,326,'_menu_item_design','default'),
(742,326,'_menu_item_width',''),
(743,326,'_menu_item_height',''),
(744,326,'_menu_item_block',''),
(745,326,'_menu_item_behavior','hover'),
(746,326,'_menu_item_icon-type','media'),
(747,326,'_menu_item_icon-id',''),
(748,326,'_menu_item_icon-width',''),
(749,326,'_menu_item_icon-height',''),
(750,326,'_menu_item_icon-html',''),
(787,331,'currency_position','left_space'),
(788,331,'thousand_separator','.'),
(789,331,'decimal_separator',','),
(790,331,'number_decimal','2'),
(791,331,'currency_code_position','not_display'),
(792,331,'rounding_type','disabled'),
(793,331,'rounding_value','1'),
(794,331,'subtract_amount','0'),
(795,331,'rate','1'),
(796,331,'rate_type','auto'),
(797,331,'fee','a:2:{s:4:\"type\";s:5:\"fixed\";s:5:\"value\";s:1:\"0\";}'),
(798,331,'status','1'),
(799,331,'payment_methods','a:1:{i:0;s:3:\"all\";}'),
(800,331,'countries','a:1:{i:0;s:7:\"default\";}'),
(801,332,'currency_position','right_space'),
(802,332,'currency_code_position','not_display'),
(803,332,'thousand_separator','.'),
(804,332,'decimal_separator',','),
(805,332,'number_decimal','2'),
(806,332,'rounding_type','disabled'),
(807,332,'rounding_value','1'),
(808,332,'subtract_amount','0'),
(809,332,'rate','1'),
(810,332,'rate_type','auto'),
(811,332,'fee','a:2:{s:4:\"type\";s:5:\"fixed\";s:5:\"value\";s:1:\"0\";}'),
(812,332,'status','1'),
(813,332,'payment_methods','a:1:{i:0;s:3:\"all\";}'),
(814,332,'countries','a:1:{i:0;s:7:\"default\";}'),
(815,172,'wp_statistics_words_count','83'),
(816,158,'_wc_rating_count','a:1:{i:5;i:2;}'),
(817,160,'rank_math_internal_links_processed','1'),
(818,159,'rank_math_internal_links_processed','1'),
(819,158,'rank_math_internal_links_processed','1'),
(820,157,'rank_math_internal_links_processed','1'),
(821,141,'rank_math_internal_links_processed','1'),
(822,24,'rank_math_internal_links_processed','1'),
(823,25,'rank_math_internal_links_processed','1'),
(824,26,'rank_math_internal_links_processed','1');
/*!40000 ALTER TABLE `wp_postmeta` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `wp_posts`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_posts` (
  `ID` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `post_author` bigint(20) unsigned NOT NULL DEFAULT 0,
  `post_date` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `post_date_gmt` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `post_content` longtext NOT NULL,
  `post_title` text NOT NULL,
  `post_excerpt` text NOT NULL,
  `post_status` varchar(20) NOT NULL DEFAULT 'publish',
  `comment_status` varchar(20) NOT NULL DEFAULT 'open',
  `ping_status` varchar(20) NOT NULL DEFAULT 'open',
  `post_password` varchar(255) NOT NULL DEFAULT '',
  `post_name` varchar(200) NOT NULL DEFAULT '',
  `to_ping` text NOT NULL,
  `pinged` text NOT NULL,
  `post_modified` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `post_modified_gmt` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `post_content_filtered` longtext NOT NULL,
  `post_parent` bigint(20) unsigned NOT NULL DEFAULT 0,
  `guid` varchar(255) NOT NULL DEFAULT '',
  `menu_order` int(11) NOT NULL DEFAULT 0,
  `post_type` varchar(20) NOT NULL DEFAULT 'post',
  `post_mime_type` varchar(100) NOT NULL DEFAULT '',
  `comment_count` bigint(20) NOT NULL DEFAULT 0,
  PRIMARY KEY (`ID`),
  KEY `post_name` (`post_name`(191)),
  KEY `type_status_date` (`post_type`,`post_status`,`post_date`,`ID`),
  KEY `post_parent` (`post_parent`),
  KEY `post_author` (`post_author`),
  KEY `type_status_author` (`post_type`,`post_status`,`post_author`)
) ENGINE=InnoDB AUTO_INCREMENT=338 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `wp_posts` WRITE;
/*!40000 ALTER TABLE `wp_posts` DISABLE KEYS */;
INSERT INTO `wp_posts` VALUES
(11,1,'2021-07-28 02:15:00','2021-07-28 02:15:00','[section bg=\"33\" bg_overlay=\"rgba(0, 0, 0, 0.744)\" dark=\"true\" height=\"850px\" height__sm=\"650px\"]\r\n\r\n[row h_align=\"center\" padding=\"0 0px 0px 0px\" padding__sm=\"50px 0px 0px 0px\"]\r\n\r\n[col span=\"8\" span__sm=\"12\" margin=\"-50px 0px 0px 0px\"]\r\n\r\n[ux_text text_align=\"center\" text_color=\"rgb(255,255,255)\"]\r\n<h2 style=\"font-size: 400%; line-height: 65px; font-weight: bold;\"><span style=\"color: #4d8b55; margin-bottom: 0px;\">Natural</span>\r\nArabica Coffee</h2>\r\n[/ux_text]\r\n[gap height=\"20px\"]\r\n\r\n[ux_text text_align=\"center\"]\r\n\r\nBằng việc tập trung phát triển vùng nguyên liệu, Arabica Coffee tự tin giới thiệu đến khách hàng hương vị tuyệt vời của cà phê đến từ vùng cao nguyên Lâm Đồng.\r\n\r\n[/ux_text]\r\n\r\n[/col]\r\n\r\n[/row]\r\n\r\n[/section]\r\n[section bg=\"53\" bg_size=\"original\" bg_color=\"rgb(77, 139, 85)\" padding=\"0px\" padding__sm=\"0px\" height__sm=\"100px\"]\r\n\r\n[row h_align=\"center\"]\r\n\r\n[col span=\"8\" span__sm=\"12\" margin=\"-350px 0px 0px 0px\" margin__sm=\"-150px 0px 0px 0px\"]\r\n\r\n[ux_image id=\"46\" image_size=\"original\"]\r\n\r\n[ux_text class=\"smoke\"]\r\n<div class=\"lte-effect-smoke\"><img class=\"lte-effect-item-1\" src=\"/wp-content/uploads/2021/11/coffee-smoke.png\" alt=\".\" /><img class=\"lte-effect-item-2\" src=\"/wp-content/uploads/2021/11/coffee-smoke.png\" alt=\".\" /><img class=\"lte-effect-item-3\" src=\"/wp-content/uploads/2021/11/coffee-smoke.png\" alt=\".\" /><img class=\"lte-effect-item-4\" src=\"/wp-content/uploads/2021/11/coffee-smoke.png\" alt=\".\" /><img class=\"lte-effect-item-5\" src=\"/wp-content/uploads/2021/11/coffee-smoke.png\" alt=\".\" /><img src=\"/wp-content/uploads/2021/11/coffee-smoke.png\" alt=\".\" /></div>\r\n[/ux_text]\r\n\r\n[/col]\r\n\r\n[/row]\r\n\r\n[/section]\r\n[section padding=\"50px\"]\r\n\r\n[row v_align=\"middle\"]\r\n\r\n[col span=\"6\" span__sm=\"12\"]\r\n<h2 style=\"font-size: 350%; line-height: 65px; font-weight: bold;\"><span style=\"color: #4d8b55; margin-bottom: 0px;\">\r\nArabica &amp; Robusta</span>\r\nCà phê cao cấp</h2>\r\nLà một nhà cung cấp cà phê chất lượng cao tại Việt Nam, Arabica Coffee tập trung cung ứng sản phẩm của mình đến các khách hàng là chuỗi thương hiệu cà phê, nhà hàng - khách sạn và các doanh nghiệp sản xuất cà phê thương mại.\r\n\r\n[ux_text font_size=\"1.3\"]\r\n<p style=\"font-weight: 600;\"><i class=\"fad fa-phone-square-alt\" style=\"color: #4d8b55; font-size: 130%; margin-right: 10px;\"></i>1900 600066\r\n<i class=\"fad fa-envelope-square\" style=\"color: #4d8b55; font-size: 130%; margin-right: 10px;\"></i> info@domain.com</p>\r\n[/ux_text]\r\n[button text=\"Xem thêm\" letter_case=\"lowercase\" size=\"larger\" radius=\"99\" link=\"/gioi-thieu/\"]\r\n\r\n[button text=\"Cửa hàng\" letter_case=\"lowercase\" color=\"secondary\" size=\"larger\" radius=\"99\" link=\"/cua-hang/\" class=\"btn-dark-color\"]\r\n\r\n[/col]\r\n[col span=\"6\" span__sm=\"12\" force_first=\"small\"]\r\n\r\n[ux_image id=\"63\"]\r\n\r\n[/col]\r\n\r\n[/row]\r\n\r\n[/section]\r\n[section bg=\"68\" bg_pos=\"49% 0%\" padding=\"50px\"]\r\n\r\n[row h_align=\"center\"]\r\n\r\n[col span=\"10\" span__sm=\"12\"]\r\n\r\n[ux_text text_align=\"center\"]\r\n<h3>Với mỗi sản phẩm gửi đến quý khách hàng, đội ngũ của <span style=\"color: #4d8b55;\">Arabica Coffee</span> còn gửi vào đó sự tỉ mỉ và tận tâm để giúp quý khách luôn có một trải nghiệm dịch vụ tốt nhất.</h3>\r\n[/ux_text]\r\n\r\n[/col]\r\n\r\n[/row]\r\n[row]\r\n\r\n[col span=\"3\" span__sm=\"6\"]\r\n\r\n[featured_box img=\"70\" img_width=\"300\" pos=\"center\" class=\"img-circle\"]\r\n<h3>Arabica Green</h3>\r\nHạt cà phê xanh Arabica sản xuất tại Việt Nam.\r\n\r\n[/featured_box]\r\n\r\n[/col]\r\n[col span=\"3\" span__sm=\"6\"]\r\n\r\n[featured_box img=\"73\" img_width=\"300\" pos=\"center\" class=\"img-circle\"]\r\n<h3>Arabica Roasted</h3>\r\nChủng cà phê Arabica có hạt hơi dài có từ thời Pháp.\r\n\r\n[/featured_box]\r\n\r\n[/col]\r\n[col span=\"3\" span__sm=\"6\"]\r\n\r\n[featured_box img=\"74\" img_width=\"300\" pos=\"center\" class=\"img-circle\"]\r\n<h3>Robusta Natural</h3>\r\nCà phê Arabica trồng tự nhiên tại các cao nguyên.\r\n\r\n[/featured_box]\r\n\r\n[/col]\r\n[col span=\"3\" span__sm=\"6\"]\r\n\r\n[featured_box img=\"75\" img_width=\"300\" pos=\"center\" class=\"img-circle\"]\r\n<h3>Mixed Sorts</h3>\r\nHạt cà phê pha trọn mang lại ly cà phê hương vị mới lạ.\r\n\r\n[/featured_box]\r\n\r\n[/col]\r\n\r\n[/row]\r\n\r\n[/section]\r\n[section label=\"Categories\" bg_color=\"rgb(77, 139, 85)\" padding=\"0px\" height=\"500px\"]\r\n\r\n[row style=\"collapse\" width=\"full-width\" v_align=\"middle\"]\r\n\r\n[col span=\"4\" span__sm=\"12\" span__md=\"4\"]\r\n\r\n[ux_image_box style=\"shade\" img=\"79\" image_height=\"700px\" image_hover=\"glow\" link=\"#\"]\r\n\r\n[/ux_image_box]\r\n\r\n[/col]\r\n[col span=\"4\" span__sm=\"12\" span__md=\"12\" padding=\"20% 10% 20% 10%\" padding__md=\"40px 15% 50px 15%\" align=\"left\" color=\"light\" class=\"branch-bg\"]\r\n\r\n[ux_text font_size=\"3.5\" line_height=\"1\" text_align=\"left\" text_color=\"rgb(0,0,0)\"]\r\n<h3 style=\"margin-bottom: 0px;\">Coffee</h3>\r\n[/ux_text]\r\n[ux_text font_size=\"3\" line_height=\"1\" text_align=\"left\" text_color=\"rgb(255,255,255)\"]\r\n<h3>Hương thơm đậm đà</h3>\r\n[/ux_text]\r\n[ux_text font_size=\"0.9\" text_align=\"left\"]\r\n\r\nCà phê được canh tác tập trung tại Lâm Đồng, trải qua quy trình sản xuất được kiểm soát chặt chẽ, trước khi rang thương mại nhằm đảm bảo sự tươi mới đến tay khách hàng.\r\n\r\n[/ux_text]\r\n[gap height=\"80px\"]\r\n\r\n[button text=\"Xem thêm\" letter_case=\"lowercase\" color=\"secondary\" size=\"larger\" radius=\"99\" link=\"/cua-hang/\" class=\"btn-dark-color\"]\r\n\r\n[/col]\r\n[col span=\"4\" span__sm=\"12\" span__md=\"4\"]\r\n\r\n[ux_image_box style=\"shade\" img=\"80\" image_height=\"700px\" image_hover=\"glow\" link=\"#\"]\r\n\r\n[/ux_image_box]\r\n\r\n[/col]\r\n\r\n[/row]\r\n\r\n[/section]\r\n[section padding=\"50px\"]\r\n\r\n[row v_align=\"middle\"]\r\n\r\n[col span=\"3\" span__sm=\"12\" animate=\"bounceInLeft\"]\r\n\r\n[featured_box img=\"105\" pos=\"left\"]\r\n<h3>Không hóa chất</h3>\r\nMaecenas dapibus mattis eros, at fermentum sapien malesuada sit amet. Quisque in sollicitudin eros.\r\n\r\n[/featured_box]\r\n[gap height=\"60px\"]\r\n\r\n[featured_box img=\"109\" pos=\"left\"]\r\n<h3>Cà hê nguyên chất</h3>\r\nMaecenas dapibus mattis eros, at fermentum sapien malesuada sit amet. Quisque in sollicitudin eros.\r\n\r\n[/featured_box]\r\n[gap height=\"60px\"]\r\n\r\n[featured_box img=\"107\" pos=\"left\"]\r\n<h3>Sản xuất hiện đại</h3>\r\nMaecenas dapibus mattis eros, at fermentum sapien malesuada sit amet. Quisque in sollicitudin eros.\r\n\r\n[/featured_box]\r\n\r\n[/col]\r\n[col span=\"6\" span__sm=\"12\" animate=\"bounceIn\"]\r\n\r\n[ux_image id=\"95\"]\r\n\r\n[/col]\r\n[col span=\"3\" span__sm=\"12\" animate=\"bounceInRight\"]\r\n\r\n[featured_box img=\"110\" pos=\"right\"]\r\n<h3>Đóng gói cao cấp</h3>\r\nMaecenas dapibus mattis eros, at fermentum sapien malesuada sit amet. Quisque in sollicitudin eros\r\n\r\n[/featured_box]\r\n[gap height=\"60px\"]\r\n\r\n[featured_box img=\"108\" pos=\"right\"]\r\n<h3>Phù hợp pha máy</h3>\r\nMaecenas dapibus mattis eros, at fermentum sapien malesuada sit amet. Quisque in sollicitudin eros\r\n\r\n[/featured_box]\r\n[gap height=\"60px\"]\r\n\r\n[featured_box img=\"106\" pos=\"right\"]\r\n<h3>Trọn vị cà phê</h3>\r\nMaecenas dapibus mattis eros, at fermentum sapien malesuada sit amet. Quisque in sollicitudin eros\r\n\r\n[/featured_box]\r\n\r\n[/col]\r\n\r\n[/row]\r\n\r\n[/section]\r\n[section label=\"Video Banner\" bg=\"118\" bg_overlay=\"rgba(0, 0, 0, 0.436)\" dark=\"true\" height=\"700px\" height__sm=\"400px\"]\r\n\r\n[gap height=\"50px\"]\r\n\r\n[row h_align=\"center\"]\r\n\r\n[col span=\"10\" span__sm=\"12\" span__md=\"9\" align=\"center\"]\r\n\r\n[ux_text font_size=\"3\"]\r\n<h2><span style=\"color: #4d8b55; margin-bottom: 0px;\">Hành trình thương hiệu</span>\r\nXem video</h2>\r\n[/ux_text]\r\n[video_button]\r\n\r\n[gap height=\"50px\"]\r\n\r\n[button text=\"Xem thêm\" letter_case=\"lowercase\" size=\"larger\" radius=\"99\" link=\"/category/blog/\"]\r\n\r\n[/col]\r\n\r\n[/row]\r\n\r\n[/section]\r\n[section bg=\"121\" bg_overlay=\"rgba(77, 139, 85, 0.692)\" dark=\"true\" padding=\"50px\"]\r\n\r\n[row]\r\n\r\n[col span=\"3\" span__sm=\"6\"]\r\n\r\n[ux_text text_align=\"center\"]\r\n<h2 style=\"margin-bottom: 0px; font-size: 500%;\"><span class=\"count-up\">37</span></h2>\r\n<h3>Hecta đất trồng</h3>\r\n[/ux_text]\r\n\r\n[/col]\r\n[col span=\"3\" span__sm=\"6\"]\r\n\r\n[ux_text text_align=\"center\"]\r\n<h2 style=\"margin-bottom: 0px; font-size: 500%;\"><span class=\"count-up\">1323</span></h2>\r\n<h3>Nông dân</h3>\r\n[/ux_text]\r\n\r\n[/col]\r\n[col span=\"3\" span__sm=\"6\"]\r\n\r\n[ux_text text_align=\"center\"]\r\n<h2 style=\"margin-bottom: 0px; font-size: 500%;\"><span class=\"count-up\">162</span></h2>\r\n<h3>Cửa hàng</h3>\r\n[/ux_text]\r\n\r\n[/col]\r\n[col span=\"3\" span__sm=\"6\"]\r\n\r\n[ux_text text_align=\"center\"]\r\n<h2 style=\"margin-bottom: 0px; font-size: 500%;\">55</h2>\r\n<h3>Tỉnh thành</h3>\r\n[/ux_text]\r\n\r\n[/col]\r\n\r\n[/row]\r\n\r\n[/section]\r\n[section padding=\"50px\"]\r\n\r\n[row v_align=\"middle\" h_align=\"center\"]\r\n\r\n[col span=\"8\" span__sm=\"12\"]\r\n\r\n[ux_text text_align=\"center\"]\r\n\r\n<b style=\"color: #4d8b55;\">Cửa hàng Online</b>\r\n<h2 style=\"font-size: 400%; line-height: 65px; font-weight: bold; margin-bottom: 10px;\">Sản phẩm nổi bật</h2>\r\nCà phê được rang mới mỗi ngày theo đơn hàng đáp ứng nhu cầu cho quán trên toàn Quốc.\r\n\r\n[/ux_text]\r\n\r\n[/col]\r\n[col span=\"6\" span__sm=\"12\"]\r\n\r\n[ux_image id=\"130\" width=\"95\"]\r\n\r\n[/col]\r\n[col span=\"6\" span__sm=\"12\" class=\"product-bg\"]\r\n\r\n[gap height=\"40px\"]\r\n\r\n[ux_text line_height=\"0.8\" text_color=\"rgb(226, 178, 57)\"]\r\n\r\n<i class=\"fas fa-star\"></i><i class=\"fas fa-star\"></i><i class=\"fas fa-star\"></i><i class=\"fas fa-star\"></i><i class=\"fas fa-star\"></i>\r\n[/ux_text]\r\n[ux_text font_size=\"1.7\" line_height=\"0.75\"]\r\n<h3>Ethiopia Arabica</h3>\r\n[/ux_text]\r\n\r\nCà phê Arabica được canh tác tại Cao Nguyên, nổi tiếng là những vùng canh tác cà phê chè tốt nhất tại Việt Nam, với nền đất đỏ bazan màu mỡ, địa hình núi cao hơn 1,500m có khí hậu mát mẻ quanh năm.\r\n<ul>\r\n 	<li class=\"bullet-checkmark\">Cà phê nguyên chất</li>\r\n 	<li class=\"bullet-checkmark\">Phù hợp với công thức pha máy</li>\r\n 	<li class=\"bullet-checkmark\">Đóng gói an toàn</li>\r\n 	<li class=\"bullet-checkmark\">Sản xuất tại Việt Nam</li>\r\n</ul>\r\n[ux_text font_size=\"2\"]\r\n\r\n<span class=\"price\"><del>350.000đ</del> <span style=\"font-weight: 600; color: #d12323;\">250.000đ</span></span>\r\n[/ux_text]\r\n[gap]\r\n\r\n[button text=\"Mua ngay\" letter_case=\"lowercase\" size=\"larger\" radius=\"99\" link=\"/san-pham/ethiopia-arabica/\"]\r\n\r\n[button text=\"Xem thêm\" letter_case=\"lowercase\" color=\"secondary\" size=\"larger\" radius=\"99\" link=\"/san-pham/ethiopia-arabica/\" class=\"btn-dark-color\"]\r\n\r\n[/col]\r\n[col span__sm=\"12\" align=\"center\"]\r\n\r\n[gap]\r\n\r\n[ux_products show_cat=\"0\" show_quick_view=\"0\"]\r\n\r\n[button text=\"Xem thêm\" letter_case=\"lowercase\" size=\"larger\" radius=\"99\"]\r\n\r\n[/col]\r\n\r\n[/row]\r\n\r\n[/section]','Trang chủ','','publish','closed','closed','','trang-chu','','','2026-04-17 07:40:41','2026-04-17 00:40:41','',0,'https://basic.shostweb.com/?page_id=11',0,'page','',0),
(21,1,'2021-10-29 14:22:03','2021-10-29 07:22:03','<div class=\"form-flat\">\r\n    [text* your-name  placeholder \"Tên khách hàng\"]\r\n    [email* your-email  placeholder \"Địa chỉ Email\"] \r\n    [text* your-subject  placeholder \"Tiêu để Email\"] </label>\r\n    [textarea your-message  placeholder \"Nội dung liên hệ\"]\r\n[submit \"Gửi liên hệ\"]\r\n</div>\n1\n[_site_title] \"[your-subject]\"\n[_site_title] <wordpress@example.com>\n[_site_admin_email]\nGửi đến từ: [your-name] <[your-email]>\r\nTiêu đề: [your-subject]\r\n\r\nNội dung thông điệp:\r\n[your-message]\r\n\r\n-- \r\nEmail này được gửi đến từ form liên hệ của website [_site_title] ([_site_url])\nReply-To: [your-email]\n\n\n\n\n[_site_title] \"[your-subject]\"\n[_site_title] <wordpress@example.com>\n[your-email]\nNội dung thông điệp:\r\n[your-message]\r\n\r\n-- \r\nEmail này được gửi đến từ form liên hệ của website [_site_title] ([_site_url])\nReply-To: [_site_admin_email]\n\n\n\nXin cảm ơn, form đã được gửi thành công.\nCó lỗi xảy ra trong quá trình gửi. Xin vui lòng thử lại hoặc liên hệ người quản trị website.\nCó một hoặc nhiều mục nhập có lỗi. Vui lòng kiểm tra và thử lại.\nCó lỗi xảy ra trong quá trình gửi. Xin vui lòng thử lại hoặc liên hệ người quản trị website.\nBạn phải chấp nhận điều khoản trước khi gửi form.\nMục này là bắt buộc.\nNhập quá số kí tự cho phép.\nNhập ít hơn số kí tự tối thiểu.\nTải file lên không thành công.\nBạn không được phép tải lên file theo định dạng này.\nFile kích thước quá lớn.\nTải file lên không thành công.\nĐịnh dạng ngày tháng không hợp lệ.\nNgày này trước ngày sớm nhất được cho phép.\nNgày này quá ngày gần nhất được cho phép.\nĐịnh dạng số không hợp lệ.\nCon số nhỏ hơn số nhỏ nhất cho phép.\nCon số lớn hơn số lớn nhất cho phép.\nCâu trả lời chưa đúng.\nĐịa chỉ e-mail không hợp lệ.\nURL không hợp lệ.\nSố điện thoại không hợp lệ.','Form liên hệ 1','','publish','closed','closed','','form-lien-he-1','','','2021-11-01 13:21:17','2021-11-01 06:21:17','',0,'http://localhost:8080/?post_type=wpcf7_contact_form&#038;p=21',0,'wpcf7_contact_form','',0),
(22,1,'2021-10-29 14:22:05','2021-10-29 07:22:05','','woocommerce-placeholder','','inherit','open','closed','','woocommerce-placeholder','','','2021-10-29 14:22:05','2021-10-29 07:22:05','',0,'http://localhost:8080/wp-content/uploads/2021/10/woocommerce-placeholder.png',0,'attachment','image/png',0),
(23,1,'2021-10-29 14:22:06','2021-10-29 07:22:06','..','Cửa hàng','','publish','closed','closed','','cua-hang','','','2026-04-17 07:22:30','2026-04-17 00:22:30','',0,'http://localhost:8080/cua-hang/',0,'page','',0),
(24,1,'2021-10-29 14:22:06','2021-10-29 07:22:06','<!-- wp:shortcode -->[woocommerce_cart]<!-- /wp:shortcode -->','Giỏ hàng','','publish','closed','closed','','gio-hang','','','2021-10-29 14:22:06','2021-10-29 07:22:06','',0,'http://localhost:8080/gio-hang/',0,'page','',0),
(25,1,'2021-10-29 14:22:06','2021-10-29 07:22:06','<!-- wp:shortcode -->[woocommerce_checkout]<!-- /wp:shortcode -->','Thanh toán','','publish','closed','closed','','thanh-toan','','','2021-10-29 14:22:06','2021-10-29 07:22:06','',0,'http://localhost:8080/thanh-toan/',0,'page','',0),
(26,1,'2021-10-29 14:22:06','2021-10-29 07:22:06','<!-- wp:shortcode -->[woocommerce_my_account]<!-- /wp:shortcode -->','Tài khoản','','publish','closed','closed','','tai-khoan','','','2021-10-29 14:22:06','2021-10-29 07:22:06','',0,'http://localhost:8080/tai-khoan/',0,'page','',0),
(27,1,'2026-04-17 07:18:27','2026-04-17 00:18:27','<div>Overview</div>\r\n<div></div>\r\n<div>Our refund and returns policy lasts 30 days. If 30 days have passed since your purchase, we can’t offer you a full refund or exchange.</div>\r\n<div></div>\r\n<div>To be eligible for a return, your item must be unused and in the same condition that you received it. It must also be in the original packaging.</div>\r\n<div></div>\r\n<div>Several types of goods are exempt from being returned. Perishable goods such as food, flowers, newspapers or magazines cannot be returned. We also do not accept products that are intimate or sanitary goods, hazardous materials, or flammable liquids or gases.</div>\r\n<div></div>\r\n<div>Additional non-returnable items:</div>\r\n<div></div>\r\n<div>Gift cards</div>\r\n<div>Downloadable software products</div>\r\n<div>Some health and personal care items</div>\r\n<div></div>\r\n<div>To complete your return, we require a receipt or proof of purchase.</div>\r\n<div></div>\r\n<div>Please do not send your purchase back to the manufacturer.</div>\r\n<div></div>\r\n<div>There are certain situations where only partial refunds are granted:</div>\r\n<div></div>\r\n<div>Book with obvious signs of use</div>\r\n<div>CD, DVD, VHS tape, software, video game, cassette tape, or vinyl record that has been opened.</div>\r\n<div>Any item not in its original condition, is damaged or missing parts for reasons not due to our error.</div>\r\n<div>Any item that is returned more than 30 days after delivery</div>\r\n<div>Refunds</div>\r\n<div></div>\r\n<div>Once your return is received and inspected, we will send you an email to notify you that we have received your returned item. We will also notify you of the approval or rejection of your refund.</div>\r\n<div></div>\r\n<div>If you are approved, then your refund will be processed, and a credit will automatically be applied to your credit card or original method of payment, within a certain amount of days.</div>\r\n<div></div>\r\n<div>Late or missing refunds</div>\r\n<div></div>\r\n<div>If you haven’t received a refund yet, first check your bank account again.</div>\r\n<div></div>\r\n<div>Then contact your credit card company, it may take some time before your refund is officially posted.</div>\r\n<div></div>\r\n<div>Next contact your bank. There is often some processing time before a refund is posted.</div>\r\n<div></div>\r\n<div>If you’ve done all of this and you still have not received your refund yet, please contact us at {email address}.</div>\r\n<div></div>\r\n<div>Sale items</div>\r\n<div></div>\r\n<div>Only regular priced items may be refunded. Sale items cannot be refunded.</div>\r\n<div></div>\r\n<div>Exchanges</div>\r\n<div></div>\r\n<div>We only replace items if they are defective or damaged. If you need to exchange it for the same item, send us an email at {email address} and send your item to: {physical address}.</div>\r\n<div></div>\r\n<div>Gifts</div>\r\n<div></div>\r\n<div>If the item was marked as a gift when purchased and shipped directly to you, you’ll receive a gift credit for the value of your return. Once the returned item is received, a gift certificate will be mailed to you.</div>\r\n<div></div>\r\n<div>If the item wasn’t marked as a gift when purchased, or the gift giver had the order shipped to themselves to give to you later, we will send a refund to the gift giver and they will find out about your return.</div>\r\n<div></div>\r\n<div>Shipping returns</div>\r\n<div></div>\r\n<div>To return your product, you should mail your product to: {physical address}.</div>\r\n<div></div>\r\n<div>You will be responsible for paying for your own shipping costs for returning your item. Shipping costs are non-refundable. If you receive a refund, the cost of return shipping will be deducted from your refund.</div>\r\n<div></div>\r\n<div>Depending on where you live, the time it may take for your exchanged product to reach you may vary.</div>\r\n<div></div>\r\n<div>If you are returning more expensive items, you may consider using a trackable shipping service or purchasing shipping insurance. We don’t guarantee that we will receive your returned item.</div>\r\n<div></div>\r\n<div>Need help?</div>\r\n<div></div>\r\n<div>Contact us at {email} for questions related to refunds and returns</div>','Chính sách đổi trả hàng','','publish','closed','closed','','refund_returns','','','2026-04-17 07:20:52','2026-04-17 00:20:52','',0,'http://localhost:8080/?page_id=27',0,'page','',0),
(28,1,'2021-10-29 14:53:53','2021-10-29 07:53:53','','logo-demo-coffee-shop','','inherit','open','closed','','logo-demo-coffee-shop','','','2021-10-29 14:53:53','2021-10-29 07:53:53','',0,'http://localhost:8080/wp-content/uploads/2021/10/logo-demo-coffee-shop.svg',0,'attachment','image/svg',0),
(33,1,'2021-10-29 14:57:35','2021-10-29 07:57:35','','top_BG','','inherit','open','closed','','top_bg','','','2021-10-29 14:57:35','2021-10-29 07:57:35','',0,'http://localhost:8080/wp-content/uploads/2021/10/top_BG.jpg',0,'attachment','image/jpeg',0),
(46,1,'2021-10-29 15:28:23','2021-10-29 08:28:23','','coffee-bean','','inherit','open','closed','','coffee-bean','','','2021-10-29 15:28:23','2021-10-29 08:28:23','',0,'http://localhost:8080/wp-content/uploads/2021/10/coffee-bean.png',0,'attachment','image/png',0),
(53,1,'2021-10-29 15:36:23','2021-10-29 08:36:23','','leaves_pattern_010','','inherit','open','closed','','leaves_pattern_010','','','2021-10-29 15:36:23','2021-10-29 08:36:23','',0,'http://localhost:8080/wp-content/uploads/2021/10/leaves_pattern_010.png',0,'attachment','image/png',0),
(63,1,'2021-10-29 16:07:08','2021-10-29 09:07:08','','shape_about','','inherit','open','closed','','shape_about','','','2021-10-29 16:07:08','2021-10-29 09:07:08','',0,'http://localhost:8080/wp-content/uploads/2021/10/shape_about.jpg',0,'attachment','image/jpeg',0),
(68,1,'2021-10-29 16:19:09','2021-10-29 09:19:09','','paper_bg','','inherit','open','closed','','paper_bg','','','2021-10-29 16:19:09','2021-10-29 09:19:09','',0,'http://localhost:8080/wp-content/uploads/2021/10/paper_bg.jpg',0,'attachment','image/jpeg',0),
(70,1,'2021-10-29 16:21:38','2021-10-29 09:21:38','','01_coffee','','inherit','open','closed','','01_coffee','','','2021-10-29 16:21:38','2021-10-29 09:21:38','',0,'http://localhost:8080/wp-content/uploads/2021/10/01_coffee.jpg',0,'attachment','image/jpeg',0),
(73,1,'2021-10-29 16:26:46','2021-10-29 09:26:46','','02_coffee','','inherit','open','closed','','02_coffee','','','2021-10-29 16:26:46','2021-10-29 09:26:46','',0,'http://localhost:8080/wp-content/uploads/2021/10/02_coffee.jpg',0,'attachment','image/jpeg',0),
(74,1,'2021-10-29 16:26:48','2021-10-29 09:26:48','','03_coffee','','inherit','open','closed','','03_coffee','','','2021-10-29 16:26:48','2021-10-29 09:26:48','',0,'http://localhost:8080/wp-content/uploads/2021/10/03_coffee.jpg',0,'attachment','image/jpeg',0),
(75,1,'2021-10-29 16:26:49','2021-10-29 09:26:49','','04_coffee','','inherit','open','closed','','04_coffee','','','2021-10-29 16:26:49','2021-10-29 09:26:49','',0,'http://localhost:8080/wp-content/uploads/2021/10/04_coffee.jpg',0,'attachment','image/jpeg',0),
(79,1,'2021-10-29 16:32:59','2021-10-29 09:32:59','','aroma_photo_01','','inherit','open','closed','','aroma_photo_01','','','2021-10-29 16:32:59','2021-10-29 09:32:59','',0,'http://localhost:8080/wp-content/uploads/2021/10/aroma_photo_01.jpg',0,'attachment','image/jpeg',0),
(80,1,'2021-10-29 16:33:29','2021-10-29 09:33:29','','aroma_photo_02','','inherit','open','closed','','aroma_photo_02','','','2021-10-29 16:33:29','2021-10-29 09:33:29','',0,'http://localhost:8080/wp-content/uploads/2021/10/aroma_photo_02.jpg',0,'attachment','image/jpeg',0),
(90,1,'2021-10-29 16:42:27','2021-10-29 09:42:27','','branch-bg','','inherit','open','closed','','branch-bg','','','2021-10-29 16:42:27','2021-10-29 09:42:27','',0,'http://localhost:8080/wp-content/uploads/2021/10/branch-bg.png',0,'attachment','image/png',0),
(95,1,'2021-10-29 16:46:57','2021-10-29 09:46:57','','CUP_collage','','inherit','open','closed','','cup_collage','','','2021-10-29 16:46:57','2021-10-29 09:46:57','',0,'http://localhost:8080/wp-content/uploads/2021/10/CUP_collage.jpg',0,'attachment','image/jpeg',0),
(105,1,'2021-11-01 09:31:34','2021-11-01 02:31:34','','icon-1','','inherit','open','closed','','icon-1','','','2021-11-01 09:31:34','2021-11-01 02:31:34','',0,'http://localhost:8080/wp-content/uploads/2021/11/icon-1.jpg',0,'attachment','image/jpeg',0),
(106,1,'2021-11-01 09:32:14','2021-11-01 02:32:14','','icon-6','','inherit','open','closed','','icon-6','','','2021-11-01 09:32:14','2021-11-01 02:32:14','',0,'http://localhost:8080/wp-content/uploads/2021/11/icon-6.jpg',0,'attachment','image/jpeg',0),
(107,1,'2021-11-01 09:32:16','2021-11-01 02:32:16','','icon-5','','inherit','open','closed','','icon-5','','','2021-11-01 09:32:16','2021-11-01 02:32:16','',0,'http://localhost:8080/wp-content/uploads/2021/11/icon-5.jpg',0,'attachment','image/jpeg',0),
(108,1,'2021-11-01 09:32:17','2021-11-01 02:32:17','','icon-4','','inherit','open','closed','','icon-4','','','2021-11-01 09:32:17','2021-11-01 02:32:17','',0,'http://localhost:8080/wp-content/uploads/2021/11/icon-4.jpg',0,'attachment','image/jpeg',0),
(109,1,'2021-11-01 09:32:18','2021-11-01 02:32:18','','icon-3','','inherit','open','closed','','icon-3','','','2021-11-01 09:32:18','2021-11-01 02:32:18','',0,'http://localhost:8080/wp-content/uploads/2021/11/icon-3.jpg',0,'attachment','image/jpeg',0),
(110,1,'2021-11-01 09:32:20','2021-11-01 02:32:20','','icon-2','','inherit','open','closed','','icon-2','','','2021-11-01 09:32:20','2021-11-01 02:32:20','',0,'http://localhost:8080/wp-content/uploads/2021/11/icon-2.jpg',0,'attachment','image/jpeg',0),
(118,1,'2021-11-01 09:38:11','2021-11-01 02:38:11','','grow-video-bg','','inherit','open','closed','','grow-video-bg','','','2021-11-01 09:38:11','2021-11-01 02:38:11','',0,'http://localhost:8080/wp-content/uploads/2021/11/grow-video-bg.jpg',0,'attachment','image/jpeg',0),
(121,1,'2021-11-01 09:47:28','2021-11-01 02:47:28','','green_parallax','','inherit','open','closed','','green_parallax','','','2021-11-01 09:47:28','2021-11-01 02:47:28','',0,'http://localhost:8080/wp-content/uploads/2021/11/green_parallax.jpg',0,'attachment','image/jpeg',0),
(130,1,'2021-11-01 09:56:50','2021-11-01 02:56:50','','product-alternative','','inherit','open','closed','','product-alternative','','','2021-11-01 09:56:50','2021-11-01 02:56:50','',0,'http://localhost:8080/wp-content/uploads/2021/11/product-alternative.jpg',0,'attachment','image/jpeg',0),
(141,1,'2021-11-01 10:18:14','2021-11-01 03:18:14','Cà phê Arabica được canh tác tại Cao Nguyên, nổi tiếng là những vùng canh tác cà phê chè tốt nhất tại Việt Nam, với nền đất đỏ bazan màu mỡ, địa hình núi cao hơn 1,500m có khí hậu mát mẻ quanh năm, kết hợp với kỹ thuật canh tác và sơ chế được kiểm soát kỹ lưỡng giúp hạt Arabica thành phẩm có vị ngọt tinh tế, hương thơm dịu dàng và thể chất nhẹ nhàng đặc trưng.\r\n\r\n<a href=\"http://localhost:8080/wp-content/uploads/2021/11/coldbrew-09-09_3e8a8c0b50dd477ab1735a725f09f8b4.webp\"><img class=\"size-full wp-image-156 aligncenter\" src=\"http://localhost:8080/wp-content/uploads/2021/11/coldbrew-09-09_3e8a8c0b50dd477ab1735a725f09f8b4.webp\" alt=\"\" width=\"1000\" height=\"325\" /></a>','Peru Whole Bean','<ul>\r\n 	<li>100% cà phê rang mộc nguyên chất</li>\r\n 	<li>Phù hợp với công thức pha máy của người Ý bao gồm các món uống trên nền Espresso. Có thể sử dụng để ngâm cà phê Cold Brew cho ra hương vị trọn vẹn và thanh mát.</li>\r\n 	<li>Khối lượng: 250Gr | 500Gr | 100Gr (gói dùng thử)</li>\r\n 	<li>Đóng gói: Túi zip có van 1 chiều - giúp bảo quản cà phê tốt hơn, tránh bị ôi thiu</li>\r\n 	<li>Hạn sử dụng: 12 tháng kể từ ngày sản xuất</li>\r\n 	<li>Xuất xứ: Việt Nam</li>\r\n</ul>','publish','open','closed','','peru-whole-bean','','','2021-11-01 10:25:55','2021-11-01 03:25:55','',0,'http://localhost:8080/?post_type=product&#038;p=141',0,'product','',0),
(142,1,'2021-11-01 10:18:30','2021-11-01 03:18:30','','product-new-01','','inherit','open','closed','','product-new-01','','','2021-11-01 10:18:30','2021-11-01 03:18:30','',141,'http://localhost:8080/wp-content/uploads/2021/11/product-new-01.jpg',0,'attachment','image/jpeg',0),
(143,1,'2021-11-01 10:18:31','2021-11-01 03:18:31','','product-new-02','','inherit','open','closed','','product-new-02','','','2021-11-01 10:18:31','2021-11-01 03:18:31','',141,'http://localhost:8080/wp-content/uploads/2021/11/product-new-02.jpg',0,'attachment','image/jpeg',0),
(144,1,'2021-11-01 10:18:33','2021-11-01 03:18:33','','product-new-03','','inherit','open','closed','','product-new-03','','','2021-11-01 10:18:33','2021-11-01 03:18:33','',141,'http://localhost:8080/wp-content/uploads/2021/11/product-new-03.jpg',0,'attachment','image/jpeg',0),
(145,1,'2021-11-01 10:18:34','2021-11-01 03:18:34','','product-new-04','','inherit','open','closed','','product-new-04','','','2021-11-01 10:18:34','2021-11-01 03:18:34','',141,'http://localhost:8080/wp-content/uploads/2021/11/product-new-04.jpg',0,'attachment','image/jpeg',0),
(146,1,'2021-11-01 10:18:36','2021-11-01 03:18:36','','product-new-05','','inherit','open','closed','','product-new-05','','','2021-11-01 10:18:36','2021-11-01 03:18:36','',141,'http://localhost:8080/wp-content/uploads/2021/11/product-new-05.jpg',0,'attachment','image/jpeg',0),
(147,1,'2021-11-01 10:18:38','2021-11-01 03:18:38','','product-new-06','','inherit','open','closed','','product-new-06','','','2021-11-01 10:18:38','2021-11-01 03:18:38','',141,'http://localhost:8080/wp-content/uploads/2021/11/product-new-06.jpg',0,'attachment','image/jpeg',0),
(148,1,'2021-11-01 10:20:32','2021-11-01 03:20:32','','inner_header','','inherit','open','closed','','inner_header','','','2021-11-01 10:20:32','2021-11-01 03:20:32','',0,'http://localhost:8080/wp-content/uploads/2021/11/inner_header.jpg',0,'attachment','image/jpeg',0),
(156,1,'2021-11-01 10:25:36','2021-11-01 03:25:36','','coldbrew-09-09_3e8a8c0b50dd477ab1735a725f09f8b4','','inherit','open','closed','','coldbrew-09-09_3e8a8c0b50dd477ab1735a725f09f8b4','','','2021-11-01 10:25:36','2021-11-01 03:25:36','',141,'http://localhost:8080/wp-content/uploads/2021/11/coldbrew-09-09_3e8a8c0b50dd477ab1735a725f09f8b4.webp',0,'attachment','image/webp',0),
(157,1,'2021-11-01 10:28:15','2021-11-01 03:28:15','Cà phê Arabica được canh tác tại Cao Nguyên, nổi tiếng là những vùng canh tác cà phê chè tốt nhất tại Việt Nam, với nền đất đỏ bazan màu mỡ, địa hình núi cao hơn 1,500m có khí hậu mát mẻ quanh năm, kết hợp với kỹ thuật canh tác và sơ chế được kiểm soát kỹ lưỡng giúp hạt Arabica thành phẩm có vị ngọt tinh tế, hương thơm dịu dàng và thể chất nhẹ nhàng đặc trưng.\r\n\r\n<a href=\"http://localhost:8080/wp-content/uploads/2021/11/coldbrew-09-09_3e8a8c0b50dd477ab1735a725f09f8b4.webp\"><img class=\"size-full wp-image-156 aligncenter\" src=\"http://localhost:8080/wp-content/uploads/2021/11/coldbrew-09-09_3e8a8c0b50dd477ab1735a725f09f8b4.webp\" alt=\"\" width=\"1000\" height=\"325\" /></a>','Ethiopia Organic Mix','<ul>\r\n 	<li>100% cà phê rang mộc nguyên chất</li>\r\n 	<li>Phù hợp với công thức pha máy của người Ý bao gồm các món uống trên nền Espresso. Có thể sử dụng để ngâm cà phê Cold Brew cho ra hương vị trọn vẹn và thanh mát.</li>\r\n 	<li>Khối lượng: 250Gr | 500Gr | 100Gr (gói dùng thử)</li>\r\n 	<li>Đóng gói: Túi zip có van 1 chiều - giúp bảo quản cà phê tốt hơn, tránh bị ôi thiu</li>\r\n 	<li>Hạn sử dụng: 12 tháng kể từ ngày sản xuất</li>\r\n 	<li>Xuất xứ: Việt Nam</li>\r\n</ul>','publish','open','closed','','ethiopia-organic-mix','','','2021-11-01 10:29:11','2021-11-01 03:29:11','',0,'http://localhost:8080/?post_type=product&#038;p=157',0,'product','',0),
(158,1,'2021-11-01 10:29:23','2021-11-01 03:29:23','Cà phê Arabica được canh tác tại Cao Nguyên, nổi tiếng là những vùng canh tác cà phê chè tốt nhất tại Việt Nam, với nền đất đỏ bazan màu mỡ, địa hình núi cao hơn 1,500m có khí hậu mát mẻ quanh năm, kết hợp với kỹ thuật canh tác và sơ chế được kiểm soát kỹ lưỡng giúp hạt Arabica thành phẩm có vị ngọt tinh tế, hương thơm dịu dàng và thể chất nhẹ nhàng đặc trưng.\r\n\r\n<a href=\"http://localhost:8080/wp-content/uploads/2021/11/coldbrew-09-09_3e8a8c0b50dd477ab1735a725f09f8b4.webp\"><img class=\"size-full wp-image-156 aligncenter\" src=\"http://localhost:8080/wp-content/uploads/2021/11/coldbrew-09-09_3e8a8c0b50dd477ab1735a725f09f8b4.webp\" alt=\"\" width=\"1000\" height=\"325\" /></a>','Columbia Organic','<ul>\r\n 	<li>100% cà phê rang mộc nguyên chất</li>\r\n 	<li>Phù hợp với công thức pha máy của người Ý bao gồm các món uống trên nền Espresso. Có thể sử dụng để ngâm cà phê Cold Brew cho ra hương vị trọn vẹn và thanh mát.</li>\r\n 	<li>Khối lượng: 250Gr | 500Gr | 100Gr (gói dùng thử)</li>\r\n 	<li>Đóng gói: Túi zip có van 1 chiều - giúp bảo quản cà phê tốt hơn, tránh bị ôi thiu</li>\r\n 	<li>Hạn sử dụng: 12 tháng kể từ ngày sản xuất</li>\r\n 	<li>Xuất xứ: Việt Nam</li>\r\n</ul>','publish','open','closed','','columbia-organic','','','2026-04-17 09:16:23','2026-04-17 02:16:23','',0,'http://localhost:8080/?post_type=product&#038;p=158',0,'product','',0),
(159,1,'2021-11-01 10:30:05','2021-11-01 03:30:05','Cà phê Arabica được canh tác tại Cao Nguyên, nổi tiếng là những vùng canh tác cà phê chè tốt nhất tại Việt Nam, với nền đất đỏ bazan màu mỡ, địa hình núi cao hơn 1,500m có khí hậu mát mẻ quanh năm, kết hợp với kỹ thuật canh tác và sơ chế được kiểm soát kỹ lưỡng giúp hạt Arabica thành phẩm có vị ngọt tinh tế, hương thơm dịu dàng và thể chất nhẹ nhàng đặc trưng.\r\n\r\n<a href=\"http://localhost:8080/wp-content/uploads/2021/11/coldbrew-09-09_3e8a8c0b50dd477ab1735a725f09f8b4.webp\"><img class=\"size-full wp-image-156 aligncenter\" src=\"http://localhost:8080/wp-content/uploads/2021/11/coldbrew-09-09_3e8a8c0b50dd477ab1735a725f09f8b4.webp\" alt=\"\" width=\"1000\" height=\"325\" /></a>','Ethiopia Robusta','<ul>\r\n 	<li>100% cà phê rang mộc nguyên chất</li>\r\n 	<li>Phù hợp với công thức pha máy của người Ý bao gồm các món uống trên nền Espresso. Có thể sử dụng để ngâm cà phê Cold Brew cho ra hương vị trọn vẹn và thanh mát.</li>\r\n 	<li>Khối lượng: 250Gr | 500Gr | 100Gr (gói dùng thử)</li>\r\n 	<li>Đóng gói: Túi zip có van 1 chiều - giúp bảo quản cà phê tốt hơn, tránh bị ôi thiu</li>\r\n 	<li>Hạn sử dụng: 12 tháng kể từ ngày sản xuất</li>\r\n 	<li>Xuất xứ: Việt Nam</li>\r\n</ul>','publish','open','closed','','ethiopia-robusta','','','2021-11-01 10:30:42','2021-11-01 03:30:42','',0,'http://localhost:8080/?post_type=product&#038;p=159',0,'product','',0),
(160,1,'2021-11-01 10:30:59','2021-11-01 03:30:59','Cà phê Arabica được canh tác tại Cao Nguyên, nổi tiếng là những vùng canh tác cà phê chè tốt nhất tại Việt Nam, với nền đất đỏ bazan màu mỡ, địa hình núi cao hơn 1,500m có khí hậu mát mẻ quanh năm, kết hợp với kỹ thuật canh tác và sơ chế được kiểm soát kỹ lưỡng giúp hạt Arabica thành phẩm có vị ngọt tinh tế, hương thơm dịu dàng và thể chất nhẹ nhàng đặc trưng.\r\n\r\n<a href=\"http://localhost:8080/wp-content/uploads/2021/11/coldbrew-09-09_3e8a8c0b50dd477ab1735a725f09f8b4.webp\"><img class=\"size-full wp-image-156 aligncenter\" src=\"http://localhost:8080/wp-content/uploads/2021/11/coldbrew-09-09_3e8a8c0b50dd477ab1735a725f09f8b4.webp\" alt=\"\" width=\"1000\" height=\"325\" /></a>','Ethiopia Arabica','<ul>\r\n 	<li>100% cà phê rang mộc nguyên chất</li>\r\n 	<li>Phù hợp với công thức pha máy của người Ý bao gồm các món uống trên nền Espresso. Có thể sử dụng để ngâm cà phê Cold Brew cho ra hương vị trọn vẹn và thanh mát.</li>\r\n 	<li>Khối lượng: 250Gr | 500Gr | 100Gr (gói dùng thử)</li>\r\n 	<li>Đóng gói: Túi zip có van 1 chiều - giúp bảo quản cà phê tốt hơn, tránh bị ôi thiu</li>\r\n 	<li>Hạn sử dụng: 12 tháng kể từ ngày sản xuất</li>\r\n 	<li>Xuất xứ: Việt Nam</li>\r\n</ul>','publish','open','closed','','ethiopia-arabica','','','2021-11-01 10:31:31','2021-11-01 03:31:31','',0,'http://localhost:8080/?post_type=product&#038;p=160',0,'product','',0),
(161,1,'2021-11-01 10:31:42','2021-11-01 03:31:42','Cà phê Arabica được canh tác tại Cao Nguyên, nổi tiếng là những vùng canh tác cà phê chè tốt nhất tại Việt Nam, với nền đất đỏ bazan màu mỡ, địa hình núi cao hơn 1,500m có khí hậu mát mẻ quanh năm, kết hợp với kỹ thuật canh tác và sơ chế được kiểm soát kỹ lưỡng giúp hạt Arabica thành phẩm có vị ngọt tinh tế, hương thơm dịu dàng và thể chất nhẹ nhàng đặc trưng.\r\n\r\n<a href=\"http://localhost:8080/wp-content/uploads/2021/11/coldbrew-09-09_3e8a8c0b50dd477ab1735a725f09f8b4.webp\"><img class=\"size-full wp-image-156 aligncenter\" src=\"http://localhost:8080/wp-content/uploads/2021/11/coldbrew-09-09_3e8a8c0b50dd477ab1735a725f09f8b4.webp\" alt=\"\" width=\"1000\" height=\"325\" /></a>','Nicaragua Traditional','<ul>\r\n 	<li>100% cà phê rang mộc nguyên chất</li>\r\n 	<li>Phù hợp với công thức pha máy của người Ý bao gồm các món uống trên nền Espresso. Có thể sử dụng để ngâm cà phê Cold Brew cho ra hương vị trọn vẹn và thanh mát.</li>\r\n 	<li>Khối lượng: 250Gr | 500Gr | 100Gr (gói dùng thử)</li>\r\n 	<li>Đóng gói: Túi zip có van 1 chiều - giúp bảo quản cà phê tốt hơn, tránh bị ôi thiu</li>\r\n 	<li>Hạn sử dụng: 12 tháng kể từ ngày sản xuất</li>\r\n 	<li>Xuất xứ: Việt Nam</li>\r\n</ul>','publish','open','closed','','nicaragua-traditional','','','2021-11-01 10:32:35','2021-11-01 03:32:35','',0,'http://localhost:8080/?post_type=product&#038;p=161',0,'product','',0),
(162,1,'2021-11-01 10:32:31','2021-11-01 03:32:31','','product-new-07','','inherit','open','closed','','product-new-07','','','2021-11-01 10:32:31','2021-11-01 03:32:31','',161,'http://localhost:8080/wp-content/uploads/2021/11/product-new-07.jpg',0,'attachment','image/jpeg',0),
(163,1,'2021-11-01 10:32:45','2021-11-01 03:32:45','Cà phê Arabica được canh tác tại Cao Nguyên, nổi tiếng là những vùng canh tác cà phê chè tốt nhất tại Việt Nam, với nền đất đỏ bazan màu mỡ, địa hình núi cao hơn 1,500m có khí hậu mát mẻ quanh năm, kết hợp với kỹ thuật canh tác và sơ chế được kiểm soát kỹ lưỡng giúp hạt Arabica thành phẩm có vị ngọt tinh tế, hương thơm dịu dàng và thể chất nhẹ nhàng đặc trưng.\r\n\r\n<a href=\"http://localhost:8080/wp-content/uploads/2021/11/coldbrew-09-09_3e8a8c0b50dd477ab1735a725f09f8b4.webp\"><img class=\"size-full wp-image-156 aligncenter\" src=\"http://localhost:8080/wp-content/uploads/2021/11/coldbrew-09-09_3e8a8c0b50dd477ab1735a725f09f8b4.webp\" alt=\"\" width=\"1000\" height=\"325\" /></a>','Nicaragua 100% Arabica','<ul>\r\n 	<li>100% cà phê rang mộc nguyên chất</li>\r\n 	<li>Phù hợp với công thức pha máy của người Ý bao gồm các món uống trên nền Espresso. Có thể sử dụng để ngâm cà phê Cold Brew cho ra hương vị trọn vẹn và thanh mát.</li>\r\n 	<li>Khối lượng: 250Gr | 500Gr | 100Gr (gói dùng thử)</li>\r\n 	<li>Đóng gói: Túi zip có van 1 chiều - giúp bảo quản cà phê tốt hơn, tránh bị ôi thiu</li>\r\n 	<li>Hạn sử dụng: 12 tháng kể từ ngày sản xuất</li>\r\n 	<li>Xuất xứ: Việt Nam</li>\r\n</ul>','publish','open','closed','','nicaragua-100-arabica','','','2021-11-01 10:33:13','2021-11-01 03:33:13','',0,'http://localhost:8080/?post_type=product&#038;p=163',0,'product','',0),
(168,1,'2021-11-01 10:38:10','2021-11-01 03:38:10','','product-bg-010','','inherit','open','closed','','product-bg-010','','','2021-11-01 10:38:10','2021-11-01 03:38:10','',0,'http://localhost:8080/wp-content/uploads/2021/11/product-bg-010.png',0,'attachment','image/png',0),
(172,1,'2021-11-01 10:42:41','2021-11-01 03:42:41','[section bg=\"175\" bg_overlay=\"rgba(0, 0, 0, 0.453)\" dark=\"true\" padding=\"50px\"]\n\n[row]\n\n[col span=\"4\" span__sm=\"12\"]\n\n[ux_image id=\"281\" width=\"30\"]\n\n<p>Cà phê Arabica nổi tiếng là những vùng canh tác cà phê chè tốt nhất tại Việt Nam.</p>\n[follow style=\"small\" scale=\"130\" facebook=\"https://web.facebook.com/profile.php?id=61586782146862\" instagram=\"https://www.instagram.com/yankeedoodlelydia/\" tiktok=\"https://vm.tiktok.com/ZS9LVuhFHpUY1-Z45gP/\" youtube=\"#\"]\n\n\n[/col]\n[col span=\"4\" span__sm=\"12\"]\n\n[title style=\"bold\" text=\"Thông tin liên hệ\" color=\"rgb(77, 139, 85)\"]\n\n[featured_box img=\"179\" img_width=\"30\" pos=\"left\"]\n\n<p><b style=\"color:#4d8b55\">Địa chỉ</b></p>\n<p>9999 Nguyễn Huệ, Quận 1, Hồ Chí Minh</p>\n\n[/featured_box]\n[gap]\n\n[featured_box img=\"180\" img_width=\"30\" pos=\"left\"]\n\n<p><b style=\"color:#4d8b55\">Điện thoại</b></p>\n<p>1900 60667</p>\n\n[/featured_box]\n\n[/col]\n[col span=\"4\" span__sm=\"12\"]\n\n[title style=\"bold\" text=\"Đăng ký nhận tin\" color=\"rgb(77, 139, 85)\"]\n\n[contact-form-7 id=\"190\"]\n\n\n[/col]\n\n[/row]\n[divider width=\"100%\" height=\"1px\" color=\"rgba(255, 255, 255, 0.151)\"]\n\n[row style=\"collapse\"]\n\n[col span__sm=\"12\" align=\"center\"]\n\n<p>Copyright Arabica Coffee</p>\n\n[/col]\n\n[/row]\n\n[/section]','Footer','','publish','closed','closed','','footer','','','2026-04-17 09:14:08','2026-04-17 02:14:08','',0,'http://localhost:8080/?post_type=blocks&#038;p=172',0,'blocks','',0),
(175,1,'2021-11-01 10:44:06','2021-11-01 03:44:06','','footer-bg','','inherit','open','closed','','footer-bg','','','2021-11-01 10:44:06','2021-11-01 03:44:06','',0,'http://localhost:8080/wp-content/uploads/2021/11/footer-bg.jpg',0,'attachment','image/jpeg',0),
(179,1,'2021-11-01 10:52:14','2021-11-01 03:52:14','','map-icon','','inherit','open','closed','','map-icon','','','2021-11-01 10:52:14','2021-11-01 03:52:14','',0,'http://localhost:8080/wp-content/uploads/2021/11/map-icon.png',0,'attachment','image/png',0),
(180,1,'2021-11-01 10:52:16','2021-11-01 03:52:16','','phone-icon','','inherit','open','closed','','phone-icon','','','2021-11-01 10:52:16','2021-11-01 03:52:16','',0,'http://localhost:8080/wp-content/uploads/2021/11/phone-icon.png',0,'attachment','image/png',0),
(190,1,'2021-11-01 11:03:42','2021-11-01 04:03:42','<div class=\"form-flat\">\r\n      [email* your-email placeholder \"Nhập địa chỉ Email\"]\r\n      [acceptance acceptance-146  optional] Tôi đã đọc & đồng ý với các điều khoản [/acceptance]\r\n      [submit class:button primary \"Đăng ký\"]\r\n    </div>\n1\n[_site_title] \"[your-subject]\"\n[_site_title] <wordpress@example.com>\n[_site_admin_email]\nGửi đến từ: [your-name] <[your-email]>\r\nTiêu đề: [your-subject]\r\n\r\nNội dung thông điệp:\r\n[your-message]\r\n\r\n-- \r\nEmail này được gửi đến từ form liên hệ của website [_site_title] ([_site_url])\nReply-To: [your-email]\n\n\n\n\n[_site_title] \"[your-subject]\"\n[_site_title] <wordpress@example.com>\n[your-email]\nNội dung thông điệp:\r\n[your-message]\r\n\r\n-- \r\nEmail này được gửi đến từ form liên hệ của website [_site_title] ([_site_url])\nReply-To: [_site_admin_email]\n\n\n\nXin cảm ơn, form đã được gửi thành công.\nCó lỗi xảy ra trong quá trình gửi. Xin vui lòng thử lại hoặc liên hệ người quản trị website.\nCó một hoặc nhiều mục nhập có lỗi. Vui lòng kiểm tra và thử lại.\nCó lỗi xảy ra trong quá trình gửi. Xin vui lòng thử lại hoặc liên hệ người quản trị website.\nBạn phải chấp nhận điều khoản trước khi gửi form.\nMục này là bắt buộc.\nNhập quá số kí tự cho phép.\nNhập ít hơn số kí tự tối thiểu.\nTải file lên không thành công.\nBạn không được phép tải lên file theo định dạng này.\nFile kích thước quá lớn.\nTải file lên không thành công.\nĐịnh dạng ngày tháng không hợp lệ.\nNgày này trước ngày sớm nhất được cho phép.\nNgày này quá ngày gần nhất được cho phép.\nĐịnh dạng số không hợp lệ.\nCon số nhỏ hơn số nhỏ nhất cho phép.\nCon số lớn hơn số lớn nhất cho phép.\nCâu trả lời chưa đúng.\nĐịa chỉ e-mail không hợp lệ.\nURL không hợp lệ.\nSố điện thoại không hợp lệ.','Newsletter','','publish','closed','closed','','newsletter','','','2021-11-01 13:56:20','2021-11-01 06:56:20','',0,'http://localhost:8080/?post_type=wpcf7_contact_form&#038;p=190',0,'wpcf7_contact_form','',0),
(203,1,'2021-11-01 11:29:58','2021-11-01 04:29:58','[section label=\"About\" padding=\"0px\"]\n\n[row style=\"collapse\" width=\"full-width\" v_align=\"middle\"]\n\n[col span=\"6\" span__sm=\"12\" span__md=\"12\" padding=\"0px 0px 0px 15%\" padding__md=\"30px 30px 30px 30px\"]\n\n[row_inner]\n\n[col_inner span=\"10\" span__sm=\"12\" span__md=\"12\"]\n\n[ux_text font_size=\"1.5\" text_color=\"#7a9c59\"]\n\n<h2>Giới thiệu</h2>\n[/ux_text]\n<p>Là một nhà cung cấp cà phê chất lượng cao tại Việt Nam, SHost Coffee tập trung cung ứng sản phẩm của mình đến các khách hàng là chuỗi thương hiệu cà phê, nhà hàng - khách sạn và các doanh nghiệp sản xuất cà phê thương mại. Với mỗi sản phẩm gửi đến quý khách hàng, đội ngũ của SHost Coffee còn gửi vào đó sự tỉ mỉ và tận tâm để giúp quý khách luôn có một trải nghiệm dịch vụ tốt nhất.</p>\n[divider width=\"150px\" margin=\"1.5em\"]\n\n[row_inner_1 style=\"small\"]\n\n[col_inner_1 span=\"6\" span__sm=\"12\"]\n\n[featured_box img=\"223\" img_width=\"40\"]\n\n<h3 style=\"color:#4d8b55;\">Nguồn lực</h3>\n<p>SHost Coffee tập trung phát triển vùng trồng cao nguyên, tạo điều kiện cho nông hộ canh tác và sản xuất cà phê nhân chất lượng cao..</p>\n\n[/featured_box]\n\n[/col_inner_1]\n[col_inner_1 span=\"6\" span__sm=\"12\"]\n\n[featured_box img=\"221\" img_width=\"40\"]\n\n<h3 style=\"color:#4d8b55;\">Cung ứng</h3>\n<p>SHost Coffee chuyên cung ứng cà phê rang mộc và giải pháp vận hành phù hợp đến các chuỗi cà phê và nhà hàng - khách sạn.</p>\n\n[/featured_box]\n\n[/col_inner_1]\n\n[/row_inner_1]\n\n[/col_inner]\n\n[/row_inner]\n\n[/col]\n[col span=\"6\" span__sm=\"12\" span__md=\"12\" force_first=\"medium\"]\n\n[ux_banner height=\"99.99%\" height__sm=\"99.99%\" height__md=\"400px\" bg=\"222\" bg_color=\"rgba(255, 255, 255, 0)\" bg_pos=\"55% 42%\"]\n\n[text_box position_x=\"50\" position_y=\"50\"]\n\n\n[/text_box]\n\n[/ux_banner]\n\n[/col]\n\n[/row]\n\n[/section]\n[section label=\"Testimonial\" padding=\"80px\" padding__md=\"50px\"]\n\n[gap]\n\n[row v_align=\"middle\"]\n\n[col span=\"6\" span__sm=\"12\" span__md=\"12\" padding=\"30% 25% 30% 15%\" padding__sm=\"30% 15% 10% 15%\" padding__md=\"20% 15% 10% 15%\" margin=\"0px 0px 0px 50px\" margin__sm=\"-90px 0px 0px 0px\" margin__md=\"-115px 0px 0px 0px\" bg_color=\"#7a9c59\" color=\"light\" class=\"index-up\"]\n\n[ux_text font_size=\"1\"]\n\n<p class=\"lead\">\"Hương thơm đến từng giọt cà phê, ngọt ngào hương vị cao nguyên Việt Nam, mang đến chất lượng thượng hạng, nâng tầm cà phê Việt.\"</p>\n[/ux_text]\n[ux_text font_size=\"0.9\"]\n\n<p><strong>Jeremy Oliver</strong> • CEO</p>\n[/ux_text]\n\n[/col]\n[col span=\"6\" span__sm=\"12\" span__md=\"12\" force_first=\"medium\" padding=\"0px 0px 0px 0px\" padding__sm=\"0px 30px 0px 30px\" padding__md=\"0px 50px 0px 50px\" margin=\"0px 0px 0px -50px\" margin__md=\"0px 0px 0px 0\"]\n\n[ux_banner height=\"400px\" height__sm=\"250px\" bg=\"225\" bg_color=\"rgba(0, 0, 0, 0)\" bg_pos=\"58% 29%\"]\n\n[text_box position_x=\"50\" position_y=\"50\"]\n\n\n[/text_box]\n\n[/ux_banner]\n\n[/col]\n\n[/row]\n\n[/section]\n[section label=\"Clients\" bg_color=\"rgb(255, 255, 255)\" padding=\"50px\"]\n\n[row h_align=\"center\"]\n\n[col span=\"6\" span__sm=\"11\" span__md=\"8\" align=\"center\"]\n\n[gap]\n\n[ux_text font_size=\"2.5\" line_height=\"0.75\"]\n\n<h3>Đối tác thương mại</h3>\n[/ux_text]\n<p>Đồng hành phát triển bền vững 20 năm.</p>\n\n[/col]\n\n[/row]\n[row h_align=\"center\" padding__sm=\"0px 0px 50px 0px\"]\n\n[col span=\"4\" span__sm=\"6\" align=\"center\"]\n\n[ux_image id=\"232\" width=\"50\" width__sm=\"100\"]\n\n\n[/col]\n[col span=\"4\" span__sm=\"6\" align=\"center\"]\n\n[ux_image id=\"234\" width=\"50\" width__sm=\"100\"]\n\n\n[/col]\n[col span=\"4\" span__sm=\"6\" align=\"center\"]\n\n[ux_image id=\"236\" width=\"50\" width__sm=\"100\"]\n\n\n[/col]\n[col span=\"4\" span__sm=\"6\" align=\"center\"]\n\n[ux_image id=\"235\" width=\"50\" width__sm=\"100\"]\n\n\n[/col]\n[col span=\"4\" span__sm=\"6\" margin__sm=\"0px 0px 0 0px\" align=\"center\"]\n\n[ux_image id=\"233\" width=\"50\" width__sm=\"100\"]\n\n\n[/col]\n[col span=\"4\" span__sm=\"6\" align=\"center\"]\n\n[ux_image id=\"237\" width=\"50\" width__sm=\"100\"]\n\n\n[/col]\n\n[/row]\n\n[/section]','Giới thiệu','','publish','closed','closed','','gioi-thieu','','','2021-11-01 13:12:54','2021-11-01 06:12:54','',0,'http://localhost:8080/?page_id=203',0,'page','',0),
(206,1,'2021-11-01 11:37:03','2021-11-01 04:37:03','[section label=\"Hero & Info\" bg_color=\"#4d8b55\" dark=\"true\"]\n\n[row style=\"collapse\"]\n\n[col span=\"6\" span__sm=\"6\"]\n\n[gap height=\"100px\" height__sm=\"50px\"]\n\n\n[/col]\n[col span=\"6\" span__sm=\"6\" margin=\"-85px 0px 0px 0px\" border=\"0px 0px 0px 3px\" border_radius=\"0\" border_color=\"rgb(255, 255, 255)\"]\n\n[gap height=\"150px\"]\n\n\n[/col]\n\n[/row]\n[row width=\"custom\" custom_width=\"700px\" v_align=\"middle\" h_align=\"center\"]\n\n[col span__sm=\"12\" align=\"center\"]\n\n[gap]\n\n[ux_text font_size=\"1.75\"]\n\n<h1>Liên hệ</h1>\n[/ux_text]\n<p>Là một nhà cung cấp cà phê chất lượng cao tại Việt Nam, SHost Coffee tập trung cung ứng sản phẩm của mình đến các khách hàng là chuỗi thương hiệu cà phê, nhà hàng - khách sạn và các doanh nghiệp sản xuất cà phê thương mại.</p>\n\n[/col]\n\n[/row]\n[row style=\"collapse\" width=\"custom\" custom_width=\"900px\"]\n\n[col span=\"4\" span__sm=\"12\"]\n\n[featured_box img=\"244\" img_width=\"40\" pos=\"center\"]\n\n[ux_text line_height=\"1\"]\n\n<h4>Email</h4><p>info@domain.com</p>\n[/ux_text]\n\n[/featured_box]\n[gap height=\"20px\"]\n\n\n[/col]\n[col span=\"4\" span__sm=\"12\"]\n\n[featured_box img=\"242\" img_width=\"40\" pos=\"center\"]\n\n[ux_text line_height=\"1\"]\n\n<h4>Địa chỉ</h4><p>9999 Nguyễn Huệ, Quận 1, HCM</p>\n[/ux_text]\n\n[/featured_box]\n\n[/col]\n[col span=\"4\" span__sm=\"12\"]\n\n[featured_box img=\"243\" img_width=\"40\" pos=\"center\"]\n\n[ux_text line_height=\"1\"]\n\n<h4>Điện thoại</h4><p>(028) 4455 77888</p>\n[/ux_text]\n\n[/featured_box]\n\n[/col]\n\n[/row]\n[gap height=\"100px\"]\n\n\n[/section]\n[section label=\"Gallery\"]\n\n[row style=\"collapse\"]\n\n[col span=\"6\" span__sm=\"6\"]\n\n[gap height=\"34px\"]\n\n\n[/col]\n[col span=\"6\" span__sm=\"6\" margin=\"-100px 0px 0px 0px\" border=\"0px 0px 0px 03px\" border_color=\"rgb(39, 54, 71)\"]\n\n[gap height=\"150px\"]\n\n\n[/col]\n\n[/row]\n[row width=\"custom\" custom_width=\"1300px\" h_align=\"center\"]\n\n[col span__sm=\"12\"]\n\n[ux_text font_size=\"1.75\" text_align=\"center\"]\n\n<h2>Gửi Email liên hệ</h2>\n[/ux_text]\n\n[/col]\n\n[/row]\n[row h_align=\"center\"]\n\n[col span=\"8\" span__sm=\"12\"]\n\n[gap height=\"40px\"]\n\n[contact-form-7 id=\"21\"]\n\n\n[/col]\n\n[/row]\n\n[/section]\n[section label=\"Social Media\" bg_color=\"#4d8b55\" dark=\"true\" padding=\"50px\"]\n\n[row width=\"custom\" custom_width=\"700px\"]\n\n[col span__sm=\"12\" align=\"center\"]\n\n[gap]\n\n[gap]\n\n[ux_text font_size=\"1.5\" text_align=\"center\"]\n\n<h2>Theo dỏi chúng tôi</h2>\n[/ux_text]\n[follow style=\"fill\" align=\"center\" scale=\"95\" facebook=\"#\" instagram=\"#\" twitter=\"#\" youtube=\"#\"]\n\n\n[/col]\n\n[/row]\n\n[/section]','Liên hệ','','publish','closed','closed','','lien-he','','','2021-11-01 14:13:35','2021-11-01 07:13:35','',0,'http://localhost:8080/?page_id=206',0,'page','',0),
(208,1,'2026-04-17 08:31:38','2021-11-01 04:37:37',' ','','','publish','closed','closed','','208','','','2026-04-17 08:31:38','2026-04-17 01:31:38','',0,'http://localhost:8080/?p=208',1,'nav_menu_item','',0),
(209,1,'2026-04-17 08:31:38','2021-11-01 04:37:37',' ','','','publish','closed','closed','','209','','','2026-04-17 08:31:38','2026-04-17 01:31:38','',0,'http://localhost:8080/?p=209',2,'nav_menu_item','',0),
(210,1,'2026-04-17 08:31:38','2021-11-01 04:37:37',' ','','','publish','closed','closed','','210','','','2026-04-17 08:31:38','2026-04-17 01:31:38','',0,'http://localhost:8080/?p=210',5,'nav_menu_item','',0),
(211,1,'2026-04-17 08:31:38','2021-11-01 04:37:37',' ','','','publish','closed','closed','','211','','','2026-04-17 08:31:38','2026-04-17 01:31:38','',0,'http://localhost:8080/?p=211',3,'nav_menu_item','',0),
(216,1,'2021-11-01 11:44:15','2021-11-01 04:44:15','.lte-effect-smoke {\n  position: relative;\n  pointer-events: none;\n}\n.lte-effect-smoke img {\n  zoom: 1;\n  filter: alpha(opacity=0);\n  -webkit-opacity: 0;\n  -moz-opacity: 0;\n  opacity: 0;\n  position: absolute;\n  bottom: 0%;\n  left: 50%;\n  margin: 0 0 300px;\n  -webkit-transform: translate(-50%, 0px);\n  -moz-transform: translate(-50%, 0px);\n  -ms-transform: translate(-50%, 0px);\n  -o-transform: translate(-50%, 0px);\n  transform: translate(-50%, 0px);\n  -webkit-animation: lte-smoke-1 12s infinite;\n  -moz-animation: lte-smoke-1 12s infinite;\n  -o-animation: lte-smoke-1 12s infinite;\n  animation: lte-smoke-1 12s infinite;\n}\n.lte-effect-smoke .lte-effect-item-2 {\n  animation-delay: 2s;\n}\n.lte-effect-smoke .lte-effect-item-3 {\n  animation-delay: 4s;\n}\n.lte-effect-smoke .lte-effect-item-4 {\n  animation-delay: 6s;\n}\n.lte-effect-smoke .lte-effect-item-5 {\n  animation-delay: 8s;\n}\n.lte-effect-smoke .lte-effect-item-6 {\n  animation-delay: 10s;\n}\n.lte-effect-smoke .lte-effect-item-2 img {\n  animation-delay: 2s;\n  -webkit-transform: scaleX(-1);\n  -moz-transform: scaleX(-1);\n  -ms-transform: scaleX(-1);\n  -o-transform: scaleX(-1);\n  transform: scaleX(-1);\n}\n.lte-effect-smoke .lte-effect-item-4 img {\n  animation-delay: 6s;\n  -webkit-transform: scaleX(-1);\n  -moz-transform: scaleX(-1);\n  -ms-transform: scaleX(-1);\n  -o-transform: scaleX(-1);\n  transform: scaleX(-1);\n}\n.lte-effect-smoke .lte-effect-item-6 img {\n  animation-delay: 10s;\n  -webkit-transform: scaleX(-1);\n  -moz-transform: scaleX(-1);\n  -ms-transform: scaleX(-1);\n  -o-transform: scaleX(-1);\n  transform: scaleX(-1);\n}\n@keyframes lte-smoke-1 {\n  0% {\n    opacity: 0;\n    transform: translate(-50%, 650px);\n  }\n  50% {\n    opacity: .5;\n  }\n  100% {\n    opacity: 0;\n    transform: translateY(-50%, 0px);\n  }\n}','shost-theme','','publish','closed','closed','','shost-theme','','','2021-11-01 11:44:15','2021-11-01 04:44:15','',0,'http://localhost:8080/shost-theme/',0,'custom_css','',0),
(219,1,'2021-11-01 11:45:49','2021-11-01 04:45:49','','coffee-smoke','','inherit','open','closed','','coffee-smoke','','','2021-11-01 11:45:49','2021-11-01 04:45:49','',0,'http://localhost:8080/wp-content/uploads/2021/11/coffee-smoke.png',0,'attachment','image/png',0),
(221,1,'2021-11-01 11:52:19','2021-11-01 04:52:19','','stack-line-1','','inherit','open','closed','','stack-line-1','','','2021-11-01 11:52:19','2021-11-01 04:52:19','',0,'http://localhost:8080/wp-content/uploads/2021/11/stack-line-1.png',0,'attachment','image/png',0),
(222,1,'2021-11-01 11:52:24','2021-11-01 04:52:24','','toa-heftiba-4xe-yVFJCvw-unsplash-1','','inherit','open','closed','','toa-heftiba-4xe-yvfjcvw-unsplash-1','','','2021-11-01 11:52:24','2021-11-01 04:52:24','',0,'http://localhost:8080/wp-content/uploads/2021/11/toa-heftiba-4xe-yVFJCvw-unsplash-1.jpg',0,'attachment','image/jpeg',0),
(223,1,'2021-11-01 11:52:29','2021-11-01 04:52:29','','group-line-1','','inherit','open','closed','','group-line-1','','','2021-11-01 11:52:29','2021-11-01 04:52:29','',0,'http://localhost:8080/wp-content/uploads/2021/11/group-line-1.png',0,'attachment','image/png',0),
(225,1,'2021-11-01 11:53:29','2021-11-01 04:53:29','','brooke-cagle-BPydhzPfC8I-unsplash-1','','inherit','open','closed','','brooke-cagle-bpydhzpfc8i-unsplash-1','','','2021-11-01 11:53:29','2021-11-01 04:53:29','',0,'http://localhost:8080/wp-content/uploads/2021/11/brooke-cagle-BPydhzPfC8I-unsplash-1.jpg',0,'attachment','image/jpeg',0),
(229,1,'2026-04-17 08:31:38','2021-11-01 06:00:10',' ','','','publish','closed','closed','','229','','','2026-04-17 08:31:38','2026-04-17 01:31:38','',0,'http://localhost:8080/?p=229',4,'nav_menu_item','',0),
(232,1,'2021-11-01 13:11:33','2021-11-01 06:11:33','','Frame-1-1','','inherit','open','closed','','frame-1-1','','','2021-11-01 13:11:33','2021-11-01 06:11:33','',0,'http://localhost:8080/wp-content/uploads/2021/11/Frame-1-1.png',0,'attachment','image/png',0),
(233,1,'2021-11-01 13:11:37','2021-11-01 06:11:37','','Frame-2-1','','inherit','open','closed','','frame-2-1','','','2021-11-01 13:11:37','2021-11-01 06:11:37','',0,'http://localhost:8080/wp-content/uploads/2021/11/Frame-2-1.png',0,'attachment','image/png',0),
(234,1,'2021-11-01 13:11:41','2021-11-01 06:11:41','','Frame-3-1','','inherit','open','closed','','frame-3-1','','','2021-11-01 13:11:41','2021-11-01 06:11:41','',0,'http://localhost:8080/wp-content/uploads/2021/11/Frame-3-1.png',0,'attachment','image/png',0),
(235,1,'2021-11-01 13:11:45','2021-11-01 06:11:45','','Frame-4-1','','inherit','open','closed','','frame-4-1','','','2021-11-01 13:11:45','2021-11-01 06:11:45','',0,'http://localhost:8080/wp-content/uploads/2021/11/Frame-4-1.png',0,'attachment','image/png',0),
(236,1,'2021-11-01 13:11:48','2021-11-01 06:11:48','','Frame-5-1','','inherit','open','closed','','frame-5-1','','','2021-11-01 13:11:48','2021-11-01 06:11:48','',0,'http://localhost:8080/wp-content/uploads/2021/11/Frame-5-1.png',0,'attachment','image/png',0),
(237,1,'2021-11-01 13:11:51','2021-11-01 06:11:51','','Frame-6-1','','inherit','open','closed','','frame-6-1','','','2021-11-01 13:11:51','2021-11-01 06:11:51','',0,'http://localhost:8080/wp-content/uploads/2021/11/Frame-6-1.png',0,'attachment','image/png',0),
(242,1,'2021-11-01 13:23:13','2021-11-01 06:23:13','','light-map-icon','','inherit','open','closed','','light-map-icon','','','2021-11-01 13:23:13','2021-11-01 06:23:13','',0,'http://localhost:8080/wp-content/uploads/2021/11/light-map-icon.png',0,'attachment','image/png',0),
(243,1,'2021-11-01 13:23:15','2021-11-01 06:23:15','','light-phone-icon','','inherit','open','closed','','light-phone-icon','','','2021-11-01 13:23:15','2021-11-01 06:23:15','',0,'http://localhost:8080/wp-content/uploads/2021/11/light-phone-icon.png',0,'attachment','image/png',0),
(244,1,'2021-11-01 13:24:18','2021-11-01 06:24:18','','light-mail-fill','','inherit','open','closed','','light-mail-fill','','','2021-11-01 13:24:18','2021-11-01 06:24:18','',0,'http://localhost:8080/wp-content/uploads/2021/11/light-mail-fill.png',0,'attachment','image/png',0),
(273,1,'2023-11-27 17:28:20','2023-11-27 10:28:20','https://test.khothemewp.vn/wp-content/uploads/2021/11/cropped-group-line-1.png','cropped-group-line-1.png','','inherit','open','closed','','cropped-group-line-1-png','','','2023-11-27 17:28:20','2023-11-27 10:28:20','',0,'https://test.khothemewp.vn/wp-content/uploads/2021/11/cropped-group-line-1.png',0,'attachment','image/png',0),
(281,1,'2023-11-27 22:35:30','2023-11-27 15:35:30','','arabica-coffee-hand-written-lett-removebg-preview','','inherit','open','closed','','arabica-coffee-hand-written-lett-removebg-preview','','','2023-11-27 22:35:30','2023-11-27 15:35:30','',0,'https://test.khothemewp.vn/wp-content/uploads/2023/11/arabica-coffee-hand-written-lett-removebg-preview.png',0,'attachment','image/png',0),
(288,1,'2026-04-17 07:12:20','0000-00-00 00:00:00','<!-- wp:paragraph {\"className\":\"rank-math-command\"} -->\n<p class=\"rank-math-command\">Quá tuyệt vời!</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:paragraph -->\n<p>That\'s fantastic! I\'m so glad to hear that you\'re feeling this way. It\'s always great to celebrate the good moments in life. Keep embracing the positivity!</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:paragraph -->\n<p></p>\n<!-- /wp:paragraph -->','','','draft','closed','closed','','','','','2026-04-17 07:12:20','2026-04-17 00:12:20','',0,'http://localhost:8080/?post_type=rm_content_editor&#038;p=288',0,'rm_content_editor','',0),
(316,1,'2026-04-17 08:31:38','2026-04-17 00:46:58','','Ngôn ngữ','','publish','closed','closed','','ngon-ngu','','','2026-04-17 08:31:38','2026-04-17 01:31:38','',0,'http://localhost:8080/?p=316',6,'nav_menu_item','',0),
(318,1,'2026-04-17 07:52:57','2026-04-17 00:52:57','<iframe src=\"https://www.google.com/maps/embed?pb=!1m16!1m12!1m3!1d1959.7472148243753!2d106.7008955272642!3d10.773392611384573!2m3!1f0!2f0!3f0!3m2!1i1024!2i768!4f13.1!2m1!1zOTk5OSBOZ3V5w6rMg24gSHXDqsyjLCBTw6BpIEfDsm4sIEjhu5MgQ2jDrSBNaW5o!5e0!3m2!1svi!2s!4v1776387250033!5m2!1svi!2s\" width=\"600\" height=\"450\" style=\"border:0;\" allowfullscreen=\"\" loading=\"lazy\" referrerpolicy=\"no-referrer-when-downgrade\"></iframe>','Map','','publish','closed','closed','','map','','','2026-04-17 07:57:51','2026-04-17 00:57:51','',0,'http://localhost:8080/?page_id=318',0,'page','',0),
(320,1,'2026-04-17 08:31:38','2026-04-17 00:52:57',' ','','','publish','closed','closed','','320','','','2026-04-17 08:31:38','2026-04-17 01:31:38','',0,'http://localhost:8080/320/',7,'nav_menu_item','',0),
(326,1,'2026-04-17 08:31:38','2026-04-17 01:24:40','','YayCurrency Switcher','','publish','closed','closed','','yaycurrency-switcher','','','2026-04-17 08:31:38','2026-04-17 01:31:38','',0,'http://localhost:8080/?p=326',8,'nav_menu_item','',0),
(331,1,'2026-04-17 08:39:28','2026-04-17 01:39:28','','VND','','publish','closed','closed','','vnd','','','2026-04-17 08:39:35','2026-04-17 01:39:35','',0,'http://localhost:8080/yay-currency-manage/vnd/',0,'yay-currency-manage','',0),
(332,1,'2026-04-17 08:39:35','2026-04-17 01:39:35','','USD','','publish','closed','closed','','usd','','','2026-04-17 08:39:35','2026-04-17 01:39:35','',0,'http://localhost:8080/yay-currency-manage/usd/',1,'yay-currency-manage','',0);
/*!40000 ALTER TABLE `wp_posts` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `wp_rank_math_internal_links`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_rank_math_internal_links` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `url` varchar(255) NOT NULL,
  `post_id` bigint(20) unsigned NOT NULL,
  `target_post_id` bigint(20) unsigned NOT NULL,
  `type` varchar(8) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `link_direction` (`post_id`,`type`),
  KEY `target_post_id` (`target_post_id`)
) ENGINE=MyISAM AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `wp_rank_math_internal_links` WRITE;
/*!40000 ALTER TABLE `wp_rank_math_internal_links` DISABLE KEYS */;
INSERT INTO `wp_rank_math_internal_links` VALUES
(1,'http://localhost:8080/wp-content/uploads/2021/11/coldbrew-09-09_3e8a8c0b50dd477ab1735a725f09f8b4.webp',163,0,'external'),
(2,'http://localhost:8080/wp-content/uploads/2021/11/coldbrew-09-09_3e8a8c0b50dd477ab1735a725f09f8b4.webp',161,0,'external'),
(3,'http://localhost:8080/wp-content/uploads/2021/11/coldbrew-09-09_3e8a8c0b50dd477ab1735a725f09f8b4.webp',160,0,'external'),
(4,'http://localhost:8080/wp-content/uploads/2021/11/coldbrew-09-09_3e8a8c0b50dd477ab1735a725f09f8b4.webp',159,0,'external'),
(5,'http://localhost:8080/wp-content/uploads/2021/11/coldbrew-09-09_3e8a8c0b50dd477ab1735a725f09f8b4.webp',158,0,'external'),
(6,'http://localhost:8080/wp-content/uploads/2021/11/coldbrew-09-09_3e8a8c0b50dd477ab1735a725f09f8b4.webp',157,0,'external'),
(7,'http://localhost:8080/wp-content/uploads/2021/11/coldbrew-09-09_3e8a8c0b50dd477ab1735a725f09f8b4.webp',141,0,'external');
/*!40000 ALTER TABLE `wp_rank_math_internal_links` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `wp_rank_math_internal_meta`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_rank_math_internal_meta` (
  `object_id` bigint(20) unsigned NOT NULL,
  `internal_link_count` int(10) unsigned DEFAULT 0,
  `external_link_count` int(10) unsigned DEFAULT 0,
  `incoming_link_count` int(10) unsigned DEFAULT 0,
  PRIMARY KEY (`object_id`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `wp_rank_math_internal_meta` WRITE;
/*!40000 ALTER TABLE `wp_rank_math_internal_meta` DISABLE KEYS */;
INSERT INTO `wp_rank_math_internal_meta` VALUES
(206,0,0,0),
(203,0,0,0),
(172,0,0,0),
(163,0,1,0),
(161,0,1,0),
(289,0,0,0),
(290,0,0,0),
(292,0,0,0),
(27,0,0,0),
(23,0,0,0),
(11,0,0,0),
(300,0,0,0),
(303,0,0,0),
(305,0,0,0),
(307,0,0,0),
(309,0,0,0),
(318,0,0,0),
(160,0,1,0),
(159,0,1,0),
(158,0,1,0),
(157,0,1,0),
(141,0,1,0),
(24,0,0,0),
(25,0,0,0),
(26,0,0,0);
/*!40000 ALTER TABLE `wp_rank_math_internal_meta` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `wp_social_users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_social_users` (
  `ID` int(11) NOT NULL,
  `type` varchar(20) NOT NULL,
  `identifier` varchar(100) NOT NULL,
  KEY `ID` (`ID`,`type`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `wp_social_users` WRITE;
/*!40000 ALTER TABLE `wp_social_users` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_social_users` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `wp_statistics_events`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_statistics_events` (
  `ID` bigint(20) NOT NULL AUTO_INCREMENT,
  `date` datetime NOT NULL,
  `page_id` bigint(20) DEFAULT NULL,
  `visitor_id` bigint(20) DEFAULT NULL,
  `user_id` bigint(20) unsigned DEFAULT NULL,
  `event_name` varchar(64) NOT NULL,
  `event_data` text NOT NULL,
  PRIMARY KEY (`ID`),
  KEY `visitor_id` (`visitor_id`),
  KEY `page_id` (`page_id`),
  KEY `event_name` (`event_name`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `wp_statistics_events` WRITE;
/*!40000 ALTER TABLE `wp_statistics_events` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_statistics_events` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `wp_statistics_exclusions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_statistics_exclusions` (
  `ID` bigint(20) NOT NULL AUTO_INCREMENT,
  `date` date NOT NULL,
  `reason` varchar(180) DEFAULT NULL,
  `count` bigint(20) NOT NULL,
  PRIMARY KEY (`ID`),
  KEY `date` (`date`),
  KEY `reason` (`reason`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `wp_statistics_exclusions` WRITE;
/*!40000 ALTER TABLE `wp_statistics_exclusions` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_statistics_exclusions` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `wp_statistics_historical`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_statistics_historical` (
  `ID` bigint(20) NOT NULL AUTO_INCREMENT,
  `category` varchar(25) NOT NULL,
  `page_id` bigint(20) NOT NULL,
  `uri` varchar(190) NOT NULL,
  `value` bigint(20) NOT NULL,
  PRIMARY KEY (`ID`),
  UNIQUE KEY `uri` (`uri`),
  KEY `category` (`category`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `wp_statistics_historical` WRITE;
/*!40000 ALTER TABLE `wp_statistics_historical` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_statistics_historical` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `wp_statistics_pages`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_statistics_pages` (
  `page_id` bigint(20) NOT NULL AUTO_INCREMENT,
  `uri` varchar(190) NOT NULL,
  `type` varchar(180) NOT NULL,
  `date` date NOT NULL,
  `count` int(11) NOT NULL,
  `id` int(11) NOT NULL,
  PRIMARY KEY (`page_id`),
  UNIQUE KEY `date_2` (`date`,`uri`),
  KEY `url` (`uri`),
  KEY `date` (`date`),
  KEY `id` (`id`),
  KEY `uri` (`uri`,`count`,`id`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `wp_statistics_pages` WRITE;
/*!40000 ALTER TABLE `wp_statistics_pages` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_statistics_pages` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `wp_statistics_summary_totals`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_statistics_summary_totals` (
  `ID` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `date` date NOT NULL,
  `visitors` bigint(20) unsigned NOT NULL,
  `views` bigint(20) unsigned NOT NULL,
  PRIMARY KEY (`ID`),
  UNIQUE KEY `date` (`date`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `wp_statistics_summary_totals` WRITE;
/*!40000 ALTER TABLE `wp_statistics_summary_totals` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_statistics_summary_totals` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `wp_statistics_visitor`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_statistics_visitor` (
  `ID` bigint(20) NOT NULL AUTO_INCREMENT,
  `last_counter` date NOT NULL,
  `referred` text NOT NULL,
  `agent` varchar(180) NOT NULL,
  `platform` varchar(180) DEFAULT NULL,
  `version` varchar(180) DEFAULT NULL,
  `device` varchar(180) DEFAULT NULL,
  `model` varchar(180) DEFAULT NULL,
  `UAString` varchar(190) DEFAULT NULL,
  `ip` varchar(60) NOT NULL,
  `location` varchar(10) DEFAULT NULL,
  `user_id` bigint(40) NOT NULL,
  `hits` int(11) DEFAULT NULL,
  `honeypot` int(11) DEFAULT NULL,
  `city` varchar(100) DEFAULT NULL,
  `region` varchar(100) DEFAULT NULL,
  `continent` varchar(50) DEFAULT NULL,
  `source_channel` varchar(50) DEFAULT NULL,
  `source_name` varchar(100) DEFAULT NULL,
  `first_page` bigint(20) unsigned DEFAULT NULL,
  `first_view` datetime DEFAULT NULL,
  `last_page` bigint(20) unsigned DEFAULT NULL,
  `last_view` datetime DEFAULT NULL,
  PRIMARY KEY (`ID`),
  UNIQUE KEY `date_ip_agent` (`last_counter`,`ip`,`agent`(50),`platform`(50),`version`(50)),
  KEY `agent` (`agent`),
  KEY `platform` (`platform`),
  KEY `version` (`version`),
  KEY `device` (`device`),
  KEY `model` (`model`),
  KEY `location` (`location`),
  KEY `ip` (`ip`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `wp_statistics_visitor` WRITE;
/*!40000 ALTER TABLE `wp_statistics_visitor` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_statistics_visitor` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `wp_statistics_visitor_relationships`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_statistics_visitor_relationships` (
  `ID` bigint(20) NOT NULL AUTO_INCREMENT,
  `visitor_id` bigint(20) NOT NULL,
  `page_id` bigint(20) NOT NULL,
  `date` datetime NOT NULL,
  PRIMARY KEY (`ID`),
  KEY `visitor_id` (`visitor_id`),
  KEY `page_id` (`page_id`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `wp_statistics_visitor_relationships` WRITE;
/*!40000 ALTER TABLE `wp_statistics_visitor_relationships` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_statistics_visitor_relationships` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `wp_term_relationships`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_term_relationships` (
  `object_id` bigint(20) unsigned NOT NULL DEFAULT 0,
  `term_taxonomy_id` bigint(20) unsigned NOT NULL DEFAULT 0,
  `term_order` int(11) NOT NULL DEFAULT 0,
  PRIMARY KEY (`object_id`,`term_taxonomy_id`),
  KEY `term_taxonomy_id` (`term_taxonomy_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `wp_term_relationships` WRITE;
/*!40000 ALTER TABLE `wp_term_relationships` DISABLE KEYS */;
INSERT INTO `wp_term_relationships` VALUES
(1,18,0),
(1,23,0),
(11,17,0),
(11,24,0),
(22,17,0),
(22,21,0),
(22,23,0),
(23,17,0),
(23,26,0),
(24,17,0),
(24,28,0),
(25,17,0),
(25,31,0),
(26,17,0),
(26,27,0),
(27,17,0),
(27,25,0),
(28,17,0),
(33,17,0),
(46,17,0),
(53,17,0),
(63,17,0),
(68,17,0),
(70,17,0),
(73,17,0),
(74,17,0),
(75,17,0),
(79,17,0),
(80,17,0),
(90,17,0),
(95,17,0),
(105,17,0),
(106,17,0),
(107,17,0),
(108,17,0),
(109,17,0),
(110,17,0),
(118,17,0),
(121,17,0),
(130,17,0),
(141,2,0),
(141,15,0),
(142,17,0),
(143,17,0),
(144,17,0),
(145,17,0),
(146,17,0),
(147,17,0),
(148,17,0),
(156,17,0),
(157,2,0),
(157,15,0),
(158,2,0),
(158,14,0),
(158,15,0),
(159,2,0),
(159,15,0),
(160,2,0),
(160,15,0),
(161,2,0),
(161,15,0),
(162,17,0),
(163,2,0),
(163,15,0),
(168,17,0),
(172,17,0),
(175,17,0),
(179,17,0),
(180,17,0),
(203,17,0),
(203,29,0),
(206,17,0),
(206,30,0),
(208,16,0),
(209,16,0),
(210,16,0),
(211,16,0),
(219,17,0),
(221,17,0),
(222,17,0),
(223,17,0),
(225,17,0),
(229,16,0),
(232,17,0),
(233,17,0),
(234,17,0),
(235,17,0),
(236,17,0),
(237,17,0),
(242,17,0),
(243,17,0),
(244,17,0),
(273,17,0),
(281,17,0),
(316,16,0),
(318,17,0),
(320,16,0),
(326,16,0);
/*!40000 ALTER TABLE `wp_term_relationships` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `wp_term_taxonomy`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_term_taxonomy` (
  `term_taxonomy_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `term_id` bigint(20) unsigned NOT NULL DEFAULT 0,
  `taxonomy` varchar(32) NOT NULL DEFAULT '',
  `description` longtext NOT NULL,
  `parent` bigint(20) unsigned NOT NULL DEFAULT 0,
  `count` bigint(20) NOT NULL DEFAULT 0,
  PRIMARY KEY (`term_taxonomy_id`),
  UNIQUE KEY `term_id_taxonomy` (`term_id`,`taxonomy`),
  KEY `taxonomy` (`taxonomy`)
) ENGINE=InnoDB AUTO_INCREMENT=32 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `wp_term_taxonomy` WRITE;
/*!40000 ALTER TABLE `wp_term_taxonomy` DISABLE KEYS */;
INSERT INTO `wp_term_taxonomy` VALUES
(1,1,'category','',0,0),
(2,2,'product_type','',0,7),
(3,3,'product_type','',0,0),
(4,4,'product_type','',0,0),
(5,5,'product_type','',0,0),
(6,6,'product_visibility','',0,0),
(7,7,'product_visibility','',0,0),
(8,8,'product_visibility','',0,0),
(9,9,'product_visibility','',0,0),
(10,10,'product_visibility','',0,0),
(11,11,'product_visibility','',0,0),
(12,12,'product_visibility','',0,0),
(13,13,'product_visibility','',0,0),
(14,14,'product_visibility','',0,1),
(15,15,'product_cat','',0,7),
(16,16,'nav_menu','',0,8),
(17,17,'language','a:3:{s:6:\"locale\";s:2:\"vi\";s:3:\"rtl\";b:0;s:9:\"flag_code\";s:2:\"vn\";}',0,18),
(18,18,'term_language','',0,1),
(20,20,'language','a:3:{s:6:\"locale\";s:5:\"en_US\";s:3:\"rtl\";b:0;s:9:\"flag_code\";s:2:\"us\";}',0,0),
(21,21,'term_language','',0,1),
(22,22,'category','',0,0),
(23,23,'term_translations','a:2:{s:2:\"en\";i:22;s:2:\"vi\";i:1;}',0,2),
(24,24,'post_translations','a:1:{s:2:\"vi\";i:11;}',0,1),
(25,25,'post_translations','a:1:{s:2:\"vi\";i:27;}',0,1),
(26,26,'post_translations','a:1:{s:2:\"vi\";i:23;}',0,1),
(27,27,'post_translations','a:1:{s:2:\"vi\";i:26;}',0,1),
(28,28,'post_translations','a:1:{s:2:\"vi\";i:24;}',0,1),
(29,29,'post_translations','a:1:{s:2:\"vi\";i:203;}',0,1),
(30,30,'post_translations','a:1:{s:2:\"vi\";i:206;}',0,1),
(31,31,'post_translations','a:1:{s:2:\"vi\";i:25;}',0,1);
/*!40000 ALTER TABLE `wp_term_taxonomy` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `wp_termmeta`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_termmeta` (
  `meta_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `term_id` bigint(20) unsigned NOT NULL DEFAULT 0,
  `meta_key` varchar(255) DEFAULT NULL,
  `meta_value` longtext DEFAULT NULL,
  PRIMARY KEY (`meta_id`),
  KEY `term_id` (`term_id`),
  KEY `meta_key` (`meta_key`(191))
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `wp_termmeta` WRITE;
/*!40000 ALTER TABLE `wp_termmeta` DISABLE KEYS */;
INSERT INTO `wp_termmeta` VALUES
(1,15,'product_count_product_cat','7');
/*!40000 ALTER TABLE `wp_termmeta` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `wp_terms`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_terms` (
  `term_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(200) NOT NULL DEFAULT '',
  `slug` varchar(200) NOT NULL DEFAULT '',
  `term_group` bigint(10) NOT NULL DEFAULT 0,
  PRIMARY KEY (`term_id`),
  KEY `slug` (`slug`(191)),
  KEY `name` (`name`(191))
) ENGINE=InnoDB AUTO_INCREMENT=32 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `wp_terms` WRITE;
/*!40000 ALTER TABLE `wp_terms` DISABLE KEYS */;
INSERT INTO `wp_terms` VALUES
(1,'Blog','blog',0),
(2,'simple','simple',0),
(3,'grouped','grouped',0),
(4,'variable','variable',0),
(5,'external','external',0),
(6,'exclude-from-search','exclude-from-search',0),
(7,'exclude-from-catalog','exclude-from-catalog',0),
(8,'featured','featured',0),
(9,'outofstock','outofstock',0),
(10,'rated-1','rated-1',0),
(11,'rated-2','rated-2',0),
(12,'rated-3','rated-3',0),
(13,'rated-4','rated-4',0),
(14,'rated-5','rated-5',0),
(15,'Sản phẩm','san-pham',0),
(16,'Main menu','main-menu',0),
(17,'Tiếng Việt','vi',0),
(18,'Tiếng Việt','pll_vi',0),
(20,'English','en',0),
(21,'English','pll_en',0),
(22,'Chưa phân loại','chua-phan-loai-en',0),
(23,'pll_69e17b93bcafa','pll_69e17b93bcafa',0),
(24,'pll_69e17ba695515','pll_69e17ba695515',0),
(25,'pll_69e17bec2d624','pll_69e17bec2d624',0),
(26,'pll_69e17c241875d','pll_69e17c241875d',0),
(27,'pll_69e17dc6aeab2','pll_69e17dc6aeab2',0),
(28,'pll_69e17e36f135c','pll_69e17e36f135c',0),
(29,'pll_69e17e7895ed1','pll_69e17e7895ed1',0),
(30,'pll_69e17eccce0df','pll_69e17eccce0df',0),
(31,'pll_69e17ef03e3de','pll_69e17ef03e3de',0);
/*!40000 ALTER TABLE `wp_terms` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `wp_usermeta`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_usermeta` (
  `umeta_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint(20) unsigned NOT NULL DEFAULT 0,
  `meta_key` varchar(255) DEFAULT NULL,
  `meta_value` longtext DEFAULT NULL,
  PRIMARY KEY (`umeta_id`),
  KEY `user_id` (`user_id`),
  KEY `meta_key` (`meta_key`(191))
) ENGINE=InnoDB AUTO_INCREMENT=60 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `wp_usermeta` WRITE;
/*!40000 ALTER TABLE `wp_usermeta` DISABLE KEYS */;
INSERT INTO `wp_usermeta` VALUES
(1,1,'nickname','admin'),
(2,1,'first_name',''),
(3,1,'last_name',''),
(4,1,'description',''),
(5,1,'rich_editing','true'),
(6,1,'syntax_highlighting','true'),
(7,1,'comment_shortcuts','false'),
(8,1,'admin_color','modern'),
(9,1,'use_ssl','0'),
(10,1,'show_admin_bar_front','true'),
(11,1,'locale',''),
(12,1,'wp_capabilities','a:1:{s:13:\"administrator\";b:1;}'),
(13,1,'wp_user_level','10'),
(14,1,'dismissed_wp_pointers','addtoany_settings_pointer'),
(15,1,'show_welcome_panel','1'),
(17,1,'wp_dashboard_quick_press_last_post_id','337'),
(21,1,'wp_user-settings','mfold=o&libraryContent=browse&editor=html'),
(27,1,'managenav-menuscolumnshidden','a:5:{i:0;s:11:\"link-target\";i:1;s:11:\"css-classes\";i:2;s:3:\"xfn\";i:3;s:11:\"description\";i:4;s:15:\"title-attribute\";}'),
(28,1,'metaboxhidden_nav-menus','a:10:{i:0;s:20:\"add-post-type-blocks\";i:1;s:21:\"add-post-type-product\";i:2;s:27:\"add-post-type-featured_item\";i:3;s:12:\"add-post_tag\";i:4;s:15:\"add-post_format\";i:5;s:20:\"add-block_categories\";i:6;s:15:\"add-product_cat\";i:7;s:15:\"add-product_tag\";i:8;s:26:\"add-featured_item_category\";i:9;s:21:\"add-featured_item_tag\";}'),
(30,1,'tgmpa_dismissed_notice_tgmpa','1'),
(34,1,'_yoast_wpseo_introductions','a:1:{s:29:\"ai-brand-insights-post-launch\";a:2:{s:7:\"is_seen\";b:1;s:7:\"seen_on\";i:1776379958;}}'),
(35,1,'_yoast_wpseo_task_list_opt_in_notification_seen','1'),
(36,1,'manageedit-postcolumnshidden','a:3:{i:0;s:0:\"\";i:1;s:15:\"rank_math_title\";i:2;s:21:\"rank_math_description\";}'),
(37,1,'manageedit-postcolumnshidden_default','1'),
(38,1,'manageedit-pagecolumnshidden','a:3:{i:0;s:0:\"\";i:1;s:15:\"rank_math_title\";i:2;s:21:\"rank_math_description\";}'),
(39,1,'manageedit-pagecolumnshidden_default','1'),
(40,1,'manageedit-blockscolumnshidden','a:3:{i:0;s:0:\"\";i:1;s:15:\"rank_math_title\";i:2;s:21:\"rank_math_description\";}'),
(41,1,'manageedit-blockscolumnshidden_default','1'),
(42,1,'manageedit-productcolumnshidden','a:3:{i:0;s:0:\"\";i:1;s:15:\"rank_math_title\";i:2;s:21:\"rank_math_description\";}'),
(43,1,'manageedit-productcolumnshidden_default','1'),
(44,1,'manageedit-featured_itemcolumnshidden','a:3:{i:0;s:0:\"\";i:1;s:15:\"rank_math_title\";i:2;s:21:\"rank_math_description\";}'),
(45,1,'manageedit-featured_itemcolumnshidden_default','1'),
(48,1,'wp_persisted_preferences','a:4:{s:4:\"core\";a:2:{s:26:\"isComplementaryAreaVisible\";b:0;s:24:\"enableChoosePatternModal\";b:1;}s:14:\"core/edit-post\";a:2:{s:12:\"welcomeGuide\";b:0;s:14:\"fullscreenMode\";b:0;}s:9:\"_modified\";s:24:\"2026-04-17T00:10:57.031Z\";s:14:\"core/edit-site\";a:1:{s:12:\"welcomeGuide\";b:0;}}'),
(49,1,'meta-box-order_page','a:3:{s:4:\"side\";s:130:\"submitdiv,ml_box,rank_math_metabox_content_ai,pageparentdiv,flatsome_page_options2,rank_math_metabox_link_suggestions,postimagediv\";s:6:\"normal\";s:75:\"rank_math_metabox,postexcerpt,postcustom,commentstatusdiv,slugdiv,authordiv\";s:8:\"advanced\";s:0:\"\";}'),
(50,1,'meta-box-order_product','a:3:{s:4:\"side\";s:113:\"submitdiv,rank_math_metabox_content_ai,postimagediv,woocommerce-product-images,product_catdiv,tagsdiv-product_tag\";s:6:\"normal\";s:55:\"woocommerce-product-data,postcustom,slugdiv,postexcerpt\";s:8:\"advanced\";s:0:\"\";}'),
(51,1,'nav_menu_recently_edited','16'),
(52,1,'screen_layout_page','2'),
(53,1,'woocommerce_admin_launch_your_store_tour_hidden','yes'),
(54,1,'dismissed_template_files_notice','1'),
(55,1,'dismissed_download_directories_sync_complete_notice','1'),
(56,1,'dismissed_product_reviews_moved_notice','1'),
(57,1,'metaboxhidden_dashboard','a:16:{i:0;s:36:\"wp-statistics-traffic-summary-widget\";i:1;s:29:\"wp-statistics-browsers-widget\";i:2;s:30:\"wp-statistics-platforms-widget\";i:3;s:28:\"wp-statistics-devices-widget\";i:4;s:27:\"wp-statistics-models-widget\";i:5;s:25:\"wp-statistics-hits-widget\";i:6;s:27:\"wp-statistics-search-widget\";i:7;s:26:\"wp-statistics-pages-widget\";i:8;s:33:\"wp-statistics-top-visitors-widget\";i:9;s:27:\"wp-statistics-recent-widget\";i:10;s:31:\"wp-statistics-useronline-widget\";i:11;s:30:\"wp-statistics-countries-widget\";i:12;s:30:\"wp-statistics-referring-widget\";i:13;s:27:\"wp-statistics-about-metabox\";i:14;s:31:\"wp-statistics-go-premium-widget\";i:15;s:28:\"wp-statistics-hitsmap-widget\";}'),
(58,1,'wp_statistics_metaboxhidden_dashboard_initialized','1'),
(59,1,'wc_order_count_wp','0');
/*!40000 ALTER TABLE `wp_usermeta` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `wp_users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_users` (
  `ID` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `user_login` varchar(60) NOT NULL DEFAULT '',
  `user_pass` varchar(255) NOT NULL DEFAULT '',
  `user_nicename` varchar(50) NOT NULL DEFAULT '',
  `user_email` varchar(100) NOT NULL DEFAULT '',
  `user_url` varchar(100) NOT NULL DEFAULT '',
  `user_registered` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `user_activation_key` varchar(255) NOT NULL DEFAULT '',
  `user_status` int(11) NOT NULL DEFAULT 0,
  `display_name` varchar(250) NOT NULL DEFAULT '',
  PRIMARY KEY (`ID`),
  KEY `user_login_key` (`user_login`),
  KEY `user_nicename` (`user_nicename`),
  KEY `user_email` (`user_email`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `wp_users` WRITE;
/*!40000 ALTER TABLE `wp_users` DISABLE KEYS */;
INSERT INTO `wp_users` VALUES
(1,'admin','18e63c9600c27dba5cad3ffd03503451','admin','admin@example.com','','2026-01-01 00:00:00','',0,'admin');
/*!40000 ALTER TABLE `wp_users` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `wp_wc_admin_note_actions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_wc_admin_note_actions` (
  `action_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `note_id` bigint(20) unsigned NOT NULL,
  `name` varchar(255) NOT NULL,
  `label` varchar(255) NOT NULL,
  `query` longtext NOT NULL,
  `status` varchar(255) NOT NULL,
  `actioned_text` varchar(255) NOT NULL,
  `nonce_action` varchar(255) DEFAULT NULL,
  `nonce_name` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`action_id`),
  KEY `note_id` (`note_id`)
) ENGINE=InnoDB AUTO_INCREMENT=42289 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `wp_wc_admin_note_actions` WRITE;
/*!40000 ALTER TABLE `wp_wc_admin_note_actions` DISABLE KEYS */;
INSERT INTO `wp_wc_admin_note_actions` VALUES
(38,35,'notify-refund-returns-page','Sửa trang','http://localhost:8080/wp-admin/post.php?post=27&action=edit','actioned','',NULL,NULL),
(39,36,'connect','Kết nối','?page=wc-addons&section=helper','unactioned','',NULL,NULL),
(154,39,'learn-more','Tìm hiểu thêm','https://woocommerce.com/mobile/?utm_medium=product','actioned','',NULL,NULL),
(155,40,'add-first-product','Thêm sản phẩm','http://localhost:8080/wp-admin/admin.php?page=wc-admin&task=products','actioned','',NULL,NULL),
(231,42,'day-after-first-product','Tìm hiểu thêm','https://docs.woocommerce.com/document/woocommerce-customizer/?utm_source=inbox&utm_medium=product','actioned','',NULL,NULL),
(269,43,'view-payment-gateways','Tìm hiểu thêm','https://woocommerce.com/product-category/woocommerce-extensions/payment-gateways/?utm_medium=product','actioned','',NULL,NULL),
(345,45,'tracking-opt-in','Activate usage tracking','','actioned','',NULL,NULL),
(584,1,'wayflyer_q3_2021','Get funded','https://woocommerce.com/products/wayflyer/','actioned','',NULL,NULL),
(585,2,'eu_vat_changes_2021','Learn more about the EU tax regulations','https://woocommerce.com/posts/new-eu-vat-regulations','actioned','',NULL,NULL),
(586,3,'open_wc_paypal_payments_product_page','Learn more','https://woocommerce.com/products/woocommerce-paypal-payments/','actioned','',NULL,NULL),
(587,4,'upgrade_now_facebook_pixel_api','Upgrade now','plugin-install.php?tab=plugin-information&plugin=&section=changelog','actioned','',NULL,NULL),
(588,5,'learn_more_facebook_ec','Learn more','https://woocommerce.com/products/facebook/','unactioned','',NULL,NULL),
(604,20,'learn-more','Learn about Instant Deposits eligibility','https://docs.woocommerce.com/document/payments/instant-deposits/?utm_source=inbox&utm_medium=product&utm_campaign=wcpay_instant_deposits','actioned','',NULL,NULL),
(620,34,'learn-more','Learn more','https://woocommerce.com/products/bbpos-chipper2xbt-card-reader?utm_source=inbox&utm_medium=product&utm_campaign=bbpos-chipper-launch','unactioned','',NULL,NULL),
(752,11,'boost-sales-marketing-guide','See marketing guide','https://developer.apple.com/apple-pay/marketing/?utm_source=inbox&utm_campaign=square-boost-sales','actioned','',NULL,NULL),
(753,12,'grow-your-business-marketing-guide','See marketing guide','https://developer.apple.com/apple-pay/marketing/?utm_source=inbox&utm_campaign=square-grow-your-business','actioned','',NULL,NULL),
(754,13,'add-apple-pay','Add Apple Pay','/admin.php?page=wc-settings&tab=checkout&section=woocommerce_payments','actioned','',NULL,NULL),
(755,13,'learn-more','Learn more','https://docs.woocommerce.com/document/payments/apple-pay/?utm_source=inbox&utm_medium=product&utm_campaign=wcpay_applepay','actioned','',NULL,NULL),
(756,14,'boost-sales-marketing-guide','See marketing guide','https://developer.apple.com/apple-pay/marketing/?utm_source=inbox&utm_campaign=wcpay-boost-sales','actioned','',NULL,NULL),
(757,15,'grow-your-business-marketing-guide','See marketing guide','https://developer.apple.com/apple-pay/marketing/?utm_source=inbox&utm_campaign=wcpay-grow-your-business','actioned','',NULL,NULL),
(1012,49,'browse_extensions','Browse extensions','http://localhost:8080/wp-admin/admin.php?page=wc-admin&page=wc-addons','unactioned','',NULL,NULL),
(1013,50,'browse_extensions','Browse extensions','http://localhost:8080/wp-admin/admin.php?page=wc-admin&page=wc-addons','unactioned','',NULL,NULL),
(3237,51,'stripe_applepay_holiday2021','Accept Apple Pay','https://woocommerce.com/apple-pay/','actioned','',NULL,NULL),
(3238,52,'square_applepay_holiday2021','Accept Apple Pay','https://woocommerce.com/apple-pay/','actioned','',NULL,NULL),
(3239,53,'wcpay_applepay_holiday2021','Accept Apple Pay','https://woocommerce.com/apple-pay/','actioned','',NULL,NULL),
(3240,57,'browse_extensions','Browse extensions','https://test.khothemewp.vn/wp-admin/admin.php?page=wc-admin&page=wc-addons','unactioned','',NULL,NULL),
(3243,56,'wc_shipping_mobile_app_q4_2021','Get the WooCommerce Mobile App','https://woocommerce.com/mobile/','actioned','',NULL,NULL),
(3244,6,'set-up-concierge','Schedule free session','https://wordpress.com/me/concierge','actioned','',NULL,NULL),
(3246,8,'learn-more-ecomm-unique-shopping-experience','Learn more','https://docs.woocommerce.com/document/product-add-ons/?utm_source=inbox','actioned','',NULL,NULL),
(3247,9,'watch-the-webinar','Watch the webinar','https://youtu.be/V_2XtCOyZ7o','actioned','',NULL,NULL),
(3250,17,'learn-more','Learn more','https://woocommerce.com/posts/first-things-customize-woocommerce/?utm_source=inbox','unactioned','',NULL,NULL),
(3256,26,'get-woo-commerce-payments','Get WooCommerce Payments','admin.php?page=wc-admin&action=setup-woocommerce-payments','actioned','',NULL,NULL),
(3257,27,'get-woocommerce-payments','Get WooCommerce Payments','admin.php?page=wc-admin&action=setup-woocommerce-payments','actioned','',NULL,NULL),
(3269,58,'share-navigation-survey-feedback','Share feedback','https://automattic.survey.fm/feedback-on-woocommerce-navigation','actioned','',NULL,NULL),
(4296,66,'learn-more','Find out more','https://developer.woocommerce.com/2022/08/09/woocommerce-payments-3-9-4-4-5-1-security-releases/','unactioned','',NULL,NULL),
(4297,66,'dismiss','Dismiss','','actioned','',NULL,NULL),
(4298,67,'learn-more','Find out more','https://developer.woocommerce.com/2022/08/09/woocommerce-payments-3-9-4-4-5-1-security-releases/','unactioned','',NULL,NULL),
(4299,67,'dismiss','Dismiss','','actioned','',NULL,NULL),
(4332,86,'woocommerce-WCStripe-May-2023-updated-needed-Plugin-Settings','See available updates','https://test.khothemewp.vn/wp-admin/admin.php?page=wc-adminplugins.php?plugin_status=all','unactioned','',NULL,NULL),
(4333,86,'woocommerce-WCStripe-May-2023-updated-needed-Plugin-Settings-dismiss','Dismiss','#','actioned','',NULL,NULL),
(4334,87,'woocommerce-WCPayments-June-2023-updated-needed-Plugin-Settings','See available updates','https://test.khothemewp.vn/wp-admin/admin.php?page=wc-adminplugins.php?plugin_status=all','unactioned','',NULL,NULL),
(4335,87,'woocommerce-WCPayments-June-2023-updated-needed-Dismiss','Dismiss','#','actioned','',NULL,NULL),
(4350,96,'woocommerce-WooPayments-Aug-2023-update-needed','See available updates','https://test.khothemewp.vn/wp-admin/admin.php?page=wc-adminupdate-core.php?','unactioned','',NULL,NULL),
(4351,96,'dismiss','Dismiss','#','actioned','',NULL,NULL),
(4359,102,'tap_to_pay_iphone_q4_2023_no_woopayments','Simplify my payments','https://woo.com/products/woopayments/?utm_source=inbox_note&utm_medium=product&utm_campaign=tap_to_pay_iphone_q4_2023_no_woopayments','actioned','',NULL,NULL),
(4360,103,'tap_to_pay_iphone_q4_2023_with_woopayments','Set up Tap to Pay on iPhone','https://woo.com/document/woopayments/in-person-payments/tap-to-pay-iphone/?utm_source=inbox_note&utm_medium=product&utm_campaign=tap_to_pay_iphone_q4_2023_with_woopayments','actioned','',NULL,NULL),
(4448,54,'wayflyer_bnpl_q4_2021','Level up with funding','https://woocommerce.com/products/wayflyer/?utm_source=inbox_note&utm_medium=product&utm_campaign=wayflyer_bnpl_q4_2021','actioned','',NULL,NULL),
(4449,55,'wc_shipping_mobile_app_usps_q4_2021','Get WooCommerce Shipping','https://woocommerce.com/woocommerce-shipping/?utm_source=inbox_note&utm_medium=product&utm_campaign=wc_shipping_mobile_app_usps_q4_2021','actioned','',NULL,NULL),
(4450,7,'learn-more','Learn more','https://docs.woocommerce.com/document/woocommerce-shipping-and-tax/?utm_source=inbox','unactioned','',NULL,NULL),
(4495,80,'woopay-beta-merchantrecruitment-short-activate-06MAY23-TESTA','Activate WooPay Test A','https://cafe3.khothemewp.vn/wp-admin/admin.php?page=wc-settings&tab=checkout&section=woocommerce_payments&method=platform_checkout','unactioned','',NULL,NULL),
(4496,80,'woopay-beta-merchantrecruitment-short-activate-learnmore-06MAY23-TESTA','Learn More','https://woocommerce.com/woopay-businesses/?utm_source=inbox_note&utm_medium=product&utm_campaign=woopay-beta-merchantrecruitment-short-activate-learnmore-06MAY23-TESTA','unactioned','',NULL,NULL),
(4497,81,'woopay-beta-merchantrecruitment-short-activate-06MAY23-TESTB','Activate WooPay Test B','https://cafe3.khothemewp.vn/wp-admin/admin.php?page=wc-settings&tab=checkout&section=woocommerce_payments&method=platform_checkout','unactioned','',NULL,NULL),
(4498,81,'woopay-beta-merchantrecruitment-short-activate-learnmore-06MAY23-TESTA','Learn More','https://woocommerce.com/woopay-businesses/?utm_source=inbox_note&utm_medium=product&utm_campaign=woopay-beta-merchantrecruitment-short-activate-learnmore-06MAY23-TESTA','unactioned','',NULL,NULL),
(4499,82,'woopay-beta-merchantrecruitment-short-activate-06MAY23-TESTC','Activate WooPay Test C','https://cafe3.khothemewp.vn/wp-admin/admin.php?page=wc-settings&tab=checkout&section=woocommerce_payments&method=platform_checkout','unactioned','',NULL,NULL),
(4500,82,'woopay-beta-merchantrecruitment-short-activate-learnmore-06MAY23-TESTC','Learn More','https://woocommerce.com/woopay-businesses/?utm_source=inbox_note&utm_medium=product&utm_campaign=woopay-beta-merchantrecruitment-short-activate-learnmore-06MAY23-TESTC','unactioned','',NULL,NULL),
(4501,83,'woopay-beta-merchantrecruitment-short-activate-06MAY23-TESTD','Activate WooPay Test D','https://cafe3.khothemewp.vn/wp-admin/admin.php?page=wc-settings&tab=checkout&section=woocommerce_payments&method=platform_checkout','unactioned','',NULL,NULL),
(4502,83,'woopay-beta-merchantrecruitment-short-activate-learnmore-06MAY23-TESTD','Learn More','https://woocommerce.com/woopay-businesses/?utm_source=inbox_note&utm_medium=product&utm_campaign=woopay-beta-merchantrecruitment-short-activate-learnmore-06MAY23-TESTD','unactioned','',NULL,NULL),
(4523,99,'woo-activation-survey-blockers-survey-button-22AUG23','Take our short survey','https://woocommerce.survey.fm/getting-started-with-woo','unactioned','',NULL,NULL),
(4609,106,'update-db_run','Update WooCommerce Database','http://localhost:8080/wp-admin/plugins.php?do_update_woocommerce=true','unactioned','wc_db_update','wc_db_update','wc_db_update_nonce'),
(4610,106,'update-db_learn-more','Learn more about updates','https://docs.woocommerce.com/document/how-to-update-woocommerce/','unactioned','',NULL,NULL),
(4824,107,'try-the-new-templates','Dùng thử các mẫu mới','?page=wc-settings&tab=email&try-new-templates','actioned','',NULL,NULL),
(4825,108,'learn-more','Tìm hiểu thêm','https://woocommerce.com/posts/pre-launch-checklist-the-essentials/?utm_source=inbox&utm_medium=product','actioned','',NULL,NULL),
(4827,59,'learn-more','Tìm hiểu thêm','https://woocommerce.com/mobile/?utm_source=inbox&utm_medium=product','actioned','',NULL,NULL),
(4828,61,'learn-more','Tìm hiểu thêm','https://woocommerce.com/mobile/?utm_source=inbox&utm_medium=product','actioned','',NULL,NULL),
(4829,60,'learn-more','Tìm hiểu thêm','https://woocommerce.com/mobile/?utm_source=inbox&utm_medium=product','actioned','',NULL,NULL),
(6817,114,'usps-surcharge-apr2026-cta','Learn More','https://about.usps.com/newsroom/national-releases/2026/0325-usps-announces-transportation-related-time-limited-price-change.htm','unactioned','',NULL,NULL),
(7916,115,'stripe-woo-gateway-update-april2026','See available updates','http://localhost:8080/wp-admin/plugins.php?plugin_status=all','unactioned','',NULL,NULL),
(7917,115,'stripe-woo-gateway-update-april2026','Dismiss','#','actioned','',NULL,NULL),
(9771,116,'klaviyo_q2_2026','Get started','https://www.klaviyo.com/login?next=/customer-hub/get-started','unactioned','',NULL,NULL),
(10806,118,'prospects_square_discountcodes_gtm_q2_2026_click','Get started with Square','http://localhost:8080/wp-admin/https://woocommerce.com/products/square/?utm_source=inbox_note&utm_medium=product&utm_campaign=prospects_square_discountcodes_gtm_q2_2026_click','unactioned','',NULL,NULL),
(10807,117,'existing_square_discountcodes_gtm_q2_2026_click','See how it works','https://woocommerce.com/product-update/square-for-woocommerce-apply-your-square-discount-codes-at-checkout/?utm_source=inbox_note&utm_medium=product&utm_campaign=existing_square_discountcodes_gtm_q2_2026_click','actioned','',NULL,NULL),
(11657,119,'paypal_bnpl_mx_promo_Q2_2026_button','Sign up to get 30% off installment fees','https://www.paypal.com/pricinghub/businesstoolsoffers/?offerId=pr-usbrxo1','unactioned','',NULL,NULL),
(12894,120,'stripe_adaptivepricing_q2_2026_click','Get the official Stripe extension','https://woocommerce.com/products/stripe/?utm_source=inbox_note&utm_medium=product&utm_campaign=stripe_adaptivepricing_q2_2026_click','unactioned','',NULL,NULL),
(15157,122,'google for woocommerce-Q2 2026-CYO','Get started with Google for WooCommerce','https://woocommerce.com/products/google-listings-and-ads/?utm_source=inbox_note&utm_medium=product&utm_campaign=google%20for%20woocommerce-Q2%202026-CYO','actioned','',NULL,NULL),
(16253,123,'APFS-consolidation-jun-26-button','Learn More','https://woocommerce.com/document/how-to-update-woocommerce/?utm_source=inbox_note&utm_medium=product&utm_campaign=APFS-consolidation-jun-26-button#updating-extensions-and-payment-gateways','actioned','',NULL,NULL),
(18984,124,'paypal_q3_2026','See what\'s new','https://woocommerce.com/products/woocommerce-gateway-paypal-powered-by-braintree/?utm_source=inbox_note&utm_medium=product&utm_campaign=paypal_q3_2026','unactioned','',NULL,NULL),
(19556,126,'usps-hazmat-Wcs-jul-button','Read the HAZMAT guide','https://woocommerce.com/document/woocommerce-shipping/?utm_source=inbox_note&utm_medium=product&utm_campaign=usps-hazmat-Wcs-jul-button#shipping-hazardous-materials-hazmat','unactioned','',NULL,NULL),
(20125,125,'stripe-woo-gateway-update-july2026','See available updates','update-core.php?','actioned','',NULL,NULL),
(20126,125,'stripe-woo-gateway-update-july2026','Dismiss','#','actioned','',NULL,NULL),
(20127,127,'3pdmigration_paytrace_fortis','Get started with Fortis Payments','https://woocommerce.com/products/fortis-payments/?utm_source=inbox_note&utm_medium=product&utm_campaign=3pdmigration_paytrace_fortis','actioned','',NULL,NULL),
(20128,128,'3pdmigration_paytrace_visa','Get started with Visa','https://woocommerce.com/products/visa-acceptance-solutions/?utm_source=inbox_note&utm_medium=product&utm_campaign=3pdmigration_paytrace_visa','actioned','',NULL,NULL),
(21168,129,'googleforwoocommerce_q2_2026_row_incentive','View Offers','https://woocommerce.com/products/google-listings-and-ads/?utm_source=inbox_note&utm_medium=product&utm_campaign=googleforwoocommerce_q2_2026_row_incentive','actioned','',NULL,NULL),
(21324,130,'mollie_incentive_h2_2026_PL','Get started with Mollie','https://woocommerce.com/products/mollie-payments-for-woocommerce/?utm_source=inbox_note&utm_medium=product&utm_campaign=mollie_incentive_h2_2026_PL','unactioned','',NULL,NULL),
(22272,131,'klaviyo_q3_2026','Get started','https://www.klaviyo.com/login?next=/customer-hub/get-started','actioned','',NULL,NULL),
(23012,134,'fedex-ga-launch-wcs-aug26-button','Ship with FedEx and save','https://woocommerce.com/fedex/?utm_source=inbox_note&utm_medium=product&utm_campaign=fedex-ga-launch-wcs-aug26-button','unactioned','',NULL,NULL),
(23013,135,'fedex-ga-wcst-aug26','Get WooCommerce Shipping','https://woocommerce.com/products/shipping/?utm_source=inbox_note&utm_medium=product&utm_campaign=fedex-ga-wcst-aug26','unactioned','',NULL,NULL),
(23181,132,'woo-subscriptions-update-august2026','See available updates','http://localhost:8080/wp-admin/update-core.php?','unactioned','',NULL,NULL),
(23182,132,'woocommerce-subscriptions-update-aug2026','Dismiss','#','actioned','',NULL,NULL),
(23342,133,'woocommerce-stripe-update-aug2026','See available updates','http://localhost:8080/wp-admin/update-core.php?','unactioned','',NULL,NULL),
(23343,133,'woocommerce-stripe-update-aug2026','Dismiss','#','actioned','',NULL,NULL),
(28779,136,'mollie_incentive_h2_2026_click_sweden','Get started with Mollie','https://woocommerce.com/products/mollie-payments-for-woocommerce/?utm_source=inbox_note&utm_medium=product&utm_campaign=mollie_incentive_h2_2026_click_sweden','unactioned','',NULL,NULL),
(33204,138,'fedex-discount-oct-26-wcst-button','Start shipping with FedEx','https://woocommerce.com/fedex/?utm_source=inbox_note&utm_medium=product&utm_campaign=fedex-discount-oct-26-wcst-button','unactioned','',NULL,NULL),
(33205,139,'fedex-discounted-rates-wcs-oct26-button','Start shipping with FedEx','https://woocommerce.com/fedex/?utm_source=inbox_note&utm_medium=product&utm_campaign=fedex-discounted-rates-wcs-oct26-button','unactioned','',NULL,NULL),
(34165,140,'square_incentive_US_gtm_q4_2026_click','Sign up with Square','https://app.squareup.com/signup/en-us?signup_token=251F21F039','actioned','',NULL,NULL),
(35131,141,'gemini-enterprise-for-cx','Install','https://gecx.cloud.google.com/onboarding','actioned','',NULL,NULL),
(37312,143,'mollie_incentive_h2_2026_IT','Get started with Mollie','https://woocommerce.com/products/mollie-payments-for-woocommerce/?utm_source=inbox_note&utm_medium=product&utm_campaign=mollie_incentive_h2_2026_IT','unactioned','',NULL,NULL),
(37313,144,'mollie_incentive_h2_2026_all_geos','Get started with Mollie','https://woocommerce.com/products/mollie-payments-for-woocommerce/?utm_source=inbox_note&utm_medium=product&utm_campaign=mollie_incentive_h2_2026_all_geos','unactioned','',NULL,NULL),
(37482,146,'Google_UCP_recruitment_Nov26','Apply for the pilot','https://forms.gle/boGkfVkzhKm4aaXYA','actioned','',NULL,NULL),
(38482,149,'my-subscriptions','Update or renew','http://localhost:8080/wp-admin/admin.php?page=wc-addons&section=helper','unactioned','',NULL,NULL),
(39817,145,'woopayments_button_bfcm_2026','Check my settings','http://localhost:8080/wp-admin/admin.php?page=wc-settings&tab=checkout&section=woocommerce_payments','unactioned','',NULL,NULL),
(39990,109,'scheduled-updates-enable','Bật','http://localhost:8080/wp-admin/admin.php?page=wc-admin','actioned','Scheduled updates enabled',NULL,NULL),
(39991,46,'learn-more','Tìm hiểu thêm','https://woocommerce.com/payments/?utm_medium=product','unactioned','',NULL,NULL),
(39992,46,'get-started','Bắt đầu','http://localhost:8080/wp-admin/admin.php?page=wc-admin&action=setup-woocommerce-payments','actioned','','setup-woocommerce-payments',''),
(42207,10,'learn-more','Learn more','https://woocommerce.com/posts/ecommerce-shipping-solutions-guide/?utm_source=inbox_note&utm_medium=product&utm_campaign=learn-more','actioned','',NULL,NULL),
(42208,16,'optimizing-the-checkout-flow','Learn more','https://woocommerce.com/posts/optimizing-woocommerce-checkout?utm_source=inbox_note&utm_medium=product&utm_campaign=optimizing-the-checkout-flow','actioned','',NULL,NULL),
(42209,18,'qualitative-feedback-from-new-users','Share feedback','https://automattic.survey.fm/woopayments-new-user-feedback','actioned','',NULL,NULL),
(42210,19,'share-feedback','Share feedback','http://automattic.survey.fm/paypal-feedback','unactioned','',NULL,NULL),
(42211,21,'get-started','Get started','https://woocommerce.com/products/google-listings-and-ads?utm_source=inbox_note&utm_medium=product&utm_campaign=get-started','actioned','',NULL,NULL),
(42212,22,'update-wc-subscriptions-3-0-15','View latest version','http://localhost:8080/wp-admin/&page=wc-addons&section=helper','actioned','',NULL,NULL),
(42213,23,'update-wc-core-5-4-0','How to update WooCommerce','https://docs.woocommerce.com/document/how-to-update-woocommerce/','actioned','',NULL,NULL),
(42214,28,'ppxo-pps-install-paypal-payments-1','View upgrade guide','https://docs.woocommerce.com/document/woocommerce-paypal-payments/paypal-payments-upgrade-guide/','actioned','',NULL,NULL),
(42215,29,'ppxo-pps-install-paypal-payments-2','View upgrade guide','https://docs.woocommerce.com/document/woocommerce-paypal-payments/paypal-payments-upgrade-guide/','actioned','',NULL,NULL),
(42216,30,'learn-more','Learn more','https://woocommerce.com/posts/critical-vulnerability-detected-july-2021/?utm_source=inbox_note&utm_medium=product&utm_campaign=learn-more','unactioned','',NULL,NULL),
(42217,30,'dismiss','Dismiss','','actioned','',NULL,NULL),
(42218,31,'learn-more','Learn more','https://woocommerce.com/posts/critical-vulnerability-detected-july-2021/?utm_source=inbox_note&utm_medium=product&utm_campaign=learn-more','unactioned','',NULL,NULL),
(42219,31,'dismiss','Dismiss','','actioned','',NULL,NULL),
(42220,32,'learn-more','Learn more','https://woocommerce.com/posts/critical-vulnerability-detected-july-2021/?utm_source=inbox_note&utm_medium=product&utm_campaign=learn-more','unactioned','',NULL,NULL),
(42221,32,'dismiss','Dismiss','','actioned','',NULL,NULL),
(42222,33,'learn-more','Learn more','https://woocommerce.com/posts/critical-vulnerability-detected-july-2021/?utm_source=inbox_note&utm_medium=product&utm_campaign=learn-more','unactioned','',NULL,NULL),
(42223,33,'dismiss','Dismiss','','actioned','',NULL,NULL),
(42224,48,'share-feedback','Share feedback','https://automattic.survey.fm/store-management','unactioned','',NULL,NULL),
(42225,62,'learn-more','Learn more','https://developer.woocommerce.com/2022/03/10/woocommerce-3-5-10-6-3-1-security-releases/','unactioned','',NULL,NULL),
(42226,62,'woocommerce-core-paypal-march-2022-dismiss','Dismiss','','actioned','',NULL,NULL),
(42227,63,'learn-more','Learn more','https://developer.woocommerce.com/2022/03/10/woocommerce-3-5-10-6-3-1-security-releases/','unactioned','',NULL,NULL),
(42228,63,'dismiss','Dismiss','','actioned','',NULL,NULL),
(42229,64,'pinterest_03_2022_update','Update Instructions','https://woocommerce.com/document/pinterest-for-woocommerce/?utm_source=inbox_note&utm_medium=product&utm_campaign=pinterest_03_2022_update#section-3','actioned','',NULL,NULL),
(42230,65,'store_setup_survey_survey_q2_2022_share_your_thoughts','Tell us how it’s going','https://automattic.survey.fm/store-setup-survey-2022','actioned','',NULL,NULL),
(42231,68,'needs-update-eway-payment-gateway-rin-action-button-2022-12-20','See available updates','http://localhost:8080/wp-admin/update-core.php','unactioned','',NULL,NULL),
(42232,68,'needs-update-eway-payment-gateway-rin-dismiss-button-2022-12-20','Dismiss','#','actioned','',NULL,NULL),
(42233,69,'updated-eway-payment-gateway-rin-action-button-2022-12-20','See all updates','http://localhost:8080/wp-admin/update-core.php','unactioned','',NULL,NULL),
(42234,69,'updated-eway-payment-gateway-rin-dismiss-button-2022-12-20','Dismiss','#','actioned','',NULL,NULL),
(42235,70,'share-navigation-survey-feedback','Share feedback','https://automattic.survey.fm/new-ecommerce-plan-navigation','actioned','',NULL,NULL),
(42236,71,'woopay-beta-merchantrecruitment-activate-04MAY23','Activate WooPay','http://localhost:8080/wp-admin/admin.php?page=wc-settings&tab=checkout&section=woocommerce_payments&method=platform_checkout','actioned','',NULL,NULL),
(42237,71,'woopay-beta-merchantrecruitment-activate-learnmore-04MAY23','Learn More','https://woocommerce.com/woopay-businesses/?utm_source=inbox_note&utm_medium=product&utm_campaign=woopay-beta-merchantrecruitment-activate-learnmore-04MAY23','unactioned','',NULL,NULL),
(42238,72,'woocommerce-wcpay-march-2023-update-needed-button','See Blog Post','https://developer.woocommerce.com/2023/03/23/critical-vulnerability-detected-in-woocommerce-payments-what-you-need-to-know','unactioned','',NULL,NULL),
(42239,72,'woocommerce-wcpay-march-2023-update-needed-dismiss-button','Dismiss','#','actioned','',NULL,NULL),
(42240,73,'tap_to_pay_iphone_q2_2023_no_wcpay','Simplify my payments','https://woocommerce.com/products/woocommerce-payments/?utm_source=inbox_note&utm_medium=product&utm_campaign=tap_to_pay_iphone_q2_2023_no_wcpay','actioned','',NULL,NULL),
(42241,74,'extension-settings','See available updates','http://localhost:8080/wp-admin/update-core.php','unactioned','',NULL,NULL),
(42242,74,'dismiss','Dismiss','#','actioned','',NULL,NULL),
(42243,75,'woopay-beta-merchantrecruitment-update-WCPay-04MAY23','Update WooCommerce Payments','http://localhost:8080/wp-admin/plugins.php?plugin_status=all','unactioned','',NULL,NULL),
(42244,75,'woopay-beta-merchantrecruitment-update-activate-04MAY23','Activate WooPay','http://localhost:8080/wp-admin/admin.php?page=wc-settings&tab=checkout&section=woocommerce_payments&method=platform_checkout','actioned','',NULL,NULL),
(42245,76,'woopay-beta-existingmerchants-noaction-documentation-27APR23','Documentation','https://woocommerce.com/document/woopay-merchant-documentation/?utm_source=inbox_note&utm_medium=product&utm_campaign=woopay-beta-existingmerchants-noaction-documentation-27APR23','actioned','',NULL,NULL),
(42246,77,'woopay-beta-existingmerchants-update-WCPay-27APR23','Update WooCommerce Payments','http://localhost:8080/wp-admin/plugins.php?plugin_status=all','actioned','',NULL,NULL),
(42247,78,'woopay-beta-merchantrecruitment-short-activate-04MAY23','Activate WooPay','http://localhost:8080/wp-admin/admin.php?page=wc-settings&tab=checkout&section=woocommerce_payments&method=platform_checkout','actioned','',NULL,NULL),
(42248,78,'woopay-beta-merchantrecruitment-short-activate-learnmore-04MAY23','Learn More','https://woocommerce.com/woopay-businesses/?utm_source=inbox_note&utm_medium=product&utm_campaign=woopay-beta-merchantrecruitment-short-activate-learnmore-04MAY23','actioned','',NULL,NULL),
(42249,79,'woopay-beta-merchantrecruitment-short-update-WCPay-04MAY23','Update WooCommerce Payments','http://localhost:8080/wp-admin/plugins.php?plugin_status=all','unactioned','',NULL,NULL),
(42250,79,'woopay-beta-merchantrecruitment-short-update-activate-04MAY23','Activate WooPay','http://localhost:8080/wp-admin/admin.php?page=wc-settings&tab=checkout&section=woocommerce_payments&method=platform_checkout','actioned','',NULL,NULL),
(42251,84,'woopay-beta-merchantrecruitment-short-activate-button-09MAY23','Activate WooPay','http://localhost:8080/wp-admin/admin.php?page=wc-settings&tab=checkout&section=woocommerce_payments&method=platform_checkout','unactioned','',NULL,NULL),
(42252,84,'woopay-beta-merchantrecruitment-short-activate-learnmore-button2-09MAY23','Learn More','https://woocommerce.com/woopay-businesses/?utm_source=inbox_note&utm_medium=product&utm_campaign=woopay-beta-merchantrecruitment-short-activate-learnmore-button2-09MAY23','unactioned','',NULL,NULL),
(42253,85,'woopay-beta-merchantrecruitment-short-update-WCPay-09MAY23','Update WooCommerce Payments','http://localhost:8080/wp-admin/plugins.php?plugin_status=all','unactioned','',NULL,NULL),
(42254,85,'woopay-beta-merchantrecruitment-short-update-activate-09MAY23','Activate WooPay','http://localhost:8080/wp-admin/admin.php?page=wc-settings&tab=checkout&section=woocommerce_payments&method=platform_checkout','unactioned','',NULL,NULL),
(42255,88,'woocommerce-WCSubscriptions-June-2023-updated-needed-Plugin-Settings','See available updates','http://localhost:8080/wp-admin/plugins.php?plugin_status=all','unactioned','',NULL,NULL),
(42256,88,'woocommerce-WCSubscriptions-June-2023-updated-needed-dismiss','Dismiss','#','actioned','',NULL,NULL),
(42257,89,'woocommerce-WCReturnsWarranty-June-2023-updated-needed','See available updates','http://localhost:8080/wp-admin/plugins.php?plugin_status=all','unactioned','',NULL,NULL),
(42258,89,'woocommerce-WCReturnsWarranty-June-2023-updated-needed','Dismiss','#','actioned','',NULL,NULL),
(42259,90,'woocommerce-WCOPC-June-2023-updated-needed','See available updates','http://localhost:8080/wp-admin/plugins.php?plugin_status=all','actioned','',NULL,NULL),
(42260,90,'woocommerce-WCOPC-June-2023-updated-needed','Dismiss','http://localhost:8080/wp-admin/#','actioned','',NULL,NULL),
(42261,91,'woocommerce-WCGC-July-2023-update-needed','See available updates','http://localhost:8080/wp-admin/plugins.php?plugin_status=all','unactioned','',NULL,NULL),
(42262,91,'woocommerce-WCGC-July-2023-update-needed','Dismiss','#','actioned','',NULL,NULL),
(42263,92,'learn-more','Learn more','https://woocommerce.com/document/fedex/?utm_medium=product&utm_source=inbox_note&utm_campaign=learn-more#july-2023-api-outage','unactioned','',NULL,NULL),
(42264,93,'plugin-list','See available updates','http://localhost:8080/wp-admin/plugins.php?plugin_status=all','unactioned','',NULL,NULL),
(42265,93,'dismiss','Dismiss','http://localhost:8080/wp-admin/admin.php?page=wc-admin','actioned','',NULL,NULL),
(42266,94,'woocommerce-WCStripe-Aug-2023-update-needed','See available updates','http://localhost:8080/wp-admin/update-core.php?','unactioned','',NULL,NULL),
(42267,94,'dismiss','Dismiss','#','actioned','',NULL,NULL),
(42268,95,'dismiss','Dismiss','#','actioned','',NULL,NULL),
(42269,97,'dismiss','Dismiss','#','actioned','',NULL,NULL),
(42270,98,'avalara_q3-2023_noAvaTax','Automate my sales tax','https://woocommerce.com/products/woocommerce-avatax/?utm_source=inbox_note&utm_medium=product&utm_campaign=avalara_q3-2023_noAvaTax','unactioned','',NULL,NULL),
(42271,100,'woocommerce-usermeta-Sept2023-productvendors','See available updates','http://localhost:8080/wp-admin/plugins.php','unactioned','',NULL,NULL),
(42272,100,'dismiss','Dismiss','http://localhost:8080/wp-admin/#','actioned','',NULL,NULL),
(42273,101,'woocommerce-STRIPE-Oct-2023-update-needed','See available updates','http://localhost:8080/wp-admin/update-core.php','unactioned','',NULL,NULL),
(42274,101,'dismiss','Dismiss','#','actioned','',NULL,NULL),
(42275,104,'amazon-mcf-review-button-2023-12-07','Leave a review','https://woocommerce.com/products/woocommerce-amazon-fulfillment/?review&utm_source=inbox_note&utm_medium=product&utm_campaign=amazon-mcf-review-button-2023-12-07','actioned','',NULL,NULL),
(42276,104,'amazon-mcf-support-button-2023-12-07','Request support','https://woocommerce.com/my-account/contact-support/?utm_source=inbox_note&utm_medium=product&utm_campaign=amazon-mcf-support-button-2023-12-07','actioned','',NULL,NULL),
(42277,105,'view_docs','Learn about Deposit schedules','https://woocommerce.com/document/woopayments/deposits/deposit-schedule/?utm_source=inbox_note&utm_medium=product&utm_campaign=view_docs#available-funds','unactioned','',NULL,NULL),
(42278,110,'sirt-woo-2024-11-xss-admin','See available updates','http://localhost:8080/wp-admin/update-core.php?','unactioned','',NULL,NULL),
(42279,110,'sirt-woo-2024-11-xss-admin','Dismiss','#','actioned','',NULL,NULL),
(42280,111,'paypal-braintree-sdk-depreciation-2025-02-20-button','Upgrade now','http://localhost:8080/wp-admin/wp-admin/plugins.php','actioned','',NULL,NULL),
(42281,112,'uk-vat-notice-button-2025-04-30','Learn more about this extension','https://wordpress.org/plugins/eu-vat-for-woocommerce/','actioned','',NULL,NULL),
(42282,113,'paypal-braintree-sdk-depreciation-2025-05-30-button','Update now','http://localhost:8080/wp-admin/wp-admin/plugins.php','unactioned','',NULL,NULL),
(42283,121,'woo-dotcom-course-2026-06-09','Visit the course','https://wordpress.com/support/courses/build-your-store-with-woocommerce/','actioned','',NULL,NULL),
(42284,137,'google-for-woocommerce-mapi-update-button','Update now','http://localhost:8080/wp-admin/plugins.php','unactioned','',NULL,NULL),
(42285,137,'google-for-woocommerce-mapi-update-dismiss','Dismiss','#','actioned','',NULL,NULL),
(42286,142,'wcpay_security_update_guidance','View update guidance','https://developer.woocommerce.com/?p=8771721','actioned','',NULL,NULL),
(42287,147,'my-subscriptions','Update or renew','http://localhost:8080/wp-admin/admin.php?page=wc-addons&section=helper','unactioned','',NULL,NULL),
(42288,148,'my-subscriptions','Update or renew','http://localhost:8080/wp-admin/admin.php?page=wc-addons&section=helper','unactioned','',NULL,NULL);
/*!40000 ALTER TABLE `wp_wc_admin_note_actions` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `wp_wc_admin_notes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_wc_admin_notes` (
  `note_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `type` varchar(20) NOT NULL,
  `locale` varchar(20) NOT NULL,
  `title` longtext NOT NULL,
  `content` longtext NOT NULL,
  `content_data` longtext DEFAULT NULL,
  `status` varchar(200) NOT NULL,
  `source` varchar(200) NOT NULL,
  `date_created` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `date_reminder` datetime DEFAULT NULL,
  `is_snoozable` tinyint(1) NOT NULL DEFAULT 0,
  `layout` varchar(20) NOT NULL DEFAULT '',
  `image` varchar(200) DEFAULT NULL,
  `is_deleted` tinyint(1) NOT NULL DEFAULT 0,
  `icon` varchar(200) NOT NULL DEFAULT 'info',
  `is_read` tinyint(1) NOT NULL DEFAULT 0,
  PRIMARY KEY (`note_id`)
) ENGINE=InnoDB AUTO_INCREMENT=150 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `wp_wc_admin_notes` WRITE;
/*!40000 ALTER TABLE `wp_wc_admin_notes` DISABLE KEYS */;
INSERT INTO `wp_wc_admin_notes` VALUES
(1,'wayflyer_q3_2021','marketing','en_US','Grow your revenue with Wayflyer financing and analytics','Flexible financing tailored to your needs by <a href=\"https://woocommerce.com/products/wayflyer/\">Wayflyer</a> – one fee, no interest rates, penalties, equity, or personal guarantees. Based on your store\'s performance, Wayflyer can provide the financing you need to grow and the analytical insights to help you spend it.','{}','pending','woocommerce.com','2021-10-29 07:22:10',NULL,0,'plain','',0,'info',0),
(2,'eu_vat_changes_2021','marketing','en_US','Get your business ready for the new EU tax regulations','On July 1, 2021, new taxation rules will come into play when the <a href=\"https://ec.europa.eu/taxation_customs/business/vat/modernising-vat-cross-border-ecommerce_en\">European Union (EU) Value-Added Tax (VAT) eCommerce package</a> takes effect.<br /><br />The new regulations will impact virtually every B2C business involved in cross-border eCommerce trade with the EU.<br /><br />We therefore recommend <a href=\"https://woocommerce.com/posts/new-eu-vat-regulations\">familiarizing yourself with the new updates</a>, and consult with a tax professional to ensure your business is following regulations and best practice.','{}','pending','woocommerce.com','2021-10-29 07:22:10',NULL,0,'plain','',0,'info',0),
(3,'paypal_ppcp_gtm_2021','marketing','en_US','Offer more options with the new PayPal','Get the latest PayPal extension for a full suite of payment methods with extensive currency and country coverage.','{}','pending','woocommerce.com','2021-10-29 07:22:10',NULL,0,'plain','',0,'info',0),
(4,'facebook_pixel_api_2021','marketing','en_US','Improve the performance of your Facebook ads','Enable Facebook Pixel and Conversions API through the latest version of Facebook for WooCommerce for improved measurement and ad targeting capabilities.','{}','pending','woocommerce.com','2021-10-29 07:22:10',NULL,0,'plain','',0,'info',0),
(5,'facebook_ec_2021','marketing','en_US','Sync your product catalog with Facebook to help boost sales','A single click adds all products to your Facebook Business Page shop. Product changes are automatically synced, with the flexibility to control which products are listed.','{}','pending','woocommerce.com','2021-10-29 07:22:10',NULL,0,'plain','',0,'info',0),
(6,'ecomm-need-help-setting-up-your-store','info','en_US','Need help setting up your Store?','Schedule a free 30-min <a href=\"https://wordpress.com/support/concierge-support/\">quick start session</a> and get help from our specialists. We’re happy to walk through setup steps, show you around the WordPress.com dashboard, troubleshoot any issues you may have, and help you the find the features you need to accomplish your goals for your site.','{}','pending','woocommerce.com','2021-10-29 07:22:10',NULL,0,'plain','',0,'info',0),
(7,'woocommerce-services','info','en_US','WooCommerce Shipping & Tax','WooCommerce Shipping &amp; Tax helps get your store \"ready to sell\" as quickly as possible. You create your products. We take care of tax calculation, payment processing, and shipping label printing! Learn more about the extension that you just installed.','{}','pending','woocommerce.com','2021-10-29 07:22:10',NULL,0,'plain','',0,'info',0),
(8,'ecomm-unique-shopping-experience','info','en_US','For a shopping experience as unique as your customers','Product Add-Ons allow your customers to personalize products while they’re shopping on your online store. No more follow-up email requests—customers get what they want, before they’re done checking out. Learn more about this extension that comes included in your plan.','{}','pending','woocommerce.com','2021-10-29 07:22:10',NULL,0,'plain','',0,'info',0),
(9,'wc-admin-getting-started-in-ecommerce','info','en_US','Getting Started in eCommerce - webinar','We want to make eCommerce and this process of getting started as easy as possible for you. Watch this webinar to get tips on how to have our store up and running in a breeze.','{}','pending','woocommerce.com','2021-10-29 07:22:10',NULL,0,'plain','',0,'info',0),
(10,'your-first-product','info','en_US','Your first product','That’s huge! You’re well on your way to building a successful online store — now it’s time to think about how you’ll fulfill your orders.<br><br>Read our shipping guide to learn best practices and options for putting together your shipping strategy. And for WooCommerce stores in the United States, you can print discounted shipping labels via USPS with <a href=\"https://href.li/?https://woocommerce.com/shipping\" target=\"_blank\">WooCommerce Shipping</a>.','{}','pending','woocommerce.com','2021-10-29 07:22:10',NULL,0,'plain','',0,'info',0),
(11,'wc-square-apple-pay-boost-sales','marketing','en_US','Boost sales with Apple Pay','Now that you accept Apple Pay® with Square you can increase conversion rates by letting your customers know that Apple Pay® is available. Here’s a marketing guide to help you get started.','{}','pending','woocommerce.com','2021-10-29 07:22:10',NULL,0,'plain','',0,'info',0),
(12,'wc-square-apple-pay-grow-your-business','marketing','en_US','Grow your business with Square and Apple Pay ','Now more than ever, shoppers want a fast, simple, and secure online checkout experience. Increase conversion rates by letting your customers know that you now accept Apple Pay®.','{}','pending','woocommerce.com','2021-10-29 07:22:10',NULL,0,'plain','',0,'info',0),
(13,'wcpay-apple-pay-is-now-available','marketing','en_US','Apple Pay is now available with WooCommerce Payments!','Increase your conversion rate by offering a fast and secure checkout with <a href=\"https://woocommerce.com/apple-pay/?utm_source=inbox&amp;utm_medium=product&amp;utm_campaign=wcpay_applepay\" target=\"_blank\">Apple Pay</a>®. It’s free to get started with <a href=\"https://woocommerce.com/payments/?utm_source=inbox&amp;utm_medium=product&amp;utm_campaign=wcpay_applepay\" target=\"_blank\">WooCommerce Payments</a>.','{}','pending','woocommerce.com','2021-10-29 07:22:10',NULL,0,'plain','',0,'info',0),
(14,'wcpay-apple-pay-boost-sales','marketing','en_US','Boost sales with Apple Pay','Now that you accept Apple Pay® with WooCommerce Payments you can increase conversion rates by letting your customers know that Apple Pay® is available. Here’s a marketing guide to help you get started.','{}','pending','woocommerce.com','2021-10-29 07:22:10',NULL,0,'plain','',0,'info',0),
(15,'wcpay-apple-pay-grow-your-business','marketing','en_US','Grow your business with WooCommerce Payments and Apple Pay','Now more than ever, shoppers want a fast, simple, and secure online checkout experience. Increase conversion rates by letting your customers know that you now accept Apple Pay®.','{}','pending','woocommerce.com','2021-10-29 07:22:10',NULL,0,'plain','',0,'info',0),
(16,'wc-admin-optimizing-the-checkout-flow','info','en_US','Optimizing the checkout flow','It’s crucial to get your store’s checkout as smooth as possible to avoid losing sales. Let’s take a look at how you can optimize the checkout experience for your shoppers.','{}','unactioned','woocommerce.com','2026-04-17 01:16:47',NULL,0,'plain','',0,'info',0),
(17,'wc-admin-first-five-things-to-customize','info','en_US','The first 5 things to customize in your store','Deciding what to start with first is tricky. To help you properly prioritize, we\'ve put together this short list of the first few things you should customize in WooCommerce.','{}','pending','woocommerce.com','2021-10-29 07:22:10',NULL,0,'plain','',0,'info',0),
(18,'wc-payments-qualitative-feedback','info','en_US','WooPayments setup - let us know what you think','Congrats on enabling WooPayments for your store. Please share your feedback in this 2 minute survey to help us improve the setup process.','{}','pending','woocommerce.com','2021-10-29 07:22:10',NULL,0,'plain','',0,'info',0),
(19,'share-your-feedback-on-paypal','info','en_US','Share your feedback on PayPal','Share your feedback in this 2 minute survey about how we can make the process of accepting payments more useful for your store.','{}','pending','woocommerce.com','2021-10-29 07:22:10',NULL,0,'plain','',0,'info',0),
(20,'wcpay_instant_deposits_gtm_2021','marketing','en_US','Get paid within minutes – Instant Deposits for WooCommerce Payments','Stay flexible with immediate access to your funds when you need them – including nights, weekends, and holidays. With <a href=\"https://woocommerce.com/products/woocommerce-payments/?utm_source=inbox&amp;utm_medium=product&amp;utm_campaign=wcpay_instant_deposits\">WooCommerce Payments\'</a> new Instant Deposits feature, you’re able to transfer your earnings to a debit card within minutes.','{}','pending','woocommerce.com','2021-10-29 07:22:10',NULL,0,'plain','',0,'info',0),
(21,'google_listings_and_ads_install','marketing','en_US','Drive traffic and sales with Google','Reach online shoppers to drive traffic and sales for your store by showcasing products across Google, for free or with ads.','{}','pending','woocommerce.com','2021-10-29 07:22:10',NULL,0,'plain','',0,'info',0),
(22,'wc-subscriptions-security-update-3-0-15','info','en_US','WooCommerce Subscriptions security update!','We recently released an important security update to WooCommerce Subscriptions. To ensure your site’s data is protected, please upgrade <strong>WooCommerce Subscriptions to version 3.0.15</strong> or later.<br><br>Click the button below to view and update to the latest Subscriptions version, or log in to <a href=\"https://woocommerce.com/my-dashboard\">WooCommerce.com Dashboard</a> and navigate to your <strong>Downloads</strong> page.<br><br>We recommend always using the latest version of WooCommerce Subscriptions, and other software running on your site, to ensure maximum security.<br><br>If you have any questions we are here to help — just <a href=\"https://woocommerce.com/my-account/create-a-ticket/\">open a ticket</a>.','{}','pending','woocommerce.com','2021-10-29 07:22:10',NULL,0,'plain','',0,'info',0),
(23,'woocommerce-core-update-5-4-0','info','en_US','Update to WooCommerce 5.4.1 now','WooCommerce 5.4.1 addresses a checkout issue discovered in WooCommerce 5.4. We recommend upgrading to WooCommerce 5.4.1 as soon as possible.','{}','pending','woocommerce.com','2021-10-29 07:22:10',NULL,0,'plain','',0,'info',0),
(24,'wcpay-promo-2020-11','marketing','en_US','wcpay-promo-2020-11','wcpay-promo-2020-11','{}','pending','woocommerce.com','2021-10-29 07:22:10',NULL,0,'plain','',0,'info',0),
(25,'wcpay-promo-2020-12','marketing','en_US','wcpay-promo-2020-12','wcpay-promo-2020-12','{}','pending','woocommerce.com','2021-10-29 07:22:10',NULL,0,'plain','',0,'info',0),
(26,'wcpay-promo-2021-6-incentive-1','marketing','en_US','Simplify the payments process for you and your customers with WooCommerce Payments','With <a href=\"https://woocommerce.com/payments/?utm_medium=notification&amp;utm_source=product&amp;utm_campaign=wcpay601\">WooCommerce Payments</a>, you can securely accept all major cards, Apple Pay®, and recurring revenue in over 100 currencies.\n				Built into your store’s WooCommerce dashboard, track cash flow and manage all of your transactions in one place – with no setup costs or monthly fees.\n				<br /><br />\n				By clicking \"Get WooCommerce Payments,\" you agree to the <a href=\"https://wordpress.com/tos/?utm_medium=notification&amp;utm_source=product&amp;utm_campaign=wcpay601\">Terms of Service</a>\n				and acknowledge you have read the <a href=\"https://automattic.com/privacy/\">Privacy Policy</a>.\n				','{}','pending','woocommerce.com','2021-10-29 07:22:10',NULL,0,'plain','',0,'info',0),
(27,'wcpay-promo-2021-6-incentive-2','marketing','en_US','Simplify the payments process for you and your customers with WooCommerce Payments','With <a href=\"https://woocommerce.com/payments/?utm_medium=notification&amp;utm_source=product&amp;utm_campaign=wcpay601\">WooCommerce Payments</a>, you can securely accept all major cards, Apple Pay®, and recurring revenue in over 100 currencies.\n				Built into your store’s WooCommerce dashboard, track cash flow and manage all of your transactions in one place – with no setup costs or monthly fees.\n				<br /><br />\n				By clicking \"Get WooCommerce Payments,\" you agree to the <a href=\"https://wordpress.com/tos/?utm_medium=notification&amp;utm_source=product&amp;utm_campaign=wcpay601\">Terms of Service</a>\n				and acknowledge you have read the <a href=\"https://automattic.com/privacy/\">Privacy Policy</a>.\n				','{}','pending','woocommerce.com','2021-10-29 07:22:10',NULL,0,'plain','',0,'info',0),
(28,'ppxo-pps-upgrade-paypal-payments-1','info','en_US','Get the latest PayPal extension for WooCommerce','Heads up! There’s a new PayPal on the block!<br><br>Now is a great time to upgrade to our latest <a href=\"https://woocommerce.com/products/woocommerce-paypal-payments/\" target=\"_blank\">PayPal extension</a> to continue to receive support and updates with PayPal.<br><br>Get access to a full suite of PayPal payment methods, extensive currency and country coverage, and pay later options with the all-new PayPal extension for WooCommerce.','{}','pending','woocommerce.com','2021-10-29 07:22:10',NULL,0,'plain','',0,'info',0),
(29,'ppxo-pps-upgrade-paypal-payments-2','info','en_US','Upgrade your PayPal experience!','Get access to a full suite of PayPal payment methods, extensive currency and country coverage, offer subscription and recurring payments, and the new PayPal pay later options.<br><br>Start using our <a href=\"https://woocommerce.com/products/woocommerce-paypal-payments/\" target=\"_blank\">latest PayPal today</a> to continue to receive support and updates.','{}','unactioned','woocommerce.com','2021-10-29 07:22:10',NULL,0,'plain','',0,'info',0),
(30,'woocommerce-core-sqli-july-2021-need-to-update','update','en_US','Action required: Critical vulnerabilities in WooCommerce','In response to a critical vulnerability identified on July 13, 2021, we are working with the WordPress Plugins Team to deploy software updates to stores running WooCommerce (versions 3.3 to 5.5) and the WooCommerce Blocks feature plugin (versions 2.5 to 5.5).<br><br>Our investigation into this vulnerability is ongoing, but <strong>we wanted to let you know now about the importance of updating immediately</strong>.<br><br>For more information on which actions you should take, as well as answers to FAQs, please urgently review our blog post detailing this issue.','{}','pending','woocommerce.com','2021-10-29 07:22:10',NULL,0,'plain','',0,'info',0),
(31,'woocommerce-blocks-sqli-july-2021-need-to-update','update','en_US','Action required: Critical vulnerabilities in WooCommerce Blocks','In response to a critical vulnerability identified on July 13, 2021, we are working with the WordPress Plugins Team to deploy software updates to stores running WooCommerce (versions 3.3 to 5.5) and the WooCommerce Blocks feature plugin (versions 2.5 to 5.5).<br><br>Our investigation into this vulnerability is ongoing, but <strong>we wanted to let you know now about the importance of updating immediately</strong>.<br><br>For more information on which actions you should take, as well as answers to FAQs, please urgently review our blog post detailing this issue.','{}','pending','woocommerce.com','2021-10-29 07:22:10',NULL,0,'plain','',0,'info',0),
(32,'woocommerce-core-sqli-july-2021-store-patched','update','en_US','Solved: Critical vulnerabilities patched in WooCommerce','In response to a critical vulnerability identified on July 13, 2021, we worked with the WordPress Plugins Team to deploy software updates to stores running WooCommerce (versions 3.3 to 5.5) and the WooCommerce Blocks feature plugin (versions 2.5 to 5.5).<br><br><strong>Your store has been updated to the latest secure version(s)</strong>. For more information and answers to FAQs, please review our blog post detailing this issue.','{}','pending','woocommerce.com','2021-10-29 07:22:10',NULL,0,'plain','',0,'info',0),
(33,'woocommerce-blocks-sqli-july-2021-store-patched','update','en_US','Solved: Critical vulnerabilities patched in WooCommerce Blocks','In response to a critical vulnerability identified on July 13, 2021, we worked with the WordPress Plugins Team to deploy software updates to stores running WooCommerce (versions 3.3 to 5.5) and the WooCommerce Blocks feature plugin (versions 2.5 to 5.5).<br><br><strong>Your store has been updated to the latest secure version(s)</strong>. For more information and answers to FAQs, please review our blog post detailing this issue.','{}','pending','woocommerce.com','2021-10-29 07:22:10',NULL,0,'plain','',0,'info',0),
(34,'bbpos-chipper-launch','marketing','en_US','Ready to grow your business beyond online?','Collect payment in person for orders placed online using WooCommerce In-Person Payments. The BBPOS Chipper card reader can process payments securely, and keep everything synced in your WooCommerce Payments dashboard – no matter where you are.','{}','pending','woocommerce.com','2021-10-29 07:22:10',NULL,0,'plain','',0,'info',0),
(35,'wc-refund-returns-page','info','en_US','Setup a Refund and Returns Policy page to boost your store\'s credibility.','We have created a sample draft Refund and Returns Policy page for you. Please have a look and update it to fit your store.','{}','unactioned','woocommerce-core','2021-10-29 07:22:10',NULL,0,'plain','',0,'info',0),
(36,'wc-admin-wc-helper-connection','info','en_US','Connect to WooCommerce.com','Connect to get important product notifications and updates.','{}','unactioned','woocommerce-admin','2021-10-29 07:22:10',NULL,0,'plain','',0,'info',0),
(39,'wc-admin-mobile-app','info','en_US','Install Woo mobile app','Install the WooCommerce mobile app to manage orders, receive sales notifications, and view key metrics — wherever you are.','{}','unactioned','woocommerce-admin','2021-10-31 07:39:03',NULL,0,'plain','',0,'info',0),
(42,'wc-admin-customizing-product-catalog','info','en_US','How to customize your product catalog','You want your product catalog and images to look great and align with your brand. This guide will give you all the tips you need to get your products looking great in your store.','{}','unactioned','woocommerce-admin','2021-11-02 07:39:03',NULL,0,'plain','',0,'info',0),
(43,'wc-admin-onboarding-payments-reminder','info','en_US','Start accepting payments on your store!','Take payments with the provider that’s right for you - choose from 100+ payment gateways for WooCommerce.','{}','unactioned','woocommerce-admin','2021-11-03 07:39:02',NULL,0,'plain','',0,'info',0),
(45,'wc-admin-usage-tracking-opt-in','info','en_US','Help WooCommerce improve with usage tracking','Gathering usage data allows us to improve WooCommerce. Your store will be considered as we evaluate new features, judge the quality of an update, or determine if an improvement makes sense. You can always visit the <a href=\"http://localhost:8080/wp-admin/admin.php?page=wc-settings&#038;tab=advanced&#038;section=woocommerce_com\" target=\"_blank\">Settings</a> and choose to stop sharing data. <a href=\"https://woocommerce.com/usage-tracking?utm_medium=product\" target=\"_blank\">Read more</a> about what data we collect.','{}','unactioned','woocommerce-admin','2021-11-05 07:39:02',NULL,0,'plain','',0,'info',0),
(46,'wc-admin-woocommerce-payments','marketing','en_US','Hãy thử cách thức mới để được thanh toán','Chấp nhận thẻ tín dụng và thẻ ghi nợ một cách an toàn trên trang web của bạn. Quản lý giao dịch mà không cần rời khỏi bảng điều khiển WordPress của bạn. Chỉ với <strong>WooPayments</strong>.<br><br>Bằng cách nhấp vào \"Bắt đầu\", bạn đồng ý với <a href=\"https://wordpress.com/tos/\" target=\"_blank\">Điều khoản dịch vụ</a> của chúng tôi','{}','unactioned','woocommerce-admin','2021-11-05 07:39:02',NULL,0,'plain','',0,'info',0),
(48,'habit-moment-survey','marketing','en_US','We’re all ears! Share your experience so far with WooCommerce','We’d love your input to shape the future of WooCommerce together. Feel free to share any feedback, ideas or suggestions that you have.','{}','pending','woocommerce.com','2021-11-05 07:39:03',NULL,0,'plain','',0,'info',0),
(49,'new_in_app_marketplace_2021_1','info','en_US','Grow your business with extensions','Check out our NEW Extensions tab to see our favorite extensions for growing your business, and discover the most popular extensions in the WooCommerce Marketplace.','{}','unactioned','woocommerce.com','2021-11-09 07:39:03',NULL,0,'plain','',0,'info',0),
(50,'new_in_app_marketplace_2021_2','info','en_US','Customize your store with extensions','Check out our NEW Extensions tab to see our favorite extensions for customizing your store, and discover the most popular extensions in the WooCommerce Marketplace.','{}','pending','woocommerce.com','2021-11-09 07:39:03',NULL,0,'plain','',0,'info',0),
(51,'stripe_applepay_holiday2021','marketing','en_US','Boost sales this holiday season with Apple Pay!','Increase your conversion rate by letting your customers know that you accept Apple Pay. It’s seamless to <a href=\"https://docs.woocommerce.com/document/stripe/?_ga=2.90941597.642705274.1635776464-1391993999.1621950839#apple-pay\">enable Apple Pay with Stripe</a> and easy to communicate it with this <a href=\"https://developer.apple.com/apple-pay/marketing/\">marketing guide</a>.','{}','pending','woocommerce.com','2021-11-12 07:39:03',NULL,0,'plain','',0,'info',0),
(52,'square_applepay_holiday2021','marketing','en_US','Boost sales this holiday season with Apple Pay!','Increase your conversion rate by letting your customers know that you accept Apple Pay. It’s seamless to <a href=\"https://docs.woocommerce.com/document/woocommerce-square/?_ga=2.90941597.642705274.1635776464-1391993999.1621950839#section-14\">enable Apple Pay with Square</a> and easy to communicate it with this <a href=\"https://developer.apple.com/apple-pay/marketing/\">marketing guide</a>.','{}','pending','woocommerce.com','2021-11-12 07:39:03',NULL,0,'plain','',0,'info',0),
(53,'wcpay_applepay_holiday2021','marketing','en_US','Boost sales this holiday season with Apple Pay!','Increase your conversion rate by letting your customers know that you accept Apple Pay. It’s seamless to <a href=\"https://docs.woocommerce.com/document/payments/apple-pay/\">enable Apple Pay with WooCommerce Payments</a> and easy to communicate it with this <a href=\"https://developer.apple.com/apple-pay/marketing/\">marketing guide</a>.','{}','pending','woocommerce.com','2021-11-12 07:39:03',NULL,0,'plain','',0,'info',0),
(54,'wayflyer_bnpl_q4_2021','marketing','en_US','Grow your business with funding through Wayflyer','Fast, flexible financing to boost cash flow and help your business grow – one fee, no interest rates, penalties, equity, or personal guarantees. Based on your store’s performance, Wayflyer provides funding and analytical insights to invest in your business.','{}','pending','woocommerce.com','2021-11-12 07:39:03',NULL,0,'plain','',0,'info',0),
(55,'wc_shipping_mobile_app_usps_q4_2021','marketing','en_US','Print and manage your shipping labels with WooCommerce Shipping and the WooCommerce Mobile App','Save time by printing, purchasing, refunding, and tracking shipping labels generated by <a href=\"https://woocommerce.com/woocommerce-shipping/\">WooCommerce Shipping</a> – all directly from your mobile device!','{}','pending','woocommerce.com','2021-11-12 07:39:03',NULL,0,'plain','',0,'info',0),
(56,'wc_shipping_mobile_app_q4_2021','marketing','en_US','Print and manage your shipping labels with the WooCommerce Mobile App','Save time by printing, purchasing, refunding, and tracking shipping labels generated by <a href=\"https://woocommerce.com/woocommerce-shipping/\">WooCommerce Shipping</a> – all directly from your mobile device!','{}','pending','woocommerce.com','2021-11-12 07:39:03',NULL,0,'plain','',0,'info',0),
(57,'new_in_app_marketplace_2021','info','en_US','Customize your store with extensions','Check out our NEW Extensions tab to see our favorite extensions for customizing your store, and discover the most popular extensions in the WooCommerce Marketplace.','{}','unactioned','woocommerce.com','2021-11-24 07:39:03',NULL,0,'plain','',0,'info',0),
(58,'ecomm-wc-navigation-survey','info','en_US','We\'d like your feedback on the WooCommerce navigation','We\'re making improvements to the WooCommerce navigation and would love your feedback. Share your experience in this 2 minute survey.','{}','pending','woocommerce.com','2022-01-06 07:39:03',NULL,0,'plain','',0,'info',0),
(59,'wc-admin-edit-products-on-the-move','info','en_US','Chỉnh sửa sản phẩm khi di chuyển','Chỉnh sửa và tạo sản phẩm mới từ thiết bị di động của bạn bằng ứng dụng Woo','{}','unactioned','woocommerce-admin','2023-11-25 08:55:38',NULL,0,'plain','',0,'info',0),
(60,'wc-admin-performance-on-mobile','info','en_US','Theo dõi hiệu suất cửa hàng của bạn trên thiết bị di động','Theo dõi doanh số và sản phẩm hoạt động hiệu quả cao của bạn bằng ứng dụng Woo.','{}','unactioned','woocommerce-admin','2023-11-25 08:55:38',NULL,0,'plain','',0,'info',0),
(61,'wc-admin-manage-orders-on-the-go','info','en_US','Quản lý đơn hàng của bạn khi đang di chuyển','Tìm kiếm đơn đặt hàng, thông tin khách hàng và xử lý hoàn tiền chỉ bằng một cú nhấp chuột với ứng dụng Woo.','{}','unactioned','woocommerce-admin','2023-11-25 08:55:38',NULL,0,'plain','',0,'info',0),
(62,'woocommerce-core-paypal-march-2022-updated','update','en_US','Security auto-update of WooCommerce','<strong>Your store has been updated to the latest secure version of WooCommerce</strong>. We worked with WordPress to deploy PayPal Standard security updates for stores running WooCommerce (version 3.5 to 6.3). It’s recommended to disable PayPal Standard, and use <a href=\"https://woocommerce.com/products/woocommerce-paypal-payments/\" target=\"_blank\">PayPal Payments</a> to accept PayPal.','{}','pending','woocommerce.com','2023-11-25 08:55:39',NULL,0,'plain','',0,'info',0),
(63,'woocommerce-core-paypal-march-2022-updated-nopp','update','en_US','Security auto-update of WooCommerce','<strong>Your store has been updated to the latest secure version of WooCommerce</strong>. We worked with WordPress to deploy security updates related to PayPal Standard payment gateway for stores running WooCommerce (version 3.5 to 6.3).','{}','pending','woocommerce.com','2023-11-25 08:55:39',NULL,0,'plain','',0,'info',0),
(64,'pinterest_03_2022_update','marketing','en_US','Your Pinterest for WooCommerce plugin is out of date!','Update to the latest version of Pinterest for WooCommerce to continue using this plugin and keep your store connected with Pinterest. To update, visit <strong>Plugins &gt; Installed Plugins</strong>, and click on “update now” under Pinterest for WooCommerce.','{}','pending','woocommerce.com','2023-11-25 08:55:39',NULL,0,'plain','',0,'info',0),
(65,'store_setup_survey_survey_q2_2022','survey','en_US','How is your store setup going?','Our goal is to make sure you have all the right tools to start setting up your store in the smoothest way possible.\nWe’d love to know if we hit our mark and how we can improve. To collect your thoughts, we made a 2-minute survey.','{}','pending','woocommerce.com','2023-11-25 08:55:39',NULL,0,'plain','',0,'info',0),
(66,'woocommerce-payments-august-2022-need-to-update','update','en_US','Action required: Please update WooCommerce Payments','An updated secure version of WooCommerce Payments is available – please ensure that you’re using the latest patch version. For more information on what action you need to take, please review the article below.','{}','pending','woocommerce.com','2023-11-25 08:55:39',NULL,0,'plain','',0,'info',0),
(67,'woocommerce-payments-august-2022-store-patched','update','en_US','WooCommerce Payments has been automatically updated','You’re now running the latest secure version of WooCommerce Payments. We’ve worked with the WordPress Plugins team to deploy a security update to stores running WooCommerce Payments (version 3.9 to 4.5). For further information, please review the article below.','{}','pending','woocommerce.com','2023-11-25 08:55:39',NULL,0,'plain','',0,'info',0),
(68,'needs-update-eway-payment-gateway-rin-2022-12-20','update','en_US','Security vulnerability patched in WooCommerce Eway Gateway','In response to a potential vulnerability identified in WooCommerce Eway Gateway versions 3.1.0 to 3.5.0, we’ve worked to deploy security fixes and have released an updated version.\nNo external exploits have been detected, but we recommend you update to your latest supported version 3.1.26, 3.2.3, 3.3.1, 3.4.6, or 3.5.1','{}','pending','woocommerce.com','2023-11-25 08:55:39',NULL,0,'plain','',0,'info',0),
(69,'updated-eway-payment-gateway-rin-2022-12-20','update','en_US','WooCommerce Eway Gateway has been automatically updated','Your store is now running the latest secure version of WooCommerce Eway Gateway. We worked with the WordPress Plugins team to deploy a software update to stores running WooCommerce Eway Gateway (versions 3.1.0 to 3.5.0) in response to a security vulnerability that was discovered.','{}','pending','woocommerce.com','2023-11-25 08:55:39',NULL,0,'plain','',0,'info',0),
(70,'ecomm-wc-navigation-survey-2023','info','en_US','Navigating WooCommerce on WordPress.com','We are improving the WooCommerce navigation on WordPress.com and would love your help to make it better! Please share your experience with us in this 2-minute survey.','{}','pending','woocommerce.com','2023-11-25 08:55:39',NULL,0,'plain','',0,'info',0),
(71,'woopay-beta-merchantrecruitment-04MAY23','info','en_US','Increase conversions with WooPay — our fastest checkout yet','WooPay, a new express checkout feature built into WooCommerce Payments, is now available —and we’re inviting you to be one of the first to try it. \n<br><br>\nBoost conversions by offering your customers a simple, secure way to pay with a single click.\n<br><br>\nGet started in seconds.','{}','pending','woocommerce.com','2023-11-25 08:55:39',NULL,0,'plain','',0,'info',0),
(72,'woocommerce-wcpay-march-2023-update-needed','update','en_US','Action required: Security update for WooCommerce Payments','<strong>Your store requires a security update for WooCommerce Payments</strong>. Please update to the latest version of WooCommerce Payments immediately to address a potential vulnerability discovered on March 22. For more information on how to update, visit this WooCommerce Developer Blog Post.','{}','pending','woocommerce.com','2023-11-25 08:55:39',NULL,0,'plain','',0,'info',0),
(73,'tap_to_pay_iphone_q2_2023_no_wcpay','marketing','en_US','Accept in-person contactless payments on your iPhone','Tap to Pay on iPhone and WooCommerce Payments is quick, secure, and simple to set up — no extra terminals or card readers are needed. Accept contactless debit and credit cards, Apple Pay, and other NFC digital wallets in person.','{}','unactioned','woocommerce.com','2023-11-25 08:55:39',NULL,0,'plain','',0,'info',0),
(74,'woocommerce-WCPreOrders-april-2023-update-needed','update','en_US','Action required: Security update of WooCommerce Pre-Orders extension','<strong>Your store requires a security update for the WooCommerce Pre-Orders extension</strong>. Please update the WooCommerce Pre-Orders extension immediately to address a potential vulnerability discovered on April 11.','{}','pending','woocommerce.com','2023-11-25 08:55:39',NULL,0,'plain','',0,'info',0),
(75,'woopay-beta-merchantrecruitment-update-04MAY23','info','en_US','Increase conversions with WooPay — our fastest checkout yet','WooPay, a new express checkout feature built into WooCommerce Payments, is now available — and you’re invited to try it. \n<br><br>\nBoost conversions by offering your customers a simple, secure way to pay with a single click.\n<br><br>\nUpdate WooCommerce Payments to get started.','{}','pending','woocommerce.com','2023-11-25 08:55:39',NULL,0,'plain','',0,'info',0),
(76,'woopay-beta-existingmerchants-noaction-27APR23','info','en_US','WooPay is back!','Thanks for previously trying WooPay, the express checkout feature built into WooCommerce Payments. We’re excited to announce that WooPay availability has resumed. No action is required on your part.\n<br><br>\nYou can now continue boosting conversions by offering your customers a simple, secure way to pay with a single click.','{}','pending','woocommerce.com','2023-11-25 08:55:39',NULL,0,'plain','',0,'info',0),
(77,'woopay-beta-existingmerchants-update-27APR23','info','en_US','WooPay is back!','Thanks for previously trying WooPay, the express checkout feature built into WooCommerce Payments. We’re excited to announce that WooPay availability has resumed.\n<br><br>\n\nUpdate to the latest WooCommerce Payments version to continue boosting conversions by offering your customers a simple, secure way to pay with a single click.','{}','pending','woocommerce.com','2023-11-25 08:55:39',NULL,0,'plain','',0,'info',0),
(78,'woopay-beta-merchantrecruitment-short-04MAY23','info','en_US','Increase conversions with WooPay — our fastest checkout yet','Be one of the first to try WooPay, a new express checkout feature for WooCommerce Payments. \n<br><br>\nBoost conversions by letting customers pay with a single click.','{}','pending','woocommerce.com','2023-11-25 08:55:39',NULL,0,'plain','',0,'info',0),
(79,'woopay-beta-merchantrecruitment-short-update-04MAY23','info','en_US','Increase conversions with WooPay — our fastest checkout yet','Be one of the first to try WooPay, our new express checkout feature. <br>Boost conversions by letting customers pay with a single click. <br><br>Update to the latest version of WooCommerce Payments to get started.','{}','pending','woocommerce.com','2023-11-25 08:55:39',NULL,0,'plain','',0,'info',0),
(80,'woopay-beta-merchantrecruitment-short-06MAY23-TESTA','info','en_US','Increase conversions with WooPay — our fastest checkout yet','Be one of the first to try WooPay, a new express checkout feature for WooCommerce Payments. \r\n<br><br>\r\nBoost conversions by letting customers pay with a single click.','{}','pending','woocommerce.com','2023-11-25 08:55:39',NULL,0,'plain','',0,'info',0),
(81,'woopay-beta-merchantrecruitment-short-06MAY23-TESTB','info','en_US','Increase conversions with WooPay — our fastest checkout yet','Be one of the first to try WooPay, a new express checkout feature for WooCommerce Payments. \r\n<br><br>\r\nBoost conversions by letting customers pay with a single click.','{}','pending','woocommerce.com','2023-11-25 08:55:39',NULL,0,'plain','',0,'info',0),
(82,'woopay-beta-merchantrecruitment-short-06MAY23-TESTC','info','en_US','Increase conversions with WooPay — our fastest checkout yet','Be one of the first to try WooPay, a new express checkout feature for WooCommerce Payments. \r\n<br><br>\r\nBoost conversions by letting customers pay with a single click.','{}','pending','woocommerce.com','2023-11-25 08:55:39',NULL,0,'plain','',0,'info',0),
(83,'woopay-beta-merchantrecruitment-short-06MAY23-TESTD','info','en_US','Increase conversions with WooPay — our fastest checkout yet','Be one of the first to try WooPay, a new express checkout feature for WooCommerce Payments. \r\n<br><br>\r\nBoost conversions by letting customers pay with a single click.','{}','pending','woocommerce.com','2023-11-25 08:55:39',NULL,0,'plain','',0,'info',0),
(84,'woopay-beta-merchantrecruitment-short-09MAY23','info','en_US','Increase conversions with WooPay — our fastest checkout yet','Be one of the first to try WooPay, a new express checkout feature for WooCommerce Payments. \n<br><br>\nBoost conversions by letting customers pay with a single click.','{}','pending','woocommerce.com','2023-11-25 08:55:39',NULL,0,'plain','',0,'info',0),
(85,'woopay-beta-merchantrecruitment-short-update-09MAY23','info','en_US','Increase conversions with WooPay — our fastest checkout yet','Be one of the first to try WooPay, our new express checkout feature. <br>Boost conversions by letting customers pay with a single click. <br><br>Update to the latest version of WooCommerce Payments to get started.','{}','pending','woocommerce.com','2023-11-25 08:55:39',NULL,0,'plain','',0,'info',0),
(86,'woocommerce-WCstripe-May-2023-updated-needed','update','en_US','Action required: Security update of WooCommerce Stripe plugin','<strong>Your store requires a security update for the WooCommerce Stripe plugin</strong>. Please update the WooCommerce Stripe plugin immediately to address a potential vulnerability.','{}','pending','woocommerce.com','2023-11-25 08:55:39',NULL,0,'plain','',0,'info',0),
(87,'woocommerce-WCPayments-June-2023-updated-needed','update','en_US','Action required: Security update of WooCommerce Payments','<strong>Your store requires a security update for the WooCommerce Payments plugin</strong>. Please update the WooCommerce Payments plugin immediately to address a potential vulnerability.','{}','pending','woocommerce.com','2023-11-25 08:55:39',NULL,0,'plain','',0,'info',0),
(88,'woocommerce-WCSubscriptions-June-2023-updated-needed','marketing','en_US','Action required: Security update of WooCommerce Subscriptions','<strong>Your store requires a security update for the WooCommerce Subscriptions plugin</strong>. Please update the WooCommerce Subscriptions plugin immediately to address a potential vulnerability.','{}','pending','woocommerce.com','2023-11-25 08:55:39',NULL,0,'plain','',0,'info',0),
(89,'woocommerce-WCReturnsWarranty-June-2023-updated-needed','update','en_US','Action required: Security update of WooCommerce Returns and Warranty Requests extension','<strong>Your store requires a security update for the Returns and Warranty Requests extension</strong>.  Please update to the latest version of the WooCommerce Returns and Warranty Requests extension immediately to address a potential vulnerability discovered on May 31.','{}','pending','woocommerce.com','2023-11-25 08:55:39',NULL,0,'plain','',0,'info',0),
(90,'woocommerce-WCOPC-June-2023-updated-needed','update','en_US','Action required: Security update of WooCommerce One Page Checkout','<strong>Your shop requires a security update to address a vulnerability in the WooCommerce One Page Checkout extension</strong>. The fix for this vulnerability was released for this extension on June 13th. Please update immediately.','{}','pending','woocommerce.com','2023-11-25 08:55:39',NULL,0,'plain','',0,'info',0),
(91,'woocommerce-WCGC-July-2023-update-needed','update','en_US','Action required: Security update of WooCommerce GoCardless Extension','<strong>Your shop requires a security update to address a vulnerability in the WooCommerce GoCardless extension</strong>. The fix for this vulnerability was released on July 4th. Please update immediately.','{}','pending','woocommerce.com','2023-11-25 08:55:39',NULL,0,'plain','',0,'info',0),
(92,'woocommerce-shipping-fedex-api-outage-2023-07-16','warning','en_US','Scheduled FedEx API outage — July 2023','On July 16 there will be a full outage of the FedEx API from 04:00 to 08:00 AM UTC. Due to planned maintenance by FedEx, you\'ll be unable to provide FedEx shipping rates during this time. Follow the link below for more information and recommendations on how to minimize impact.','{}','pending','woocommerce.com','2023-11-25 08:55:39',NULL,0,'plain','',0,'info',0),
(93,'wcship-2023-07-hazmat-update-needed','update','en_US','Action required: USPS HAZMAT compliance update for WooCommerce Shipping & Tax extension','<strong>Your store requires an update for the WooCommerce Shipping extension</strong>. Please update to the latest version of the WooCommerce Shipping &amp; Tax extension immediately to ensure compliance with new USPS HAZMAT rules currently in effect.','{}','pending','woocommerce.com','2023-11-25 08:55:39',NULL,0,'plain','',0,'info',0),
(94,'woocommerce-WCStripe-Aug-2023-update-needed','update','en_US','Action required: Security update for WooCommerce Stripe plugin','<strong>Your shop requires an important security update for the  WooCommerce Stripe plugin</strong>. The fix for this vulnerability was released on July 31. Please update immediately.','{}','pending','woocommerce.com','2023-11-25 08:55:39',NULL,0,'plain','',0,'info',0),
(95,'woocommerce-WCStripe-Aug-2023-security-updated','update','en_US','Security update of WooCommerce Stripe plugin','<strong>Your store has been updated to the latest secure version of the WooCommerce Stripe plugin</strong>. This update was released on July 31.','{}','pending','woocommerce.com','2023-11-25 08:55:39',NULL,0,'plain','',0,'info',0),
(96,'woocommerce-WooPayments-Aug-2023-update-needed','update','en_US','Action required: Security update for WooPayments (WooCommerce Payments) plugin','<strong>Your shop requires an important security update for the WooPayments (WooCommerce Payments) extension</strong>. The fix for this vulnerability was released on July 31. Please update immediately.','{}','pending','woocommerce.com','2023-11-25 08:55:39',NULL,0,'plain','',0,'info',0),
(97,'woocommerce-WooPayments-Aug-2023-security-updated','update','en_US','Security update of WooPayments (WooCommerce Payments) plugin','<strong>Your store has been updated to the more secure version of WooPayments (WooCommerce Payments)</strong>. This update was released on July 31.','{}','pending','woocommerce.com','2023-11-25 08:55:39',NULL,0,'plain','',0,'info',0),
(98,'avalara_q3-2023_noAvaTax','marketing','en_US','Automatically calculate VAT in real time','Take the effort out of determining tax rates and sell confidently across borders with automated tax management from Avalara AvaTax— including built-in VAT calculation when you sell into or across the EU and UK. Save time and stay compliant when you let Avalara do the heavy lifting.','{}','pending','woocommerce.com','2023-11-25 08:55:39',NULL,0,'plain','',0,'info',0),
(99,'woo-activation-survey-blockers-22AUG23','info','en_US','How can we help you get that first sale?','Your feedback is vital. Please take a minute to share your experience of setting up your new store and whether anything is preventing you from making those first few sales. Together, we can make Woo even better!','{}','pending','woocommerce.com','2023-11-25 08:55:39',NULL,0,'plain','',0,'info',0),
(100,'woocommerce-usermeta-Sept2023-productvendors','update','en_US','Your store requires a security update','<strong>Your shop needs an update to address a vulnerability in WooCommerce.</strong> The fix was released on Sept 15. Please update WooCommerce to the latest version immediately. <a href=\"https://developer.woocommerce.com/2023/09/16/woocommerce-vulnerability-reintroduced-from-7-0-1/\">Read our developer update</a> for more information.','{}','pending','woocommerce.com','2023-11-25 08:55:39',NULL,0,'plain','',0,'info',0),
(101,'woocommerce-STRIPE-Oct-2023-update-needed','update','en_US','Action required: Security update for WooCommerce Stripe Gateway','<strong>Your shop requires a security update to address a vulnerability in the WooCommerce Stripe Gateway</strong>. The fix for this vulnerability was released on October 17. Please update immediately.','{}','pending','woocommerce.com','2023-11-25 08:55:39',NULL,0,'plain','',0,'info',0),
(102,'tap_to_pay_iphone_q4_2023_no_woopayments','marketing','en_US','Accept in-person contactless payments on your iPhone','Tap to Pay on iPhone and WooPayments is quick, secure, and simple to set up — no extra terminals or card readers are needed. Accept contactless debit and credit cards, Apple Pay, and other NFC digital wallets in person.','{}','pending','woocommerce.com','2023-12-06 09:29:03',NULL,0,'plain','',0,'info',0),
(103,'tap_to_pay_iphone_q4_2023_with_woopayments','marketing','en_US','New: accept in-person contactless payments on your iPhone','Tap to Pay on iPhone is quick, secure, and simple to set up in WooPayments — no extra terminals or card readers are needed. Accept contactless debit and credit cards, Apple Pay, and other NFC digital wallets in person in a few short steps!','{}','pending','woocommerce.com','2023-12-06 09:29:03',NULL,0,'plain','',0,'info',0),
(104,'amazon-mcf-reviews-2023-12-07','marketing','en_US','Enjoying Amazon MCF for WooCommerce?','We\'re Never Settle, the developers behind Amazon MCF for WooCommerce, and would be deeply honored to have your review. Reviews help immensely as other users can learn how MCF can solve their needs too! Not happy or need help? Please reach out for support and we’d love to make things right!','{}','pending','woocommerce.com','2023-12-08 12:48:43',NULL,0,'plain','',0,'info',0),
(105,'remove_estimated_deposits_2024','marketing','en_US','Estimated deposits are going away','To provide more accurate deposit information and support the expansion of instant deposits, estimated deposit details will no longer be available in WooPayments. We recommend upgrading to the latest version of WooPayments for more detailed balance status information.','{}','pending','woocommerce.com','2024-06-08 09:11:05',NULL,0,'plain','',0,'info',0),
(106,'wc-update-db-reminder','update','en_US','WooCommerce database update required','WooCommerce has been updated! To keep things running smoothly, we have to update your database to the newest version. The database update process runs in the background and may take a little while, so please be patient. Advanced users can alternatively update via <a href=\"https://github.com/woocommerce/woocommerce/wiki/Upgrading-the-database-using-WP-CLI\">WP CLI</a>.','{}','actioned','woocommerce-core','2026-04-16 22:49:30',NULL,0,'plain','',0,'info',0),
(107,'wc-admin-email-improvements','info','en_US','Email cửa hàng đã được nâng cấp!','Chúng tôi đã thực hiện một số cải tiến thú vị cho các mẫu email, bao gồm các thiết kế hiện đại, thân thiện với người mua hàng và các tùy chọn tùy chỉnh mới. Và nếu bạn đang sử dụng giao diện khối, bạn có thể tự động đồng bộ hóa các kiểu giao diện của mình! Hãy truy cập cài đặt email để khám phá các tính năng mới.','{}','unactioned','woocommerce-admin','2026-04-16 22:51:38',NULL,0,'plain','',0,'info',0),
(108,'wc-admin-launch-checklist','info','en_US','Bạn đã sẵn sàng để ra mắt cửa hàng của mình?','Để đảm bảo bạn không bao giờ có cảm giác chìm đắm \"mình đã quên điều gì\", chúng tôi đã tập hợp danh sách kiểm tra trước khi ra mắt cần thiết.','{}','unactioned','woocommerce-admin','2026-04-16 22:51:38',NULL,0,'plain','',0,'info',0),
(109,'wc-admin-scheduled-updates-promotion','info','en_US','Analytics now supports scheduled updates','This provides improved performance to your store, enable it in Analytics &gt; Settings.','{}','unactioned','woocommerce-admin','2026-04-16 22:51:38',NULL,0,'plain','',0,'info',0),
(110,'sirt-woo-2024-11-xss-admin','update','en_US','An important update is required for WooCommerce','This update addresses a security vulnerability that could allow unauthorized access to administrative privileges on your site. <a href=\"https://developer.woocommerce.com/2024/12/03/woocommerce-9-4-3-and-woocommerce-9-3-4-available-now/\">Learn more</a>.\n<br><br>\n<strong>Please ensure your site is updated to the latest version to stay secure.</strong>','{}','pending','woocommerce.com','2026-04-16 22:51:39',NULL,0,'plain','',0,'info',0),
(111,'paypal-braintree-sdk-depreciation-2025-02-20','update','en_US','Update required for your PayPal Braintree extension','To continue securely accepting payments, you must update your PayPal Braintree extension to version 3.2.4 or newer before June 30, 2025. Your current extension version will not support payment processing after this date due to an SSL certificate update.','{}','pending','woocommerce.com','2026-04-16 22:51:39',NULL,0,'plain','',0,'info',0),
(112,'uk-vat-notice-2025-04-30','warning','en_US','UK VAT numbers are no longer supported','Due to recent HM Revenue &amp; Customs (HMRC) VAT API changes, your EU VAT Number for WooCommerce extension can no longer validate UK VAT numbers. HMRC now requires merchants to register an API key, which this extension does not currently support. We recommend EU/UK VAT Validation Manager for WooCommerce as a replacement','{}','pending','woocommerce.com','2026-04-16 22:51:39',NULL,0,'plain','',0,'info',0),
(113,'paypal-braintree-sdk-depreciation-2025-05-30','update','en_US','Action required: Update the PayPal Braintree extension','Your PayPal Braintree extension is using an outdated SDK and will stop processing payments after June 30, 2025, due to a root SSL certificate expiration. To avoid service disruption, update to version 3.2.4 or newer immediately.','{}','pending','woocommerce.com','2026-04-16 22:51:39',NULL,0,'plain','',0,'info',0),
(114,'usps-surcharge-apr2026','marketing','en_US','Heads up: USPS rates increasing 8% on April 26','USPS is adding a temporary 8% surcharge on Priority Mail, Priority Mail Express, Ground Advantage, and Parcel Select from April 26, 2026 through January 17, 2027. WooCommerce Shipping discounted rates still apply.','{}','pending','woocommerce.com','2026-04-22 04:52:11',NULL,0,'plain','',0,'info',0),
(115,'stripe-woo-gateway-update-april2026','update','en_US','A critical update is required for Stripe for WooCommerce','<strong>A critical update is required for Stripe for WooCommerce</strong> that addresses possible payment issues. Please update the WooCommerce Stripe Gateway to v10.6.1 immediately.','{}','pending','woocommerce.com','2026-04-24 05:21:03',NULL,0,'plain','',0,'info',0),
(116,'klaviyo_q2_2026','marketing','en_US','Attn Woo: Klaviyo Customer Hub is here','Drive revenue and reduce your support burden by giving customers a single place to manage their orders, returns, subscriptions, loyalty, and more. Enable Customer Hub in your Klaviyo dashboard today, available on all paid plans.','{}','pending','woocommerce.com','2026-04-30 09:12:47',NULL,0,'plain','',0,'info',0),
(117,'existing_square_discountcodes_gtm_q2_2026','marketing','en_US','Automatic coupon sync now available in Square','The discount codes you create in your Square dashboard will now work directly on your WooCommerce checkout — no need to manually sync coupons. Manage all of your discounts from one place with automatic redemption count updates.','{}','pending','woocommerce.com','2026-05-14 09:56:51',NULL,0,'plain','',0,'info',0),
(118,'prospects_square_discountcodes_gtm_q2_2026','marketing','en_US','Square now offers automatic coupon sync','Big news for smoother cross-channel sales: you can now create discount codes in Square and have them work directly at checkout on your Woo store, no manual sync required. Save time when you manage your discounts from one place — and keep your online and in-person sales seamlessly connected.','{}','pending','woocommerce.com','2026-05-19 13:44:06',NULL,0,'plain','',0,'info',0),
(119,'paypal_bnpl_mx_promo_Q2_2026','marketing','en_US','Bigger carts, lower fees: enable installments today','Merchants using PayPal installments see up to 205% higher average order values. Activate 3-installment payments from your PayPal Business dashboard and get 30% off transaction fees for 90 days. Sign up by October 15, 2026. Limited availability. Terms apply.','{}','pending','woocommerce.com','2026-05-20 12:37:21',NULL,0,'plain','',0,'info',0),
(120,'stripe_adaptivepricing_q2_2026','marketing','en_US','Sell internationally with Adaptive Pricing from Stripe','Adaptive Pricing is now available in the official Stripe for WooCommerce extension. Show prices in local currency across 150+ countries, lifting cross-border revenue by 17.8%. Shoppers pay exactly what they see at checkout, while you settle in your base currency.','{}','pending','woocommerce.com','2026-05-29 13:15:43',NULL,0,'plain','',0,'info',0),
(121,'woo-dotcom-course-2026-06-09','marketing','en_US','Learn how to build your store with WooCommerce','In this free course, we\'ll help you set up and run your online store with clear, practical guidance.','{}','pending','woocommerce.com','2026-06-10 01:44:05',NULL,0,'plain','',0,'info',0),
(122,'googleforwoocommerce_q2_2026','marketing','en_US','Limited-time offer: Get 2x your ad spend back in Google Ads','New to Google Ads and based in the US? Launch your first Google Ads campaign before June 30 to receive double your ad spend back as Google Ads credit.  \r\n\r\nUse new GenAI tools, YouTube Shopping, and Performance Max campaigns to sell more with WooCommerce and Google — get started today.','{}','pending','woocommerce.com','2026-06-13 10:29:39',NULL,0,'plain','',0,'info',0),
(123,'APFS-consolidation-jun-26','marketing','en_US','New features in WooCommerce Subscriptions','All Products for WooCommerce Subscriptions is now included in WooCommerce Subscriptions — no extra extension required. Create multiple plans for a single product and turn one-time purchases into recurring revenue. Update Subscriptions to version 9.0 to get started.','{}','pending','woocommerce.com','2026-06-24 01:46:07',NULL,0,'plain','',0,'info',0),
(124,'paypal_q3_2026','marketing','en_US','Important update to your Braintree integration','PayPal Enterprise Payments (formerly Braintree) is now officially owned by Woo. This change brings UI improvements, a long-term roadmap, and active updates from the Woo team, with guaranteed compatibility so your payments never miss a beat.','{}','pending','woocommerce.com','2026-07-09 09:17:43',NULL,0,'plain','',0,'info',0),
(125,'stripe-woo-gateway-update-july2026','update','en_US','An important update is required for Stripe for WooCommerce','<strong>A critical update is required for Stripe for WooCommerce</strong> to address an issue that could lead to fraudulent payment totals. Please update your extension to the latest version immediately.','{}','pending','woocommerce.com','2026-07-15 01:44:05',NULL,0,'plain','',0,'info',0),
(126,'usps-hazmat-Wcs-jul','marketing','en_US','USPS HAZMAT enforcement starts July 12','If you ship hazardous materials — lithium batteries, aerosols, perfume, paint — USPS adds noncompliance fees starting July 12. WooCommerce Shipping labels stay the same. Declare HAZMAT accurately, remove old HAZMAT marks from reused boxes, and place labels on the address side.','{}','pending','woocommerce.com','2026-07-15 11:56:40',NULL,0,'plain','',0,'info',0),
(127,'3pdmigration_paytrace_fortis','marketing','en_US','Important update about your Paytrace Gateway','Paytrace Gateway is being phased out of the WooCommerce.com Marketplace. Nothing changes right now, and your store will continue to work as usual. You’ll receive a retirement notice closer to the date. When you\'re ready to migrate, we recommend Fortis Payments — their team offers step-by-step migration guidance to help','{}','pending','woocommerce.com','2026-07-16 03:00:41',NULL,0,'plain','',0,'info',0),
(128,'3pdmigration_paytrace_visa','marketing','en_US','Important update about your Paytrace Gateway','Paytrace Gateway is being phased out of the WooCommerce.com Marketplace. Nothing changes right now, and your store will continue to work as usual. You’ll receive a retirement notice closer to the date. As a replacement, we recommend Visa Acceptance Solutions — accept popular payment methods in 97% of territories.','{}','pending','woocommerce.com','2026-07-16 03:00:41',NULL,0,'plain','',0,'info',0),
(129,'googleforwoocommerce_q2_2026_row_incentive','marketing','en_US','Choose one of three Google Ads signup offers','New to Google Ads? Launch your first campaign and get a budget boost with one of three signup offers. Choose the offer that fits your monthly budget and start reaching more customers in more places. Offer for new advertisers only. Terms apply.','{}','pending','woocommerce.com','2026-07-22 19:17:55',NULL,0,'plain','',0,'info',0),
(130,'mollie_incentive_h2_2026_PL','marketing','en_US','Localize your checkout with Mollie Payments','Boost conversions with BLIK and Przelewy24, alongside Europe’s most popular options, with Mollie’s smooth and reliable checkout experience. Sign up today and process up to PLN 50 000 with 0% fees until December 31. Terms and conditions apply.','{}','pending','woocommerce.com','2026-07-22 19:17:55',NULL,0,'plain','',0,'info',0),
(131,'klaviyo_q3_2026','marketing','en_US','Attn Woo: Klaviyo Customer Hub is here','Drive revenue and reduce your support burden by giving customers a single place to manage their orders, returns, subscriptions, loyalty, and more. Enable Customer Hub in your Klaviyo dashboard today, available on all paid plans.','{}','pending','woocommerce.com','2026-07-30 07:02:59',NULL,0,'plain','',0,'info',0),
(132,'woo-subscriptions-update-august2026','update','en_US','Please update WooCommerce Subscriptions now','<strong>The latest version of WooCommerce Subscriptions includes important security updates.</strong> Please update immediately to ensure your store is protected.','{}','pending','woocommerce.com','2026-08-06 01:36:08',NULL,0,'plain','',0,'info',0),
(133,'woocommerce-stripe-update-aug2026','update','en_US','An important update is required for Stripe for WooCommerce','<strong>There is a critical security update available for Stripe for WooCommerce.</strong> Please update to the latest version immediately.','{}','pending','woocommerce.com','2026-08-07 01:44:07',NULL,0,'plain','',0,'info',0),
(134,'fedex-ga-launch-wcs-aug26','marketing','en_US','WooCommerce Shipping now supports FedEx services','You can now give customers the speed and convenience of FedEx right from your store dashboard — with no minimum volume requirements. Offer popular domestic and international options, access discounted rates, and simplify your workflow when you ship FedEx on WooCommerce Shipping.','{}','pending','woocommerce.com','2026-08-07 01:44:07',NULL,0,'plain','',0,'info',0),
(135,'fedex-ga-wcst-aug26','marketing','en_US','WooCommerce Shipping now supports FedEx services','You can now give customers the speed and convenience of FedEx right from your store dashboard — with no minimum volume requirements. Offer popular domestic and international options, access discounted rates, and simplify your workflow when you ship FedEx on WooCommerce Shipping.','{}','pending','woocommerce.com','2026-08-07 01:44:07',NULL,0,'plain','',0,'info',0),
(136,'mollie_incentive_h2_2026_sweden','marketing','en_US','Localize your checkout with Mollie Payments','Sell more with Swish, Klarna, and Europe’s other most popular options, using Mollie’s smooth and reliable checkout experience. Sign up today and process up to SEK 50,000 with 0% fees until December 31. Terms and conditions apply.','{}','pending','woocommerce.com','2026-09-09 08:29:38',NULL,0,'plain','',0,'info',0),
(137,'google-for-woocommerce-mapi-update','update','en_US','Action Required by October 12, 2026: Your products will stop showing on Google','You need to update Google for WooCommerce to the latest version (3.9.4) to continue syncing your products to Google Merchant Center without issues. The Google for WooCommerce version you have installed uses the legacy Content API which has been deprecated and replaced by the advanced <a href=\"https://support.google.com/merchants/answer/16494522?hl=en\">Google Merchant API</a>.','{}','pending','woocommerce.com','2026-09-24 09:24:42',NULL,0,'plain','',0,'info',0),
(138,'fedex-discount-oct-26-wcst','marketing','en_US','WooCommerce Shipping has higher discounts on FedEx Ground','Now you get increased discounts on FedEx Ground (Commercial) and Home Delivery labels in WooCommerce Shipping. No separate FedEx account or minimum volume needed.','{}','pending','woocommerce.com','2026-10-13 01:53:03',NULL,0,'plain','',0,'info',0),
(139,'fedex-discounted-rates-wcs-oct26','marketing','en_US','WooCommerce Shipping has higher discounts on FedEx Ground','Now you get increased discounts on FedEx Ground (Commercial) and Home Delivery labels in WooCommerce Shipping. No separate FedEx account or minimum volume needed.','{}','pending','woocommerce.com','2026-10-13 01:53:03',NULL,0,'plain','',0,'info',0),
(140,'square_incentive_US_gtm_q4_2026','marketing','en_US','Take your business beyond online sales this holiday season. Accept payments online and in-person with Square.','New users in the U.S. get up to $5,000 in free card transaction processing and $20 off Square Hardware when you sign up with Square today. Terms and conditions apply.','{}','pending','woocommerce.com','2026-10-19 10:55:47',NULL,0,'plain','',0,'info',0),
(141,'gemini-enterprise-for-cx','marketing','en_US','Exclusive beta access: Gemini shopping assistant','Early testers of Gemini Enterprise for CX are seeing up to a 7x lift in conversion. \r\nTry Google’s AI onsite shopping assistant at no cost and help your customers find the right products and purchase faster this holiday season. Go live in 5 minutes with no coding.','{}','pending','woocommerce.com','2026-10-22 09:31:41',NULL,0,'plain','',0,'info',0),
(142,'wcpay_security_update_2026_11','update','en_US','Security update for WooPayments','Please update to the latest version of WooPayments now to address a security issue. If the update does not appear or fails, follow the update guidance or contact WooCommerce Support with your installed version.','{}','pending','woocommerce.com','2026-11-03 17:34:08',NULL,0,'plain','',0,'info',0),
(143,'mollie_incentive_h2_2026_IT','marketing','en_US','Localize your checkout with Mollie Payments','Mollie’s smooth and reliable checkout experience can boost conversions with Satispay, BANCOMAT Pay, and Europe’s other most popular payment methods. Sign up today and process up to €50,000 with 0% fees your first 30 days. Terms and conditions apply.','{}','pending','woocommerce.com','2026-11-04 09:22:32',NULL,0,'plain','',0,'info',0),
(144,'mollie_incentive_h2_2026_all_geos','marketing','en_US','Localize your checkout with Mollie Payments','Mollie\'s checkout can boost conversions with iDEAL, Bancontact, Klarna, and other popular European payment methods. Sign up today and process up to €50,000 with 0% fees in your first 30 days. Terms and conditions apply.','{}','pending','woocommerce.com','2026-11-04 17:41:12',NULL,0,'plain','',0,'info',0),
(145,'woopayments_bfcm_2026','marketing','en_US','A quick tweak to grow Black Friday sales','Over Black Friday weekend last year, 20% of orders used express checkouts and 15% paid in installments. Maximize your earnings and make sure Apple Pay, Google Pay, and buy now, pay later options are enabled in WooPayments. \r\n\r\n<a href=\"https://woocommerce.com/bfcm-payments/\">Learn more</a>.','{}','pending','woocommerce.com','2026-11-06 22:06:14',NULL,0,'plain','',0,'info',0),
(146,'Google_UCP_recruitment_Nov26','marketing','en_US','Reach buyers in Google AI Mode with WooCommerce','Let shoppers buy your products right from AI Mode in Google Search or Gemini — checkout stays on Google while you’re the merchant of record. Apply to join a small group of WooCommerce stores in this pilot, with hands-on setup help included.','{}','pending','woocommerce.com','2026-11-09 22:40:42',NULL,0,'plain','',0,'info',0),
(147,'update-request-a-quote','update','en_US','Security update for Request a Quote','Version 2.9.3 of Request a Quote includes an important security fix. Update the plugin as soon as possible. If the update isn’t available on your store, your WooCommerce.com subscription has expired or your store isn’t connected. You can fix both from My Subscriptions.','{}','pending','woocommerce.com','2026-11-09 22:40:42',NULL,0,'plain','',0,'info',0),
(148,'update-b2b','update','en_US','Security update for B2B for WooCommerce','Version 4.2.0 of B2B for WooCommerce includes an important security fix. Update the plugin as soon as possible. If the update isn’t available on your store, your WooCommerce.com subscription has expired or your store isn’t connected. You can fix both from My Subscriptions.','{}','pending','woocommerce.com','2026-11-09 22:40:42',NULL,0,'plain','',0,'info',0),
(149,'update-pixel-manager-pro','update','en_US','Security update for Pixel Manager Pro','Version 1.74.0 of Pixel Manager Pro includes an important security update. Update the plugin as soon as possible. If the update isn’t available on your store, your WooCommerce.com subscription has expired or your store isn’t connected. You can fix both from My Subscriptions.','{}','pending','woocommerce.com','2026-11-17 09:59:27',NULL,0,'plain','',0,'info',0);
/*!40000 ALTER TABLE `wp_wc_admin_notes` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `wp_wc_category_lookup`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_wc_category_lookup` (
  `category_tree_id` bigint(20) unsigned NOT NULL,
  `category_id` bigint(20) unsigned NOT NULL,
  PRIMARY KEY (`category_tree_id`,`category_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `wp_wc_category_lookup` WRITE;
/*!40000 ALTER TABLE `wp_wc_category_lookup` DISABLE KEYS */;
INSERT INTO `wp_wc_category_lookup` VALUES
(15,15);
/*!40000 ALTER TABLE `wp_wc_category_lookup` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `wp_wc_customer_lookup`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_wc_customer_lookup` (
  `customer_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint(20) unsigned DEFAULT NULL,
  `username` varchar(60) NOT NULL DEFAULT '',
  `first_name` varchar(255) NOT NULL,
  `last_name` varchar(255) NOT NULL,
  `email` varchar(100) DEFAULT NULL,
  `date_last_active` timestamp NULL DEFAULT NULL,
  `date_registered` timestamp NULL DEFAULT NULL,
  `country` char(2) NOT NULL DEFAULT '',
  `postcode` varchar(20) NOT NULL DEFAULT '',
  `city` varchar(100) NOT NULL DEFAULT '',
  `state` varchar(100) NOT NULL DEFAULT '',
  PRIMARY KEY (`customer_id`),
  UNIQUE KEY `user_id` (`user_id`),
  KEY `email` (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `wp_wc_customer_lookup` WRITE;
/*!40000 ALTER TABLE `wp_wc_customer_lookup` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_wc_customer_lookup` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `wp_wc_download_log`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_wc_download_log` (
  `download_log_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `timestamp` datetime NOT NULL,
  `permission_id` bigint(20) unsigned NOT NULL,
  `user_id` bigint(20) unsigned DEFAULT NULL,
  `user_ip_address` varchar(100) DEFAULT '',
  PRIMARY KEY (`download_log_id`),
  KEY `permission_id` (`permission_id`),
  KEY `timestamp` (`timestamp`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `wp_wc_download_log` WRITE;
/*!40000 ALTER TABLE `wp_wc_download_log` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_wc_download_log` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `wp_wc_order_addresses`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_wc_order_addresses` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `order_id` bigint(20) unsigned NOT NULL,
  `address_type` varchar(20) DEFAULT NULL,
  `first_name` text DEFAULT NULL,
  `last_name` text DEFAULT NULL,
  `company` text DEFAULT NULL,
  `address_1` text DEFAULT NULL,
  `address_2` text DEFAULT NULL,
  `city` text DEFAULT NULL,
  `state` text DEFAULT NULL,
  `postcode` text DEFAULT NULL,
  `country` text DEFAULT NULL,
  `email` varchar(320) DEFAULT NULL,
  `phone` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `address_type_order_id` (`address_type`,`order_id`),
  KEY `order_id` (`order_id`),
  KEY `email` (`email`(191)),
  KEY `phone` (`phone`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `wp_wc_order_addresses` WRITE;
/*!40000 ALTER TABLE `wp_wc_order_addresses` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_wc_order_addresses` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `wp_wc_order_coupon_lookup`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_wc_order_coupon_lookup` (
  `order_id` bigint(20) unsigned NOT NULL,
  `coupon_id` bigint(20) NOT NULL,
  `date_created` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `discount_amount` double NOT NULL DEFAULT 0,
  PRIMARY KEY (`order_id`,`coupon_id`),
  KEY `coupon_id` (`coupon_id`),
  KEY `date_created` (`date_created`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `wp_wc_order_coupon_lookup` WRITE;
/*!40000 ALTER TABLE `wp_wc_order_coupon_lookup` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_wc_order_coupon_lookup` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `wp_wc_order_operational_data`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_wc_order_operational_data` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `order_id` bigint(20) unsigned DEFAULT NULL,
  `created_via` varchar(100) DEFAULT NULL,
  `woocommerce_version` varchar(20) DEFAULT NULL,
  `prices_include_tax` tinyint(1) DEFAULT NULL,
  `coupon_usages_are_counted` tinyint(1) DEFAULT NULL,
  `download_permission_granted` tinyint(1) DEFAULT NULL,
  `cart_hash` varchar(100) DEFAULT NULL,
  `new_order_email_sent` tinyint(1) DEFAULT NULL,
  `order_key` varchar(100) DEFAULT NULL,
  `order_stock_reduced` tinyint(1) DEFAULT NULL,
  `date_paid_gmt` datetime DEFAULT NULL,
  `date_completed_gmt` datetime DEFAULT NULL,
  `shipping_tax_amount` decimal(26,8) DEFAULT NULL,
  `shipping_total_amount` decimal(26,8) DEFAULT NULL,
  `discount_tax_amount` decimal(26,8) DEFAULT NULL,
  `discount_total_amount` decimal(26,8) DEFAULT NULL,
  `recorded_sales` tinyint(1) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `order_id` (`order_id`),
  KEY `order_key` (`order_key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `wp_wc_order_operational_data` WRITE;
/*!40000 ALTER TABLE `wp_wc_order_operational_data` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_wc_order_operational_data` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `wp_wc_order_product_lookup`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_wc_order_product_lookup` (
  `order_item_id` bigint(20) unsigned NOT NULL,
  `order_id` bigint(20) unsigned NOT NULL,
  `product_id` bigint(20) unsigned NOT NULL,
  `variation_id` bigint(20) unsigned NOT NULL,
  `customer_id` bigint(20) unsigned DEFAULT NULL,
  `date_created` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `product_qty` int(11) NOT NULL,
  `product_net_revenue` double NOT NULL DEFAULT 0,
  `product_gross_revenue` double NOT NULL DEFAULT 0,
  `coupon_amount` double NOT NULL DEFAULT 0,
  `tax_amount` double NOT NULL DEFAULT 0,
  `shipping_amount` double NOT NULL DEFAULT 0,
  `shipping_tax_amount` double NOT NULL DEFAULT 0,
  PRIMARY KEY (`order_item_id`,`order_id`),
  KEY `order_id` (`order_id`),
  KEY `product_id` (`product_id`),
  KEY `customer_id` (`customer_id`),
  KEY `date_created` (`date_created`),
  KEY `customer_product_date` (`customer_id`,`product_id`,`date_created`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `wp_wc_order_product_lookup` WRITE;
/*!40000 ALTER TABLE `wp_wc_order_product_lookup` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_wc_order_product_lookup` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `wp_wc_order_stats`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_wc_order_stats` (
  `order_id` bigint(20) unsigned NOT NULL,
  `parent_id` bigint(20) unsigned NOT NULL DEFAULT 0,
  `date_created` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `date_created_gmt` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `num_items_sold` int(11) NOT NULL DEFAULT 0,
  `total_sales` double NOT NULL DEFAULT 0,
  `tax_total` double NOT NULL DEFAULT 0,
  `shipping_total` double NOT NULL DEFAULT 0,
  `net_total` double NOT NULL DEFAULT 0,
  `returning_customer` tinyint(1) DEFAULT NULL,
  `status` varchar(20) NOT NULL,
  `customer_id` bigint(20) unsigned NOT NULL,
  `date_paid` datetime DEFAULT '0000-00-00 00:00:00',
  `date_completed` datetime DEFAULT '0000-00-00 00:00:00',
  PRIMARY KEY (`order_id`),
  KEY `date_created` (`date_created`),
  KEY `customer_id` (`customer_id`),
  KEY `status` (`status`),
  KEY `idx_date_paid_status_parent` (`date_paid`,`status`,`parent_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `wp_wc_order_stats` WRITE;
/*!40000 ALTER TABLE `wp_wc_order_stats` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_wc_order_stats` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `wp_wc_order_tax_lookup`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_wc_order_tax_lookup` (
  `order_id` bigint(20) unsigned NOT NULL,
  `tax_rate_id` bigint(20) unsigned NOT NULL,
  `date_created` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `shipping_tax` double NOT NULL DEFAULT 0,
  `order_tax` double NOT NULL DEFAULT 0,
  `total_tax` double NOT NULL DEFAULT 0,
  PRIMARY KEY (`order_id`,`tax_rate_id`),
  KEY `tax_rate_id` (`tax_rate_id`),
  KEY `date_created` (`date_created`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `wp_wc_order_tax_lookup` WRITE;
/*!40000 ALTER TABLE `wp_wc_order_tax_lookup` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_wc_order_tax_lookup` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `wp_wc_orders`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_wc_orders` (
  `id` bigint(20) unsigned NOT NULL,
  `status` varchar(20) DEFAULT NULL,
  `currency` varchar(10) DEFAULT NULL,
  `type` varchar(20) DEFAULT NULL,
  `tax_amount` decimal(26,8) DEFAULT NULL,
  `total_amount` decimal(26,8) DEFAULT NULL,
  `customer_id` bigint(20) unsigned DEFAULT NULL,
  `billing_email` varchar(320) DEFAULT NULL,
  `date_created_gmt` datetime DEFAULT NULL,
  `date_updated_gmt` datetime DEFAULT NULL,
  `parent_order_id` bigint(20) unsigned DEFAULT NULL,
  `payment_method` varchar(100) DEFAULT NULL,
  `payment_method_title` text DEFAULT NULL,
  `transaction_id` varchar(100) DEFAULT NULL,
  `ip_address` varchar(100) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `customer_note` text DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `status` (`status`),
  KEY `date_created` (`date_created_gmt`),
  KEY `customer_id_billing_email` (`customer_id`,`billing_email`(171)),
  KEY `billing_email` (`billing_email`(191)),
  KEY `type_status_date` (`type`,`status`,`date_created_gmt`),
  KEY `parent_order_id` (`parent_order_id`),
  KEY `date_updated` (`date_updated_gmt`),
  KEY `customer_id_status` (`customer_id`,`status`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `wp_wc_orders` WRITE;
/*!40000 ALTER TABLE `wp_wc_orders` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_wc_orders` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `wp_wc_orders_meta`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_wc_orders_meta` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `order_id` bigint(20) unsigned DEFAULT NULL,
  `meta_key` varchar(255) DEFAULT NULL,
  `meta_value` text DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `meta_key_value` (`meta_key`(100),`meta_value`(82)),
  KEY `order_id_meta_key_meta_value` (`order_id`,`meta_key`(100),`meta_value`(82))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `wp_wc_orders_meta` WRITE;
/*!40000 ALTER TABLE `wp_wc_orders_meta` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_wc_orders_meta` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `wp_wc_product_attributes_lookup`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_wc_product_attributes_lookup` (
  `product_id` bigint(20) NOT NULL,
  `product_or_parent_id` bigint(20) NOT NULL,
  `taxonomy` varchar(32) NOT NULL,
  `term_id` bigint(20) NOT NULL,
  `is_variation_attribute` tinyint(1) NOT NULL,
  `in_stock` tinyint(1) NOT NULL,
  PRIMARY KEY (`product_or_parent_id`,`term_id`,`product_id`,`taxonomy`),
  KEY `is_variation_attribute_term_id` (`is_variation_attribute`,`term_id`),
  KEY `product_id` (`product_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `wp_wc_product_attributes_lookup` WRITE;
/*!40000 ALTER TABLE `wp_wc_product_attributes_lookup` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_wc_product_attributes_lookup` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `wp_wc_product_download_directories`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_wc_product_download_directories` (
  `url_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `url` varchar(256) NOT NULL,
  `enabled` tinyint(1) NOT NULL DEFAULT 0,
  PRIMARY KEY (`url_id`),
  KEY `url` (`url`(191))
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `wp_wc_product_download_directories` WRITE;
/*!40000 ALTER TABLE `wp_wc_product_download_directories` DISABLE KEYS */;
INSERT INTO `wp_wc_product_download_directories` VALUES
(1,'file:///var/www/html/wp-content/uploads/woocommerce_uploads/',1),
(2,'http://localhost:8080/wp-content/uploads/woocommerce_uploads/',1);
/*!40000 ALTER TABLE `wp_wc_product_download_directories` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `wp_wc_product_meta_lookup`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_wc_product_meta_lookup` (
  `product_id` bigint(20) NOT NULL,
  `sku` varchar(100) DEFAULT '',
  `virtual` tinyint(1) DEFAULT 0,
  `downloadable` tinyint(1) DEFAULT 0,
  `min_price` decimal(19,4) DEFAULT NULL,
  `max_price` decimal(19,4) DEFAULT NULL,
  `onsale` tinyint(1) DEFAULT 0,
  `stock_quantity` double DEFAULT NULL,
  `stock_status` varchar(100) DEFAULT 'instock',
  `rating_count` bigint(20) DEFAULT 0,
  `average_rating` decimal(3,2) DEFAULT 0.00,
  `total_sales` bigint(20) DEFAULT 0,
  `tax_status` varchar(100) DEFAULT 'taxable',
  `tax_class` varchar(100) DEFAULT '',
  `global_unique_id` varchar(100) DEFAULT '',
  PRIMARY KEY (`product_id`),
  KEY `virtual` (`virtual`),
  KEY `downloadable` (`downloadable`),
  KEY `stock_status` (`stock_status`),
  KEY `stock_quantity` (`stock_quantity`),
  KEY `onsale` (`onsale`),
  KEY `min_max_price` (`min_price`,`max_price`),
  KEY `sku` (`sku`(50))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `wp_wc_product_meta_lookup` WRITE;
/*!40000 ALTER TABLE `wp_wc_product_meta_lookup` DISABLE KEYS */;
INSERT INTO `wp_wc_product_meta_lookup` VALUES
(141,'',0,0,250000.0000,250000.0000,0,NULL,'instock',0,0.00,0,'taxable','',''),
(157,'',0,0,240000.0000,240000.0000,0,NULL,'instock',0,0.00,0,'taxable','',''),
(158,'',0,0,280000.0000,280000.0000,0,NULL,'instock',1,5.00,0,'taxable','',''),
(159,'',0,0,220000.0000,220000.0000,0,NULL,'instock',0,0.00,0,'taxable','',''),
(160,'',0,0,250000.0000,250000.0000,0,NULL,'instock',0,0.00,0,'taxable','',''),
(161,'',0,0,250000.0000,250000.0000,0,NULL,'instock',0,0.00,0,'taxable','',''),
(163,'',0,0,210000.0000,210000.0000,0,NULL,'instock',0,0.00,0,'taxable','','');
/*!40000 ALTER TABLE `wp_wc_product_meta_lookup` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `wp_wc_rate_limits`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_wc_rate_limits` (
  `rate_limit_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `rate_limit_key` varchar(200) NOT NULL,
  `rate_limit_expiry` bigint(20) unsigned NOT NULL,
  `rate_limit_remaining` smallint(10) NOT NULL DEFAULT 0,
  PRIMARY KEY (`rate_limit_id`),
  UNIQUE KEY `rate_limit_key` (`rate_limit_key`(191))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `wp_wc_rate_limits` WRITE;
/*!40000 ALTER TABLE `wp_wc_rate_limits` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_wc_rate_limits` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `wp_wc_reserved_stock`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_wc_reserved_stock` (
  `order_id` bigint(20) NOT NULL,
  `product_id` bigint(20) NOT NULL,
  `stock_quantity` double NOT NULL DEFAULT 0,
  `timestamp` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `expires` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  PRIMARY KEY (`order_id`,`product_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `wp_wc_reserved_stock` WRITE;
/*!40000 ALTER TABLE `wp_wc_reserved_stock` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_wc_reserved_stock` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `wp_wc_tax_rate_classes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_wc_tax_rate_classes` (
  `tax_rate_class_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(200) NOT NULL DEFAULT '',
  `slug` varchar(200) NOT NULL DEFAULT '',
  PRIMARY KEY (`tax_rate_class_id`),
  UNIQUE KEY `slug` (`slug`(191))
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `wp_wc_tax_rate_classes` WRITE;
/*!40000 ALTER TABLE `wp_wc_tax_rate_classes` DISABLE KEYS */;
INSERT INTO `wp_wc_tax_rate_classes` VALUES
(1,'Reduced rate','reduced-rate'),
(2,'Zero rate','zero-rate');
/*!40000 ALTER TABLE `wp_wc_tax_rate_classes` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `wp_wc_webhooks`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_wc_webhooks` (
  `webhook_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `status` varchar(200) NOT NULL,
  `name` text NOT NULL,
  `user_id` bigint(20) unsigned NOT NULL,
  `delivery_url` text NOT NULL,
  `secret` text NOT NULL,
  `topic` varchar(200) NOT NULL,
  `date_created` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `date_created_gmt` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `date_modified` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `date_modified_gmt` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `api_version` smallint(4) NOT NULL,
  `failure_count` smallint(10) NOT NULL DEFAULT 0,
  `pending_delivery` tinyint(1) NOT NULL DEFAULT 0,
  PRIMARY KEY (`webhook_id`),
  KEY `user_id` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `wp_wc_webhooks` WRITE;
/*!40000 ALTER TABLE `wp_wc_webhooks` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_wc_webhooks` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `wp_woocommerce_api_keys`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_woocommerce_api_keys` (
  `key_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint(20) unsigned NOT NULL,
  `description` varchar(200) DEFAULT NULL,
  `permissions` varchar(10) NOT NULL,
  `consumer_key` char(64) NOT NULL,
  `consumer_secret` char(43) NOT NULL,
  `nonces` longtext DEFAULT NULL,
  `truncated_key` char(7) NOT NULL,
  `last_access` datetime DEFAULT NULL,
  PRIMARY KEY (`key_id`),
  KEY `consumer_key` (`consumer_key`),
  KEY `consumer_secret` (`consumer_secret`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `wp_woocommerce_api_keys` WRITE;
/*!40000 ALTER TABLE `wp_woocommerce_api_keys` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_woocommerce_api_keys` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `wp_woocommerce_attribute_taxonomies`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_woocommerce_attribute_taxonomies` (
  `attribute_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `attribute_name` varchar(200) NOT NULL,
  `attribute_label` varchar(200) DEFAULT NULL,
  `attribute_type` varchar(20) NOT NULL,
  `attribute_orderby` varchar(20) NOT NULL,
  `attribute_public` int(1) NOT NULL DEFAULT 1,
  PRIMARY KEY (`attribute_id`),
  KEY `attribute_name` (`attribute_name`(20))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `wp_woocommerce_attribute_taxonomies` WRITE;
/*!40000 ALTER TABLE `wp_woocommerce_attribute_taxonomies` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_woocommerce_attribute_taxonomies` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `wp_woocommerce_downloadable_product_permissions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_woocommerce_downloadable_product_permissions` (
  `permission_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `download_id` varchar(36) NOT NULL,
  `product_id` bigint(20) unsigned NOT NULL,
  `order_id` bigint(20) unsigned NOT NULL DEFAULT 0,
  `order_key` varchar(200) NOT NULL,
  `user_email` varchar(200) NOT NULL,
  `user_id` bigint(20) unsigned DEFAULT NULL,
  `downloads_remaining` varchar(9) DEFAULT NULL,
  `access_granted` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `access_expires` datetime DEFAULT NULL,
  `download_count` bigint(20) unsigned NOT NULL DEFAULT 0,
  PRIMARY KEY (`permission_id`),
  KEY `download_order_key_product` (`product_id`,`order_id`,`order_key`(16),`download_id`),
  KEY `download_order_product` (`download_id`,`order_id`,`product_id`),
  KEY `order_id` (`order_id`),
  KEY `user_order_remaining_expires` (`user_id`,`order_id`,`downloads_remaining`,`access_expires`),
  KEY `idx_user_email` (`user_email`(100))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `wp_woocommerce_downloadable_product_permissions` WRITE;
/*!40000 ALTER TABLE `wp_woocommerce_downloadable_product_permissions` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_woocommerce_downloadable_product_permissions` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `wp_woocommerce_log`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_woocommerce_log` (
  `log_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `timestamp` datetime NOT NULL,
  `level` smallint(4) NOT NULL,
  `source` varchar(200) NOT NULL,
  `message` longtext NOT NULL,
  `context` longtext DEFAULT NULL,
  PRIMARY KEY (`log_id`),
  KEY `level` (`level`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `wp_woocommerce_log` WRITE;
/*!40000 ALTER TABLE `wp_woocommerce_log` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_woocommerce_log` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `wp_woocommerce_order_itemmeta`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_woocommerce_order_itemmeta` (
  `meta_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `order_item_id` bigint(20) unsigned NOT NULL,
  `meta_key` varchar(255) DEFAULT NULL,
  `meta_value` longtext DEFAULT NULL,
  PRIMARY KEY (`meta_id`),
  KEY `order_item_id` (`order_item_id`),
  KEY `meta_key` (`meta_key`(32))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `wp_woocommerce_order_itemmeta` WRITE;
/*!40000 ALTER TABLE `wp_woocommerce_order_itemmeta` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_woocommerce_order_itemmeta` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `wp_woocommerce_order_items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_woocommerce_order_items` (
  `order_item_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `order_item_name` text NOT NULL,
  `order_item_type` varchar(200) NOT NULL DEFAULT '',
  `order_id` bigint(20) unsigned NOT NULL,
  PRIMARY KEY (`order_item_id`),
  KEY `order_id` (`order_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `wp_woocommerce_order_items` WRITE;
/*!40000 ALTER TABLE `wp_woocommerce_order_items` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_woocommerce_order_items` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `wp_woocommerce_payment_tokenmeta`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_woocommerce_payment_tokenmeta` (
  `meta_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `payment_token_id` bigint(20) unsigned NOT NULL,
  `meta_key` varchar(255) DEFAULT NULL,
  `meta_value` longtext DEFAULT NULL,
  PRIMARY KEY (`meta_id`),
  KEY `payment_token_id` (`payment_token_id`),
  KEY `meta_key` (`meta_key`(32))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `wp_woocommerce_payment_tokenmeta` WRITE;
/*!40000 ALTER TABLE `wp_woocommerce_payment_tokenmeta` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_woocommerce_payment_tokenmeta` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `wp_woocommerce_payment_tokens`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_woocommerce_payment_tokens` (
  `token_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `gateway_id` varchar(200) NOT NULL,
  `token` text NOT NULL,
  `user_id` bigint(20) unsigned NOT NULL DEFAULT 0,
  `type` varchar(200) NOT NULL,
  `is_default` tinyint(1) NOT NULL DEFAULT 0,
  PRIMARY KEY (`token_id`),
  KEY `user_id` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `wp_woocommerce_payment_tokens` WRITE;
/*!40000 ALTER TABLE `wp_woocommerce_payment_tokens` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_woocommerce_payment_tokens` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `wp_woocommerce_sessions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_woocommerce_sessions` (
  `session_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `session_key` char(32) NOT NULL,
  `session_value` longtext NOT NULL,
  `session_expiry` bigint(20) unsigned NOT NULL,
  PRIMARY KEY (`session_id`),
  UNIQUE KEY `session_key` (`session_key`),
  KEY `session_expiry` (`session_expiry`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `wp_woocommerce_sessions` WRITE;
/*!40000 ALTER TABLE `wp_woocommerce_sessions` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_woocommerce_sessions` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `wp_woocommerce_shipping_zone_locations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_woocommerce_shipping_zone_locations` (
  `location_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `zone_id` bigint(20) unsigned NOT NULL,
  `location_code` varchar(200) NOT NULL,
  `location_type` varchar(40) NOT NULL,
  PRIMARY KEY (`location_id`),
  KEY `location_id` (`location_id`),
  KEY `location_type_code` (`location_type`(10),`location_code`(20)),
  KEY `zone_id` (`zone_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `wp_woocommerce_shipping_zone_locations` WRITE;
/*!40000 ALTER TABLE `wp_woocommerce_shipping_zone_locations` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_woocommerce_shipping_zone_locations` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `wp_woocommerce_shipping_zone_methods`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_woocommerce_shipping_zone_methods` (
  `zone_id` bigint(20) unsigned NOT NULL,
  `instance_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `method_id` varchar(200) NOT NULL,
  `method_order` bigint(20) unsigned NOT NULL,
  `is_enabled` tinyint(1) NOT NULL DEFAULT 1,
  PRIMARY KEY (`instance_id`),
  KEY `zone_id` (`zone_id`),
  KEY `method_id` (`method_id`(20))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `wp_woocommerce_shipping_zone_methods` WRITE;
/*!40000 ALTER TABLE `wp_woocommerce_shipping_zone_methods` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_woocommerce_shipping_zone_methods` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `wp_woocommerce_shipping_zones`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_woocommerce_shipping_zones` (
  `zone_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `zone_name` varchar(200) NOT NULL,
  `zone_order` bigint(20) unsigned NOT NULL,
  PRIMARY KEY (`zone_id`),
  KEY `zone_order_id` (`zone_order`,`zone_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `wp_woocommerce_shipping_zones` WRITE;
/*!40000 ALTER TABLE `wp_woocommerce_shipping_zones` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_woocommerce_shipping_zones` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `wp_woocommerce_tax_rate_locations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_woocommerce_tax_rate_locations` (
  `location_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `location_code` varchar(200) NOT NULL,
  `tax_rate_id` bigint(20) unsigned NOT NULL,
  `location_type` varchar(40) NOT NULL,
  PRIMARY KEY (`location_id`),
  KEY `tax_rate_id` (`tax_rate_id`),
  KEY `location_type_code` (`location_type`(10),`location_code`(20))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `wp_woocommerce_tax_rate_locations` WRITE;
/*!40000 ALTER TABLE `wp_woocommerce_tax_rate_locations` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_woocommerce_tax_rate_locations` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `wp_woocommerce_tax_rates`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_woocommerce_tax_rates` (
  `tax_rate_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `tax_rate_country` varchar(2) NOT NULL DEFAULT '',
  `tax_rate_state` varchar(200) NOT NULL DEFAULT '',
  `tax_rate` varchar(8) NOT NULL DEFAULT '',
  `tax_rate_name` varchar(200) NOT NULL DEFAULT '',
  `tax_rate_priority` bigint(20) unsigned NOT NULL,
  `tax_rate_compound` int(1) NOT NULL DEFAULT 0,
  `tax_rate_shipping` int(1) NOT NULL DEFAULT 1,
  `tax_rate_order` bigint(20) unsigned NOT NULL,
  `tax_rate_class` varchar(200) NOT NULL DEFAULT '',
  PRIMARY KEY (`tax_rate_id`),
  KEY `tax_rate_country` (`tax_rate_country`),
  KEY `tax_rate_state` (`tax_rate_state`(2)),
  KEY `tax_rate_class` (`tax_rate_class`(10)),
  KEY `tax_rate_priority` (`tax_rate_priority`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `wp_woocommerce_tax_rates` WRITE;
/*!40000 ALTER TABLE `wp_woocommerce_tax_rates` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_woocommerce_tax_rates` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `wp_wpsmtp_logs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_wpsmtp_logs` (
  `mail_id` int(11) NOT NULL AUTO_INCREMENT,
  `timestamp` timestamp NOT NULL DEFAULT current_timestamp(),
  `to` varchar(200) NOT NULL DEFAULT '0',
  `subject` varchar(200) NOT NULL DEFAULT '0',
  `message` mediumtext DEFAULT NULL,
  `headers` mediumtext DEFAULT NULL,
  `error` mediumtext DEFAULT NULL,
  `connection_id` varchar(32) DEFAULT NULL,
  `from_email` varchar(200) NOT NULL DEFAULT '',
  `from_name` varchar(200) NOT NULL DEFAULT '',
  `content_type` varchar(32) NOT NULL DEFAULT 'text/plain',
  PRIMARY KEY (`mail_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `wp_wpsmtp_logs` WRITE;
/*!40000 ALTER TABLE `wp_wpsmtp_logs` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_wpsmtp_logs` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `wp_yoast_indexable`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_yoast_indexable` (
  `id` int(11) unsigned NOT NULL AUTO_INCREMENT,
  `permalink` longtext DEFAULT NULL,
  `permalink_hash` varchar(40) DEFAULT NULL,
  `object_id` bigint(20) DEFAULT NULL,
  `object_type` varchar(32) NOT NULL,
  `object_sub_type` varchar(32) DEFAULT NULL,
  `author_id` bigint(20) DEFAULT NULL,
  `post_parent` bigint(20) DEFAULT NULL,
  `title` text DEFAULT NULL,
  `description` mediumtext DEFAULT NULL,
  `breadcrumb_title` text DEFAULT NULL,
  `post_status` varchar(20) DEFAULT NULL,
  `is_public` tinyint(1) DEFAULT NULL,
  `is_protected` tinyint(1) DEFAULT 0,
  `has_public_posts` tinyint(1) DEFAULT NULL,
  `number_of_pages` int(11) unsigned DEFAULT NULL,
  `canonical` longtext DEFAULT NULL,
  `primary_focus_keyword` varchar(191) DEFAULT NULL,
  `primary_focus_keyword_score` int(3) DEFAULT NULL,
  `readability_score` int(3) DEFAULT NULL,
  `is_cornerstone` tinyint(1) DEFAULT 0,
  `is_robots_noindex` tinyint(1) DEFAULT 0,
  `is_robots_nofollow` tinyint(1) DEFAULT 0,
  `is_robots_noarchive` tinyint(1) DEFAULT 0,
  `is_robots_noimageindex` tinyint(1) DEFAULT 0,
  `is_robots_nosnippet` tinyint(1) DEFAULT 0,
  `twitter_title` text DEFAULT NULL,
  `twitter_image` longtext DEFAULT NULL,
  `twitter_description` longtext DEFAULT NULL,
  `twitter_image_id` varchar(191) DEFAULT NULL,
  `twitter_image_source` text DEFAULT NULL,
  `open_graph_title` text DEFAULT NULL,
  `open_graph_description` longtext DEFAULT NULL,
  `open_graph_image` longtext DEFAULT NULL,
  `open_graph_image_id` varchar(191) DEFAULT NULL,
  `open_graph_image_source` text DEFAULT NULL,
  `open_graph_image_meta` mediumtext DEFAULT NULL,
  `link_count` int(11) DEFAULT NULL,
  `incoming_link_count` int(11) DEFAULT NULL,
  `prominent_words_version` int(11) unsigned DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `blog_id` bigint(20) NOT NULL DEFAULT 1,
  `language` varchar(32) DEFAULT NULL,
  `region` varchar(32) DEFAULT NULL,
  `schema_page_type` varchar(64) DEFAULT NULL,
  `schema_article_type` varchar(64) DEFAULT NULL,
  `has_ancestors` tinyint(1) DEFAULT 0,
  `estimated_reading_time_minutes` int(11) DEFAULT NULL,
  `version` int(11) DEFAULT 1,
  `object_last_modified` datetime DEFAULT NULL,
  `object_published_at` datetime DEFAULT NULL,
  `inclusive_language_score` int(3) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `object_type_and_sub_type` (`object_type`,`object_sub_type`),
  KEY `object_id_and_type` (`object_id`,`object_type`),
  KEY `permalink_hash_and_object_type` (`permalink_hash`,`object_type`),
  KEY `subpages` (`post_parent`,`object_type`,`post_status`,`object_id`),
  KEY `prominent_words` (`prominent_words_version`,`object_type`,`object_sub_type`,`post_status`),
  KEY `published_sitemap_index` (`object_published_at`,`is_robots_noindex`,`object_type`,`object_sub_type`)
) ENGINE=InnoDB AUTO_INCREMENT=174 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `wp_yoast_indexable` WRITE;
/*!40000 ALTER TABLE `wp_yoast_indexable` DISABLE KEYS */;
INSERT INTO `wp_yoast_indexable` VALUES
(1,'https://test.khothemewp.vn/author/admin/','40:58a06a8414205e6231c71f788de7ee0b',1,'user',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,NULL,NULL,NULL,NULL,'https://secure.gravatar.com/avatar/be5cc1cfc337489d5350b24fd604fed9?s=500&d=mm&r=g',NULL,NULL,'gravatar-image',NULL,NULL,'https://secure.gravatar.com/avatar/be5cc1cfc337489d5350b24fd604fed9?s=500&d=mm&r=g',NULL,'gravatar-image',NULL,NULL,NULL,NULL,'2021-01-18 10:13:52','2024-03-27 19:33:22',1,NULL,NULL,NULL,NULL,0,NULL,2,'2023-11-09 00:58:13','2017-05-19 07:18:10',NULL),
(2,'https://test.khothemewp.vn/trang-bai-viet/','42:079f09b86081dd948855e15b410299b1',125,'post','page',1,0,NULL,NULL,'Trang bài viết','publish',NULL,0,NULL,NULL,NULL,NULL,NULL,30,0,NULL,0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,NULL,NULL,'2021-01-18 10:13:52','2024-03-27 19:33:22',1,NULL,NULL,NULL,NULL,0,NULL,2,'2019-04-01 00:20:46','2019-04-01 00:20:41',0),
(3,'https://test.khothemewp.vn/','27:576294fb0acefd569f7fd1b626ee538b',NULL,'home-page',NULL,NULL,NULL,'%%sitename%% %%page%% %%sep%% %%sitedesc%%','','Home',NULL,NULL,0,NULL,NULL,NULL,NULL,NULL,NULL,0,1,0,0,0,0,NULL,NULL,NULL,NULL,NULL,'%%sitename%%','','','0',NULL,NULL,NULL,NULL,NULL,'2021-01-18 10:13:52','2024-03-27 19:33:22',1,NULL,NULL,NULL,NULL,0,NULL,2,'2019-04-02 03:57:22','2019-04-01 00:06:48',NULL),
(4,NULL,NULL,201,'post','post',1,0,NULL,NULL,'Chiến lược SEO không backlink và liên kết nội bộ','publish',NULL,0,NULL,NULL,NULL,NULL,NULL,30,0,NULL,0,NULL,NULL,NULL,NULL,'https://seochung.khothemewp.vn/wp-content/uploads/2019/04/chien-luoc-seo-khong-backlink-va-lien-ket-noi-bo-2.jpg',NULL,'202','featured-image',NULL,NULL,'https://seochung.khothemewp.vn/wp-content/uploads/2019/04/chien-luoc-seo-khong-backlink-va-lien-ket-noi-bo-2.jpg','202','featured-image','{\"width\":1600,\"height\":1067,\"url\":\"https://seochung.khothemewp.vn/wp-content/uploads/2019/04/chien-luoc-seo-khong-backlink-va-lien-ket-noi-bo-2.jpg\",\"path\":\"/home/webdemo/domains/seochung.khothemewp.vn/public_html/wp-content/uploads/2019/04/chien-luoc-seo-khong-backlink-va-lien-ket-noi-bo-2.jpg\",\"size\":\"full\",\"id\":202,\"alt\":\"\",\"pixels\":1707200,\"type\":\"image/jpeg\"}',0,10,NULL,'2021-01-18 10:26:18','2024-03-28 02:33:22',1,NULL,NULL,NULL,NULL,0,NULL,0,'2019-04-02 03:53:32','2019-04-02 03:53:31',0),
(5,NULL,NULL,NULL,'system-page','404',NULL,NULL,'Page not found %%sep%% %%sitename%%',NULL,'Error 404: Page not found',NULL,NULL,0,NULL,NULL,NULL,NULL,NULL,NULL,0,1,0,0,0,0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2021-01-18 10:28:39','2024-03-27 19:33:55',1,NULL,NULL,NULL,NULL,0,NULL,1,NULL,NULL,NULL),
(6,NULL,NULL,223,'post','page',1,0,NULL,NULL,'Liên hệ','publish',NULL,0,NULL,NULL,NULL,NULL,NULL,90,0,NULL,0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,14,NULL,NULL,'2021-01-18 10:43:37','2024-03-28 02:33:22',1,NULL,NULL,NULL,NULL,0,NULL,0,'2023-11-05 00:48:25','2019-04-02 06:24:22',0),
(10,NULL,NULL,171,'post','post',1,0,NULL,NULL,'Hướng dẫn toàn tập về cách lấy backlink từ Blog','publish',NULL,0,NULL,NULL,NULL,NULL,NULL,60,0,NULL,0,NULL,NULL,NULL,NULL,'https://seochung.khothemewp.vn/wp-content/uploads/2019/04/huong-dan-toan-tap-ve-cach-lay-backlink-tu-blog-6.jpg',NULL,'178','featured-image',NULL,NULL,'https://seochung.khothemewp.vn/wp-content/uploads/2019/04/huong-dan-toan-tap-ve-cach-lay-backlink-tu-blog-6.jpg','178','featured-image','{\"width\":1010,\"height\":630,\"url\":\"https://seochung.khothemewp.vn/wp-content/uploads/2019/04/huong-dan-toan-tap-ve-cach-lay-backlink-tu-blog-6.jpg\",\"path\":\"/home/webdemo/domains/seochung.khothemewp.vn/public_html/wp-content/uploads/2019/04/huong-dan-toan-tap-ve-cach-lay-backlink-tu-blog-6.jpg\",\"size\":\"full\",\"id\":178,\"alt\":\"\",\"pixels\":636300,\"type\":\"image/jpeg\"}',0,5,NULL,'2021-02-20 13:29:51','2024-03-28 02:33:22',1,NULL,NULL,NULL,NULL,0,NULL,0,'2019-04-02 03:48:14','2019-04-02 03:47:57',0),
(11,NULL,NULL,121,'post','post',1,0,NULL,NULL,'Phương pháp cắt giảm 50% chi phí quảng cáo Facebook','publish',NULL,0,NULL,NULL,NULL,NULL,NULL,30,0,NULL,0,NULL,NULL,NULL,NULL,'https://seochung.khothemewp.vn/wp-content/uploads/2019/04/phuong-phap-cat-giam-50-chi-phi-quang-cao-facebook.jpg',NULL,'122','featured-image',NULL,NULL,'https://seochung.khothemewp.vn/wp-content/uploads/2019/04/phuong-phap-cat-giam-50-chi-phi-quang-cao-facebook.jpg','122','featured-image','{\"width\":1280,\"height\":720,\"url\":\"https://seochung.khothemewp.vn/wp-content/uploads/2019/04/phuong-phap-cat-giam-50-chi-phi-quang-cao-facebook.jpg\",\"path\":\"/home/webdemo/domains/seochung.khothemewp.vn/public_html/wp-content/uploads/2019/04/phuong-phap-cat-giam-50-chi-phi-quang-cao-facebook.jpg\",\"size\":\"full\",\"id\":122,\"alt\":\"\",\"pixels\":921600,\"type\":\"image/jpeg\"}',0,NULL,NULL,'2021-03-05 10:38:32','2024-03-28 02:33:22',1,NULL,NULL,NULL,NULL,0,NULL,0,'2019-04-01 00:19:29','2019-04-01 00:19:29',0),
(12,NULL,NULL,167,'post','post',1,0,NULL,NULL,'Tổng hợp kinh nghiệm bán hàng trên Sendo','publish',NULL,0,NULL,NULL,NULL,NULL,NULL,30,0,NULL,0,NULL,NULL,NULL,NULL,'https://seochung.khothemewp.vn/wp-content/uploads/2019/04/kinh-nghiem-ban-hang-hieu-qua-tren-sendo-4.jpg',NULL,'170','featured-image',NULL,NULL,'https://seochung.khothemewp.vn/wp-content/uploads/2019/04/kinh-nghiem-ban-hang-hieu-qua-tren-sendo-4.jpg','170','featured-image','{\"width\":1349,\"height\":632,\"url\":\"https://seochung.khothemewp.vn/wp-content/uploads/2019/04/kinh-nghiem-ban-hang-hieu-qua-tren-sendo-4.jpg\",\"path\":\"/home/webdemo/domains/seochung.khothemewp.vn/public_html/wp-content/uploads/2019/04/kinh-nghiem-ban-hang-hieu-qua-tren-sendo-4.jpg\",\"size\":\"full\",\"id\":170,\"alt\":\"\",\"pixels\":852568,\"type\":\"image/jpeg\"}',0,5,NULL,'2021-03-05 10:42:20','2024-03-28 02:33:22',1,NULL,NULL,NULL,NULL,0,NULL,0,'2019-04-02 03:47:03','2019-04-02 03:46:31',0),
(13,NULL,NULL,32,'term','category',NULL,NULL,NULL,NULL,'Kinh doanh online',NULL,NULL,0,NULL,NULL,NULL,NULL,NULL,NULL,0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,NULL,NULL,'2021-03-05 10:42:27','2024-03-28 02:33:22',1,NULL,NULL,NULL,NULL,0,NULL,0,'2019-04-02 03:51:29','2019-04-01 00:06:48',NULL),
(14,NULL,NULL,103,'post','post',1,0,NULL,NULL,'Cài đặt chiến dịch Google Shopping toàn tập từ A-Z','publish',NULL,0,NULL,NULL,NULL,NULL,NULL,60,0,NULL,0,NULL,NULL,NULL,NULL,'https://seochung.khothemewp.vn/wp-content/uploads/2019/04/xlg_google_shopping.jpg',NULL,'104','featured-image',NULL,NULL,'https://seochung.khothemewp.vn/wp-content/uploads/2019/04/xlg_google_shopping.jpg','104','featured-image','{\"width\":1200,\"height\":675,\"url\":\"https://seochung.khothemewp.vn/wp-content/uploads/2019/04/xlg_google_shopping.jpg\",\"path\":\"/home/webdemo/domains/seochung.khothemewp.vn/public_html/wp-content/uploads/2019/04/xlg_google_shopping.jpg\",\"size\":\"full\",\"id\":104,\"alt\":\"\",\"pixels\":810000,\"type\":\"image/jpeg\"}',0,5,NULL,'2021-03-05 10:42:31','2024-03-28 02:33:22',1,NULL,NULL,NULL,NULL,0,NULL,0,'2019-04-02 03:56:58','2019-04-01 00:07:51',0),
(16,NULL,NULL,116,'post','post',1,0,NULL,NULL,'Tổng hợp những lỗi Facebook không được phê duyệt trong ngành làm đẹp','publish',NULL,0,NULL,NULL,NULL,NULL,NULL,90,0,NULL,0,NULL,NULL,NULL,NULL,'https://seochung.khothemewp.vn/wp-content/uploads/2019/04/36249874_1890590144342309_6628092336909844480_o.jpg',NULL,'117','featured-image',NULL,NULL,'https://seochung.khothemewp.vn/wp-content/uploads/2019/04/36249874_1890590144342309_6628092336909844480_o.jpg','117','featured-image','{\"width\":787,\"height\":720,\"url\":\"https://seochung.khothemewp.vn/wp-content/uploads/2019/04/36249874_1890590144342309_6628092336909844480_o.jpg\",\"path\":\"/home/webdemo/domains/seochung.khothemewp.vn/public_html/wp-content/uploads/2019/04/36249874_1890590144342309_6628092336909844480_o.jpg\",\"size\":\"full\",\"id\":117,\"alt\":\"\",\"pixels\":566640,\"type\":\"image/jpeg\"}',0,5,NULL,'2021-05-02 02:42:39','2024-03-28 02:33:22',1,NULL,NULL,NULL,NULL,0,NULL,0,'2019-04-02 03:57:22','2019-04-01 00:18:44',0),
(17,NULL,NULL,28,'term','category',NULL,NULL,NULL,NULL,'Seo',NULL,NULL,0,NULL,NULL,NULL,NULL,NULL,NULL,0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,NULL,NULL,'2021-05-02 02:43:14','2024-03-28 02:33:22',1,NULL,NULL,NULL,NULL,0,NULL,0,'2019-04-02 03:53:32','2019-04-02 03:47:57',NULL),
(18,NULL,NULL,183,'post','post',1,0,NULL,NULL,'Quy trình bán hàng cho cửa hàng Offline chi tiết nhất','publish',NULL,0,NULL,NULL,NULL,NULL,NULL,90,0,NULL,0,NULL,NULL,NULL,NULL,'https://seochung.khothemewp.vn/wp-content/uploads/2019/04/quy-trinh-ban-hang-cho-cua-hang-offline-chi-tiet-nhat.jpg',NULL,'184','featured-image',NULL,NULL,'https://seochung.khothemewp.vn/wp-content/uploads/2019/04/quy-trinh-ban-hang-cho-cua-hang-offline-chi-tiet-nhat.jpg','184','featured-image','{\"width\":800,\"height\":655,\"url\":\"https://seochung.khothemewp.vn/wp-content/uploads/2019/04/quy-trinh-ban-hang-cho-cua-hang-offline-chi-tiet-nhat.jpg\",\"path\":\"/home/webdemo/domains/seochung.khothemewp.vn/public_html/wp-content/uploads/2019/04/quy-trinh-ban-hang-cho-cua-hang-offline-chi-tiet-nhat.jpg\",\"size\":\"full\",\"id\":184,\"alt\":\"\",\"pixels\":524000,\"type\":\"image/jpeg\"}',0,10,NULL,'2021-05-25 04:23:33','2024-03-28 02:33:22',1,NULL,NULL,NULL,NULL,0,NULL,0,'2019-04-02 03:51:29','2019-04-02 03:50:23',0),
(19,NULL,NULL,31,'term','category',NULL,NULL,NULL,NULL,'Đồ họa',NULL,NULL,0,NULL,NULL,NULL,NULL,NULL,NULL,0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,NULL,NULL,'2021-05-25 04:23:45','2024-03-28 02:33:22',1,NULL,NULL,NULL,NULL,0,NULL,0,NULL,NULL,NULL),
(20,NULL,NULL,29,'term','category',NULL,NULL,NULL,NULL,'Adwords',NULL,NULL,0,NULL,NULL,NULL,NULL,NULL,NULL,0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,NULL,NULL,'2021-05-25 04:23:55','2024-03-28 02:33:22',1,NULL,NULL,NULL,NULL,0,NULL,0,'2019-04-02 03:56:58','2019-04-01 00:07:51',NULL),
(21,NULL,NULL,NULL,'system-page','search-result',NULL,NULL,'You searched for %%searchphrase%% %%page%% %%sep%% %%sitename%%',NULL,NULL,NULL,NULL,0,NULL,NULL,NULL,NULL,NULL,NULL,0,1,0,0,0,0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2021-05-25 04:24:58','2024-03-27 19:33:55',1,NULL,NULL,NULL,NULL,0,NULL,1,NULL,NULL,NULL),
(23,NULL,NULL,217,'post','page',1,0,NULL,NULL,'Bản quyền','publish',NULL,0,NULL,NULL,NULL,NULL,NULL,90,0,NULL,0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,14,NULL,NULL,'2021-06-26 09:09:23','2024-03-28 02:33:22',1,NULL,NULL,NULL,NULL,0,NULL,0,'2023-11-05 00:47:03','2019-04-02 06:20:34',0),
(24,NULL,NULL,13,'post','page',1,0,NULL,NULL,'My account','publish',NULL,0,NULL,NULL,NULL,NULL,NULL,0,0,NULL,0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,NULL,NULL,'2021-06-26 09:09:23','2024-03-28 02:33:22',1,NULL,NULL,NULL,NULL,0,NULL,0,'2017-05-19 07:30:53','2017-05-19 07:30:53',0),
(25,NULL,NULL,209,'post','page',1,0,NULL,NULL,'Quy định','publish',NULL,0,NULL,NULL,NULL,NULL,NULL,90,0,NULL,0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,14,NULL,NULL,'2021-06-26 09:09:23','2024-03-28 02:33:22',1,NULL,NULL,NULL,NULL,0,NULL,0,'2023-11-05 00:47:50','2019-04-02 06:18:11',0),
(26,NULL,NULL,220,'post','page',1,0,NULL,NULL,'Về chúng tôi','publish',NULL,0,NULL,NULL,NULL,NULL,NULL,90,0,NULL,0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,14,NULL,NULL,'2021-06-26 09:09:23','2024-03-28 02:33:22',1,NULL,NULL,NULL,NULL,0,NULL,0,'2023-11-05 00:49:27','2019-04-02 06:21:09',0),
(28,NULL,NULL,30,'term','category',NULL,NULL,NULL,NULL,'Facebook',NULL,NULL,0,NULL,NULL,NULL,NULL,NULL,NULL,0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,NULL,NULL,'2021-07-25 00:56:35','2024-03-28 02:33:22',1,NULL,NULL,NULL,NULL,0,NULL,0,'2019-04-02 03:57:22','2019-04-01 00:18:44',NULL),
(29,NULL,NULL,186,'post','post',1,0,NULL,NULL,'Hướng dẫn tạo và tối ưu quảng cáo trên Instagram','publish',NULL,0,NULL,NULL,NULL,NULL,NULL,30,0,NULL,0,NULL,NULL,NULL,NULL,'https://seochung.khothemewp.vn/wp-content/uploads/2019/04/Huong-dan-tao-va-toi-uu-quang-cao-tren-Instagram-19.jpg',NULL,'187','featured-image',NULL,NULL,'https://seochung.khothemewp.vn/wp-content/uploads/2019/04/Huong-dan-tao-va-toi-uu-quang-cao-tren-Instagram-19.jpg','187','featured-image','{\"width\":1024,\"height\":535,\"url\":\"https://seochung.khothemewp.vn/wp-content/uploads/2019/04/Huong-dan-tao-va-toi-uu-quang-cao-tren-Instagram-19.jpg\",\"path\":\"/home/webdemo/domains/seochung.khothemewp.vn/public_html/wp-content/uploads/2019/04/Huong-dan-tao-va-toi-uu-quang-cao-tren-Instagram-19.jpg\",\"size\":\"full\",\"id\":187,\"alt\":\"\",\"pixels\":547840,\"type\":\"image/jpeg\"}',0,10,NULL,'2021-07-25 00:57:38','2024-03-28 02:33:22',1,NULL,NULL,NULL,NULL,0,NULL,0,'2019-04-02 03:52:41','2019-04-02 03:52:33',0),
(30,NULL,NULL,158,'post','post',1,0,NULL,NULL,'Thêm thẻ Visa vào tài khoản Facebook thành công 99%','publish',NULL,0,NULL,NULL,NULL,NULL,NULL,60,0,NULL,0,NULL,NULL,NULL,NULL,'https://seochung.khothemewp.vn/wp-content/uploads/2019/04/them-the-visa-vao-tai-khoan-facebook-thanh-cong-99-158.jpg',NULL,'159','featured-image',NULL,NULL,'https://seochung.khothemewp.vn/wp-content/uploads/2019/04/them-the-visa-vao-tai-khoan-facebook-thanh-cong-99-158.jpg','159','featured-image','{\"width\":804,\"height\":581,\"url\":\"https://seochung.khothemewp.vn/wp-content/uploads/2019/04/them-the-visa-vao-tai-khoan-facebook-thanh-cong-99-158.jpg\",\"path\":\"/home/webdemo/domains/seochung.khothemewp.vn/public_html/wp-content/uploads/2019/04/them-the-visa-vao-tai-khoan-facebook-thanh-cong-99-158.jpg\",\"size\":\"full\",\"id\":159,\"alt\":\"\",\"pixels\":467124,\"type\":\"image/jpeg\"}',0,5,NULL,'2021-07-25 00:58:43','2024-03-28 02:33:22',1,NULL,NULL,NULL,NULL,0,NULL,0,'2019-04-02 03:43:32','2019-04-02 03:43:14',0),
(31,NULL,NULL,179,'post','post',1,0,NULL,NULL,'Thủ thuật tư vấn khách hàng Facebook siêu hiệu quả','publish',NULL,0,NULL,NULL,NULL,NULL,NULL,30,0,NULL,0,NULL,NULL,NULL,NULL,'https://seochung.khothemewp.vn/wp-content/uploads/2019/04/thu-thuat-tu-van-khach-hang-facebook-sieu-hieu-qua.jpg',NULL,'180','featured-image',NULL,NULL,'https://seochung.khothemewp.vn/wp-content/uploads/2019/04/thu-thuat-tu-van-khach-hang-facebook-sieu-hieu-qua.jpg','180','featured-image','{\"width\":1173,\"height\":782,\"url\":\"https://seochung.khothemewp.vn/wp-content/uploads/2019/04/thu-thuat-tu-van-khach-hang-facebook-sieu-hieu-qua.jpg\",\"path\":\"/home/webdemo/domains/seochung.khothemewp.vn/public_html/wp-content/uploads/2019/04/thu-thuat-tu-van-khach-hang-facebook-sieu-hieu-qua.jpg\",\"size\":\"full\",\"id\":180,\"alt\":\"\",\"pixels\":917286,\"type\":\"image/jpeg\"}',0,15,NULL,'2021-07-25 00:58:51','2024-03-28 02:33:22',1,NULL,NULL,NULL,NULL,0,NULL,0,'2019-04-02 03:57:11','2019-04-02 03:49:22',0),
(32,NULL,NULL,33,'term','category',NULL,NULL,NULL,NULL,'Ưa thích',NULL,NULL,0,NULL,NULL,NULL,NULL,NULL,NULL,0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,NULL,NULL,'2021-07-27 19:22:39','2024-03-28 02:33:22',1,NULL,NULL,NULL,NULL,0,NULL,0,'2019-04-02 03:57:22','2019-04-01 00:07:51',NULL),
(33,NULL,NULL,100,'post','post',1,0,NULL,NULL,'Vạch trần thủ thuật “thôi miên” của các khóa học làm giàu – Phần 3','publish',NULL,0,NULL,NULL,NULL,NULL,NULL,30,0,NULL,0,NULL,NULL,NULL,NULL,'https://seochung.khothemewp.vn/wp-content/uploads/2019/04/hihi.jpg',NULL,'101','featured-image',NULL,NULL,'https://seochung.khothemewp.vn/wp-content/uploads/2019/04/hihi.jpg','101','featured-image','{\"width\":1600,\"height\":900,\"url\":\"https://seochung.khothemewp.vn/wp-content/uploads/2019/04/hihi.jpg\",\"path\":\"/home/webdemo/domains/seochung.khothemewp.vn/public_html/wp-content/uploads/2019/04/hihi.jpg\",\"size\":\"full\",\"id\":101,\"alt\":\"\",\"pixels\":1440000,\"type\":\"image/jpeg\"}',0,NULL,NULL,'2021-07-27 19:23:15','2024-03-28 02:33:22',1,NULL,NULL,NULL,NULL,0,NULL,0,'2019-04-01 00:06:48','2019-04-01 00:06:48',0),
(42,NULL,NULL,NULL,'post-type-archive','featured_item',NULL,NULL,'%%pt_plural%% Archive %%page%% %%sep%% %%sitename%%','','Portfolio',NULL,1,0,NULL,NULL,NULL,NULL,NULL,NULL,0,0,0,0,0,0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2022-04-27 20:37:04','2023-12-28 02:51:13',1,NULL,NULL,NULL,NULL,0,NULL,0,NULL,NULL,NULL),
(89,NULL,NULL,147,'post','blocks',1,0,NULL,NULL,'Block Footer','publish',NULL,0,NULL,NULL,NULL,NULL,NULL,30,0,NULL,0,NULL,NULL,NULL,NULL,'https://seochung.org/wp-content/uploads/2023/11/z4861829086683_abcb54c46d17092c1414f2be6b949309-800x229.png',NULL,NULL,'first-content-image',NULL,NULL,'https://seochung.org/wp-content/uploads/2023/11/z4861829086683_abcb54c46d17092c1414f2be6b949309-800x229.png',NULL,'first-content-image',NULL,5,NULL,NULL,'2023-11-05 00:36:27','2024-03-28 02:33:22',1,NULL,NULL,NULL,NULL,0,NULL,0,'2023-11-09 00:58:13','2019-04-02 01:58:13',0),
(96,NULL,NULL,NULL,'date-archive',NULL,NULL,NULL,'%%date%% %%page%% %%sep%% %%sitename%%','',NULL,NULL,0,0,NULL,NULL,NULL,NULL,NULL,NULL,0,1,0,0,0,0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2023-11-09 07:40:47','2024-03-27 19:33:55',1,NULL,NULL,NULL,NULL,0,NULL,1,NULL,NULL,NULL),
(101,NULL,NULL,7,'post','attachment',1,0,NULL,NULL,'Dummy Image 1','inherit',0,0,0,NULL,NULL,NULL,NULL,0,0,NULL,0,NULL,NULL,NULL,NULL,'https://seochung.khothemewp.vn/wp-content/uploads/2016/08/dummy-1.jpg',NULL,'7','attachment-image',NULL,NULL,'https://seochung.khothemewp.vn/wp-content/uploads/2016/08/dummy-1.jpg','7','attachment-image','{\"width\":400,\"height\":260,\"url\":\"https://seochung.khothemewp.vn/wp-content/uploads/2016/08/dummy-1.jpg\",\"path\":\"/home/webdemo/domains/seochung.khothemewp.vn/public_html/wp-content/uploads/2016/08/dummy-1.jpg\",\"size\":\"full\",\"id\":7,\"alt\":\"\",\"pixels\":104000,\"type\":\"image/jpeg\"}',NULL,NULL,NULL,'2024-01-19 01:22:33','2024-03-28 02:33:22',1,NULL,NULL,NULL,NULL,0,NULL,0,'2016-08-09 13:43:25','2016-08-09 13:43:25',0),
(102,NULL,NULL,8,'post','attachment',1,0,NULL,NULL,'Dummy Image 2','inherit',0,0,0,NULL,NULL,NULL,NULL,0,0,NULL,0,NULL,NULL,NULL,NULL,'https://seochung.khothemewp.vn/wp-content/uploads/2016/08/dummy-2.jpg',NULL,'8','attachment-image',NULL,NULL,'https://seochung.khothemewp.vn/wp-content/uploads/2016/08/dummy-2.jpg','8','attachment-image','{\"width\":1000,\"height\":650,\"url\":\"https://seochung.khothemewp.vn/wp-content/uploads/2016/08/dummy-2.jpg\",\"path\":\"/home/webdemo/domains/seochung.khothemewp.vn/public_html/wp-content/uploads/2016/08/dummy-2.jpg\",\"size\":\"full\",\"id\":8,\"alt\":\"\",\"pixels\":650000,\"type\":\"image/jpeg\"}',NULL,NULL,NULL,'2024-01-19 01:22:33','2024-03-28 02:33:22',1,NULL,NULL,NULL,NULL,0,NULL,0,'2016-08-09 13:43:25','2016-08-09 13:43:25',0),
(103,NULL,NULL,9,'post','attachment',1,0,NULL,NULL,'Product Dummy Image','inherit',0,0,0,NULL,NULL,NULL,NULL,0,0,NULL,0,NULL,NULL,NULL,NULL,'https://seochung.khothemewp.vn/wp-content/uploads/2016/08/dummy-prod-1.jpg',NULL,'9','attachment-image',NULL,NULL,'https://seochung.khothemewp.vn/wp-content/uploads/2016/08/dummy-prod-1.jpg','9','attachment-image','{\"width\":500,\"height\":600,\"url\":\"https://seochung.khothemewp.vn/wp-content/uploads/2016/08/dummy-prod-1.jpg\",\"path\":\"/home/webdemo/domains/seochung.khothemewp.vn/public_html/wp-content/uploads/2016/08/dummy-prod-1.jpg\",\"size\":\"full\",\"id\":9,\"alt\":\"\",\"pixels\":300000,\"type\":\"image/jpeg\"}',NULL,NULL,NULL,'2024-01-19 01:22:33','2024-03-28 02:33:22',1,NULL,NULL,NULL,NULL,0,NULL,0,'2016-08-09 13:43:25','2016-08-09 13:43:25',0),
(104,NULL,NULL,64,'post','attachment',1,63,NULL,NULL,'2','inherit',NULL,0,0,NULL,NULL,NULL,NULL,0,0,NULL,0,NULL,NULL,NULL,NULL,'https://seochung.khothemewp.vn/wp-content/uploads/2018/04/2.jpg',NULL,'64','attachment-image',NULL,NULL,'https://seochung.khothemewp.vn/wp-content/uploads/2018/04/2.jpg','64','attachment-image','{\"width\":400,\"height\":400,\"url\":\"https://seochung.khothemewp.vn/wp-content/uploads/2018/04/2.jpg\",\"path\":\"/home/webdemo/domains/seochung.khothemewp.vn/public_html/wp-content/uploads/2018/04/2.jpg\",\"size\":\"full\",\"id\":64,\"alt\":\"\",\"pixels\":160000,\"type\":\"image/jpeg\"}',NULL,NULL,NULL,'2024-01-19 01:22:33','2024-03-28 02:33:22',1,NULL,NULL,NULL,NULL,0,NULL,0,'2018-04-09 02:37:18','2018-04-09 02:37:18',0),
(105,NULL,NULL,66,'post','attachment',1,65,NULL,NULL,'amthuc','inherit',NULL,0,0,NULL,NULL,NULL,NULL,0,0,NULL,0,NULL,NULL,NULL,NULL,'https://seochung.khothemewp.vn/wp-content/uploads/2018/04/amthuc.jpg',NULL,'66','attachment-image',NULL,NULL,'https://seochung.khothemewp.vn/wp-content/uploads/2018/04/amthuc.jpg','66','attachment-image','{\"width\":400,\"height\":400,\"url\":\"https://seochung.khothemewp.vn/wp-content/uploads/2018/04/amthuc.jpg\",\"path\":\"/home/webdemo/domains/seochung.khothemewp.vn/public_html/wp-content/uploads/2018/04/amthuc.jpg\",\"size\":\"full\",\"id\":66,\"alt\":\"\",\"pixels\":160000,\"type\":\"image/jpeg\"}',NULL,NULL,NULL,'2024-01-19 01:22:33','2024-03-28 02:33:22',1,NULL,NULL,NULL,NULL,0,NULL,0,'2018-04-09 02:56:44','2018-04-09 02:56:44',0),
(106,NULL,NULL,68,'post','attachment',1,67,NULL,NULL,'nhansam','inherit',NULL,0,0,NULL,NULL,NULL,NULL,0,0,NULL,0,NULL,NULL,NULL,NULL,'https://seochung.khothemewp.vn/wp-content/uploads/2018/04/nhansam.jpg',NULL,'68','attachment-image',NULL,NULL,'https://seochung.khothemewp.vn/wp-content/uploads/2018/04/nhansam.jpg','68','attachment-image','{\"width\":400,\"height\":400,\"url\":\"https://seochung.khothemewp.vn/wp-content/uploads/2018/04/nhansam.jpg\",\"path\":\"/home/webdemo/domains/seochung.khothemewp.vn/public_html/wp-content/uploads/2018/04/nhansam.jpg\",\"size\":\"full\",\"id\":68,\"alt\":\"\",\"pixels\":160000,\"type\":\"image/jpeg\"}',NULL,NULL,NULL,'2024-01-19 01:22:33','2024-03-28 02:33:22',1,NULL,NULL,NULL,NULL,0,NULL,0,'2018-04-09 02:57:15','2018-04-09 02:57:15',0),
(107,NULL,NULL,95,'post','attachment',1,0,NULL,NULL,'logo-denhatdoc.com_','inherit',0,0,0,NULL,NULL,NULL,NULL,0,0,NULL,0,NULL,NULL,NULL,NULL,'https://seochung.khothemewp.vn/wp-content/uploads/2019/04/logo-denhatdoc.com_.png',NULL,'95','attachment-image',NULL,NULL,'https://seochung.khothemewp.vn/wp-content/uploads/2019/04/logo-denhatdoc.com_.png','95','attachment-image','{\"width\":280,\"height\":80,\"url\":\"https://seochung.khothemewp.vn/wp-content/uploads/2019/04/logo-denhatdoc.com_.png\",\"path\":\"/home/webdemo/domains/seochung.khothemewp.vn/public_html/wp-content/uploads/2019/04/logo-denhatdoc.com_.png\",\"size\":\"full\",\"id\":95,\"alt\":\"\",\"pixels\":22400,\"type\":\"image/png\"}',NULL,NULL,NULL,'2024-01-19 01:22:33','2024-03-28 02:33:22',1,NULL,NULL,NULL,NULL,0,NULL,0,'2019-04-01 00:02:55','2019-04-01 00:02:55',0),
(108,NULL,NULL,97,'post','attachment',1,0,NULL,NULL,'BANNER-798X90','inherit',0,0,0,NULL,NULL,NULL,NULL,0,0,NULL,0,NULL,NULL,NULL,NULL,'https://seochung.khothemewp.vn/wp-content/uploads/2019/04/BANNER-798X90.png',NULL,'97','attachment-image',NULL,NULL,'https://seochung.khothemewp.vn/wp-content/uploads/2019/04/BANNER-798X90.png','97','attachment-image','{\"width\":728,\"height\":90,\"url\":\"https://seochung.khothemewp.vn/wp-content/uploads/2019/04/BANNER-798X90.png\",\"path\":\"/home/webdemo/domains/seochung.khothemewp.vn/public_html/wp-content/uploads/2019/04/BANNER-798X90.png\",\"size\":\"full\",\"id\":97,\"alt\":\"\",\"pixels\":65520,\"type\":\"image/png\"}',NULL,1,NULL,'2024-01-19 01:22:33','2024-03-28 02:33:22',1,NULL,NULL,NULL,NULL,0,NULL,0,'2019-04-01 00:04:45','2019-04-01 00:04:45',0),
(109,NULL,NULL,101,'post','attachment',1,100,NULL,NULL,'hihi','inherit',NULL,0,NULL,NULL,NULL,NULL,NULL,0,0,NULL,0,NULL,NULL,NULL,NULL,'https://seochung.khothemewp.vn/wp-content/uploads/2019/04/hihi.jpg',NULL,'101','attachment-image',NULL,NULL,'https://seochung.khothemewp.vn/wp-content/uploads/2019/04/hihi.jpg','101','attachment-image','{\"width\":1600,\"height\":900,\"url\":\"https://seochung.khothemewp.vn/wp-content/uploads/2019/04/hihi.jpg\",\"path\":\"/home/webdemo/domains/seochung.khothemewp.vn/public_html/wp-content/uploads/2019/04/hihi.jpg\",\"size\":\"full\",\"id\":101,\"alt\":\"\",\"pixels\":1440000,\"type\":\"image/jpeg\"}',NULL,NULL,NULL,'2024-01-19 01:22:34','2024-03-28 02:33:22',1,NULL,NULL,NULL,NULL,0,NULL,0,'2019-04-01 00:06:44','2019-04-01 00:06:44',0),
(110,NULL,NULL,104,'post','attachment',1,103,NULL,NULL,'xlg_google_shopping','inherit',NULL,0,NULL,NULL,NULL,NULL,NULL,0,0,NULL,0,NULL,NULL,NULL,NULL,'https://seochung.khothemewp.vn/wp-content/uploads/2019/04/xlg_google_shopping.jpg',NULL,'104','attachment-image',NULL,NULL,'https://seochung.khothemewp.vn/wp-content/uploads/2019/04/xlg_google_shopping.jpg','104','attachment-image','{\"width\":1200,\"height\":675,\"url\":\"https://seochung.khothemewp.vn/wp-content/uploads/2019/04/xlg_google_shopping.jpg\",\"path\":\"/home/webdemo/domains/seochung.khothemewp.vn/public_html/wp-content/uploads/2019/04/xlg_google_shopping.jpg\",\"size\":\"full\",\"id\":104,\"alt\":\"\",\"pixels\":810000,\"type\":\"image/jpeg\"}',NULL,5,NULL,'2024-01-19 01:22:34','2024-03-28 02:33:22',1,NULL,NULL,NULL,NULL,0,NULL,0,'2019-04-01 00:07:47','2019-04-01 00:07:47',0),
(111,NULL,NULL,105,'post','attachment',1,103,NULL,NULL,'cai-dat-chien-dich-google-shopping-toan-tap-tu-a-z-103','inherit',NULL,0,NULL,NULL,NULL,NULL,NULL,0,0,NULL,0,NULL,NULL,NULL,NULL,'https://seochung.khothemewp.vn/wp-content/uploads/2019/04/cai-dat-chien-dich-google-shopping-toan-tap-tu-a-z-103.jpg',NULL,'105','attachment-image',NULL,NULL,'https://seochung.khothemewp.vn/wp-content/uploads/2019/04/cai-dat-chien-dich-google-shopping-toan-tap-tu-a-z-103.jpg','105','attachment-image','{\"width\":1110,\"height\":660,\"url\":\"https://seochung.khothemewp.vn/wp-content/uploads/2019/04/cai-dat-chien-dich-google-shopping-toan-tap-tu-a-z-103.jpg\",\"path\":\"/home/webdemo/domains/seochung.khothemewp.vn/public_html/wp-content/uploads/2019/04/cai-dat-chien-dich-google-shopping-toan-tap-tu-a-z-103.jpg\",\"size\":\"full\",\"id\":105,\"alt\":\"\",\"pixels\":732600,\"type\":\"image/jpeg\"}',NULL,NULL,NULL,'2024-01-19 01:22:34','2024-03-28 02:33:22',1,NULL,NULL,NULL,NULL,0,NULL,0,'2019-04-01 00:07:52','2019-04-01 00:07:52',0),
(112,NULL,NULL,106,'post','attachment',1,103,NULL,NULL,'cai-dat-chien-dich-google-shopping-toan-tap-tu-a-z-103-1','inherit',NULL,0,NULL,NULL,NULL,NULL,NULL,0,0,NULL,0,NULL,NULL,NULL,NULL,'https://seochung.khothemewp.vn/wp-content/uploads/2019/04/cai-dat-chien-dich-google-shopping-toan-tap-tu-a-z-103-1.jpg',NULL,'106','attachment-image',NULL,NULL,'https://seochung.khothemewp.vn/wp-content/uploads/2019/04/cai-dat-chien-dich-google-shopping-toan-tap-tu-a-z-103-1.jpg','106','attachment-image','{\"width\":696,\"height\":704,\"url\":\"https://seochung.khothemewp.vn/wp-content/uploads/2019/04/cai-dat-chien-dich-google-shopping-toan-tap-tu-a-z-103-1.jpg\",\"path\":\"/home/webdemo/domains/seochung.khothemewp.vn/public_html/wp-content/uploads/2019/04/cai-dat-chien-dich-google-shopping-toan-tap-tu-a-z-103-1.jpg\",\"size\":\"full\",\"id\":106,\"alt\":\"\",\"pixels\":489984,\"type\":\"image/jpeg\"}',NULL,NULL,NULL,'2024-01-19 01:22:34','2024-03-28 02:33:22',1,NULL,NULL,NULL,NULL,0,NULL,0,'2019-04-01 00:07:53','2019-04-01 00:07:53',0),
(113,NULL,NULL,107,'post','attachment',1,103,NULL,NULL,'cai-dat-chien-dich-google-shopping-toan-tap-tu-a-z-103-2','inherit',NULL,0,NULL,NULL,NULL,NULL,NULL,0,0,NULL,0,NULL,NULL,NULL,NULL,'https://seochung.khothemewp.vn/wp-content/uploads/2019/04/cai-dat-chien-dich-google-shopping-toan-tap-tu-a-z-103-2.jpg',NULL,'107','attachment-image',NULL,NULL,'https://seochung.khothemewp.vn/wp-content/uploads/2019/04/cai-dat-chien-dich-google-shopping-toan-tap-tu-a-z-103-2.jpg','107','attachment-image','{\"width\":1314,\"height\":632,\"url\":\"https://seochung.khothemewp.vn/wp-content/uploads/2019/04/cai-dat-chien-dich-google-shopping-toan-tap-tu-a-z-103-2.jpg\",\"path\":\"/home/webdemo/domains/seochung.khothemewp.vn/public_html/wp-content/uploads/2019/04/cai-dat-chien-dich-google-shopping-toan-tap-tu-a-z-103-2.jpg\",\"size\":\"full\",\"id\":107,\"alt\":\"\",\"pixels\":830448,\"type\":\"image/jpeg\"}',NULL,NULL,NULL,'2024-01-19 01:22:34','2024-03-28 02:33:22',1,NULL,NULL,NULL,NULL,0,NULL,0,'2019-04-01 00:07:54','2019-04-01 00:07:54',0),
(114,NULL,NULL,108,'post','attachment',1,103,NULL,NULL,'cai-dat-chien-dich-google-shopping-toan-tap-tu-a-z-103-3','inherit',NULL,0,NULL,NULL,NULL,NULL,NULL,0,0,NULL,0,NULL,NULL,NULL,NULL,'https://seochung.khothemewp.vn/wp-content/uploads/2019/04/cai-dat-chien-dich-google-shopping-toan-tap-tu-a-z-103-3.jpg',NULL,'108','attachment-image',NULL,NULL,'https://seochung.khothemewp.vn/wp-content/uploads/2019/04/cai-dat-chien-dich-google-shopping-toan-tap-tu-a-z-103-3.jpg','108','attachment-image','{\"width\":1314,\"height\":630,\"url\":\"https://seochung.khothemewp.vn/wp-content/uploads/2019/04/cai-dat-chien-dich-google-shopping-toan-tap-tu-a-z-103-3.jpg\",\"path\":\"/home/webdemo/domains/seochung.khothemewp.vn/public_html/wp-content/uploads/2019/04/cai-dat-chien-dich-google-shopping-toan-tap-tu-a-z-103-3.jpg\",\"size\":\"full\",\"id\":108,\"alt\":\"\",\"pixels\":827820,\"type\":\"image/jpeg\"}',NULL,NULL,NULL,'2024-01-19 01:22:34','2024-03-28 02:33:22',1,NULL,NULL,NULL,NULL,0,NULL,0,'2019-04-01 00:07:55','2019-04-01 00:07:55',0),
(115,NULL,NULL,109,'post','attachment',1,103,NULL,NULL,'cai-dat-chien-dich-google-shopping-toan-tap-tu-a-z-103-4','inherit',NULL,0,NULL,NULL,NULL,NULL,NULL,0,0,NULL,0,NULL,NULL,NULL,NULL,'https://seochung.khothemewp.vn/wp-content/uploads/2019/04/cai-dat-chien-dich-google-shopping-toan-tap-tu-a-z-103-4.jpg',NULL,'109','attachment-image',NULL,NULL,'https://seochung.khothemewp.vn/wp-content/uploads/2019/04/cai-dat-chien-dich-google-shopping-toan-tap-tu-a-z-103-4.jpg','109','attachment-image','{\"width\":1304,\"height\":657,\"url\":\"https://seochung.khothemewp.vn/wp-content/uploads/2019/04/cai-dat-chien-dich-google-shopping-toan-tap-tu-a-z-103-4.jpg\",\"path\":\"/home/webdemo/domains/seochung.khothemewp.vn/public_html/wp-content/uploads/2019/04/cai-dat-chien-dich-google-shopping-toan-tap-tu-a-z-103-4.jpg\",\"size\":\"full\",\"id\":109,\"alt\":\"\",\"pixels\":856728,\"type\":\"image/jpeg\"}',NULL,NULL,NULL,'2024-01-19 01:22:34','2024-03-28 02:33:22',1,NULL,NULL,NULL,NULL,0,NULL,0,'2019-04-01 00:07:56','2019-04-01 00:07:56',0),
(116,NULL,NULL,1,'term','category',NULL,NULL,NULL,NULL,'Chưa được phân loại',NULL,NULL,0,NULL,NULL,NULL,NULL,NULL,NULL,0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,NULL,NULL,'2024-01-19 01:22:34','2024-03-28 02:33:22',1,NULL,NULL,NULL,NULL,0,NULL,0,NULL,NULL,NULL),
(117,NULL,NULL,15,'term','post_tag',NULL,NULL,NULL,NULL,'haha',NULL,NULL,0,NULL,NULL,NULL,NULL,NULL,NULL,0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,NULL,NULL,'2024-01-19 01:22:34','2024-03-28 02:33:22',1,NULL,NULL,NULL,NULL,0,NULL,0,NULL,NULL,NULL),
(118,NULL,NULL,16,'term','post_tag',NULL,NULL,NULL,NULL,'hahao',NULL,NULL,0,NULL,NULL,NULL,NULL,NULL,NULL,0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,NULL,NULL,'2024-01-19 01:22:34','2024-03-28 02:33:22',1,NULL,NULL,NULL,NULL,0,NULL,0,NULL,NULL,NULL),
(119,NULL,NULL,17,'term','category',NULL,NULL,NULL,NULL,'Tin tức',NULL,NULL,0,NULL,NULL,NULL,NULL,NULL,NULL,0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,NULL,NULL,'2024-01-19 01:22:34','2024-03-28 02:33:22',1,NULL,NULL,NULL,NULL,0,NULL,0,NULL,NULL,NULL),
(120,NULL,NULL,NULL,'post-type-archive','featured_item',NULL,NULL,'%%pt_plural%% Archive %%page%% %%sep%% %%sitename%%','','Portfolio',NULL,1,0,NULL,NULL,NULL,NULL,NULL,NULL,0,0,0,0,0,0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2024-01-19 01:22:34','2024-03-28 02:33:22',1,NULL,NULL,NULL,NULL,0,NULL,0,NULL,NULL,NULL),
(121,NULL,NULL,93,'post','blocks',1,0,NULL,NULL,'Quảng cáo header','publish',NULL,0,NULL,NULL,NULL,NULL,NULL,30,0,NULL,0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,NULL,NULL,'2024-01-19 01:22:34','2024-03-28 02:33:22',1,NULL,NULL,NULL,NULL,0,NULL,0,'2019-04-01 00:04:50','2019-04-01 00:02:26',0),
(122,NULL,NULL,137,'post','blocks',1,0,NULL,NULL,'Siderbar','publish',NULL,0,NULL,NULL,NULL,NULL,NULL,30,0,NULL,0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,14,NULL,NULL,'2024-01-19 01:22:34','2024-03-28 02:33:22',1,NULL,NULL,NULL,NULL,0,NULL,0,'2019-04-02 06:16:20','2019-04-02 00:17:31',0),
(123,NULL,NULL,139,'post','attachment',1,0,NULL,NULL,'BANNER-4','inherit',0,0,0,NULL,NULL,NULL,NULL,0,0,NULL,0,NULL,NULL,NULL,NULL,'https://seochung.khothemewp.vn/wp-content/uploads/2019/04/BANNER-4-1.png',NULL,'139','attachment-image',NULL,NULL,'https://seochung.khothemewp.vn/wp-content/uploads/2019/04/BANNER-4-1.png','139','attachment-image','{\"width\":360,\"height\":300,\"url\":\"https://seochung.khothemewp.vn/wp-content/uploads/2019/04/BANNER-4-1.png\",\"path\":\"/home/webdemo/domains/seochung.khothemewp.vn/public_html/wp-content/uploads/2019/04/BANNER-4-1.png\",\"size\":\"full\",\"id\":139,\"alt\":\"\",\"pixels\":108000,\"type\":\"image/png\"}',NULL,5,NULL,'2024-01-19 01:22:34','2024-03-28 02:33:22',1,NULL,NULL,NULL,NULL,0,NULL,0,'2019-04-02 00:17:49','2019-04-02 00:17:49',0),
(124,NULL,NULL,202,'post','attachment',1,201,NULL,NULL,'chien-luoc-seo-khong-backlink-va-lien-ket-noi-bo-2','inherit',NULL,0,NULL,NULL,NULL,NULL,NULL,0,0,NULL,0,NULL,NULL,NULL,NULL,'https://seochung.khothemewp.vn/wp-content/uploads/2019/04/chien-luoc-seo-khong-backlink-va-lien-ket-noi-bo-2.jpg',NULL,'202','attachment-image',NULL,NULL,'https://seochung.khothemewp.vn/wp-content/uploads/2019/04/chien-luoc-seo-khong-backlink-va-lien-ket-noi-bo-2.jpg','202','attachment-image','{\"width\":1600,\"height\":1067,\"url\":\"https://seochung.khothemewp.vn/wp-content/uploads/2019/04/chien-luoc-seo-khong-backlink-va-lien-ket-noi-bo-2.jpg\",\"path\":\"/home/webdemo/domains/seochung.khothemewp.vn/public_html/wp-content/uploads/2019/04/chien-luoc-seo-khong-backlink-va-lien-ket-noi-bo-2.jpg\",\"size\":\"full\",\"id\":202,\"alt\":\"\",\"pixels\":1707200,\"type\":\"image/jpeg\"}',NULL,9,NULL,'2024-01-19 01:22:34','2024-03-28 02:33:22',1,NULL,NULL,NULL,NULL,0,NULL,0,'2019-04-02 03:53:27','2019-04-02 03:53:27',0),
(125,NULL,NULL,187,'post','attachment',1,186,NULL,NULL,'Huong-dan-tao-va-toi-uu-quang-cao-tren-Instagram-19','inherit',NULL,0,NULL,NULL,NULL,NULL,NULL,0,0,NULL,0,NULL,NULL,NULL,NULL,'https://seochung.khothemewp.vn/wp-content/uploads/2019/04/Huong-dan-tao-va-toi-uu-quang-cao-tren-Instagram-19.jpg',NULL,'187','attachment-image',NULL,NULL,'https://seochung.khothemewp.vn/wp-content/uploads/2019/04/Huong-dan-tao-va-toi-uu-quang-cao-tren-Instagram-19.jpg','187','attachment-image','{\"width\":1024,\"height\":535,\"url\":\"https://seochung.khothemewp.vn/wp-content/uploads/2019/04/Huong-dan-tao-va-toi-uu-quang-cao-tren-Instagram-19.jpg\",\"path\":\"/home/webdemo/domains/seochung.khothemewp.vn/public_html/wp-content/uploads/2019/04/Huong-dan-tao-va-toi-uu-quang-cao-tren-Instagram-19.jpg\",\"size\":\"full\",\"id\":187,\"alt\":\"\",\"pixels\":547840,\"type\":\"image/jpeg\"}',NULL,9,NULL,'2024-01-19 01:22:34','2024-03-28 02:33:22',1,NULL,NULL,NULL,NULL,0,NULL,0,'2019-04-02 03:52:29','2019-04-02 03:52:29',0),
(126,NULL,NULL,184,'post','attachment',1,183,NULL,NULL,'quy-trinh-ban-hang-cho-cua-hang-offline-chi-tiet-nhat','inherit',NULL,0,NULL,NULL,NULL,NULL,NULL,0,0,NULL,0,NULL,NULL,NULL,NULL,'https://seochung.khothemewp.vn/wp-content/uploads/2019/04/quy-trinh-ban-hang-cho-cua-hang-offline-chi-tiet-nhat.jpg',NULL,'184','attachment-image',NULL,NULL,'https://seochung.khothemewp.vn/wp-content/uploads/2019/04/quy-trinh-ban-hang-cho-cua-hang-offline-chi-tiet-nhat.jpg','184','attachment-image','{\"width\":800,\"height\":655,\"url\":\"https://seochung.khothemewp.vn/wp-content/uploads/2019/04/quy-trinh-ban-hang-cho-cua-hang-offline-chi-tiet-nhat.jpg\",\"path\":\"/home/webdemo/domains/seochung.khothemewp.vn/public_html/wp-content/uploads/2019/04/quy-trinh-ban-hang-cho-cua-hang-offline-chi-tiet-nhat.jpg\",\"size\":\"full\",\"id\":184,\"alt\":\"\",\"pixels\":524000,\"type\":\"image/jpeg\"}',NULL,9,NULL,'2024-01-19 01:22:34','2024-03-28 02:33:22',1,NULL,NULL,NULL,NULL,0,NULL,0,'2019-04-02 03:50:16','2019-04-02 03:50:16',0),
(127,NULL,NULL,180,'post','attachment',1,179,NULL,NULL,'thu-thuat-tu-van-khach-hang-facebook-sieu-hieu-qua','inherit',NULL,0,NULL,NULL,NULL,NULL,NULL,0,0,NULL,0,NULL,NULL,NULL,NULL,'https://seochung.khothemewp.vn/wp-content/uploads/2019/04/thu-thuat-tu-van-khach-hang-facebook-sieu-hieu-qua.jpg',NULL,'180','attachment-image',NULL,NULL,'https://seochung.khothemewp.vn/wp-content/uploads/2019/04/thu-thuat-tu-van-khach-hang-facebook-sieu-hieu-qua.jpg','180','attachment-image','{\"width\":1173,\"height\":782,\"url\":\"https://seochung.khothemewp.vn/wp-content/uploads/2019/04/thu-thuat-tu-van-khach-hang-facebook-sieu-hieu-qua.jpg\",\"path\":\"/home/webdemo/domains/seochung.khothemewp.vn/public_html/wp-content/uploads/2019/04/thu-thuat-tu-van-khach-hang-facebook-sieu-hieu-qua.jpg\",\"size\":\"full\",\"id\":180,\"alt\":\"\",\"pixels\":917286,\"type\":\"image/jpeg\"}',NULL,13,NULL,'2024-01-19 01:22:34','2024-03-28 02:33:22',1,NULL,NULL,NULL,NULL,0,NULL,0,'2019-04-02 03:49:18','2019-04-02 03:49:18',0),
(128,NULL,NULL,178,'post','attachment',1,171,NULL,NULL,'huong-dan-toan-tap-ve-cach-lay-backlink-tu-blog-6','inherit',NULL,0,NULL,NULL,NULL,NULL,NULL,0,0,NULL,0,NULL,NULL,NULL,NULL,'https://seochung.khothemewp.vn/wp-content/uploads/2019/04/huong-dan-toan-tap-ve-cach-lay-backlink-tu-blog-6.jpg',NULL,'178','attachment-image',NULL,NULL,'https://seochung.khothemewp.vn/wp-content/uploads/2019/04/huong-dan-toan-tap-ve-cach-lay-backlink-tu-blog-6.jpg','178','attachment-image','{\"width\":1010,\"height\":630,\"url\":\"https://seochung.khothemewp.vn/wp-content/uploads/2019/04/huong-dan-toan-tap-ve-cach-lay-backlink-tu-blog-6.jpg\",\"path\":\"/home/webdemo/domains/seochung.khothemewp.vn/public_html/wp-content/uploads/2019/04/huong-dan-toan-tap-ve-cach-lay-backlink-tu-blog-6.jpg\",\"size\":\"full\",\"id\":178,\"alt\":\"\",\"pixels\":636300,\"type\":\"image/jpeg\"}',NULL,5,NULL,'2024-01-19 01:22:34','2024-03-28 02:33:22',1,NULL,NULL,NULL,NULL,0,NULL,0,'2019-04-02 03:48:11','2019-04-02 03:48:11',0),
(129,NULL,NULL,170,'post','attachment',1,167,NULL,NULL,'kinh-nghiem-ban-hang-hieu-qua-tren-sendo-4','inherit',NULL,0,NULL,NULL,NULL,NULL,NULL,0,0,NULL,0,NULL,NULL,NULL,NULL,'https://seochung.khothemewp.vn/wp-content/uploads/2019/04/kinh-nghiem-ban-hang-hieu-qua-tren-sendo-4.jpg',NULL,'170','attachment-image',NULL,NULL,'https://seochung.khothemewp.vn/wp-content/uploads/2019/04/kinh-nghiem-ban-hang-hieu-qua-tren-sendo-4.jpg','170','attachment-image','{\"width\":1349,\"height\":632,\"url\":\"https://seochung.khothemewp.vn/wp-content/uploads/2019/04/kinh-nghiem-ban-hang-hieu-qua-tren-sendo-4.jpg\",\"path\":\"/home/webdemo/domains/seochung.khothemewp.vn/public_html/wp-content/uploads/2019/04/kinh-nghiem-ban-hang-hieu-qua-tren-sendo-4.jpg\",\"size\":\"full\",\"id\":170,\"alt\":\"\",\"pixels\":852568,\"type\":\"image/jpeg\"}',NULL,5,NULL,'2024-01-19 01:22:34','2024-03-28 02:33:22',1,NULL,NULL,NULL,NULL,0,NULL,0,'2019-04-02 03:47:00','2019-04-02 03:47:00',0),
(130,NULL,NULL,159,'post','attachment',1,158,NULL,NULL,'them-the-visa-vao-tai-khoan-facebook-thanh-cong-99-158','inherit',NULL,0,NULL,NULL,NULL,NULL,NULL,0,0,NULL,0,NULL,NULL,NULL,NULL,'https://seochung.khothemewp.vn/wp-content/uploads/2019/04/them-the-visa-vao-tai-khoan-facebook-thanh-cong-99-158.jpg',NULL,'159','attachment-image',NULL,NULL,'https://seochung.khothemewp.vn/wp-content/uploads/2019/04/them-the-visa-vao-tai-khoan-facebook-thanh-cong-99-158.jpg','159','attachment-image','{\"width\":804,\"height\":581,\"url\":\"https://seochung.khothemewp.vn/wp-content/uploads/2019/04/them-the-visa-vao-tai-khoan-facebook-thanh-cong-99-158.jpg\",\"path\":\"/home/webdemo/domains/seochung.khothemewp.vn/public_html/wp-content/uploads/2019/04/them-the-visa-vao-tai-khoan-facebook-thanh-cong-99-158.jpg\",\"size\":\"full\",\"id\":159,\"alt\":\"\",\"pixels\":467124,\"type\":\"image/jpeg\"}',NULL,5,NULL,'2024-01-19 01:22:34','2024-03-28 02:33:22',1,NULL,NULL,NULL,NULL,0,NULL,0,'2019-04-02 03:43:15','2019-04-02 03:43:15',0),
(131,NULL,NULL,117,'post','attachment',1,116,NULL,NULL,'36249874_1890590144342309_6628092336909844480_o','inherit',NULL,0,NULL,NULL,NULL,NULL,NULL,0,0,NULL,0,NULL,NULL,NULL,NULL,'https://seochung.khothemewp.vn/wp-content/uploads/2019/04/36249874_1890590144342309_6628092336909844480_o.jpg',NULL,'117','attachment-image',NULL,NULL,'https://seochung.khothemewp.vn/wp-content/uploads/2019/04/36249874_1890590144342309_6628092336909844480_o.jpg','117','attachment-image','{\"width\":787,\"height\":720,\"url\":\"https://seochung.khothemewp.vn/wp-content/uploads/2019/04/36249874_1890590144342309_6628092336909844480_o.jpg\",\"path\":\"/home/webdemo/domains/seochung.khothemewp.vn/public_html/wp-content/uploads/2019/04/36249874_1890590144342309_6628092336909844480_o.jpg\",\"size\":\"full\",\"id\":117,\"alt\":\"\",\"pixels\":566640,\"type\":\"image/jpeg\"}',NULL,5,NULL,'2024-01-19 01:22:34','2024-03-28 02:33:22',1,NULL,NULL,NULL,NULL,0,NULL,0,'2019-04-01 00:18:40','2019-04-01 00:18:40',0),
(132,NULL,NULL,110,'post','attachment',1,103,NULL,NULL,'cai-dat-chien-dich-google-shopping-toan-tap-tu-a-z-103-5','inherit',NULL,0,NULL,NULL,NULL,NULL,NULL,0,0,NULL,0,NULL,NULL,NULL,NULL,'https://seochung.khothemewp.vn/wp-content/uploads/2019/04/cai-dat-chien-dich-google-shopping-toan-tap-tu-a-z-103-5.jpg',NULL,'110','attachment-image',NULL,NULL,'https://seochung.khothemewp.vn/wp-content/uploads/2019/04/cai-dat-chien-dich-google-shopping-toan-tap-tu-a-z-103-5.jpg','110','attachment-image','{\"width\":1310,\"height\":655,\"url\":\"https://seochung.khothemewp.vn/wp-content/uploads/2019/04/cai-dat-chien-dich-google-shopping-toan-tap-tu-a-z-103-5.jpg\",\"path\":\"/home/webdemo/domains/seochung.khothemewp.vn/public_html/wp-content/uploads/2019/04/cai-dat-chien-dich-google-shopping-toan-tap-tu-a-z-103-5.jpg\",\"size\":\"full\",\"id\":110,\"alt\":\"\",\"pixels\":858050,\"type\":\"image/jpeg\"}',NULL,NULL,NULL,'2024-02-12 06:05:44','2024-03-28 02:33:22',1,NULL,NULL,NULL,NULL,0,NULL,0,'2019-04-01 00:07:57','2019-04-01 00:07:57',0),
(133,NULL,NULL,111,'post','attachment',1,103,NULL,NULL,'cai-dat-chien-dich-google-shopping-toan-tap-tu-a-z-103-6','inherit',NULL,0,NULL,NULL,NULL,NULL,NULL,0,0,NULL,0,NULL,NULL,NULL,NULL,'https://seochung.khothemewp.vn/wp-content/uploads/2019/04/cai-dat-chien-dich-google-shopping-toan-tap-tu-a-z-103-6.jpg',NULL,'111','attachment-image',NULL,NULL,'https://seochung.khothemewp.vn/wp-content/uploads/2019/04/cai-dat-chien-dich-google-shopping-toan-tap-tu-a-z-103-6.jpg','111','attachment-image','{\"width\":1310,\"height\":655,\"url\":\"https://seochung.khothemewp.vn/wp-content/uploads/2019/04/cai-dat-chien-dich-google-shopping-toan-tap-tu-a-z-103-6.jpg\",\"path\":\"/home/webdemo/domains/seochung.khothemewp.vn/public_html/wp-content/uploads/2019/04/cai-dat-chien-dich-google-shopping-toan-tap-tu-a-z-103-6.jpg\",\"size\":\"full\",\"id\":111,\"alt\":\"\",\"pixels\":858050,\"type\":\"image/jpeg\"}',NULL,NULL,NULL,'2024-02-12 06:05:44','2024-03-28 02:33:22',1,NULL,NULL,NULL,NULL,0,NULL,0,'2019-04-01 00:07:58','2019-04-01 00:07:58',0),
(134,NULL,NULL,112,'post','attachment',1,103,NULL,NULL,'cai-dat-chien-dich-google-shopping-toan-tap-tu-a-z-103-7','inherit',NULL,0,NULL,NULL,NULL,NULL,NULL,0,0,NULL,0,NULL,NULL,NULL,NULL,'https://seochung.khothemewp.vn/wp-content/uploads/2019/04/cai-dat-chien-dich-google-shopping-toan-tap-tu-a-z-103-7.jpg',NULL,'112','attachment-image',NULL,NULL,'https://seochung.khothemewp.vn/wp-content/uploads/2019/04/cai-dat-chien-dich-google-shopping-toan-tap-tu-a-z-103-7.jpg','112','attachment-image','{\"width\":817,\"height\":525,\"url\":\"https://seochung.khothemewp.vn/wp-content/uploads/2019/04/cai-dat-chien-dich-google-shopping-toan-tap-tu-a-z-103-7.jpg\",\"path\":\"/home/webdemo/domains/seochung.khothemewp.vn/public_html/wp-content/uploads/2019/04/cai-dat-chien-dich-google-shopping-toan-tap-tu-a-z-103-7.jpg\",\"size\":\"full\",\"id\":112,\"alt\":\"\",\"pixels\":428925,\"type\":\"image/jpeg\"}',NULL,NULL,NULL,'2024-02-12 06:05:44','2024-03-28 02:33:22',1,NULL,NULL,NULL,NULL,0,NULL,0,'2019-04-01 00:07:59','2019-04-01 00:07:59',0),
(135,NULL,NULL,113,'post','attachment',1,103,NULL,NULL,'cai-dat-chien-dich-google-shopping-toan-tap-tu-a-z-103-8','inherit',NULL,0,NULL,NULL,NULL,NULL,NULL,0,0,NULL,0,NULL,NULL,NULL,NULL,'https://seochung.khothemewp.vn/wp-content/uploads/2019/04/cai-dat-chien-dich-google-shopping-toan-tap-tu-a-z-103-8.jpg',NULL,'113','attachment-image',NULL,NULL,'https://seochung.khothemewp.vn/wp-content/uploads/2019/04/cai-dat-chien-dich-google-shopping-toan-tap-tu-a-z-103-8.jpg','113','attachment-image','{\"width\":765,\"height\":374,\"url\":\"https://seochung.khothemewp.vn/wp-content/uploads/2019/04/cai-dat-chien-dich-google-shopping-toan-tap-tu-a-z-103-8.jpg\",\"path\":\"/home/webdemo/domains/seochung.khothemewp.vn/public_html/wp-content/uploads/2019/04/cai-dat-chien-dich-google-shopping-toan-tap-tu-a-z-103-8.jpg\",\"size\":\"full\",\"id\":113,\"alt\":\"\",\"pixels\":286110,\"type\":\"image/jpeg\"}',NULL,NULL,NULL,'2024-02-12 06:05:44','2024-03-28 02:33:22',1,NULL,NULL,NULL,NULL,0,NULL,0,'2019-04-01 00:08:00','2019-04-01 00:08:00',0),
(136,NULL,NULL,118,'post','attachment',1,116,NULL,NULL,'tong-hop-nhung-loi-facebook-khong-duoc-phe-duyet-trong-nganh-lam-dep-116','inherit',NULL,0,NULL,NULL,NULL,NULL,NULL,0,0,NULL,0,NULL,NULL,NULL,NULL,'https://seochung.khothemewp.vn/wp-content/uploads/2019/04/tong-hop-nhung-loi-facebook-khong-duoc-phe-duyet-trong-nganh-lam-dep-116.jpg',NULL,'118','attachment-image',NULL,NULL,'https://seochung.khothemewp.vn/wp-content/uploads/2019/04/tong-hop-nhung-loi-facebook-khong-duoc-phe-duyet-trong-nganh-lam-dep-116.jpg','118','attachment-image','{\"width\":1062,\"height\":706,\"url\":\"https://seochung.khothemewp.vn/wp-content/uploads/2019/04/tong-hop-nhung-loi-facebook-khong-duoc-phe-duyet-trong-nganh-lam-dep-116.jpg\",\"path\":\"/home/webdemo/domains/seochung.khothemewp.vn/public_html/wp-content/uploads/2019/04/tong-hop-nhung-loi-facebook-khong-duoc-phe-duyet-trong-nganh-lam-dep-116.jpg\",\"size\":\"full\",\"id\":118,\"alt\":\"\",\"pixels\":749772,\"type\":\"image/jpeg\"}',NULL,NULL,NULL,'2024-02-12 06:05:44','2024-03-28 02:33:22',1,NULL,NULL,NULL,NULL,0,NULL,0,'2019-04-01 00:18:45','2019-04-01 00:18:45',0),
(137,NULL,NULL,119,'post','attachment',1,116,NULL,NULL,'tong-hop-nhung-loi-facebook-khong-duoc-phe-duyet-trong-nganh-lam-dep-116-1','inherit',NULL,0,NULL,NULL,NULL,NULL,NULL,0,0,NULL,0,NULL,NULL,NULL,NULL,'https://seochung.khothemewp.vn/wp-content/uploads/2019/04/tong-hop-nhung-loi-facebook-khong-duoc-phe-duyet-trong-nganh-lam-dep-116-1.jpg',NULL,'119','attachment-image',NULL,NULL,'https://seochung.khothemewp.vn/wp-content/uploads/2019/04/tong-hop-nhung-loi-facebook-khong-duoc-phe-duyet-trong-nganh-lam-dep-116-1.jpg','119','attachment-image','{\"width\":1092,\"height\":622,\"url\":\"https://seochung.khothemewp.vn/wp-content/uploads/2019/04/tong-hop-nhung-loi-facebook-khong-duoc-phe-duyet-trong-nganh-lam-dep-116-1.jpg\",\"path\":\"/home/webdemo/domains/seochung.khothemewp.vn/public_html/wp-content/uploads/2019/04/tong-hop-nhung-loi-facebook-khong-duoc-phe-duyet-trong-nganh-lam-dep-116-1.jpg\",\"size\":\"full\",\"id\":119,\"alt\":\"\",\"pixels\":679224,\"type\":\"image/jpeg\"}',NULL,NULL,NULL,'2024-02-12 06:05:44','2024-03-28 02:33:22',1,NULL,NULL,NULL,NULL,0,NULL,0,'2019-04-01 00:18:46','2019-04-01 00:18:46',0),
(138,NULL,NULL,122,'post','attachment',1,121,NULL,NULL,'phuong-phap-cat-giam-50-chi-phi-quang-cao-facebook','inherit',NULL,0,NULL,NULL,NULL,NULL,NULL,0,0,NULL,0,NULL,NULL,NULL,NULL,'https://seochung.khothemewp.vn/wp-content/uploads/2019/04/phuong-phap-cat-giam-50-chi-phi-quang-cao-facebook.jpg',NULL,'122','attachment-image',NULL,NULL,'https://seochung.khothemewp.vn/wp-content/uploads/2019/04/phuong-phap-cat-giam-50-chi-phi-quang-cao-facebook.jpg','122','attachment-image','{\"width\":1280,\"height\":720,\"url\":\"https://seochung.khothemewp.vn/wp-content/uploads/2019/04/phuong-phap-cat-giam-50-chi-phi-quang-cao-facebook.jpg\",\"path\":\"/home/webdemo/domains/seochung.khothemewp.vn/public_html/wp-content/uploads/2019/04/phuong-phap-cat-giam-50-chi-phi-quang-cao-facebook.jpg\",\"size\":\"full\",\"id\":122,\"alt\":\"\",\"pixels\":921600,\"type\":\"image/jpeg\"}',NULL,NULL,NULL,'2024-02-12 06:05:44','2024-03-28 02:33:22',1,NULL,NULL,NULL,NULL,0,NULL,0,'2019-04-01 00:19:26','2019-04-01 00:19:26',0),
(139,NULL,NULL,124,'post','attachment',1,0,NULL,NULL,'BANNER-4','inherit',0,0,0,NULL,NULL,NULL,NULL,0,0,NULL,0,NULL,NULL,NULL,NULL,'https://seochung.khothemewp.vn/wp-content/uploads/2019/04/BANNER-4.png',NULL,'124','attachment-image',NULL,NULL,'https://seochung.khothemewp.vn/wp-content/uploads/2019/04/BANNER-4.png','124','attachment-image','{\"width\":360,\"height\":300,\"url\":\"https://seochung.khothemewp.vn/wp-content/uploads/2019/04/BANNER-4.png\",\"path\":\"/home/webdemo/domains/seochung.khothemewp.vn/public_html/wp-content/uploads/2019/04/BANNER-4.png\",\"size\":\"full\",\"id\":124,\"alt\":\"\",\"pixels\":108000,\"type\":\"image/png\"}',NULL,NULL,NULL,'2024-02-12 06:05:44','2024-03-28 02:33:22',1,NULL,NULL,NULL,NULL,0,NULL,0,'2019-04-01 00:19:54','2019-04-01 00:19:54',0),
(140,NULL,NULL,149,'post','attachment',1,0,NULL,NULL,'logo-denhatdoc.com_','inherit',0,0,0,NULL,NULL,NULL,NULL,0,0,NULL,0,NULL,NULL,NULL,NULL,'https://seochung.khothemewp.vn/wp-content/uploads/2019/04/logo-denhatdoc.com_-1.png',NULL,'149','attachment-image',NULL,NULL,'https://seochung.khothemewp.vn/wp-content/uploads/2019/04/logo-denhatdoc.com_-1.png','149','attachment-image','{\"width\":280,\"height\":80,\"url\":\"https://seochung.khothemewp.vn/wp-content/uploads/2019/04/logo-denhatdoc.com_-1.png\",\"path\":\"/home/webdemo/domains/seochung.khothemewp.vn/public_html/wp-content/uploads/2019/04/logo-denhatdoc.com_-1.png\",\"size\":\"full\",\"id\":149,\"alt\":\"\",\"pixels\":22400,\"type\":\"image/png\"}',NULL,NULL,NULL,'2024-02-12 06:05:44','2024-03-28 02:33:22',1,NULL,NULL,NULL,NULL,0,NULL,0,'2019-04-02 01:59:21','2019-04-02 01:59:21',0),
(141,'http://localhost:8080/san-pham/ethiopia-arabica/','45:219591144f2902a9b2e22cfe2a74008c',160,'post','product',1,0,NULL,NULL,'Ethiopia Arabica','publish',NULL,0,NULL,NULL,NULL,NULL,NULL,0,0,NULL,0,NULL,NULL,NULL,NULL,'http://localhost:8080/wp-content/uploads/2021/11/product-new-05.jpg',NULL,'146','featured-image',NULL,NULL,'http://localhost:8080/wp-content/uploads/2021/11/product-new-05.jpg','146','featured-image','{\"width\":600,\"height\":852,\"url\":\"http:\\/\\/localhost:8080\\/wp-content\\/uploads\\/2021\\/11\\/product-new-05.jpg\",\"path\":\"\\/var\\/www\\/html\\/wp-content\\/uploads\\/2021\\/11\\/product-new-05.jpg\",\"size\":\"full\",\"id\":146,\"alt\":\"\",\"pixels\":511200,\"type\":\"image\\/jpeg\"}',NULL,NULL,NULL,'2024-02-12 06:05:44','2026-12-11 08:58:13',1,NULL,NULL,NULL,NULL,0,NULL,2,'2021-11-01 03:31:31','2021-11-01 03:30:59',0),
(142,NULL,NULL,161,'post','attachment',1,158,NULL,NULL,'them-the-visa-vao-tai-khoan-facebook-thanh-cong-99-158-2','inherit',NULL,0,NULL,NULL,NULL,NULL,NULL,0,0,NULL,0,NULL,NULL,NULL,NULL,'https://seochung.khothemewp.vn/wp-content/uploads/2019/04/them-the-visa-vao-tai-khoan-facebook-thanh-cong-99-158-2.jpg',NULL,'161','attachment-image',NULL,NULL,'https://seochung.khothemewp.vn/wp-content/uploads/2019/04/them-the-visa-vao-tai-khoan-facebook-thanh-cong-99-158-2.jpg','161','attachment-image','{\"width\":1001,\"height\":515,\"url\":\"https://seochung.khothemewp.vn/wp-content/uploads/2019/04/them-the-visa-vao-tai-khoan-facebook-thanh-cong-99-158-2.jpg\",\"path\":\"/home/webdemo/domains/seochung.khothemewp.vn/public_html/wp-content/uploads/2019/04/them-the-visa-vao-tai-khoan-facebook-thanh-cong-99-158-2.jpg\",\"size\":\"full\",\"id\":161,\"alt\":\"\",\"pixels\":515515,\"type\":\"image/jpeg\"}',NULL,NULL,NULL,'2024-02-12 06:05:44','2024-03-28 02:33:22',1,NULL,NULL,NULL,NULL,0,NULL,0,'2019-04-02 03:43:16','2019-04-02 03:43:16',0),
(143,NULL,NULL,162,'post','attachment',1,158,NULL,NULL,'them-the-visa-vao-tai-khoan-facebook-thanh-cong-99-158-3','inherit',NULL,0,NULL,NULL,NULL,NULL,NULL,0,0,NULL,0,NULL,NULL,NULL,NULL,'https://seochung.khothemewp.vn/wp-content/uploads/2019/04/them-the-visa-vao-tai-khoan-facebook-thanh-cong-99-158-3.jpg',NULL,'162','attachment-image',NULL,NULL,'https://seochung.khothemewp.vn/wp-content/uploads/2019/04/them-the-visa-vao-tai-khoan-facebook-thanh-cong-99-158-3.jpg','162','attachment-image','{\"width\":826,\"height\":495,\"url\":\"https://seochung.khothemewp.vn/wp-content/uploads/2019/04/them-the-visa-vao-tai-khoan-facebook-thanh-cong-99-158-3.jpg\",\"path\":\"/home/webdemo/domains/seochung.khothemewp.vn/public_html/wp-content/uploads/2019/04/them-the-visa-vao-tai-khoan-facebook-thanh-cong-99-158-3.jpg\",\"size\":\"full\",\"id\":162,\"alt\":\"\",\"pixels\":408870,\"type\":\"image/jpeg\"}',NULL,NULL,NULL,'2024-02-12 06:05:44','2024-03-28 02:33:22',1,NULL,NULL,NULL,NULL,0,NULL,0,'2019-04-02 03:43:17','2019-04-02 03:43:17',0),
(144,NULL,NULL,163,'post','attachment',1,158,NULL,NULL,'them-the-visa-vao-tai-khoan-facebook-thanh-cong-99-158-4','inherit',NULL,0,NULL,NULL,NULL,NULL,NULL,0,0,NULL,0,NULL,NULL,NULL,NULL,'https://seochung.khothemewp.vn/wp-content/uploads/2019/04/them-the-visa-vao-tai-khoan-facebook-thanh-cong-99-158-4.jpg',NULL,'163','attachment-image',NULL,NULL,'https://seochung.khothemewp.vn/wp-content/uploads/2019/04/them-the-visa-vao-tai-khoan-facebook-thanh-cong-99-158-4.jpg','163','attachment-image','{\"width\":800,\"height\":472,\"url\":\"https://seochung.khothemewp.vn/wp-content/uploads/2019/04/them-the-visa-vao-tai-khoan-facebook-thanh-cong-99-158-4.jpg\",\"path\":\"/home/webdemo/domains/seochung.khothemewp.vn/public_html/wp-content/uploads/2019/04/them-the-visa-vao-tai-khoan-facebook-thanh-cong-99-158-4.jpg\",\"size\":\"full\",\"id\":163,\"alt\":\"\",\"pixels\":377600,\"type\":\"image/jpeg\"}',NULL,NULL,NULL,'2024-02-12 06:05:44','2024-03-28 02:33:22',1,NULL,NULL,NULL,NULL,0,NULL,0,'2019-04-02 03:43:19','2019-04-02 03:43:19',0),
(145,NULL,NULL,164,'post','attachment',1,158,NULL,NULL,'them-the-visa-vao-tai-khoan-facebook-thanh-cong-99-158-5','inherit',NULL,0,NULL,NULL,NULL,NULL,NULL,0,0,NULL,0,NULL,NULL,NULL,NULL,'https://seochung.khothemewp.vn/wp-content/uploads/2019/04/them-the-visa-vao-tai-khoan-facebook-thanh-cong-99-158-5.jpg',NULL,'164','attachment-image',NULL,NULL,'https://seochung.khothemewp.vn/wp-content/uploads/2019/04/them-the-visa-vao-tai-khoan-facebook-thanh-cong-99-158-5.jpg','164','attachment-image','{\"width\":532,\"height\":325,\"url\":\"https://seochung.khothemewp.vn/wp-content/uploads/2019/04/them-the-visa-vao-tai-khoan-facebook-thanh-cong-99-158-5.jpg\",\"path\":\"/home/webdemo/domains/seochung.khothemewp.vn/public_html/wp-content/uploads/2019/04/them-the-visa-vao-tai-khoan-facebook-thanh-cong-99-158-5.jpg\",\"size\":\"full\",\"id\":164,\"alt\":\"\",\"pixels\":172900,\"type\":\"image/jpeg\"}',NULL,NULL,NULL,'2024-02-12 06:05:44','2024-03-28 02:33:22',1,NULL,NULL,NULL,NULL,0,NULL,0,'2019-04-02 03:43:20','2019-04-02 03:43:20',0),
(146,NULL,NULL,165,'post','attachment',1,158,NULL,NULL,'them-the-visa-vao-tai-khoan-facebook-thanh-cong-99-158-6','inherit',NULL,0,NULL,NULL,NULL,NULL,NULL,0,0,NULL,0,NULL,NULL,NULL,NULL,'https://seochung.khothemewp.vn/wp-content/uploads/2019/04/them-the-visa-vao-tai-khoan-facebook-thanh-cong-99-158-6.jpg',NULL,'165','attachment-image',NULL,NULL,'https://seochung.khothemewp.vn/wp-content/uploads/2019/04/them-the-visa-vao-tai-khoan-facebook-thanh-cong-99-158-6.jpg','165','attachment-image','{\"width\":1361,\"height\":408,\"url\":\"https://seochung.khothemewp.vn/wp-content/uploads/2019/04/them-the-visa-vao-tai-khoan-facebook-thanh-cong-99-158-6.jpg\",\"path\":\"/home/webdemo/domains/seochung.khothemewp.vn/public_html/wp-content/uploads/2019/04/them-the-visa-vao-tai-khoan-facebook-thanh-cong-99-158-6.jpg\",\"size\":\"full\",\"id\":165,\"alt\":\"\",\"pixels\":555288,\"type\":\"image/jpeg\"}',NULL,NULL,NULL,'2024-02-12 06:05:44','2024-03-28 02:33:22',1,NULL,NULL,NULL,NULL,0,NULL,0,'2019-04-02 03:43:20','2019-04-02 03:43:20',0),
(147,NULL,NULL,168,'post','attachment',1,167,NULL,NULL,'tong-hop-kinh-nghiem-ban-hang-tren-sendo-167','inherit',NULL,0,NULL,NULL,NULL,NULL,NULL,0,0,NULL,0,NULL,NULL,NULL,NULL,'https://seochung.khothemewp.vn/wp-content/uploads/2019/04/tong-hop-kinh-nghiem-ban-hang-tren-sendo-167.jpg',NULL,'168','attachment-image',NULL,NULL,'https://seochung.khothemewp.vn/wp-content/uploads/2019/04/tong-hop-kinh-nghiem-ban-hang-tren-sendo-167.jpg','168','attachment-image','{\"width\":839,\"height\":465,\"url\":\"https://seochung.khothemewp.vn/wp-content/uploads/2019/04/tong-hop-kinh-nghiem-ban-hang-tren-sendo-167.jpg\",\"path\":\"/home/webdemo/domains/seochung.khothemewp.vn/public_html/wp-content/uploads/2019/04/tong-hop-kinh-nghiem-ban-hang-tren-sendo-167.jpg\",\"size\":\"full\",\"id\":168,\"alt\":\"\",\"pixels\":390135,\"type\":\"image/jpeg\"}',NULL,NULL,NULL,'2024-02-12 09:21:50','2024-03-28 02:33:22',1,NULL,NULL,NULL,NULL,0,NULL,0,'2019-04-02 03:46:33','2019-04-02 03:46:33',0),
(148,NULL,NULL,172,'post','attachment',1,171,NULL,NULL,'luu-ban-nhap-tu-dong-171','inherit',NULL,0,NULL,NULL,NULL,NULL,NULL,0,0,NULL,0,NULL,NULL,NULL,NULL,'https://seochung.khothemewp.vn/wp-content/uploads/2019/04/luu-ban-nhap-tu-dong-171.jpg',NULL,'172','attachment-image',NULL,NULL,'https://seochung.khothemewp.vn/wp-content/uploads/2019/04/luu-ban-nhap-tu-dong-171.jpg','172','attachment-image','{\"width\":814,\"height\":598,\"url\":\"https://seochung.khothemewp.vn/wp-content/uploads/2019/04/luu-ban-nhap-tu-dong-171.jpg\",\"path\":\"/home/webdemo/domains/seochung.khothemewp.vn/public_html/wp-content/uploads/2019/04/luu-ban-nhap-tu-dong-171.jpg\",\"size\":\"full\",\"id\":172,\"alt\":\"\",\"pixels\":486772,\"type\":\"image/jpeg\"}',NULL,NULL,NULL,'2024-02-12 09:21:50','2024-03-28 02:33:22',1,NULL,NULL,NULL,NULL,0,NULL,0,'2019-04-02 03:47:58','2019-04-02 03:47:58',0),
(149,NULL,NULL,173,'post','attachment',1,171,NULL,NULL,'luu-ban-nhap-tu-dong-171-1','inherit',NULL,0,NULL,NULL,NULL,NULL,NULL,0,0,NULL,0,NULL,NULL,NULL,NULL,'https://seochung.khothemewp.vn/wp-content/uploads/2019/04/luu-ban-nhap-tu-dong-171-1.jpg',NULL,'173','attachment-image',NULL,NULL,'https://seochung.khothemewp.vn/wp-content/uploads/2019/04/luu-ban-nhap-tu-dong-171-1.jpg','173','attachment-image','{\"width\":200,\"height\":162,\"url\":\"https://seochung.khothemewp.vn/wp-content/uploads/2019/04/luu-ban-nhap-tu-dong-171-1.jpg\",\"path\":\"/home/webdemo/domains/seochung.khothemewp.vn/public_html/wp-content/uploads/2019/04/luu-ban-nhap-tu-dong-171-1.jpg\",\"size\":\"full\",\"id\":173,\"alt\":\"\",\"pixels\":32400,\"type\":\"image/jpeg\"}',NULL,NULL,NULL,'2024-02-12 09:21:50','2024-03-28 02:33:22',1,NULL,NULL,NULL,NULL,0,NULL,0,'2019-04-02 03:47:59','2019-04-02 03:47:59',0),
(150,NULL,NULL,174,'post','attachment',1,171,NULL,NULL,'luu-ban-nhap-tu-dong-171-2','inherit',NULL,0,NULL,NULL,NULL,NULL,NULL,0,0,NULL,0,NULL,NULL,NULL,NULL,'https://seochung.khothemewp.vn/wp-content/uploads/2019/04/luu-ban-nhap-tu-dong-171-2.jpg',NULL,'174','attachment-image',NULL,NULL,'https://seochung.khothemewp.vn/wp-content/uploads/2019/04/luu-ban-nhap-tu-dong-171-2.jpg','174','attachment-image','{\"width\":1366,\"height\":559,\"url\":\"https://seochung.khothemewp.vn/wp-content/uploads/2019/04/luu-ban-nhap-tu-dong-171-2.jpg\",\"path\":\"/home/webdemo/domains/seochung.khothemewp.vn/public_html/wp-content/uploads/2019/04/luu-ban-nhap-tu-dong-171-2.jpg\",\"size\":\"full\",\"id\":174,\"alt\":\"\",\"pixels\":763594,\"type\":\"image/jpeg\"}',NULL,NULL,NULL,'2024-02-12 09:21:50','2024-03-28 02:33:22',1,NULL,NULL,NULL,NULL,0,NULL,0,'2019-04-02 03:47:59','2019-04-02 03:47:59',0),
(151,NULL,NULL,175,'post','attachment',1,171,NULL,NULL,'luu-ban-nhap-tu-dong-171-3','inherit',NULL,0,NULL,NULL,NULL,NULL,NULL,0,0,NULL,0,NULL,NULL,NULL,NULL,'https://seochung.khothemewp.vn/wp-content/uploads/2019/04/luu-ban-nhap-tu-dong-171-3.jpg',NULL,'175','attachment-image',NULL,NULL,'https://seochung.khothemewp.vn/wp-content/uploads/2019/04/luu-ban-nhap-tu-dong-171-3.jpg','175','attachment-image','{\"width\":731,\"height\":237,\"url\":\"https://seochung.khothemewp.vn/wp-content/uploads/2019/04/luu-ban-nhap-tu-dong-171-3.jpg\",\"path\":\"/home/webdemo/domains/seochung.khothemewp.vn/public_html/wp-content/uploads/2019/04/luu-ban-nhap-tu-dong-171-3.jpg\",\"size\":\"full\",\"id\":175,\"alt\":\"\",\"pixels\":173247,\"type\":\"image/jpeg\"}',NULL,NULL,NULL,'2024-02-12 09:21:50','2024-03-28 02:33:22',1,NULL,NULL,NULL,NULL,0,NULL,0,'2019-04-02 03:48:00','2019-04-02 03:48:00',0),
(152,NULL,NULL,176,'post','attachment',1,171,NULL,NULL,'luu-ban-nhap-tu-dong-171-4','inherit',NULL,0,NULL,NULL,NULL,NULL,NULL,0,0,NULL,0,NULL,NULL,NULL,NULL,'https://seochung.khothemewp.vn/wp-content/uploads/2019/04/luu-ban-nhap-tu-dong-171-4.jpg',NULL,'176','attachment-image',NULL,NULL,'https://seochung.khothemewp.vn/wp-content/uploads/2019/04/luu-ban-nhap-tu-dong-171-4.jpg','176','attachment-image','{\"width\":330,\"height\":111,\"url\":\"https://seochung.khothemewp.vn/wp-content/uploads/2019/04/luu-ban-nhap-tu-dong-171-4.jpg\",\"path\":\"/home/webdemo/domains/seochung.khothemewp.vn/public_html/wp-content/uploads/2019/04/luu-ban-nhap-tu-dong-171-4.jpg\",\"size\":\"full\",\"id\":176,\"alt\":\"\",\"pixels\":36630,\"type\":\"image/jpeg\"}',NULL,NULL,NULL,'2024-02-12 09:21:50','2024-03-28 02:33:22',1,NULL,NULL,NULL,NULL,0,NULL,0,'2019-04-02 03:48:01','2019-04-02 03:48:01',0),
(153,NULL,NULL,181,'post','attachment',1,179,NULL,NULL,'thu-thuat-tu-van-khach-hang-facebook-sieu-hieu-qua-179','inherit',NULL,0,NULL,NULL,NULL,NULL,NULL,0,0,NULL,0,NULL,NULL,NULL,NULL,'https://seochung.khothemewp.vn/wp-content/uploads/2019/04/thu-thuat-tu-van-khach-hang-facebook-sieu-hieu-qua-179.jpg',NULL,'181','attachment-image',NULL,NULL,'https://seochung.khothemewp.vn/wp-content/uploads/2019/04/thu-thuat-tu-van-khach-hang-facebook-sieu-hieu-qua-179.jpg','181','attachment-image','{\"width\":1024,\"height\":678,\"url\":\"https://seochung.khothemewp.vn/wp-content/uploads/2019/04/thu-thuat-tu-van-khach-hang-facebook-sieu-hieu-qua-179.jpg\",\"path\":\"/home/webdemo/domains/seochung.khothemewp.vn/public_html/wp-content/uploads/2019/04/thu-thuat-tu-van-khach-hang-facebook-sieu-hieu-qua-179.jpg\",\"size\":\"full\",\"id\":181,\"alt\":\"\",\"pixels\":694272,\"type\":\"image/jpeg\"}',NULL,NULL,NULL,'2024-02-12 09:21:50','2024-03-28 02:33:22',1,NULL,NULL,NULL,NULL,0,NULL,0,'2019-04-02 03:49:23','2019-04-02 03:49:23',0),
(154,NULL,NULL,188,'post','attachment',1,186,NULL,NULL,'huong-dan-tao-va-toi-uu-quang-cao-tren-instagram-186','inherit',NULL,0,NULL,NULL,NULL,NULL,NULL,0,0,NULL,0,NULL,NULL,NULL,NULL,'https://seochung.khothemewp.vn/wp-content/uploads/2019/04/huong-dan-tao-va-toi-uu-quang-cao-tren-instagram-186.jpg',NULL,'188','attachment-image',NULL,NULL,'https://seochung.khothemewp.vn/wp-content/uploads/2019/04/huong-dan-tao-va-toi-uu-quang-cao-tren-instagram-186.jpg','188','attachment-image','{\"width\":1024,\"height\":436,\"url\":\"https://seochung.khothemewp.vn/wp-content/uploads/2019/04/huong-dan-tao-va-toi-uu-quang-cao-tren-instagram-186.jpg\",\"path\":\"/home/webdemo/domains/seochung.khothemewp.vn/public_html/wp-content/uploads/2019/04/huong-dan-tao-va-toi-uu-quang-cao-tren-instagram-186.jpg\",\"size\":\"full\",\"id\":188,\"alt\":\"\",\"pixels\":446464,\"type\":\"image/jpeg\"}',NULL,NULL,NULL,'2024-02-12 09:21:50','2024-03-28 02:33:22',1,NULL,NULL,NULL,NULL,0,NULL,0,'2019-04-02 03:52:34','2019-04-02 03:52:34',0),
(155,NULL,NULL,189,'post','attachment',1,186,NULL,NULL,'huong-dan-tao-va-toi-uu-quang-cao-tren-instagram-186-1','inherit',NULL,0,NULL,NULL,NULL,NULL,NULL,0,0,NULL,0,NULL,NULL,NULL,NULL,'https://seochung.khothemewp.vn/wp-content/uploads/2019/04/huong-dan-tao-va-toi-uu-quang-cao-tren-instagram-186-1.jpg',NULL,'189','attachment-image',NULL,NULL,'https://seochung.khothemewp.vn/wp-content/uploads/2019/04/huong-dan-tao-va-toi-uu-quang-cao-tren-instagram-186-1.jpg','189','attachment-image','{\"width\":516,\"height\":278,\"url\":\"https://seochung.khothemewp.vn/wp-content/uploads/2019/04/huong-dan-tao-va-toi-uu-quang-cao-tren-instagram-186-1.jpg\",\"path\":\"/home/webdemo/domains/seochung.khothemewp.vn/public_html/wp-content/uploads/2019/04/huong-dan-tao-va-toi-uu-quang-cao-tren-instagram-186-1.jpg\",\"size\":\"full\",\"id\":189,\"alt\":\"\",\"pixels\":143448,\"type\":\"image/jpeg\"}',NULL,NULL,NULL,'2024-02-12 09:21:50','2024-03-28 02:33:22',1,NULL,NULL,NULL,NULL,0,NULL,0,'2019-04-02 03:52:34','2019-04-02 03:52:34',0),
(156,NULL,NULL,190,'post','attachment',1,186,NULL,NULL,'huong-dan-tao-va-toi-uu-quang-cao-tren-instagram-186-2','inherit',NULL,0,NULL,NULL,NULL,NULL,NULL,0,0,NULL,0,NULL,NULL,NULL,NULL,'https://seochung.khothemewp.vn/wp-content/uploads/2019/04/huong-dan-tao-va-toi-uu-quang-cao-tren-instagram-186-2.jpg',NULL,'190','attachment-image',NULL,NULL,'https://seochung.khothemewp.vn/wp-content/uploads/2019/04/huong-dan-tao-va-toi-uu-quang-cao-tren-instagram-186-2.jpg','190','attachment-image','{\"width\":865,\"height\":239,\"url\":\"https://seochung.khothemewp.vn/wp-content/uploads/2019/04/huong-dan-tao-va-toi-uu-quang-cao-tren-instagram-186-2.jpg\",\"path\":\"/home/webdemo/domains/seochung.khothemewp.vn/public_html/wp-content/uploads/2019/04/huong-dan-tao-va-toi-uu-quang-cao-tren-instagram-186-2.jpg\",\"size\":\"full\",\"id\":190,\"alt\":\"\",\"pixels\":206735,\"type\":\"image/jpeg\"}',NULL,NULL,NULL,'2024-02-12 09:21:50','2024-03-28 02:33:22',1,NULL,NULL,NULL,NULL,0,NULL,0,'2019-04-02 03:52:35','2019-04-02 03:52:35',0),
(157,NULL,NULL,191,'post','attachment',1,186,NULL,NULL,'huong-dan-tao-va-toi-uu-quang-cao-tren-instagram-186-3','inherit',NULL,0,NULL,NULL,NULL,NULL,NULL,0,0,NULL,0,NULL,NULL,NULL,NULL,'https://seochung.khothemewp.vn/wp-content/uploads/2019/04/huong-dan-tao-va-toi-uu-quang-cao-tren-instagram-186-3.jpg',NULL,'191','attachment-image',NULL,NULL,'https://seochung.khothemewp.vn/wp-content/uploads/2019/04/huong-dan-tao-va-toi-uu-quang-cao-tren-instagram-186-3.jpg','191','attachment-image','{\"width\":975,\"height\":619,\"url\":\"https://seochung.khothemewp.vn/wp-content/uploads/2019/04/huong-dan-tao-va-toi-uu-quang-cao-tren-instagram-186-3.jpg\",\"path\":\"/home/webdemo/domains/seochung.khothemewp.vn/public_html/wp-content/uploads/2019/04/huong-dan-tao-va-toi-uu-quang-cao-tren-instagram-186-3.jpg\",\"size\":\"full\",\"id\":191,\"alt\":\"\",\"pixels\":603525,\"type\":\"image/jpeg\"}',NULL,NULL,NULL,'2024-02-12 09:21:50','2024-03-28 02:33:22',1,NULL,NULL,NULL,NULL,0,NULL,0,'2019-04-02 03:52:36','2019-04-02 03:52:36',0),
(158,NULL,NULL,192,'post','attachment',1,186,NULL,NULL,'huong-dan-tao-va-toi-uu-quang-cao-tren-instagram-186-4','inherit',NULL,0,NULL,NULL,NULL,NULL,NULL,0,0,NULL,0,NULL,NULL,NULL,NULL,'https://seochung.khothemewp.vn/wp-content/uploads/2019/04/huong-dan-tao-va-toi-uu-quang-cao-tren-instagram-186-4.jpg',NULL,'192','attachment-image',NULL,NULL,'https://seochung.khothemewp.vn/wp-content/uploads/2019/04/huong-dan-tao-va-toi-uu-quang-cao-tren-instagram-186-4.jpg','192','attachment-image','{\"width\":660,\"height\":542,\"url\":\"https://seochung.khothemewp.vn/wp-content/uploads/2019/04/huong-dan-tao-va-toi-uu-quang-cao-tren-instagram-186-4.jpg\",\"path\":\"/home/webdemo/domains/seochung.khothemewp.vn/public_html/wp-content/uploads/2019/04/huong-dan-tao-va-toi-uu-quang-cao-tren-instagram-186-4.jpg\",\"size\":\"full\",\"id\":192,\"alt\":\"\",\"pixels\":357720,\"type\":\"image/jpeg\"}',NULL,NULL,NULL,'2024-02-12 09:21:50','2024-03-28 02:33:22',1,NULL,NULL,NULL,NULL,0,NULL,0,'2019-04-02 03:52:37','2019-04-02 03:52:37',0),
(159,NULL,NULL,193,'post','attachment',1,186,NULL,NULL,'huong-dan-tao-va-toi-uu-quang-cao-tren-instagram-186-5','inherit',NULL,0,NULL,NULL,NULL,NULL,NULL,0,0,NULL,0,NULL,NULL,NULL,NULL,'https://seochung.khothemewp.vn/wp-content/uploads/2019/04/huong-dan-tao-va-toi-uu-quang-cao-tren-instagram-186-5.jpg',NULL,'193','attachment-image',NULL,NULL,'https://seochung.khothemewp.vn/wp-content/uploads/2019/04/huong-dan-tao-va-toi-uu-quang-cao-tren-instagram-186-5.jpg','193','attachment-image','{\"width\":660,\"height\":250,\"url\":\"https://seochung.khothemewp.vn/wp-content/uploads/2019/04/huong-dan-tao-va-toi-uu-quang-cao-tren-instagram-186-5.jpg\",\"path\":\"/home/webdemo/domains/seochung.khothemewp.vn/public_html/wp-content/uploads/2019/04/huong-dan-tao-va-toi-uu-quang-cao-tren-instagram-186-5.jpg\",\"size\":\"full\",\"id\":193,\"alt\":\"\",\"pixels\":165000,\"type\":\"image/jpeg\"}',NULL,NULL,NULL,'2024-02-12 09:21:50','2024-03-28 02:33:22',1,NULL,NULL,NULL,NULL,0,NULL,0,'2019-04-02 03:52:37','2019-04-02 03:52:37',0),
(160,NULL,NULL,194,'post','attachment',1,186,NULL,NULL,'huong-dan-tao-va-toi-uu-quang-cao-tren-instagram-186-6','inherit',NULL,0,NULL,NULL,NULL,NULL,NULL,0,0,NULL,0,NULL,NULL,NULL,NULL,'https://seochung.khothemewp.vn/wp-content/uploads/2019/04/huong-dan-tao-va-toi-uu-quang-cao-tren-instagram-186-6.jpg',NULL,'194','attachment-image',NULL,NULL,'https://seochung.khothemewp.vn/wp-content/uploads/2019/04/huong-dan-tao-va-toi-uu-quang-cao-tren-instagram-186-6.jpg','194','attachment-image','{\"width\":921,\"height\":467,\"url\":\"https://seochung.khothemewp.vn/wp-content/uploads/2019/04/huong-dan-tao-va-toi-uu-quang-cao-tren-instagram-186-6.jpg\",\"path\":\"/home/webdemo/domains/seochung.khothemewp.vn/public_html/wp-content/uploads/2019/04/huong-dan-tao-va-toi-uu-quang-cao-tren-instagram-186-6.jpg\",\"size\":\"full\",\"id\":194,\"alt\":\"\",\"pixels\":430107,\"type\":\"image/jpeg\"}',NULL,NULL,NULL,'2024-02-12 09:21:50','2024-03-28 02:33:22',1,NULL,NULL,NULL,NULL,0,NULL,0,'2019-04-02 03:52:38','2019-04-02 03:52:38',0),
(161,NULL,NULL,195,'post','attachment',1,186,NULL,NULL,'huong-dan-tao-va-toi-uu-quang-cao-tren-instagram-186-7','inherit',NULL,0,NULL,NULL,NULL,NULL,NULL,0,0,NULL,0,NULL,NULL,NULL,NULL,'https://seochung.khothemewp.vn/wp-content/uploads/2019/04/huong-dan-tao-va-toi-uu-quang-cao-tren-instagram-186-7.jpg',NULL,'195','attachment-image',NULL,NULL,'https://seochung.khothemewp.vn/wp-content/uploads/2019/04/huong-dan-tao-va-toi-uu-quang-cao-tren-instagram-186-7.jpg','195','attachment-image','{\"width\":486,\"height\":327,\"url\":\"https://seochung.khothemewp.vn/wp-content/uploads/2019/04/huong-dan-tao-va-toi-uu-quang-cao-tren-instagram-186-7.jpg\",\"path\":\"/home/webdemo/domains/seochung.khothemewp.vn/public_html/wp-content/uploads/2019/04/huong-dan-tao-va-toi-uu-quang-cao-tren-instagram-186-7.jpg\",\"size\":\"full\",\"id\":195,\"alt\":\"\",\"pixels\":158922,\"type\":\"image/jpeg\"}',NULL,NULL,NULL,'2024-02-12 09:21:50','2024-03-28 02:33:22',1,NULL,NULL,NULL,NULL,0,NULL,0,'2019-04-02 03:52:38','2019-04-02 03:52:38',0),
(162,NULL,NULL,196,'post','attachment',1,186,NULL,NULL,'huong-dan-tao-va-toi-uu-quang-cao-tren-instagram-186-8','inherit',NULL,0,NULL,NULL,NULL,NULL,NULL,0,0,NULL,0,NULL,NULL,NULL,NULL,'https://seochung.khothemewp.vn/wp-content/uploads/2019/04/huong-dan-tao-va-toi-uu-quang-cao-tren-instagram-186-8.jpg',NULL,'196','attachment-image',NULL,NULL,'https://seochung.khothemewp.vn/wp-content/uploads/2019/04/huong-dan-tao-va-toi-uu-quang-cao-tren-instagram-186-8.jpg','196','attachment-image','{\"width\":484,\"height\":430,\"url\":\"https://seochung.khothemewp.vn/wp-content/uploads/2019/04/huong-dan-tao-va-toi-uu-quang-cao-tren-instagram-186-8.jpg\",\"path\":\"/home/webdemo/domains/seochung.khothemewp.vn/public_html/wp-content/uploads/2019/04/huong-dan-tao-va-toi-uu-quang-cao-tren-instagram-186-8.jpg\",\"size\":\"full\",\"id\":196,\"alt\":\"\",\"pixels\":208120,\"type\":\"image/jpeg\"}',NULL,NULL,NULL,'2024-02-27 01:38:11','2024-03-28 02:33:22',1,NULL,NULL,NULL,NULL,0,NULL,0,'2019-04-02 03:52:39','2019-04-02 03:52:39',0),
(163,NULL,NULL,197,'post','attachment',1,186,NULL,NULL,'huong-dan-tao-va-toi-uu-quang-cao-tren-instagram-186-9','inherit',NULL,0,NULL,NULL,NULL,NULL,NULL,0,0,NULL,0,NULL,NULL,NULL,NULL,'https://seochung.khothemewp.vn/wp-content/uploads/2019/04/huong-dan-tao-va-toi-uu-quang-cao-tren-instagram-186-9.jpg',NULL,'197','attachment-image',NULL,NULL,'https://seochung.khothemewp.vn/wp-content/uploads/2019/04/huong-dan-tao-va-toi-uu-quang-cao-tren-instagram-186-9.jpg','197','attachment-image','{\"width\":552,\"height\":178,\"url\":\"https://seochung.khothemewp.vn/wp-content/uploads/2019/04/huong-dan-tao-va-toi-uu-quang-cao-tren-instagram-186-9.jpg\",\"path\":\"/home/webdemo/domains/seochung.khothemewp.vn/public_html/wp-content/uploads/2019/04/huong-dan-tao-va-toi-uu-quang-cao-tren-instagram-186-9.jpg\",\"size\":\"full\",\"id\":197,\"alt\":\"\",\"pixels\":98256,\"type\":\"image/jpeg\"}',NULL,NULL,NULL,'2024-02-27 01:38:11','2024-03-28 02:33:22',1,NULL,NULL,NULL,NULL,0,NULL,0,'2019-04-02 03:52:39','2019-04-02 03:52:39',0),
(164,NULL,NULL,198,'post','attachment',1,186,NULL,NULL,'huong-dan-tao-va-toi-uu-quang-cao-tren-instagram-186-10','inherit',NULL,0,NULL,NULL,NULL,NULL,NULL,0,0,NULL,0,NULL,NULL,NULL,NULL,'https://seochung.khothemewp.vn/wp-content/uploads/2019/04/huong-dan-tao-va-toi-uu-quang-cao-tren-instagram-186-10.jpg',NULL,'198','attachment-image',NULL,NULL,'https://seochung.khothemewp.vn/wp-content/uploads/2019/04/huong-dan-tao-va-toi-uu-quang-cao-tren-instagram-186-10.jpg','198','attachment-image','{\"width\":884,\"height\":699,\"url\":\"https://seochung.khothemewp.vn/wp-content/uploads/2019/04/huong-dan-tao-va-toi-uu-quang-cao-tren-instagram-186-10.jpg\",\"path\":\"/home/webdemo/domains/seochung.khothemewp.vn/public_html/wp-content/uploads/2019/04/huong-dan-tao-va-toi-uu-quang-cao-tren-instagram-186-10.jpg\",\"size\":\"full\",\"id\":198,\"alt\":\"\",\"pixels\":617916,\"type\":\"image/jpeg\"}',NULL,NULL,NULL,'2024-02-27 01:38:11','2024-03-28 02:33:22',1,NULL,NULL,NULL,NULL,0,NULL,0,'2019-04-02 03:52:41','2019-04-02 03:52:41',0),
(165,NULL,NULL,199,'post','attachment',1,186,NULL,NULL,'huong-dan-tao-va-toi-uu-quang-cao-tren-instagram-186-11','inherit',NULL,0,NULL,NULL,NULL,NULL,NULL,0,0,NULL,0,NULL,NULL,NULL,NULL,'https://seochung.khothemewp.vn/wp-content/uploads/2019/04/huong-dan-tao-va-toi-uu-quang-cao-tren-instagram-186-11.jpg',NULL,'199','attachment-image',NULL,NULL,'https://seochung.khothemewp.vn/wp-content/uploads/2019/04/huong-dan-tao-va-toi-uu-quang-cao-tren-instagram-186-11.jpg','199','attachment-image','{\"width\":485,\"height\":238,\"url\":\"https://seochung.khothemewp.vn/wp-content/uploads/2019/04/huong-dan-tao-va-toi-uu-quang-cao-tren-instagram-186-11.jpg\",\"path\":\"/home/webdemo/domains/seochung.khothemewp.vn/public_html/wp-content/uploads/2019/04/huong-dan-tao-va-toi-uu-quang-cao-tren-instagram-186-11.jpg\",\"size\":\"full\",\"id\":199,\"alt\":\"\",\"pixels\":115430,\"type\":\"image/jpeg\"}',NULL,NULL,NULL,'2024-02-27 01:38:11','2024-03-28 02:33:22',1,NULL,NULL,NULL,NULL,0,NULL,0,'2019-04-02 03:52:41','2019-04-02 03:52:41',0),
(166,NULL,NULL,203,'post','attachment',1,201,NULL,NULL,'chien-luoc-seo-khong-backlink-va-lien-ket-noi-bo-201','inherit',NULL,0,NULL,NULL,NULL,NULL,NULL,0,0,NULL,0,NULL,NULL,NULL,NULL,'https://seochung.khothemewp.vn/wp-content/uploads/2019/04/chien-luoc-seo-khong-backlink-va-lien-ket-noi-bo-201.jpg',NULL,'203','attachment-image',NULL,NULL,'https://seochung.khothemewp.vn/wp-content/uploads/2019/04/chien-luoc-seo-khong-backlink-va-lien-ket-noi-bo-201.jpg','203','attachment-image','{\"width\":720,\"height\":804,\"url\":\"https://seochung.khothemewp.vn/wp-content/uploads/2019/04/chien-luoc-seo-khong-backlink-va-lien-ket-noi-bo-201.jpg\",\"path\":\"/home/webdemo/domains/seochung.khothemewp.vn/public_html/wp-content/uploads/2019/04/chien-luoc-seo-khong-backlink-va-lien-ket-noi-bo-201.jpg\",\"size\":\"full\",\"id\":203,\"alt\":\"\",\"pixels\":578880,\"type\":\"image/jpeg\"}',NULL,NULL,NULL,'2024-02-27 01:38:11','2024-03-28 02:33:22',1,NULL,NULL,NULL,NULL,0,NULL,0,'2019-04-02 03:53:32','2019-04-02 03:53:32',0),
(167,NULL,NULL,234,'post','attachment',1,0,NULL,NULL,'z4849491023523_6f4096313687e086b9107912b531c459','inherit',0,0,0,NULL,NULL,NULL,NULL,0,0,NULL,0,NULL,NULL,NULL,NULL,'https://seochung.khothemewp.vn/wp-content/uploads/2023/11/z4849491023523_6f4096313687e086b9107912b531c459.png',NULL,'234','attachment-image',NULL,NULL,'https://seochung.khothemewp.vn/wp-content/uploads/2023/11/z4849491023523_6f4096313687e086b9107912b531c459.png','234','attachment-image','{\"width\":1167,\"height\":334,\"filesize\":137585,\"url\":\"https://seochung.khothemewp.vn/wp-content/uploads/2023/11/z4849491023523_6f4096313687e086b9107912b531c459.png\",\"path\":\"/home/webdemo/domains/seochung.khothemewp.vn/public_html/wp-content/uploads/2023/11/z4849491023523_6f4096313687e086b9107912b531c459.png\",\"size\":\"full\",\"id\":234,\"alt\":\"\",\"pixels\":389778,\"type\":\"image/png\"}',NULL,NULL,NULL,'2024-02-27 01:38:12','2024-03-28 02:33:22',1,NULL,NULL,NULL,NULL,0,NULL,0,'2023-11-05 00:25:46','2023-11-05 00:25:46',0),
(168,NULL,NULL,236,'post','attachment',1,0,NULL,NULL,'z4849491023523_6f4096313687e086b9107912b531c459','inherit',0,0,0,NULL,NULL,NULL,NULL,0,0,NULL,0,NULL,NULL,NULL,NULL,'https://seochung.khothemewp.vn/wp-content/uploads/2023/11/z4849491023523_6f4096313687e086b9107912b531c459-1.png',NULL,'236','attachment-image',NULL,NULL,'https://seochung.khothemewp.vn/wp-content/uploads/2023/11/z4849491023523_6f4096313687e086b9107912b531c459-1.png','236','attachment-image','{\"width\":1167,\"height\":334,\"filesize\":122986,\"url\":\"https://seochung.khothemewp.vn/wp-content/uploads/2023/11/z4849491023523_6f4096313687e086b9107912b531c459-1.png\",\"path\":\"/home/webdemo/domains/seochung.khothemewp.vn/public_html/wp-content/uploads/2023/11/z4849491023523_6f4096313687e086b9107912b531c459-1.png\",\"size\":\"full\",\"id\":236,\"alt\":\"\",\"pixels\":389778,\"type\":\"image/png\"}',NULL,NULL,NULL,'2024-02-27 01:38:12','2024-03-28 02:33:22',1,NULL,NULL,NULL,NULL,0,NULL,0,'2023-11-05 00:27:08','2023-11-05 00:27:08',0),
(169,NULL,NULL,238,'post','attachment',1,0,NULL,NULL,'logo-denhatdoc.com_-1','inherit',0,0,0,NULL,NULL,NULL,NULL,0,0,NULL,0,NULL,NULL,NULL,NULL,'https://seochung.khothemewp.vn/wp-content/uploads/2023/11/logo-denhatdoc.com_-1.png',NULL,'238','attachment-image',NULL,NULL,'https://seochung.khothemewp.vn/wp-content/uploads/2023/11/logo-denhatdoc.com_-1.png','238','attachment-image','{\"width\":1167,\"height\":334,\"filesize\":120446,\"url\":\"https://seochung.khothemewp.vn/wp-content/uploads/2023/11/logo-denhatdoc.com_-1.png\",\"path\":\"/home/webdemo/domains/seochung.khothemewp.vn/public_html/wp-content/uploads/2023/11/logo-denhatdoc.com_-1.png\",\"size\":\"full\",\"id\":238,\"alt\":\"\",\"pixels\":389778,\"type\":\"image/png\"}',NULL,NULL,NULL,'2024-02-27 01:38:12','2024-03-28 02:33:22',1,NULL,NULL,NULL,NULL,0,NULL,0,'2023-11-05 00:38:54','2023-11-05 00:38:54',0),
(170,NULL,NULL,248,'post','attachment',1,0,NULL,NULL,'z4861829086683_abcb54c46d17092c1414f2be6b949309','inherit',0,0,0,NULL,NULL,NULL,NULL,0,0,NULL,0,NULL,NULL,NULL,NULL,'https://seochung.khothemewp.vn/wp-content/uploads/2023/11/z4861829086683_abcb54c46d17092c1414f2be6b949309.png',NULL,'248','attachment-image',NULL,NULL,'https://seochung.khothemewp.vn/wp-content/uploads/2023/11/z4861829086683_abcb54c46d17092c1414f2be6b949309.png','248','attachment-image','{\"width\":1167,\"height\":334,\"filesize\":123202,\"url\":\"https://seochung.khothemewp.vn/wp-content/uploads/2023/11/z4861829086683_abcb54c46d17092c1414f2be6b949309.png\",\"path\":\"/home/webdemo/domains/seochung.khothemewp.vn/public_html/wp-content/uploads/2023/11/z4861829086683_abcb54c46d17092c1414f2be6b949309.png\",\"size\":\"full\",\"id\":248,\"alt\":\"\",\"pixels\":389778,\"type\":\"image/png\"}',NULL,1,NULL,'2024-02-27 01:38:12','2024-03-28 02:33:22',1,NULL,NULL,NULL,NULL,0,NULL,0,'2023-11-09 00:56:44','2023-11-09 00:56:44',0),
(171,'http://localhost:8080/','19:64015a0902db785d1285061f1453591f',11,'post','page',1,0,NULL,NULL,'Trang chủ','publish',NULL,0,NULL,NULL,NULL,NULL,NULL,0,0,NULL,0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-04-16 22:52:33','2026-12-11 08:57:55',1,NULL,NULL,NULL,NULL,0,NULL,2,'2023-11-27 15:38:30','2021-07-28 02:15:00',0),
(172,'http://localhost:8080/cua-hang/','28:f302bcfe20cd7c2b79631de8ab7a1b6c',23,'post','page',1,0,NULL,NULL,'Cửa hàng','publish',NULL,0,NULL,NULL,NULL,NULL,NULL,0,0,NULL,0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-04-16 22:53:03','2026-12-11 08:57:55',1,NULL,NULL,NULL,NULL,0,NULL,2,'2021-10-29 07:22:06','2021-10-29 07:22:06',0),
(173,'http://localhost:8080/cua-hang/','28:f302bcfe20cd7c2b79631de8ab7a1b6c',NULL,'post-type-archive','product',NULL,NULL,'Lưu trữ %%pt_plural%% %%page%% %%sep%% %%sitename%%','','Sản phẩm',NULL,1,0,NULL,NULL,NULL,NULL,NULL,NULL,0,0,0,0,0,0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-04-16 22:53:45','2026-12-11 08:57:55',1,NULL,NULL,NULL,NULL,0,NULL,2,'2021-11-01 03:33:13','2021-11-01 03:18:14',NULL);
/*!40000 ALTER TABLE `wp_yoast_indexable` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `wp_yoast_indexable_hierarchy`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_yoast_indexable_hierarchy` (
  `indexable_id` int(11) unsigned NOT NULL,
  `ancestor_id` int(11) unsigned NOT NULL,
  `depth` int(11) unsigned DEFAULT NULL,
  `blog_id` bigint(20) NOT NULL DEFAULT 1,
  PRIMARY KEY (`indexable_id`,`ancestor_id`),
  KEY `indexable_id` (`indexable_id`),
  KEY `ancestor_id` (`ancestor_id`),
  KEY `depth` (`depth`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `wp_yoast_indexable_hierarchy` WRITE;
/*!40000 ALTER TABLE `wp_yoast_indexable_hierarchy` DISABLE KEYS */;
INSERT INTO `wp_yoast_indexable_hierarchy` VALUES
(1,0,0,1),
(2,0,0,1),
(4,0,0,1),
(6,0,0,1),
(10,0,0,1),
(11,0,0,1),
(12,0,0,1),
(13,0,0,1),
(14,0,0,1),
(16,0,0,1),
(17,0,0,1),
(18,0,0,1),
(19,0,0,1),
(20,0,0,1),
(21,0,0,1),
(23,0,0,1),
(24,0,0,1),
(25,0,0,1),
(26,0,0,1),
(28,0,0,1),
(29,0,0,1),
(30,0,0,1),
(31,0,0,1),
(32,0,0,1),
(33,0,0,1),
(89,0,0,1),
(101,0,0,1),
(102,0,0,1),
(103,0,0,1),
(104,0,0,1),
(105,0,0,1),
(106,0,0,1),
(107,0,0,1),
(108,0,0,1),
(109,33,1,1),
(110,14,1,1),
(111,14,1,1),
(112,14,1,1),
(113,14,1,1),
(114,14,1,1),
(115,14,1,1),
(116,0,0,1),
(117,0,0,1),
(118,0,0,1),
(119,0,0,1),
(121,0,0,1),
(122,0,0,1),
(123,0,0,1),
(124,4,1,1),
(125,29,1,1),
(126,18,1,1),
(127,31,1,1),
(128,10,1,1),
(129,12,1,1),
(130,30,1,1),
(131,16,1,1),
(132,14,1,1),
(133,14,1,1),
(134,14,1,1),
(135,14,1,1),
(136,16,1,1),
(137,16,1,1),
(138,11,1,1),
(139,0,0,1),
(140,0,0,1),
(141,0,0,1),
(142,30,1,1),
(143,30,1,1),
(144,30,1,1),
(145,30,1,1),
(146,30,1,1),
(147,12,1,1),
(148,10,1,1),
(149,10,1,1),
(150,10,1,1),
(151,10,1,1),
(152,10,1,1),
(153,31,1,1),
(154,29,1,1),
(155,29,1,1),
(156,29,1,1),
(157,29,1,1),
(158,29,1,1),
(159,29,1,1),
(160,29,1,1),
(161,29,1,1),
(162,29,1,1),
(163,29,1,1),
(164,29,1,1),
(165,29,1,1),
(166,4,1,1),
(167,0,0,1),
(168,0,0,1),
(169,0,0,1),
(170,0,0,1),
(171,0,0,1),
(172,0,0,1);
/*!40000 ALTER TABLE `wp_yoast_indexable_hierarchy` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `wp_yoast_migrations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_yoast_migrations` (
  `id` int(11) unsigned NOT NULL AUTO_INCREMENT,
  `version` varchar(191) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `wp_yoast_migrations_version` (`version`)
) ENGINE=InnoDB AUTO_INCREMENT=26 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `wp_yoast_migrations` WRITE;
/*!40000 ALTER TABLE `wp_yoast_migrations` DISABLE KEYS */;
INSERT INTO `wp_yoast_migrations` VALUES
(1,'20171228151840'),
(2,'20171228151841'),
(3,'20190529075038'),
(4,'20191011111109'),
(5,'20200408101900'),
(6,'20200420073606'),
(7,'20200428123747'),
(8,'20200428194858'),
(9,'20200429105310'),
(10,'20200430075614'),
(11,'20200430150130'),
(12,'20200507054848'),
(13,'20200513133401'),
(14,'20200609154515'),
(15,'20200616130143'),
(16,'20200617122511'),
(17,'20200702141921'),
(18,'20200728095334'),
(19,'20201202144329'),
(20,'20201216124002'),
(21,'20201216141134'),
(22,'20210817092415'),
(23,'20211020091404'),
(24,'20230417083836'),
(25,'20260105111111');
/*!40000 ALTER TABLE `wp_yoast_migrations` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `wp_yoast_primary_term`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_yoast_primary_term` (
  `id` int(11) unsigned NOT NULL AUTO_INCREMENT,
  `post_id` bigint(20) DEFAULT NULL,
  `term_id` bigint(20) DEFAULT NULL,
  `taxonomy` varchar(32) NOT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `blog_id` bigint(20) NOT NULL DEFAULT 1,
  PRIMARY KEY (`id`),
  KEY `post_taxonomy` (`post_id`,`taxonomy`),
  KEY `post_term` (`post_id`,`term_id`)
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `wp_yoast_primary_term` WRITE;
/*!40000 ALTER TABLE `wp_yoast_primary_term` DISABLE KEYS */;
INSERT INTO `wp_yoast_primary_term` VALUES
(1,201,28,'category','2021-01-18 10:26:18','2024-01-18 18:22:34',1),
(2,171,28,'category','2021-02-20 13:29:51','2024-01-18 18:22:34',1),
(3,121,30,'category','2021-03-05 10:38:32','2024-02-11 23:05:44',1),
(4,167,32,'category','2021-03-05 10:42:20','2024-01-18 18:22:34',1),
(5,103,29,'category','2021-03-05 10:42:31','2024-01-18 18:22:34',1),
(6,116,30,'category','2021-05-02 02:42:39','2024-01-18 18:22:34',1),
(7,183,32,'category','2021-05-25 04:23:33','2024-01-18 18:22:34',1),
(8,186,30,'category','2021-07-25 00:57:38','2024-01-18 18:22:34',1),
(9,158,30,'category','2021-07-25 00:58:43','2024-01-18 18:22:34',1),
(10,179,30,'category','2021-07-25 00:58:51','2024-01-18 18:22:34',1),
(11,100,32,'category','2021-07-27 19:23:15','2024-01-18 18:22:33',1);
/*!40000 ALTER TABLE `wp_yoast_primary_term` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `wp_yoast_seo_links`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_yoast_seo_links` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `url` varchar(255) NOT NULL,
  `post_id` bigint(20) unsigned NOT NULL,
  `target_post_id` bigint(20) unsigned NOT NULL,
  `type` varchar(8) NOT NULL,
  `indexable_id` int(11) unsigned DEFAULT NULL,
  `target_indexable_id` int(11) unsigned DEFAULT NULL,
  `height` int(11) unsigned DEFAULT NULL,
  `width` int(11) unsigned DEFAULT NULL,
  `size` int(11) unsigned DEFAULT NULL,
  `language` varchar(32) DEFAULT NULL,
  `region` varchar(32) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `link_direction` (`post_id`,`type`),
  KEY `indexable_link_direction` (`indexable_id`,`type`),
  KEY `url_index` (`url`),
  KEY `target_indexable_id_index` (`target_indexable_id`)
) ENGINE=InnoDB AUTO_INCREMENT=572 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `wp_yoast_seo_links` WRITE;
/*!40000 ALTER TABLE `wp_yoast_seo_links` DISABLE KEYS */;
INSERT INTO `wp_yoast_seo_links` VALUES
(340,'https://seochung.org/chien-luoc-seo-khong-backlink-va-lien-ket-noi-bo/',217,201,'internal',23,4,NULL,NULL,NULL,NULL,NULL),
(341,'https://seochung.org/huong-dan-tao-va-toi-uu-quang-cao-tren-instagram/',217,186,'internal',23,29,NULL,NULL,NULL,NULL,NULL),
(342,'https://seochung.org/quy-trinh-ban-hang-cho-cua-hang-offline-chi-tiet-nhat/',217,183,'internal',23,18,NULL,NULL,NULL,NULL,NULL),
(343,'https://seochung.org/thu-thuat-tu-van-khach-hang-facebook-sieu-hieu-qua/',217,179,'internal',23,31,NULL,NULL,NULL,NULL,NULL),
(344,'https://seochung.org/huong-dan-toan-tap-ve-cach-lay-backlink-tu-blog/',217,171,'internal',23,10,NULL,NULL,NULL,NULL,NULL),
(345,'https://seochung.org/thu-thuat-tu-van-khach-hang-facebook-sieu-hieu-qua/',217,179,'internal',23,31,NULL,NULL,NULL,NULL,NULL),
(346,'https://seochung.org/tong-hop-kinh-nghiem-ban-hang-tren-sendo/',217,167,'internal',23,12,NULL,NULL,NULL,NULL,NULL),
(347,'https://seochung.org/them-the-visa-vao-tai-khoan-facebook-thanh-cong-99/',217,158,'internal',23,30,NULL,NULL,NULL,NULL,NULL),
(348,'https://seochung.org/tong-hop-nhung-loi-facebook-khong-duoc-phe-duyet-trong-nganh-lam-dep/',217,116,'internal',23,16,NULL,NULL,NULL,NULL,NULL),
(349,'https://seochung.org/cai-dat-chien-dich-google-shopping-toan-tap-tu-a-z/',217,103,'internal',23,14,NULL,NULL,NULL,NULL,NULL),
(350,'https://seochung.org/chien-luoc-seo-khong-backlink-va-lien-ket-noi-bo/',217,201,'internal',23,4,NULL,NULL,NULL,NULL,NULL),
(351,'https://seochung.org/huong-dan-tao-va-toi-uu-quang-cao-tren-instagram/',217,186,'internal',23,29,NULL,NULL,NULL,NULL,NULL),
(352,'https://seochung.org/quy-trinh-ban-hang-cho-cua-hang-offline-chi-tiet-nhat/',217,183,'internal',23,18,NULL,NULL,NULL,NULL,NULL),
(353,'https://seochung.org/thu-thuat-tu-van-khach-hang-facebook-sieu-hieu-qua/',217,179,'internal',23,31,NULL,NULL,NULL,NULL,NULL),
(354,'https://seochung.org/wp-content/uploads/2019/04/BANNER-4-1.png',217,139,'image-in',23,123,300,360,56119,NULL,NULL),
(355,'https://seochung.org/wp-content/uploads/2019/04/chien-luoc-seo-khong-backlink-va-lien-ket-noi-bo-2-600x400.jpg',217,202,'image-in',23,124,1067,1600,192719,NULL,NULL),
(356,'https://seochung.org/wp-content/uploads/2019/04/Huong-dan-tao-va-toi-uu-quang-cao-tren-Instagram-19-766x400.jpg',217,187,'image-in',23,125,535,1024,47743,NULL,NULL),
(357,'https://seochung.org/wp-content/uploads/2019/04/quy-trinh-ban-hang-cho-cua-hang-offline-chi-tiet-nhat-489x400.jpg',217,184,'image-in',23,126,655,800,52425,NULL,NULL),
(358,'https://seochung.org/wp-content/uploads/2019/04/thu-thuat-tu-van-khach-hang-facebook-sieu-hieu-qua-600x400.jpg',217,180,'image-in',23,127,782,1173,113436,NULL,NULL),
(359,'https://seochung.org/wp-content/uploads/2019/04/huong-dan-toan-tap-ve-cach-lay-backlink-tu-blog-6-641x400.jpg',217,178,'image-in',23,128,630,1010,76117,NULL,NULL),
(360,'https://seochung.org/wp-content/uploads/2019/04/thu-thuat-tu-van-khach-hang-facebook-sieu-hieu-qua-600x400.jpg',217,180,'image-in',23,127,782,1173,113436,NULL,NULL),
(361,'https://seochung.org/wp-content/uploads/2019/04/kinh-nghiem-ban-hang-hieu-qua-tren-sendo-4-800x375.jpg',217,170,'image-in',23,129,632,1349,278148,NULL,NULL),
(362,'https://seochung.org/wp-content/uploads/2019/04/them-the-visa-vao-tai-khoan-facebook-thanh-cong-99-158-554x400.jpg',217,159,'image-in',23,130,581,804,275563,NULL,NULL),
(363,'https://seochung.org/wp-content/uploads/2019/04/36249874_1890590144342309_6628092336909844480_o-437x400.jpg',217,117,'image-in',23,131,720,787,104107,NULL,NULL),
(364,'https://seochung.org/wp-content/uploads/2019/04/xlg_google_shopping-711x400.jpg',217,104,'image-in',23,110,675,1200,185965,NULL,NULL),
(365,'https://seochung.org/wp-content/uploads/2019/04/chien-luoc-seo-khong-backlink-va-lien-ket-noi-bo-2-600x400.jpg',217,202,'image-in',23,124,1067,1600,192719,NULL,NULL),
(366,'https://seochung.org/wp-content/uploads/2019/04/Huong-dan-tao-va-toi-uu-quang-cao-tren-Instagram-19-766x400.jpg',217,187,'image-in',23,125,535,1024,47743,NULL,NULL),
(367,'https://seochung.org/wp-content/uploads/2019/04/quy-trinh-ban-hang-cho-cua-hang-offline-chi-tiet-nhat-489x400.jpg',217,184,'image-in',23,126,655,800,52425,NULL,NULL),
(368,'https://seochung.org/wp-content/uploads/2019/04/thu-thuat-tu-van-khach-hang-facebook-sieu-hieu-qua-600x400.jpg',217,180,'image-in',23,127,782,1173,113436,NULL,NULL),
(399,'http://denhatdoc.com/lien-he',209,0,'external',25,NULL,NULL,NULL,NULL,NULL,NULL),
(400,'https://seochung.org/chien-luoc-seo-khong-backlink-va-lien-ket-noi-bo/',209,201,'internal',25,4,NULL,NULL,NULL,NULL,NULL),
(401,'https://seochung.org/huong-dan-tao-va-toi-uu-quang-cao-tren-instagram/',209,186,'internal',25,29,NULL,NULL,NULL,NULL,NULL),
(402,'https://seochung.org/quy-trinh-ban-hang-cho-cua-hang-offline-chi-tiet-nhat/',209,183,'internal',25,18,NULL,NULL,NULL,NULL,NULL),
(403,'https://seochung.org/thu-thuat-tu-van-khach-hang-facebook-sieu-hieu-qua/',209,179,'internal',25,31,NULL,NULL,NULL,NULL,NULL),
(404,'https://seochung.org/huong-dan-toan-tap-ve-cach-lay-backlink-tu-blog/',209,171,'internal',25,10,NULL,NULL,NULL,NULL,NULL),
(405,'https://seochung.org/thu-thuat-tu-van-khach-hang-facebook-sieu-hieu-qua/',209,179,'internal',25,31,NULL,NULL,NULL,NULL,NULL),
(406,'https://seochung.org/tong-hop-kinh-nghiem-ban-hang-tren-sendo/',209,167,'internal',25,12,NULL,NULL,NULL,NULL,NULL),
(407,'https://seochung.org/them-the-visa-vao-tai-khoan-facebook-thanh-cong-99/',209,158,'internal',25,30,NULL,NULL,NULL,NULL,NULL),
(408,'https://seochung.org/tong-hop-nhung-loi-facebook-khong-duoc-phe-duyet-trong-nganh-lam-dep/',209,116,'internal',25,16,NULL,NULL,NULL,NULL,NULL),
(409,'https://seochung.org/cai-dat-chien-dich-google-shopping-toan-tap-tu-a-z/',209,103,'internal',25,14,NULL,NULL,NULL,NULL,NULL),
(410,'https://seochung.org/chien-luoc-seo-khong-backlink-va-lien-ket-noi-bo/',209,201,'internal',25,4,NULL,NULL,NULL,NULL,NULL),
(411,'https://seochung.org/huong-dan-tao-va-toi-uu-quang-cao-tren-instagram/',209,186,'internal',25,29,NULL,NULL,NULL,NULL,NULL),
(412,'https://seochung.org/quy-trinh-ban-hang-cho-cua-hang-offline-chi-tiet-nhat/',209,183,'internal',25,18,NULL,NULL,NULL,NULL,NULL),
(413,'https://seochung.org/thu-thuat-tu-van-khach-hang-facebook-sieu-hieu-qua/',209,179,'internal',25,31,NULL,NULL,NULL,NULL,NULL),
(414,'https://seochung.org/wp-content/uploads/2019/04/BANNER-4-1.png',209,139,'image-in',25,123,300,360,56119,NULL,NULL),
(415,'https://seochung.org/wp-content/uploads/2019/04/chien-luoc-seo-khong-backlink-va-lien-ket-noi-bo-2-600x400.jpg',209,202,'image-in',25,124,1067,1600,192719,NULL,NULL),
(416,'https://seochung.org/wp-content/uploads/2019/04/Huong-dan-tao-va-toi-uu-quang-cao-tren-Instagram-19-766x400.jpg',209,187,'image-in',25,125,535,1024,47743,NULL,NULL),
(417,'https://seochung.org/wp-content/uploads/2019/04/quy-trinh-ban-hang-cho-cua-hang-offline-chi-tiet-nhat-489x400.jpg',209,184,'image-in',25,126,655,800,52425,NULL,NULL),
(418,'https://seochung.org/wp-content/uploads/2019/04/thu-thuat-tu-van-khach-hang-facebook-sieu-hieu-qua-600x400.jpg',209,180,'image-in',25,127,782,1173,113436,NULL,NULL),
(419,'https://seochung.org/wp-content/uploads/2019/04/huong-dan-toan-tap-ve-cach-lay-backlink-tu-blog-6-641x400.jpg',209,178,'image-in',25,128,630,1010,76117,NULL,NULL),
(420,'https://seochung.org/wp-content/uploads/2019/04/thu-thuat-tu-van-khach-hang-facebook-sieu-hieu-qua-600x400.jpg',209,180,'image-in',25,127,782,1173,113436,NULL,NULL),
(421,'https://seochung.org/wp-content/uploads/2019/04/kinh-nghiem-ban-hang-hieu-qua-tren-sendo-4-800x375.jpg',209,170,'image-in',25,129,632,1349,278148,NULL,NULL),
(422,'https://seochung.org/wp-content/uploads/2019/04/them-the-visa-vao-tai-khoan-facebook-thanh-cong-99-158-554x400.jpg',209,159,'image-in',25,130,581,804,275563,NULL,NULL),
(423,'https://seochung.org/wp-content/uploads/2019/04/36249874_1890590144342309_6628092336909844480_o-437x400.jpg',209,117,'image-in',25,131,720,787,104107,NULL,NULL),
(424,'https://seochung.org/wp-content/uploads/2019/04/xlg_google_shopping-711x400.jpg',209,104,'image-in',25,110,675,1200,185965,NULL,NULL),
(425,'https://seochung.org/wp-content/uploads/2019/04/chien-luoc-seo-khong-backlink-va-lien-ket-noi-bo-2-600x400.jpg',209,202,'image-in',25,124,1067,1600,192719,NULL,NULL),
(426,'https://seochung.org/wp-content/uploads/2019/04/Huong-dan-tao-va-toi-uu-quang-cao-tren-Instagram-19-766x400.jpg',209,187,'image-in',25,125,535,1024,47743,NULL,NULL),
(427,'https://seochung.org/wp-content/uploads/2019/04/quy-trinh-ban-hang-cho-cua-hang-offline-chi-tiet-nhat-489x400.jpg',209,184,'image-in',25,126,655,800,52425,NULL,NULL),
(428,'https://seochung.org/wp-content/uploads/2019/04/thu-thuat-tu-van-khach-hang-facebook-sieu-hieu-qua-600x400.jpg',209,180,'image-in',25,127,782,1173,113436,NULL,NULL),
(429,'https://seochung.org/chien-luoc-seo-khong-backlink-va-lien-ket-noi-bo/',223,201,'internal',6,4,NULL,NULL,NULL,NULL,NULL),
(430,'https://seochung.org/huong-dan-tao-va-toi-uu-quang-cao-tren-instagram/',223,186,'internal',6,29,NULL,NULL,NULL,NULL,NULL),
(431,'https://seochung.org/quy-trinh-ban-hang-cho-cua-hang-offline-chi-tiet-nhat/',223,183,'internal',6,18,NULL,NULL,NULL,NULL,NULL),
(432,'https://seochung.org/thu-thuat-tu-van-khach-hang-facebook-sieu-hieu-qua/',223,179,'internal',6,31,NULL,NULL,NULL,NULL,NULL),
(433,'https://seochung.org/huong-dan-toan-tap-ve-cach-lay-backlink-tu-blog/',223,171,'internal',6,10,NULL,NULL,NULL,NULL,NULL),
(434,'https://seochung.org/thu-thuat-tu-van-khach-hang-facebook-sieu-hieu-qua/',223,179,'internal',6,31,NULL,NULL,NULL,NULL,NULL),
(435,'https://seochung.org/tong-hop-kinh-nghiem-ban-hang-tren-sendo/',223,167,'internal',6,12,NULL,NULL,NULL,NULL,NULL),
(436,'https://seochung.org/them-the-visa-vao-tai-khoan-facebook-thanh-cong-99/',223,158,'internal',6,30,NULL,NULL,NULL,NULL,NULL),
(437,'https://seochung.org/tong-hop-nhung-loi-facebook-khong-duoc-phe-duyet-trong-nganh-lam-dep/',223,116,'internal',6,16,NULL,NULL,NULL,NULL,NULL),
(438,'https://seochung.org/cai-dat-chien-dich-google-shopping-toan-tap-tu-a-z/',223,103,'internal',6,14,NULL,NULL,NULL,NULL,NULL),
(439,'https://seochung.org/chien-luoc-seo-khong-backlink-va-lien-ket-noi-bo/',223,201,'internal',6,4,NULL,NULL,NULL,NULL,NULL),
(440,'https://seochung.org/huong-dan-tao-va-toi-uu-quang-cao-tren-instagram/',223,186,'internal',6,29,NULL,NULL,NULL,NULL,NULL),
(441,'https://seochung.org/quy-trinh-ban-hang-cho-cua-hang-offline-chi-tiet-nhat/',223,183,'internal',6,18,NULL,NULL,NULL,NULL,NULL),
(442,'https://seochung.org/thu-thuat-tu-van-khach-hang-facebook-sieu-hieu-qua/',223,179,'internal',6,31,NULL,NULL,NULL,NULL,NULL),
(443,'https://seochung.org/wp-content/uploads/2019/04/BANNER-4-1.png',223,139,'image-in',6,123,300,360,56119,NULL,NULL),
(444,'https://seochung.org/wp-content/uploads/2019/04/chien-luoc-seo-khong-backlink-va-lien-ket-noi-bo-2-600x400.jpg',223,202,'image-in',6,124,1067,1600,192719,NULL,NULL),
(445,'https://seochung.org/wp-content/uploads/2019/04/Huong-dan-tao-va-toi-uu-quang-cao-tren-Instagram-19-766x400.jpg',223,187,'image-in',6,125,535,1024,47743,NULL,NULL),
(446,'https://seochung.org/wp-content/uploads/2019/04/quy-trinh-ban-hang-cho-cua-hang-offline-chi-tiet-nhat-489x400.jpg',223,184,'image-in',6,126,655,800,52425,NULL,NULL),
(447,'https://seochung.org/wp-content/uploads/2019/04/thu-thuat-tu-van-khach-hang-facebook-sieu-hieu-qua-600x400.jpg',223,180,'image-in',6,127,782,1173,113436,NULL,NULL),
(448,'https://seochung.org/wp-content/uploads/2019/04/huong-dan-toan-tap-ve-cach-lay-backlink-tu-blog-6-641x400.jpg',223,178,'image-in',6,128,630,1010,76117,NULL,NULL),
(449,'https://seochung.org/wp-content/uploads/2019/04/thu-thuat-tu-van-khach-hang-facebook-sieu-hieu-qua-600x400.jpg',223,180,'image-in',6,127,782,1173,113436,NULL,NULL),
(450,'https://seochung.org/wp-content/uploads/2019/04/kinh-nghiem-ban-hang-hieu-qua-tren-sendo-4-800x375.jpg',223,170,'image-in',6,129,632,1349,278148,NULL,NULL),
(451,'https://seochung.org/wp-content/uploads/2019/04/them-the-visa-vao-tai-khoan-facebook-thanh-cong-99-158-554x400.jpg',223,159,'image-in',6,130,581,804,275563,NULL,NULL),
(452,'https://seochung.org/wp-content/uploads/2019/04/36249874_1890590144342309_6628092336909844480_o-437x400.jpg',223,117,'image-in',6,131,720,787,104107,NULL,NULL),
(453,'https://seochung.org/wp-content/uploads/2019/04/xlg_google_shopping-711x400.jpg',223,104,'image-in',6,110,675,1200,185965,NULL,NULL),
(454,'https://seochung.org/wp-content/uploads/2019/04/chien-luoc-seo-khong-backlink-va-lien-ket-noi-bo-2-600x400.jpg',223,202,'image-in',6,124,1067,1600,192719,NULL,NULL),
(455,'https://seochung.org/wp-content/uploads/2019/04/Huong-dan-tao-va-toi-uu-quang-cao-tren-Instagram-19-766x400.jpg',223,187,'image-in',6,125,535,1024,47743,NULL,NULL),
(456,'https://seochung.org/wp-content/uploads/2019/04/quy-trinh-ban-hang-cho-cua-hang-offline-chi-tiet-nhat-489x400.jpg',223,184,'image-in',6,126,655,800,52425,NULL,NULL),
(457,'https://seochung.org/wp-content/uploads/2019/04/thu-thuat-tu-van-khach-hang-facebook-sieu-hieu-qua-600x400.jpg',223,180,'image-in',6,127,782,1173,113436,NULL,NULL),
(458,'https://seochung.org/chien-luoc-seo-khong-backlink-va-lien-ket-noi-bo/',220,201,'internal',26,4,NULL,NULL,NULL,NULL,NULL),
(459,'https://seochung.org/huong-dan-tao-va-toi-uu-quang-cao-tren-instagram/',220,186,'internal',26,29,NULL,NULL,NULL,NULL,NULL),
(460,'https://seochung.org/quy-trinh-ban-hang-cho-cua-hang-offline-chi-tiet-nhat/',220,183,'internal',26,18,NULL,NULL,NULL,NULL,NULL),
(461,'https://seochung.org/thu-thuat-tu-van-khach-hang-facebook-sieu-hieu-qua/',220,179,'internal',26,31,NULL,NULL,NULL,NULL,NULL),
(462,'https://seochung.org/huong-dan-toan-tap-ve-cach-lay-backlink-tu-blog/',220,171,'internal',26,10,NULL,NULL,NULL,NULL,NULL),
(463,'https://seochung.org/thu-thuat-tu-van-khach-hang-facebook-sieu-hieu-qua/',220,179,'internal',26,31,NULL,NULL,NULL,NULL,NULL),
(464,'https://seochung.org/tong-hop-kinh-nghiem-ban-hang-tren-sendo/',220,167,'internal',26,12,NULL,NULL,NULL,NULL,NULL),
(465,'https://seochung.org/them-the-visa-vao-tai-khoan-facebook-thanh-cong-99/',220,158,'internal',26,30,NULL,NULL,NULL,NULL,NULL),
(466,'https://seochung.org/tong-hop-nhung-loi-facebook-khong-duoc-phe-duyet-trong-nganh-lam-dep/',220,116,'internal',26,16,NULL,NULL,NULL,NULL,NULL),
(467,'https://seochung.org/cai-dat-chien-dich-google-shopping-toan-tap-tu-a-z/',220,103,'internal',26,14,NULL,NULL,NULL,NULL,NULL),
(468,'https://seochung.org/chien-luoc-seo-khong-backlink-va-lien-ket-noi-bo/',220,201,'internal',26,4,NULL,NULL,NULL,NULL,NULL),
(469,'https://seochung.org/huong-dan-tao-va-toi-uu-quang-cao-tren-instagram/',220,186,'internal',26,29,NULL,NULL,NULL,NULL,NULL),
(470,'https://seochung.org/quy-trinh-ban-hang-cho-cua-hang-offline-chi-tiet-nhat/',220,183,'internal',26,18,NULL,NULL,NULL,NULL,NULL),
(471,'https://seochung.org/thu-thuat-tu-van-khach-hang-facebook-sieu-hieu-qua/',220,179,'internal',26,31,NULL,NULL,NULL,NULL,NULL),
(472,'https://seochung.org/wp-content/uploads/2019/04/BANNER-4-1.png',220,139,'image-in',26,123,300,360,56119,NULL,NULL),
(473,'https://seochung.org/wp-content/uploads/2019/04/chien-luoc-seo-khong-backlink-va-lien-ket-noi-bo-2-600x400.jpg',220,202,'image-in',26,124,1067,1600,192719,NULL,NULL),
(474,'https://seochung.org/wp-content/uploads/2019/04/Huong-dan-tao-va-toi-uu-quang-cao-tren-Instagram-19-766x400.jpg',220,187,'image-in',26,125,535,1024,47743,NULL,NULL),
(475,'https://seochung.org/wp-content/uploads/2019/04/quy-trinh-ban-hang-cho-cua-hang-offline-chi-tiet-nhat-489x400.jpg',220,184,'image-in',26,126,655,800,52425,NULL,NULL),
(476,'https://seochung.org/wp-content/uploads/2019/04/thu-thuat-tu-van-khach-hang-facebook-sieu-hieu-qua-600x400.jpg',220,180,'image-in',26,127,782,1173,113436,NULL,NULL),
(477,'https://seochung.org/wp-content/uploads/2019/04/huong-dan-toan-tap-ve-cach-lay-backlink-tu-blog-6-641x400.jpg',220,178,'image-in',26,128,630,1010,76117,NULL,NULL),
(478,'https://seochung.org/wp-content/uploads/2019/04/thu-thuat-tu-van-khach-hang-facebook-sieu-hieu-qua-600x400.jpg',220,180,'image-in',26,127,782,1173,113436,NULL,NULL),
(479,'https://seochung.org/wp-content/uploads/2019/04/kinh-nghiem-ban-hang-hieu-qua-tren-sendo-4-800x375.jpg',220,170,'image-in',26,129,632,1349,278148,NULL,NULL),
(480,'https://seochung.org/wp-content/uploads/2019/04/them-the-visa-vao-tai-khoan-facebook-thanh-cong-99-158-554x400.jpg',220,159,'image-in',26,130,581,804,275563,NULL,NULL),
(481,'https://seochung.org/wp-content/uploads/2019/04/36249874_1890590144342309_6628092336909844480_o-437x400.jpg',220,117,'image-in',26,131,720,787,104107,NULL,NULL),
(482,'https://seochung.org/wp-content/uploads/2019/04/xlg_google_shopping-711x400.jpg',220,104,'image-in',26,110,675,1200,185965,NULL,NULL),
(483,'https://seochung.org/wp-content/uploads/2019/04/chien-luoc-seo-khong-backlink-va-lien-ket-noi-bo-2-600x400.jpg',220,202,'image-in',26,124,1067,1600,192719,NULL,NULL),
(484,'https://seochung.org/wp-content/uploads/2019/04/Huong-dan-tao-va-toi-uu-quang-cao-tren-Instagram-19-766x400.jpg',220,187,'image-in',26,125,535,1024,47743,NULL,NULL),
(485,'https://seochung.org/wp-content/uploads/2019/04/quy-trinh-ban-hang-cho-cua-hang-offline-chi-tiet-nhat-489x400.jpg',220,184,'image-in',26,126,655,800,52425,NULL,NULL),
(486,'https://seochung.org/wp-content/uploads/2019/04/thu-thuat-tu-van-khach-hang-facebook-sieu-hieu-qua-600x400.jpg',220,180,'image-in',26,127,782,1173,113436,NULL,NULL),
(493,'#',147,0,'internal',89,NULL,NULL,NULL,NULL,NULL,NULL),
(494,'#',147,0,'internal',89,NULL,NULL,NULL,NULL,NULL,NULL),
(495,'#',147,0,'internal',89,NULL,NULL,NULL,NULL,NULL,NULL),
(496,'#',147,0,'internal',89,NULL,NULL,NULL,NULL,NULL,NULL),
(497,'#',147,0,'internal',89,NULL,NULL,NULL,NULL,NULL,NULL),
(498,'https://seochung.org/wp-content/uploads/2023/11/z4861829086683_abcb54c46d17092c1414f2be6b949309-800x229.png',147,248,'image-in',89,170,334,1167,123202,NULL,NULL),
(499,'https://seochung.khothemewp.vn/wp-content/uploads/2019/04/BANNER-798X90.png',93,97,'image-in',121,108,90,728,36644,NULL,NULL),
(500,'https://seochung.khothemewp.vn/chien-luoc-seo-khong-backlink-va-lien-ket-noi-bo/',137,201,'internal',122,4,NULL,NULL,NULL,NULL,NULL),
(501,'https://seochung.khothemewp.vn/huong-dan-tao-va-toi-uu-quang-cao-tren-instagram/',137,186,'internal',122,29,NULL,NULL,NULL,NULL,NULL),
(502,'https://seochung.khothemewp.vn/quy-trinh-ban-hang-cho-cua-hang-offline-chi-tiet-nhat/',137,183,'internal',122,18,NULL,NULL,NULL,NULL,NULL),
(503,'https://seochung.khothemewp.vn/thu-thuat-tu-van-khach-hang-facebook-sieu-hieu-qua/',137,179,'internal',122,31,NULL,NULL,NULL,NULL,NULL),
(504,'https://seochung.khothemewp.vn/huong-dan-toan-tap-ve-cach-lay-backlink-tu-blog/',137,171,'internal',122,10,NULL,NULL,NULL,NULL,NULL),
(505,'https://seochung.khothemewp.vn/thu-thuat-tu-van-khach-hang-facebook-sieu-hieu-qua/',137,179,'internal',122,31,NULL,NULL,NULL,NULL,NULL),
(506,'https://seochung.khothemewp.vn/tong-hop-kinh-nghiem-ban-hang-tren-sendo/',137,167,'internal',122,12,NULL,NULL,NULL,NULL,NULL),
(507,'https://seochung.khothemewp.vn/them-the-visa-vao-tai-khoan-facebook-thanh-cong-99/',137,158,'internal',122,30,NULL,NULL,NULL,NULL,NULL),
(508,'https://seochung.khothemewp.vn/tong-hop-nhung-loi-facebook-khong-duoc-phe-duyet-trong-nganh-lam-dep/',137,116,'internal',122,16,NULL,NULL,NULL,NULL,NULL),
(509,'https://seochung.khothemewp.vn/cai-dat-chien-dich-google-shopping-toan-tap-tu-a-z/',137,103,'internal',122,14,NULL,NULL,NULL,NULL,NULL),
(510,'https://seochung.khothemewp.vn/chien-luoc-seo-khong-backlink-va-lien-ket-noi-bo/',137,201,'internal',122,4,NULL,NULL,NULL,NULL,NULL),
(511,'https://seochung.khothemewp.vn/huong-dan-tao-va-toi-uu-quang-cao-tren-instagram/',137,186,'internal',122,29,NULL,NULL,NULL,NULL,NULL),
(512,'https://seochung.khothemewp.vn/quy-trinh-ban-hang-cho-cua-hang-offline-chi-tiet-nhat/',137,183,'internal',122,18,NULL,NULL,NULL,NULL,NULL),
(513,'https://seochung.khothemewp.vn/thu-thuat-tu-van-khach-hang-facebook-sieu-hieu-qua/',137,179,'internal',122,31,NULL,NULL,NULL,NULL,NULL),
(514,'https://seochung.khothemewp.vn/wp-content/uploads/2019/04/BANNER-4-1.png',137,139,'image-in',122,123,300,360,56119,NULL,NULL),
(515,'https://seochung.khothemewp.vn/wp-content/uploads/2019/04/chien-luoc-seo-khong-backlink-va-lien-ket-noi-bo-2-600x400.jpg',137,202,'image-in',122,124,1067,1600,192719,NULL,NULL),
(516,'https://seochung.khothemewp.vn/wp-content/uploads/2019/04/Huong-dan-tao-va-toi-uu-quang-cao-tren-Instagram-19-766x400.jpg',137,187,'image-in',122,125,535,1024,47743,NULL,NULL),
(517,'https://seochung.khothemewp.vn/wp-content/uploads/2019/04/quy-trinh-ban-hang-cho-cua-hang-offline-chi-tiet-nhat-489x400.jpg',137,184,'image-in',122,126,655,800,52425,NULL,NULL),
(518,'https://seochung.khothemewp.vn/wp-content/uploads/2019/04/thu-thuat-tu-van-khach-hang-facebook-sieu-hieu-qua-600x400.jpg',137,180,'image-in',122,127,782,1173,113436,NULL,NULL),
(519,'https://seochung.khothemewp.vn/wp-content/uploads/2019/04/huong-dan-toan-tap-ve-cach-lay-backlink-tu-blog-6-641x400.jpg',137,178,'image-in',122,128,630,1010,76117,NULL,NULL),
(520,'https://seochung.khothemewp.vn/wp-content/uploads/2019/04/kinh-nghiem-ban-hang-hieu-qua-tren-sendo-4-800x375.jpg',137,170,'image-in',122,129,632,1349,278148,NULL,NULL),
(521,'https://seochung.khothemewp.vn/wp-content/uploads/2019/04/them-the-visa-vao-tai-khoan-facebook-thanh-cong-99-158-554x400.jpg',137,159,'image-in',122,130,581,804,275563,NULL,NULL),
(522,'https://seochung.khothemewp.vn/wp-content/uploads/2019/04/36249874_1890590144342309_6628092336909844480_o-437x400.jpg',137,117,'image-in',122,131,720,787,104107,NULL,NULL),
(523,'https://seochung.khothemewp.vn/wp-content/uploads/2019/04/xlg_google_shopping-711x400.jpg',137,104,'image-in',122,110,675,1200,185965,NULL,NULL),
(524,'http://docs.google.com/spreadsheets/u/1/d/1wNh5NP7bhhGPhCOK0q20gtkrZquD-WZt9Ugi4XaSBxI/edit#gid=0',103,0,'external',14,NULL,NULL,NULL,NULL,NULL,NULL),
(525,'http://wordpress.org/plugins/purple-xmls-google-product-feed-for-woocommerce/',103,0,'external',14,NULL,NULL,NULL,NULL,NULL,NULL),
(526,'http://tintuc6.maugiaodien.com/wp-content/uploads/2019/04/cai-dat-chien-dich-google-shopping-toan-tap-tu-a-z-103.jpg',103,0,'image-ex',14,NULL,NULL,NULL,NULL,NULL,NULL),
(527,'http://tintuc6.maugiaodien.com/wp-content/uploads/2019/04/cai-dat-chien-dich-google-shopping-toan-tap-tu-a-z-103-1.jpg',103,0,'image-ex',14,NULL,NULL,NULL,NULL,NULL,NULL),
(528,'http://tintuc6.maugiaodien.com/wp-content/uploads/2019/04/cai-dat-chien-dich-google-shopping-toan-tap-tu-a-z-103-2.jpg',103,0,'image-ex',14,NULL,NULL,NULL,NULL,NULL,NULL),
(529,'http://tintuc6.maugiaodien.com/wp-content/uploads/2019/04/cai-dat-chien-dich-google-shopping-toan-tap-tu-a-z-103-3.jpg',103,0,'image-ex',14,NULL,NULL,NULL,NULL,NULL,NULL),
(530,'http://tintuc6.maugiaodien.com/wp-content/uploads/2019/04/cai-dat-chien-dich-google-shopping-toan-tap-tu-a-z-103-4.jpg',103,0,'image-ex',14,NULL,NULL,NULL,NULL,NULL,NULL),
(531,'http://tintuc6.maugiaodien.com/wp-content/uploads/2019/04/cai-dat-chien-dich-google-shopping-toan-tap-tu-a-z-103-5.jpg',103,0,'image-ex',14,NULL,NULL,NULL,NULL,NULL,NULL),
(532,'http://tintuc6.maugiaodien.com/wp-content/uploads/2019/04/cai-dat-chien-dich-google-shopping-toan-tap-tu-a-z-103-6.jpg',103,0,'image-ex',14,NULL,NULL,NULL,NULL,NULL,NULL),
(533,'http://tintuc6.maugiaodien.com/wp-content/uploads/2019/04/cai-dat-chien-dich-google-shopping-toan-tap-tu-a-z-103-7.jpg',103,0,'image-ex',14,NULL,NULL,NULL,NULL,NULL,NULL),
(534,'http://tintuc6.maugiaodien.com/wp-content/uploads/2019/04/cai-dat-chien-dich-google-shopping-toan-tap-tu-a-z-103-8.jpg',103,0,'image-ex',14,NULL,NULL,NULL,NULL,NULL,NULL),
(535,'http://tintuc6.maugiaodien.com/wp-content/uploads/2019/04/tong-hop-nhung-loi-facebook-khong-duoc-phe-duyet-trong-nganh-lam-dep-116.jpg',116,0,'image-ex',16,NULL,NULL,NULL,NULL,NULL,NULL),
(536,'http://tintuc6.maugiaodien.com/wp-content/uploads/2019/04/tong-hop-nhung-loi-facebook-khong-duoc-phe-duyet-trong-nganh-lam-dep-116-1.jpg',116,0,'image-ex',16,NULL,NULL,NULL,NULL,NULL,NULL),
(537,'http://denhatdoc.com/cac-loai-muc-tieu-quang-cao-facebook-thuong-dung-va-y-nghia-cua-chung/',121,0,'external',11,NULL,NULL,NULL,NULL,NULL,NULL),
(538,'http://www.facebook.com/settings',158,0,'external',30,NULL,NULL,NULL,NULL,NULL,NULL),
(539,'http://secure.facebook.com/settings?tab=payments&amp;ref=settings_nav',158,0,'external',30,NULL,NULL,NULL,NULL,NULL,NULL),
(540,'http://www.facebook.com/ads/manager/billing',158,0,'external',30,NULL,NULL,NULL,NULL,NULL,NULL),
(541,'http://tintuc6.maugiaodien.com/wp-content/uploads/2019/04/them-the-visa-vao-tai-khoan-facebook-thanh-cong-99-158.jpg',158,0,'image-ex',30,NULL,NULL,NULL,NULL,NULL,NULL),
(542,'http://tintuc6.maugiaodien.com/wp-content/uploads/2019/04/them-the-visa-vao-tai-khoan-facebook-thanh-cong-99-158-1.jpg',158,0,'image-ex',30,NULL,NULL,NULL,NULL,NULL,NULL),
(543,'http://tintuc6.maugiaodien.com/wp-content/uploads/2019/04/them-the-visa-vao-tai-khoan-facebook-thanh-cong-99-158-2.jpg',158,0,'image-ex',30,NULL,NULL,NULL,NULL,NULL,NULL),
(544,'http://tintuc6.maugiaodien.com/wp-content/uploads/2019/04/them-the-visa-vao-tai-khoan-facebook-thanh-cong-99-158-3.jpg',158,0,'image-ex',30,NULL,NULL,NULL,NULL,NULL,NULL),
(545,'http://tintuc6.maugiaodien.com/wp-content/uploads/2019/04/them-the-visa-vao-tai-khoan-facebook-thanh-cong-99-158-4.jpg',158,0,'image-ex',30,NULL,NULL,NULL,NULL,NULL,NULL),
(546,'http://tintuc6.maugiaodien.com/wp-content/uploads/2019/04/them-the-visa-vao-tai-khoan-facebook-thanh-cong-99-158-5.jpg',158,0,'image-ex',30,NULL,NULL,NULL,NULL,NULL,NULL),
(547,'http://tintuc6.maugiaodien.com/wp-content/uploads/2019/04/them-the-visa-vao-tai-khoan-facebook-thanh-cong-99-158-6.jpg',158,0,'image-ex',30,NULL,NULL,NULL,NULL,NULL,NULL),
(548,'http://tintuc6.maugiaodien.com/wp-content/uploads/2019/04/tong-hop-kinh-nghiem-ban-hang-tren-sendo-167.jpg',167,0,'image-ex',12,NULL,NULL,NULL,NULL,NULL,NULL),
(549,'http://denhatdoc.com/',171,0,'external',10,NULL,NULL,NULL,NULL,NULL,NULL),
(550,'http://ahrefs.com/',171,0,'external',10,NULL,NULL,NULL,NULL,NULL,NULL),
(551,'http://tintuc6.maugiaodien.com/wp-content/uploads/2019/04/luu-ban-nhap-tu-dong-171.jpg',171,0,'image-ex',10,NULL,NULL,NULL,NULL,NULL,NULL),
(552,'http://tintuc6.maugiaodien.com/wp-content/uploads/2019/04/luu-ban-nhap-tu-dong-171-1.jpg',171,0,'image-ex',10,NULL,NULL,NULL,NULL,NULL,NULL),
(553,'http://tintuc6.maugiaodien.com/wp-content/uploads/2019/04/luu-ban-nhap-tu-dong-171-2.jpg',171,0,'image-ex',10,NULL,NULL,NULL,NULL,NULL,NULL),
(554,'http://tintuc6.maugiaodien.com/wp-content/uploads/2019/04/luu-ban-nhap-tu-dong-171-3.jpg',171,0,'image-ex',10,NULL,NULL,NULL,NULL,NULL,NULL),
(555,'http://tintuc6.maugiaodien.com/wp-content/uploads/2019/04/luu-ban-nhap-tu-dong-171-4.jpg',171,0,'image-ex',10,NULL,NULL,NULL,NULL,NULL,NULL),
(556,'http://tintuc6.maugiaodien.com/wp-content/uploads/2019/04/thu-thuat-tu-van-khach-hang-facebook-sieu-hieu-qua-179.jpg',179,0,'image-ex',31,NULL,NULL,NULL,NULL,NULL,NULL),
(557,'http://denhatdoc.com/',183,0,'external',18,NULL,NULL,NULL,NULL,NULL,NULL),
(558,'http://business.facebook.com/',186,0,'external',29,NULL,NULL,NULL,NULL,NULL,NULL),
(559,'http://tintuc6.maugiaodien.com/wp-content/uploads/2019/04/huong-dan-tao-va-toi-uu-quang-cao-tren-instagram-186.jpg',186,0,'image-ex',29,NULL,NULL,NULL,NULL,NULL,NULL),
(560,'http://tintuc6.maugiaodien.com/wp-content/uploads/2019/04/huong-dan-tao-va-toi-uu-quang-cao-tren-instagram-186-1.jpg',186,0,'image-ex',29,NULL,NULL,NULL,NULL,NULL,NULL),
(561,'http://tintuc6.maugiaodien.com/wp-content/uploads/2019/04/huong-dan-tao-va-toi-uu-quang-cao-tren-instagram-186-2.jpg',186,0,'image-ex',29,NULL,NULL,NULL,NULL,NULL,NULL),
(562,'http://tintuc6.maugiaodien.com/wp-content/uploads/2019/04/huong-dan-tao-va-toi-uu-quang-cao-tren-instagram-186-3.jpg',186,0,'image-ex',29,NULL,NULL,NULL,NULL,NULL,NULL),
(563,'http://tintuc6.maugiaodien.com/wp-content/uploads/2019/04/huong-dan-tao-va-toi-uu-quang-cao-tren-instagram-186-4.jpg',186,0,'image-ex',29,NULL,NULL,NULL,NULL,NULL,NULL),
(564,'http://tintuc6.maugiaodien.com/wp-content/uploads/2019/04/huong-dan-tao-va-toi-uu-quang-cao-tren-instagram-186-5.jpg',186,0,'image-ex',29,NULL,NULL,NULL,NULL,NULL,NULL),
(565,'http://tintuc6.maugiaodien.com/wp-content/uploads/2019/04/huong-dan-tao-va-toi-uu-quang-cao-tren-instagram-186-6.jpg',186,0,'image-ex',29,NULL,NULL,NULL,NULL,NULL,NULL),
(566,'http://tintuc6.maugiaodien.com/wp-content/uploads/2019/04/huong-dan-tao-va-toi-uu-quang-cao-tren-instagram-186-7.jpg',186,0,'image-ex',29,NULL,NULL,NULL,NULL,NULL,NULL),
(567,'http://tintuc6.maugiaodien.com/wp-content/uploads/2019/04/huong-dan-tao-va-toi-uu-quang-cao-tren-instagram-186-8.jpg',186,0,'image-ex',29,NULL,NULL,NULL,NULL,NULL,NULL),
(568,'http://tintuc6.maugiaodien.com/wp-content/uploads/2019/04/huong-dan-tao-va-toi-uu-quang-cao-tren-instagram-186-9.jpg',186,0,'image-ex',29,NULL,NULL,NULL,NULL,NULL,NULL),
(569,'http://tintuc6.maugiaodien.com/wp-content/uploads/2019/04/huong-dan-tao-va-toi-uu-quang-cao-tren-instagram-186-10.jpg',186,0,'image-ex',29,NULL,NULL,NULL,NULL,NULL,NULL),
(570,'http://tintuc6.maugiaodien.com/wp-content/uploads/2019/04/huong-dan-tao-va-toi-uu-quang-cao-tren-instagram-186-11.jpg',186,0,'image-ex',29,NULL,NULL,NULL,NULL,NULL,NULL),
(571,'http://tintuc6.maugiaodien.com/wp-content/uploads/2019/04/chien-luoc-seo-khong-backlink-va-lien-ket-noi-bo-201.jpg',201,0,'image-ex',4,NULL,NULL,NULL,NULL,NULL,NULL);
/*!40000 ALTER TABLE `wp_yoast_seo_links` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `wp_yoast_seo_meta`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_yoast_seo_meta` (
  `object_id` bigint(20) unsigned NOT NULL,
  `internal_link_count` int(10) unsigned DEFAULT NULL,
  `incoming_link_count` int(10) unsigned DEFAULT NULL,
  UNIQUE KEY `object_id` (`object_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `wp_yoast_seo_meta` WRITE;
/*!40000 ALTER TABLE `wp_yoast_seo_meta` DISABLE KEYS */;
INSERT INTO `wp_yoast_seo_meta` VALUES
(1,0,0),
(2,0,0),
(6,0,0),
(10,0,0),
(11,0,0),
(12,0,0),
(15,0,0),
(17,0,0),
(18,0,0),
(19,0,0),
(20,0,0),
(23,0,0),
(24,0,0),
(25,0,0),
(26,0,0),
(27,0,0),
(28,0,0),
(29,0,0),
(30,0,0),
(31,0,0),
(41,0,0),
(42,0,0),
(46,0,0),
(47,0,0),
(48,0,0),
(49,0,0),
(50,0,0),
(51,0,0),
(52,0,0),
(53,0,0),
(54,0,0),
(55,0,0),
(56,0,0),
(57,0,0),
(61,0,0),
(62,0,0),
(63,0,0),
(65,0,0),
(67,0,0),
(69,0,0),
(70,0,0),
(71,0,0),
(72,0,0),
(73,0,0),
(74,0,0),
(75,0,0),
(76,0,0),
(77,0,0),
(78,0,0),
(79,0,0),
(80,0,0),
(81,0,0),
(82,0,0),
(83,0,0),
(84,0,0),
(85,0,0),
(86,0,0),
(87,0,0),
(93,0,0),
(96,0,0),
(99,0,0),
(100,0,0),
(103,0,5),
(116,0,5),
(121,0,0),
(125,0,0),
(127,0,0),
(128,0,0),
(129,0,0),
(130,0,0),
(132,0,0),
(133,0,0),
(134,0,0),
(135,0,0),
(136,0,0),
(137,14,0),
(144,0,0),
(145,0,0),
(146,0,0),
(147,5,0),
(152,0,0),
(153,0,0),
(157,0,0),
(158,0,5),
(167,0,5),
(171,0,5),
(179,0,15),
(183,0,10),
(186,0,10),
(201,0,10),
(209,14,0),
(212,0,0),
(213,0,0),
(214,0,0),
(215,0,0),
(216,0,0),
(217,14,0),
(220,14,0),
(223,14,0),
(230,0,0),
(232,0,0);
/*!40000 ALTER TABLE `wp_yoast_seo_meta` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

