-- Blog 数据库结构
-- 用法：先建库，再导入本文件
--   CREATE DATABASE blog CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
--   mysql -u root -p blog < sql/schema.sql
--
-- 字段依据当前 PHP 源码中的实际 SQL 语句整理（users.php、article.php、
-- article_add.php、articles_list.php、comments_list.php、user_avatar.php）。

SET NAMES utf8mb4;

CREATE TABLE IF NOT EXISTS `users` (
  `id`       INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `username` VARCHAR(64)  NOT NULL,
  `password` VARCHAR(255) NOT NULL COMMENT '当前为明文比对，见 README「已知限制」',
  `email`    VARCHAR(255) NOT NULL DEFAULT '',
  `avatar`   VARCHAR(255) NOT NULL DEFAULT '',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_username` (`username`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `articles` (
  `id`      INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `title`   VARCHAR(255) NOT NULL,
  `author`  VARCHAR(64)  NOT NULL DEFAULT '',
  `content` LONGTEXT     NOT NULL,
  `time`    DATETIME     NOT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_time` (`time`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `comments` (
  `id`         INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `article_id` INT UNSIGNED NOT NULL,
  `nick`       VARCHAR(64)  NOT NULL DEFAULT '',
  `email`      VARCHAR(255) NOT NULL DEFAULT '',
  `content`    TEXT         NOT NULL,
  `time`       DATETIME     NOT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_article` (`article_id`),
  CONSTRAINT `fk_comments_article` FOREIGN KEY (`article_id`)
    REFERENCES `articles` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
