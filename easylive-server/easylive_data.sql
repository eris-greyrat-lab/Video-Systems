/*
 Navicat Premium Data Transfer

 Source Server         : localhost
 Source Server Type    : MySQL
 Source Server Version : 50739 (5.7.39-log)
 Source Host           : localhost:3306
 Source Schema         : easylive2026

 Target Server Type    : MySQL
 Target Server Version : 50739 (5.7.39-log)
 File Encoding         : 65001

 Date: 09/03/2026 09:39:09
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for category_info
-- ----------------------------
DROP TABLE IF EXISTS `category_info`;
CREATE TABLE `category_info`  (
  `category_id` int(11) NOT NULL AUTO_INCREMENT COMMENT '自增分类ID',
  `category_code` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '分类编码',
  `category_name` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '分类名称',
  `p_category_id` int(11) NOT NULL COMMENT '父级分类ID',
  `icon` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '图标',
  `background` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '背景图',
  `sort` tinyint(4) NOT NULL COMMENT '排序号',
  PRIMARY KEY (`category_id`) USING BTREE,
  UNIQUE INDEX `idx_key_category_code`(`category_code`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 34 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '分类信息' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of category_info
-- ----------------------------
INSERT INTO `category_info` VALUES (1, 'coder', '编程', 0, 'cover/20240803/pyPJsV54H6SMxnx8sN0bw6kfKHSVM3.png', '', 2);
INSERT INTO `category_info` VALUES (2, 'film', '电影', 0, 'cover/20240803/9JCIX15V0hBQjsZXlwOMbPAsGDLPPy.png', '', 9);
INSERT INTO `category_info` VALUES (3, 'animation', '动画', 0, 'cover/20240803/00YYyBbC4UnHrKRJnpn8r88RMxEB3V.png', '', 8);
INSERT INTO `category_info` VALUES (4, 'cate', '美食', 0, 'cover/20240803/EgwCf4T9NcOq0HbwUUbEboSEwIvq1p.png', '', 5);
INSERT INTO `category_info` VALUES (5, 'java', 'Java', 1, '', '', 2);
INSERT INTO `category_info` VALUES (7, 'car', '汽车', 0, 'cover/20240803/zUByiYX56H0FRXov6QrwhU4jOVX8B7.png', '', 6);
INSERT INTO `category_info` VALUES (8, 'motion', '运动', 0, 'cover/20240803/aYqFujjP6u0j468wS3xuJlffjBVXof.png', '', 4);
INSERT INTO `category_info` VALUES (9, 'music', '音乐', 0, 'cover/20240803/LdSn9gsXx2CRGy5xGTbDzfBDxnzRVN.png', '', 7);
INSERT INTO `category_info` VALUES (10, 'knowledge', '知识', 0, 'cover/20240803/CHOLPkSZhVVW8x3dn66doZvOqplIgm.png', '', 10);
INSERT INTO `category_info` VALUES (11, 'funny', '搞笑', 0, 'cover/20240720/kFMMDS5iU2BiPRfsNzqmKEN8qh4vAu.png', NULL, 12);
INSERT INTO `category_info` VALUES (12, 'playlet', '短剧', 0, 'cover/20240803/klrfS6Rm35oc2dnGLZGLKXjRwRdPGT.png', '', 13);
INSERT INTO `category_info` VALUES (13, 'game', '游戏', 0, 'cover/20240720/olp8e9d0VHNg3GJBQnEcIeekSeYVbi.png', NULL, 11);
INSERT INTO `category_info` VALUES (14, 'outdoors', '户外', 0, 'cover/20240803/fHB6dY3UDeUripfoMN3HduGD6rTuZ0.png', '', 14);
INSERT INTO `category_info` VALUES (15, 'vlog', 'VLOG', 0, 'cover/20240803/5SqU2isb3tZZnJwIa3FmYEPf2YnoyK.png', '', 20);
INSERT INTO `category_info` VALUES (16, 'information', '资讯', 0, 'cover/20240803/y4gTqkcEnSDj9AjwZDDSURWfHxXAe9.png', '', 15);
INSERT INTO `category_info` VALUES (17, 'life', '生活', 0, 'cover/20240803/wLl7D53MnMaFAjzGXqJTpQH4zEttFQ.png', '', 16);
INSERT INTO `category_info` VALUES (18, 'documentary', '纪录片', 0, 'cover/20240803/9oPbpvxPj4h3CAHskaPB7JGKQfAVMW.png', '', 17);
INSERT INTO `category_info` VALUES (19, 'tech', '科技', 0, 'cover/20240803/Btxf9ckRXzmivAZWVdm6h4V2ArqZS1.png', '', 18);
INSERT INTO `category_info` VALUES (20, 'dance', '舞蹈', 0, 'cover/20240803/Qywya6geE1NYgcb6KySJVerz58SjUu.png', '', 19);
INSERT INTO `category_info` VALUES (21, 'vue', 'Vue', 1, NULL, NULL, 3);
INSERT INTO `category_info` VALUES (22, 'database', '数据库', 1, NULL, NULL, 6);
INSERT INTO `category_info` VALUES (23, 'linux', 'Linux', 1, NULL, NULL, 7);
INSERT INTO `category_info` VALUES (24, 'css', 'CSS', 1, NULL, NULL, 4);
INSERT INTO `category_info` VALUES (25, 'js', 'Javascript', 1, NULL, NULL, 5);
INSERT INTO `category_info` VALUES (27, 'football', '足球', 8, NULL, NULL, 2);
INSERT INTO `category_info` VALUES (28, 'fitness', '健身', 8, NULL, NULL, 3);
INSERT INTO `category_info` VALUES (29, 'food-making', '美食制作', 4, '', '', 1);
INSERT INTO `category_info` VALUES (30, 'food-evaluation', '美食测评', 4, '', '', 2);
INSERT INTO `category_info` VALUES (31, 'ai', '人工智能', 0, 'cover/20240803/BF2I4Byj8sqYwhmmzECsjPw7MByV4u.png', '', 3);
INSERT INTO `category_info` VALUES (32, 'large-model', '大模型', 31, NULL, NULL, 1);
INSERT INTO `category_info` VALUES (33, 'chatgpt', 'ChatGpt', 31, NULL, NULL, 2);

-- ----------------------------
-- Table structure for statistics_info
-- ----------------------------
DROP TABLE IF EXISTS `statistics_info`;
CREATE TABLE `statistics_info`  (
  `statistics_date` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '统计日期',
  `user_id` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '用户ID',
  `data_type` tinyint(1) NOT NULL COMMENT '数据统计类型',
  `statistics_count` int(11) NULL DEFAULT NULL COMMENT '统计数量',
  PRIMARY KEY (`statistics_date`, `user_id`, `data_type`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '数据统计' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of statistics_info
-- ----------------------------
INSERT INTO `statistics_info` VALUES ('2025-04-08', '7109672728', 0, 4);
INSERT INTO `statistics_info` VALUES ('2025-04-08', '8109639716', 0, 3);
INSERT INTO `statistics_info` VALUES ('2025-04-09', '3468294921', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-04-09', '6000280342', 0, 33);
INSERT INTO `statistics_info` VALUES ('2025-04-09', '8109639716', 0, 4);
INSERT INTO `statistics_info` VALUES ('2025-04-09', '9259306097', 0, 3);
INSERT INTO `statistics_info` VALUES ('2025-04-10', '2966552614', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-04-10', '3468294921', 0, 2);
INSERT INTO `statistics_info` VALUES ('2025-04-10', '6000280342', 0, 34);
INSERT INTO `statistics_info` VALUES ('2025-04-10', '7109672728', 0, 5);
INSERT INTO `statistics_info` VALUES ('2025-04-10', '7109672728', 1, 1);
INSERT INTO `statistics_info` VALUES ('2025-04-10', '7109672728', 4, 1);
INSERT INTO `statistics_info` VALUES ('2025-04-10', '7109672728', 5, 1);
INSERT INTO `statistics_info` VALUES ('2025-04-10', '7448780492', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-04-10', '8109639716', 0, 2);
INSERT INTO `statistics_info` VALUES ('2025-04-10', '9259306097', 0, 2);
INSERT INTO `statistics_info` VALUES ('2025-04-11', '2966552614', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-04-11', '3468294921', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-04-11', '6000280342', 0, 30);
INSERT INTO `statistics_info` VALUES ('2025-04-11', '6000280342', 1, 1);
INSERT INTO `statistics_info` VALUES ('2025-04-11', '6000280342', 2, 1);
INSERT INTO `statistics_info` VALUES ('2025-04-11', '6000280342', 4, 1);
INSERT INTO `statistics_info` VALUES ('2025-04-11', '6000280342', 5, 1);
INSERT INTO `statistics_info` VALUES ('2025-04-11', '7262267689', 0, 2);
INSERT INTO `statistics_info` VALUES ('2025-04-11', '8109639716', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-04-11', '9259306097', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-04-12', '6000280342', 0, 30);
INSERT INTO `statistics_info` VALUES ('2025-04-12', '7109672728', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-04-12', '7448780492', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-04-12', '8109639716', 0, 9);
INSERT INTO `statistics_info` VALUES ('2025-04-12', '9259306097', 0, 7);
INSERT INTO `statistics_info` VALUES ('2025-04-13', '3468294921', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-04-13', '6000280342', 0, 37);
INSERT INTO `statistics_info` VALUES ('2025-04-13', '7448780492', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-04-14', '2966552614', 0, 4);
INSERT INTO `statistics_info` VALUES ('2025-04-14', '3468294921', 0, 3);
INSERT INTO `statistics_info` VALUES ('2025-04-14', '6000280342', 0, 78);
INSERT INTO `statistics_info` VALUES ('2025-04-14', '6000280342', 1, 1);
INSERT INTO `statistics_info` VALUES ('2025-04-14', '6000280342', 3, 1);
INSERT INTO `statistics_info` VALUES ('2025-04-14', '7109672728', 0, 3);
INSERT INTO `statistics_info` VALUES ('2025-04-14', '7262267689', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-04-14', '7448780492', 0, 2);
INSERT INTO `statistics_info` VALUES ('2025-04-14', '8109639716', 0, 5);
INSERT INTO `statistics_info` VALUES ('2025-04-14', '9259306097', 0, 5);
INSERT INTO `statistics_info` VALUES ('2025-04-15', '2966552614', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-04-15', '3468294921', 0, 2);
INSERT INTO `statistics_info` VALUES ('2025-04-15', '6000280342', 0, 54);
INSERT INTO `statistics_info` VALUES ('2025-04-15', '6000280342', 1, 1);
INSERT INTO `statistics_info` VALUES ('2025-04-15', '6000280342', 4, 1);
INSERT INTO `statistics_info` VALUES ('2025-04-15', '7109672728', 0, 4);
INSERT INTO `statistics_info` VALUES ('2025-04-15', '7448780492', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-04-15', '8109639716', 0, 3);
INSERT INTO `statistics_info` VALUES ('2025-04-15', '9259306097', 0, 4);
INSERT INTO `statistics_info` VALUES ('2025-04-15', '9259306097', 1, 1);
INSERT INTO `statistics_info` VALUES ('2025-04-16', '2966552614', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-04-16', '3468294921', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-04-16', '6000280342', 0, 57);
INSERT INTO `statistics_info` VALUES ('2025-04-16', '6000280342', 2, 1);
INSERT INTO `statistics_info` VALUES ('2025-04-16', '7109672728', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-04-16', '7262267689', 0, 2);
INSERT INTO `statistics_info` VALUES ('2025-04-16', '7448780492', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-04-16', '8109639716', 0, 4);
INSERT INTO `statistics_info` VALUES ('2025-04-17', '6000280342', 0, 53);
INSERT INTO `statistics_info` VALUES ('2025-04-17', '6000280342', 2, 1);
INSERT INTO `statistics_info` VALUES ('2025-04-17', '6000280342', 3, 1);
INSERT INTO `statistics_info` VALUES ('2025-04-17', '6000280342', 5, 2);
INSERT INTO `statistics_info` VALUES ('2025-04-17', '7109672728', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-04-17', '7262267689', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-04-18', '6000280342', 0, 29);
INSERT INTO `statistics_info` VALUES ('2025-04-18', '6000280342', 1, 1);
INSERT INTO `statistics_info` VALUES ('2025-04-18', '6000280342', 2, 1);
INSERT INTO `statistics_info` VALUES ('2025-04-18', '6000280342', 5, 2);
INSERT INTO `statistics_info` VALUES ('2025-04-18', '7109672728', 0, 2);
INSERT INTO `statistics_info` VALUES ('2025-04-18', '7262267689', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-04-18', '8109639716', 0, 5);
INSERT INTO `statistics_info` VALUES ('2025-04-19', '2966552614', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-04-19', '3468294921', 0, 2);
INSERT INTO `statistics_info` VALUES ('2025-04-19', '6000280342', 0, 27);
INSERT INTO `statistics_info` VALUES ('2025-04-19', '6000280342', 1, 1);
INSERT INTO `statistics_info` VALUES ('2025-04-19', '6000280342', 5, 1);
INSERT INTO `statistics_info` VALUES ('2025-04-19', '8388663345', 0, 2);
INSERT INTO `statistics_info` VALUES ('2025-04-19', '9259306097', 0, 2);
INSERT INTO `statistics_info` VALUES ('2025-04-20', '3468294921', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-04-20', '6000280342', 0, 32);
INSERT INTO `statistics_info` VALUES ('2025-04-20', '7448780492', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-04-20', '8109639716', 0, 3);
INSERT INTO `statistics_info` VALUES ('2025-04-21', '2966552614', 0, 2);
INSERT INTO `statistics_info` VALUES ('2025-04-21', '6000280342', 0, 45);
INSERT INTO `statistics_info` VALUES ('2025-04-21', '7109672728', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-04-21', '7262267689', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-04-21', '8109639716', 0, 7);
INSERT INTO `statistics_info` VALUES ('2025-04-22', '6000280342', 0, 59);
INSERT INTO `statistics_info` VALUES ('2025-04-22', '7109672728', 0, 2);
INSERT INTO `statistics_info` VALUES ('2025-04-22', '7448780492', 0, 3);
INSERT INTO `statistics_info` VALUES ('2025-04-22', '8109639716', 0, 3);
INSERT INTO `statistics_info` VALUES ('2025-04-22', '8388663345', 0, 6);
INSERT INTO `statistics_info` VALUES ('2025-04-22', '9259306097', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-04-23', '6000280342', 0, 49);
INSERT INTO `statistics_info` VALUES ('2025-04-23', '7109672728', 0, 2);
INSERT INTO `statistics_info` VALUES ('2025-04-23', '7262267689', 0, 2);
INSERT INTO `statistics_info` VALUES ('2025-04-23', '7448780492', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-04-23', '8109639716', 0, 4);
INSERT INTO `statistics_info` VALUES ('2025-04-23', '8388663345', 0, 2);
INSERT INTO `statistics_info` VALUES ('2025-04-23', '9259306097', 0, 2);
INSERT INTO `statistics_info` VALUES ('2025-04-24', '2966552614', 0, 3);
INSERT INTO `statistics_info` VALUES ('2025-04-24', '3468294921', 0, 2);
INSERT INTO `statistics_info` VALUES ('2025-04-24', '6000280342', 0, 52);
INSERT INTO `statistics_info` VALUES ('2025-04-24', '7109672728', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-04-24', '7262267689', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-04-24', '8109639716', 0, 5);
INSERT INTO `statistics_info` VALUES ('2025-04-24', '8388663345', 0, 2);
INSERT INTO `statistics_info` VALUES ('2025-04-25', '3468294921', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-04-25', '6000280342', 0, 40);
INSERT INTO `statistics_info` VALUES ('2025-04-25', '6000280342', 5, 1);
INSERT INTO `statistics_info` VALUES ('2025-04-25', '7262267689', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-04-25', '7448780492', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-04-25', '8109639716', 0, 2);
INSERT INTO `statistics_info` VALUES ('2025-04-25', '8388663345', 0, 2);
INSERT INTO `statistics_info` VALUES ('2025-04-25', '9259306097', 0, 2);
INSERT INTO `statistics_info` VALUES ('2025-04-26', '2966552614', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-04-26', '3468294921', 0, 2);
INSERT INTO `statistics_info` VALUES ('2025-04-26', '6000280342', 0, 65);
INSERT INTO `statistics_info` VALUES ('2025-04-26', '6000280342', 1, 1);
INSERT INTO `statistics_info` VALUES ('2025-04-26', '6000280342', 2, 3);
INSERT INTO `statistics_info` VALUES ('2025-04-26', '6000280342', 3, 2);
INSERT INTO `statistics_info` VALUES ('2025-04-26', '6000280342', 4, 4);
INSERT INTO `statistics_info` VALUES ('2025-04-26', '6000280342', 5, 5);
INSERT INTO `statistics_info` VALUES ('2025-04-26', '7109672728', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-04-26', '7448780492', 0, 3);
INSERT INTO `statistics_info` VALUES ('2025-04-26', '8109639716', 0, 6);
INSERT INTO `statistics_info` VALUES ('2025-04-26', '8388663345', 0, 6);
INSERT INTO `statistics_info` VALUES ('2025-04-27', '2966552614', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-04-27', '6000280342', 0, 64);
INSERT INTO `statistics_info` VALUES ('2025-04-27', '6000280342', 5, 1);
INSERT INTO `statistics_info` VALUES ('2025-04-27', '7109672728', 0, 3);
INSERT INTO `statistics_info` VALUES ('2025-04-27', '8109639716', 0, 7);
INSERT INTO `statistics_info` VALUES ('2025-04-27', '8388663345', 0, 6);
INSERT INTO `statistics_info` VALUES ('2025-04-27', '8388663345', 2, 1);
INSERT INTO `statistics_info` VALUES ('2025-04-27', '8388663345', 3, 1);
INSERT INTO `statistics_info` VALUES ('2025-04-27', '8388663345', 4, 1);
INSERT INTO `statistics_info` VALUES ('2025-04-27', '8388663345', 5, 2);
INSERT INTO `statistics_info` VALUES ('2025-04-27', '9259306097', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-04-28', '2966552614', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-04-28', '3468294921', 0, 2);
INSERT INTO `statistics_info` VALUES ('2025-04-28', '6000280342', 0, 36);
INSERT INTO `statistics_info` VALUES ('2025-04-28', '6000280342', 5, 1);
INSERT INTO `statistics_info` VALUES ('2025-04-28', '8109639716', 0, 2);
INSERT INTO `statistics_info` VALUES ('2025-04-28', '9259306097', 0, 3);
INSERT INTO `statistics_info` VALUES ('2025-04-29', '3468294921', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-04-29', '6000280342', 0, 19);
INSERT INTO `statistics_info` VALUES ('2025-04-29', '6000280342', 1, 1);
INSERT INTO `statistics_info` VALUES ('2025-04-29', '6000280342', 3, 1);
INSERT INTO `statistics_info` VALUES ('2025-04-29', '9259306097', 0, 3);
INSERT INTO `statistics_info` VALUES ('2025-04-30', '6000280342', 0, 21);
INSERT INTO `statistics_info` VALUES ('2025-04-30', '7262267689', 0, 2);
INSERT INTO `statistics_info` VALUES ('2025-04-30', '8388663345', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-04-30', '9259306097', 0, 2);
INSERT INTO `statistics_info` VALUES ('2025-05-01', '6000280342', 0, 11);
INSERT INTO `statistics_info` VALUES ('2025-05-01', '8388663345', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-05-01', '9259306097', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-05-02', '0150775113', 1, 1);
INSERT INTO `statistics_info` VALUES ('2025-05-02', '2966552614', 0, 2);
INSERT INTO `statistics_info` VALUES ('2025-05-02', '3468294921', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-05-02', '6000280342', 0, 26);
INSERT INTO `statistics_info` VALUES ('2025-05-02', '7109672728', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-05-02', '8109639716', 0, 2);
INSERT INTO `statistics_info` VALUES ('2025-05-02', '8388663345', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-05-02', '9259306097', 0, 2);
INSERT INTO `statistics_info` VALUES ('2025-05-03', '3468294921', 0, 2);
INSERT INTO `statistics_info` VALUES ('2025-05-03', '6000280342', 0, 50);
INSERT INTO `statistics_info` VALUES ('2025-05-03', '7109672728', 0, 2);
INSERT INTO `statistics_info` VALUES ('2025-05-03', '7262267689', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-05-03', '8109639716', 0, 6);
INSERT INTO `statistics_info` VALUES ('2025-05-03', '8388663345', 0, 2);
INSERT INTO `statistics_info` VALUES ('2025-05-03', '9259306097', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-05-04', '3468294921', 0, 2);
INSERT INTO `statistics_info` VALUES ('2025-05-04', '6000280342', 0, 41);
INSERT INTO `statistics_info` VALUES ('2025-05-04', '6000280342', 1, 1);
INSERT INTO `statistics_info` VALUES ('2025-05-04', '7109672728', 0, 2);
INSERT INTO `statistics_info` VALUES ('2025-05-04', '7262267689', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-05-04', '8109639716', 0, 5);
INSERT INTO `statistics_info` VALUES ('2025-05-04', '8388663345', 0, 6);
INSERT INTO `statistics_info` VALUES ('2025-05-04', '8388663345', 3, 1);
INSERT INTO `statistics_info` VALUES ('2025-05-04', '8388663345', 4, 1);
INSERT INTO `statistics_info` VALUES ('2025-05-04', '8388663345', 5, 1);
INSERT INTO `statistics_info` VALUES ('2025-05-04', '9259306097', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-05-05', '2966552614', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-05-05', '6000280342', 0, 35);
INSERT INTO `statistics_info` VALUES ('2025-05-05', '7109672728', 0, 3);
INSERT INTO `statistics_info` VALUES ('2025-05-05', '7262267689', 0, 2);
INSERT INTO `statistics_info` VALUES ('2025-05-05', '8109639716', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-05-06', '2966552614', 0, 2);
INSERT INTO `statistics_info` VALUES ('2025-05-06', '6000280342', 0, 53);
INSERT INTO `statistics_info` VALUES ('2025-05-06', '6000280342', 5, 2);
INSERT INTO `statistics_info` VALUES ('2025-05-06', '7109672728', 0, 3);
INSERT INTO `statistics_info` VALUES ('2025-05-06', '7262267689', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-05-06', '7448780492', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-05-06', '8109639716', 0, 4);
INSERT INTO `statistics_info` VALUES ('2025-05-06', '8388663345', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-05-06', '9259306097', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-05-07', '2966552614', 0, 2);
INSERT INTO `statistics_info` VALUES ('2025-05-07', '3468294921', 0, 2);
INSERT INTO `statistics_info` VALUES ('2025-05-07', '6000280342', 0, 46);
INSERT INTO `statistics_info` VALUES ('2025-05-07', '7109672728', 0, 4);
INSERT INTO `statistics_info` VALUES ('2025-05-07', '7262267689', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-05-07', '7448780492', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-05-07', '8388663345', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-05-07', '9259306097', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-05-08', '2966552614', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-05-08', '3468294921', 0, 2);
INSERT INTO `statistics_info` VALUES ('2025-05-08', '6000280342', 0, 73);
INSERT INTO `statistics_info` VALUES ('2025-05-08', '6000280342', 1, 2);
INSERT INTO `statistics_info` VALUES ('2025-05-08', '6000280342', 2, 1);
INSERT INTO `statistics_info` VALUES ('2025-05-08', '6000280342', 3, 2);
INSERT INTO `statistics_info` VALUES ('2025-05-08', '6000280342', 4, 4);
INSERT INTO `statistics_info` VALUES ('2025-05-08', '7109672728', 0, 2);
INSERT INTO `statistics_info` VALUES ('2025-05-08', '7109672728', 2, 1);
INSERT INTO `statistics_info` VALUES ('2025-05-08', '7109672728', 3, 1);
INSERT INTO `statistics_info` VALUES ('2025-05-08', '7109672728', 4, 1);
INSERT INTO `statistics_info` VALUES ('2025-05-08', '7262267689', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-05-08', '8109639716', 0, 4);
INSERT INTO `statistics_info` VALUES ('2025-05-08', '9259306097', 0, 2);
INSERT INTO `statistics_info` VALUES ('2025-05-09', '2966552614', 0, 2);
INSERT INTO `statistics_info` VALUES ('2025-05-09', '2966552614', 3, 1);
INSERT INTO `statistics_info` VALUES ('2025-05-09', '3468294921', 0, 2);
INSERT INTO `statistics_info` VALUES ('2025-05-09', '3468294921', 3, 1);
INSERT INTO `statistics_info` VALUES ('2025-05-09', '6000280342', 0, 76);
INSERT INTO `statistics_info` VALUES ('2025-05-09', '6000280342', 3, 13);
INSERT INTO `statistics_info` VALUES ('2025-05-09', '6000280342', 5, 1);
INSERT INTO `statistics_info` VALUES ('2025-05-09', '7109672728', 0, 2);
INSERT INTO `statistics_info` VALUES ('2025-05-09', '7109672728', 3, 1);
INSERT INTO `statistics_info` VALUES ('2025-05-09', '7262267689', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-05-09', '7448780492', 0, 3);
INSERT INTO `statistics_info` VALUES ('2025-05-09', '8109639716', 0, 8);
INSERT INTO `statistics_info` VALUES ('2025-05-09', '8109639716', 3, 1);
INSERT INTO `statistics_info` VALUES ('2025-05-09', '8388663345', 0, 3);
INSERT INTO `statistics_info` VALUES ('2025-05-09', '8388663345', 3, 1);
INSERT INTO `statistics_info` VALUES ('2025-05-09', '9259306097', 0, 2);
INSERT INTO `statistics_info` VALUES ('2025-05-10', '2966552614', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-05-10', '3468294921', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-05-10', '6000280342', 0, 50);
INSERT INTO `statistics_info` VALUES ('2025-05-10', '7109672728', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-05-10', '7448780492', 0, 4);
INSERT INTO `statistics_info` VALUES ('2025-05-10', '8109639716', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-05-11', '2966552614', 0, 2);
INSERT INTO `statistics_info` VALUES ('2025-05-11', '6000280342', 0, 50);
INSERT INTO `statistics_info` VALUES ('2025-05-11', '7109672728', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-05-11', '7448780492', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-05-11', '8109639716', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-05-11', '8388663345', 0, 2);
INSERT INTO `statistics_info` VALUES ('2025-05-12', '3468294921', 0, 2);
INSERT INTO `statistics_info` VALUES ('2025-05-12', '6000280342', 0, 28);
INSERT INTO `statistics_info` VALUES ('2025-05-12', '7262267689', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-05-12', '7448780492', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-05-12', '8109639716', 0, 10);
INSERT INTO `statistics_info` VALUES ('2025-05-12', '8109639716', 5, 1);
INSERT INTO `statistics_info` VALUES ('2025-05-12', '8388663345', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-05-12', '9259306097', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-05-13', '3468294921', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-05-13', '6000280342', 0, 35);
INSERT INTO `statistics_info` VALUES ('2025-05-13', '7262267689', 0, 2);
INSERT INTO `statistics_info` VALUES ('2025-05-13', '7262267689', 4, 1);
INSERT INTO `statistics_info` VALUES ('2025-05-13', '8109639716', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-05-13', '8388663345', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-05-14', '3468294921', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-05-14', '6000280342', 0, 36);
INSERT INTO `statistics_info` VALUES ('2025-05-14', '6000280342', 5, 5);
INSERT INTO `statistics_info` VALUES ('2025-05-14', '7262267689', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-05-14', '7448780492', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-05-14', '7448780492', 1, 1);
INSERT INTO `statistics_info` VALUES ('2025-05-14', '8109639716', 0, 7);
INSERT INTO `statistics_info` VALUES ('2025-05-14', '9259306097', 0, 2);
INSERT INTO `statistics_info` VALUES ('2025-05-14', '9259306097', 3, 1);
INSERT INTO `statistics_info` VALUES ('2025-05-15', '3468294921', 0, 2);
INSERT INTO `statistics_info` VALUES ('2025-05-15', '6000280342', 0, 31);
INSERT INTO `statistics_info` VALUES ('2025-05-15', '6000280342', 5, 4);
INSERT INTO `statistics_info` VALUES ('2025-05-15', '7448780492', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-05-15', '8109639716', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-05-15', '9259306097', 0, 7);
INSERT INTO `statistics_info` VALUES ('2025-05-16', '3468294921', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-05-16', '6000280342', 0, 15);
INSERT INTO `statistics_info` VALUES ('2025-05-16', '7262267689', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-05-16', '8388663345', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-05-16', '9259306097', 0, 2);
INSERT INTO `statistics_info` VALUES ('2025-05-17', '2966552614', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-05-17', '3468294921', 0, 2);
INSERT INTO `statistics_info` VALUES ('2025-05-17', '3468294921', 2, 1);
INSERT INTO `statistics_info` VALUES ('2025-05-17', '3468294921', 3, 1);
INSERT INTO `statistics_info` VALUES ('2025-05-17', '6000280342', 0, 22);
INSERT INTO `statistics_info` VALUES ('2025-05-17', '8109639716', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-05-17', '8388663345', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-05-17', '9259306097', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-05-18', '6000280342', 0, 21);
INSERT INTO `statistics_info` VALUES ('2025-05-18', '7262267689', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-05-18', '8109639716', 0, 5);
INSERT INTO `statistics_info` VALUES ('2025-05-18', '8388663345', 0, 2);
INSERT INTO `statistics_info` VALUES ('2025-05-18', '8388663345', 2, 1);
INSERT INTO `statistics_info` VALUES ('2025-05-18', '9259306097', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-05-19', '3468294921', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-05-19', '6000280342', 0, 60);
INSERT INTO `statistics_info` VALUES ('2025-05-19', '7109672728', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-05-19', '7262267689', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-05-19', '8109639716', 0, 7);
INSERT INTO `statistics_info` VALUES ('2025-05-19', '8109639716', 2, 1);
INSERT INTO `statistics_info` VALUES ('2025-05-19', '8109639716', 5, 4);
INSERT INTO `statistics_info` VALUES ('2025-05-19', '8388663345', 0, 6);
INSERT INTO `statistics_info` VALUES ('2025-05-19', '9259306097', 0, 2);
INSERT INTO `statistics_info` VALUES ('2025-05-20', '6000280342', 0, 10);
INSERT INTO `statistics_info` VALUES ('2025-05-20', '7109672728', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-05-20', '8109639716', 0, 3);
INSERT INTO `statistics_info` VALUES ('2025-05-20', '8388663345', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-05-21', '3468294921', 0, 2);
INSERT INTO `statistics_info` VALUES ('2025-05-21', '6000280342', 0, 41);
INSERT INTO `statistics_info` VALUES ('2025-05-21', '7262267689', 0, 2);
INSERT INTO `statistics_info` VALUES ('2025-05-21', '8388663345', 0, 3);
INSERT INTO `statistics_info` VALUES ('2025-05-21', '9259306097', 0, 2);
INSERT INTO `statistics_info` VALUES ('2025-05-22', '3468294921', 0, 2);
INSERT INTO `statistics_info` VALUES ('2025-05-22', '6000280342', 0, 33);
INSERT INTO `statistics_info` VALUES ('2025-05-22', '6000280342', 2, 1);
INSERT INTO `statistics_info` VALUES ('2025-05-22', '6000280342', 3, 1);
INSERT INTO `statistics_info` VALUES ('2025-05-22', '6000280342', 4, 2);
INSERT INTO `statistics_info` VALUES ('2025-05-22', '6000280342', 5, 1);
INSERT INTO `statistics_info` VALUES ('2025-05-22', '6906269948', 0, 3);
INSERT INTO `statistics_info` VALUES ('2025-05-22', '8109639716', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-05-22', '8388663345', 0, 5);
INSERT INTO `statistics_info` VALUES ('2025-05-22', '9259306097', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-05-23', '3468294921', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-05-23', '6000280342', 0, 19);
INSERT INTO `statistics_info` VALUES ('2025-05-23', '6906269948', 0, 2);
INSERT INTO `statistics_info` VALUES ('2025-05-24', '2966552614', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-05-24', '3468294921', 0, 2);
INSERT INTO `statistics_info` VALUES ('2025-05-24', '6000280342', 0, 28);
INSERT INTO `statistics_info` VALUES ('2025-05-24', '6906269948', 0, 3);
INSERT INTO `statistics_info` VALUES ('2025-05-24', '6906269948', 2, 1);
INSERT INTO `statistics_info` VALUES ('2025-05-24', '6906269948', 3, 1);
INSERT INTO `statistics_info` VALUES ('2025-05-24', '6906269948', 5, 1);
INSERT INTO `statistics_info` VALUES ('2025-05-24', '7109672728', 0, 3);
INSERT INTO `statistics_info` VALUES ('2025-05-24', '7262267689', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-05-24', '7448780492', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-05-24', '8109639716', 0, 2);
INSERT INTO `statistics_info` VALUES ('2025-05-24', '9259306097', 0, 2);
INSERT INTO `statistics_info` VALUES ('2025-05-25', '2966552614', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-05-25', '3468294921', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-05-25', '6000280342', 0, 19);
INSERT INTO `statistics_info` VALUES ('2025-05-25', '6906269948', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-05-25', '8388663345', 0, 2);
INSERT INTO `statistics_info` VALUES ('2025-05-25', '9259306097', 0, 2);
INSERT INTO `statistics_info` VALUES ('2025-05-26', '3468294921', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-05-26', '6000280342', 0, 36);
INSERT INTO `statistics_info` VALUES ('2025-05-26', '6906269948', 0, 4);
INSERT INTO `statistics_info` VALUES ('2025-05-26', '7262267689', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-05-26', '8109639716', 0, 4);
INSERT INTO `statistics_info` VALUES ('2025-05-26', '8388663345', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-05-26', '9259306097', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-05-27', '3468294921', 0, 2);
INSERT INTO `statistics_info` VALUES ('2025-05-27', '6000280342', 0, 50);
INSERT INTO `statistics_info` VALUES ('2025-05-27', '6000280342', 3, 2);
INSERT INTO `statistics_info` VALUES ('2025-05-27', '6000280342', 5, 3);
INSERT INTO `statistics_info` VALUES ('2025-05-27', '6906269948', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-05-27', '7109672728', 0, 4);
INSERT INTO `statistics_info` VALUES ('2025-05-27', '7448780492', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-05-27', '8109639716', 0, 4);
INSERT INTO `statistics_info` VALUES ('2025-05-28', '2966552614', 0, 4);
INSERT INTO `statistics_info` VALUES ('2025-05-28', '6000280342', 0, 45);
INSERT INTO `statistics_info` VALUES ('2025-05-28', '6000280342', 2, 1);
INSERT INTO `statistics_info` VALUES ('2025-05-28', '6000280342', 4, 2);
INSERT INTO `statistics_info` VALUES ('2025-05-28', '6000280342', 5, 1);
INSERT INTO `statistics_info` VALUES ('2025-05-28', '6906269948', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-05-28', '7109672728', 0, 3);
INSERT INTO `statistics_info` VALUES ('2025-05-28', '7448780492', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-05-28', '8109639716', 0, 2);
INSERT INTO `statistics_info` VALUES ('2025-05-28', '9259306097', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-05-29', '6000280342', 0, 67);
INSERT INTO `statistics_info` VALUES ('2025-05-29', '6906269948', 0, 2);
INSERT INTO `statistics_info` VALUES ('2025-05-29', '7262267689', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-05-29', '7448780492', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-05-29', '8109639716', 0, 4);
INSERT INTO `statistics_info` VALUES ('2025-05-29', '9259306097', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-05-30', '2966552614', 0, 2);
INSERT INTO `statistics_info` VALUES ('2025-05-30', '6000280342', 0, 32);
INSERT INTO `statistics_info` VALUES ('2025-05-30', '6906269948', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-05-30', '7109672728', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-05-30', '7448780492', 0, 2);
INSERT INTO `statistics_info` VALUES ('2025-05-30', '8109639716', 0, 2);
INSERT INTO `statistics_info` VALUES ('2025-05-30', '9259306097', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-05-31', '6000280342', 0, 17);
INSERT INTO `statistics_info` VALUES ('2025-05-31', '7109672728', 0, 2);
INSERT INTO `statistics_info` VALUES ('2025-06-01', '2966552614', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-06-01', '6000280342', 0, 20);
INSERT INTO `statistics_info` VALUES ('2025-06-01', '6000280342', 2, 1);
INSERT INTO `statistics_info` VALUES ('2025-06-01', '6906269948', 0, 3);
INSERT INTO `statistics_info` VALUES ('2025-06-01', '8109639716', 0, 3);
INSERT INTO `statistics_info` VALUES ('2025-06-02', '2966552614', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-06-02', '6000280342', 0, 33);
INSERT INTO `statistics_info` VALUES ('2025-06-02', '6000280342', 2, 1);
INSERT INTO `statistics_info` VALUES ('2025-06-02', '8109639716', 0, 4);
INSERT INTO `statistics_info` VALUES ('2025-06-03', '3468294921', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-06-03', '6000280342', 0, 50);
INSERT INTO `statistics_info` VALUES ('2025-06-03', '6000280342', 2, 1);
INSERT INTO `statistics_info` VALUES ('2025-06-03', '7109672728', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-06-03', '7262267689', 0, 2);
INSERT INTO `statistics_info` VALUES ('2025-06-03', '7262267689', 2, 1);
INSERT INTO `statistics_info` VALUES ('2025-06-03', '7262267689', 3, 1);
INSERT INTO `statistics_info` VALUES ('2025-06-03', '7262267689', 5, 1);
INSERT INTO `statistics_info` VALUES ('2025-06-03', '7448780492', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-06-03', '8109639716', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-06-03', '9259306097', 0, 2);
INSERT INTO `statistics_info` VALUES ('2025-06-04', '6000280342', 0, 47);
INSERT INTO `statistics_info` VALUES ('2025-06-04', '6000280342', 1, 1);
INSERT INTO `statistics_info` VALUES ('2025-06-04', '6906269948', 0, 2);
INSERT INTO `statistics_info` VALUES ('2025-06-04', '7109672728', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-06-04', '7262267689', 0, 3);
INSERT INTO `statistics_info` VALUES ('2025-06-04', '7448780492', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-06-04', '8109639716', 0, 3);
INSERT INTO `statistics_info` VALUES ('2025-06-04', '8109639716', 2, 1);
INSERT INTO `statistics_info` VALUES ('2025-06-04', '8109639716', 5, 1);
INSERT INTO `statistics_info` VALUES ('2025-06-04', '8388663345', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-06-04', '9259306097', 0, 5);
INSERT INTO `statistics_info` VALUES ('2025-06-05', '2966552614', 0, 4);
INSERT INTO `statistics_info` VALUES ('2025-06-05', '3468294921', 0, 2);
INSERT INTO `statistics_info` VALUES ('2025-06-05', '6000280342', 0, 23);
INSERT INTO `statistics_info` VALUES ('2025-06-05', '6000280342', 4, 1);
INSERT INTO `statistics_info` VALUES ('2025-06-05', '6906269948', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-06-05', '7109672728', 0, 2);
INSERT INTO `statistics_info` VALUES ('2025-06-05', '7262267689', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-06-05', '7262267689', 4, 1);
INSERT INTO `statistics_info` VALUES ('2025-06-06', '6000280342', 0, 47);
INSERT INTO `statistics_info` VALUES ('2025-06-06', '6000280342', 1, 1);
INSERT INTO `statistics_info` VALUES ('2025-06-06', '6000280342', 4, 2);
INSERT INTO `statistics_info` VALUES ('2025-06-06', '6000280342', 5, 1);
INSERT INTO `statistics_info` VALUES ('2025-06-06', '6906269948', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-06-06', '7448780492', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-06-06', '8109639716', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-06-06', '8388663345', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-06-06', '9259306097', 0, 2);
INSERT INTO `statistics_info` VALUES ('2025-06-07', '2966552614', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-06-07', '3468294921', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-06-07', '6000280342', 0, 25);
INSERT INTO `statistics_info` VALUES ('2025-06-07', '6906269948', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-06-07', '7109672728', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-06-07', '7262267689', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-06-07', '8109639716', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-06-07', '8388663345', 0, 2);
INSERT INTO `statistics_info` VALUES ('2025-06-08', '2966552614', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-06-08', '6000280342', 0, 35);
INSERT INTO `statistics_info` VALUES ('2025-06-08', '6000280342', 3, 1);
INSERT INTO `statistics_info` VALUES ('2025-06-08', '6000280342', 4, 1);
INSERT INTO `statistics_info` VALUES ('2025-06-08', '6000280342', 5, 2);
INSERT INTO `statistics_info` VALUES ('2025-06-08', '6906269948', 0, 2);
INSERT INTO `statistics_info` VALUES ('2025-06-08', '7109672728', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-06-08', '7262267689', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-06-08', '7448780492', 0, 2);
INSERT INTO `statistics_info` VALUES ('2025-06-08', '8109639716', 0, 2);
INSERT INTO `statistics_info` VALUES ('2025-06-08', '8388663345', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-06-08', '9259306097', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-06-09', '3468294921', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-06-09', '6000280342', 0, 24);
INSERT INTO `statistics_info` VALUES ('2025-06-09', '6906269948', 0, 2);
INSERT INTO `statistics_info` VALUES ('2025-06-09', '7109672728', 0, 2);
INSERT INTO `statistics_info` VALUES ('2025-06-09', '8109639716', 0, 4);
INSERT INTO `statistics_info` VALUES ('2025-06-09', '8388663345', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-06-10', '2966552614', 0, 2);
INSERT INTO `statistics_info` VALUES ('2025-06-10', '6000280342', 0, 43);
INSERT INTO `statistics_info` VALUES ('2025-06-10', '6906269948', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-06-10', '7109672728', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-06-10', '7262267689', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-06-10', '7448780492', 0, 2);
INSERT INTO `statistics_info` VALUES ('2025-06-10', '8109639716', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-06-11', '6000280342', 0, 42);
INSERT INTO `statistics_info` VALUES ('2025-06-11', '7109672728', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-06-11', '7262267689', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-06-11', '8109639716', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-06-11', '8388663345', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-06-11', '9259306097', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-06-12', '2966552614', 0, 3);
INSERT INTO `statistics_info` VALUES ('2025-06-12', '3468294921', 0, 2);
INSERT INTO `statistics_info` VALUES ('2025-06-12', '6000280342', 0, 61);
INSERT INTO `statistics_info` VALUES ('2025-06-12', '6906269948', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-06-12', '7109672728', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-06-12', '7262267689', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-06-12', '7448780492', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-06-12', '8109639716', 0, 2);
INSERT INTO `statistics_info` VALUES ('2025-06-12', '8388663345', 0, 4);
INSERT INTO `statistics_info` VALUES ('2025-06-12', '9259306097', 0, 2);
INSERT INTO `statistics_info` VALUES ('2025-06-13', '2966552614', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-06-13', '3468294921', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-06-13', '6000280342', 0, 32);
INSERT INTO `statistics_info` VALUES ('2025-06-13', '6000280342', 1, 1);
INSERT INTO `statistics_info` VALUES ('2025-06-13', '6000280342', 2, 1);
INSERT INTO `statistics_info` VALUES ('2025-06-13', '6000280342', 3, 1);
INSERT INTO `statistics_info` VALUES ('2025-06-13', '6000280342', 4, 4);
INSERT INTO `statistics_info` VALUES ('2025-06-13', '6000280342', 5, 1);
INSERT INTO `statistics_info` VALUES ('2025-06-13', '6906269948', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-06-13', '7109672728', 0, 2);
INSERT INTO `statistics_info` VALUES ('2025-06-13', '7262267689', 0, 6);
INSERT INTO `statistics_info` VALUES ('2025-06-13', '8109639716', 0, 3);
INSERT INTO `statistics_info` VALUES ('2025-06-13', '8388663345', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-06-13', '9259306097', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-06-14', '3468294921', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-06-14', '6000280342', 0, 34);
INSERT INTO `statistics_info` VALUES ('2025-06-14', '6000280342', 1, 1);
INSERT INTO `statistics_info` VALUES ('2025-06-14', '7109672728', 0, 2);
INSERT INTO `statistics_info` VALUES ('2025-06-14', '7448780492', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-06-14', '8109639716', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-06-14', '8388663345', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-06-15', '3468294921', 0, 5);
INSERT INTO `statistics_info` VALUES ('2025-06-15', '3468294921', 5, 2);
INSERT INTO `statistics_info` VALUES ('2025-06-15', '6000280342', 0, 43);
INSERT INTO `statistics_info` VALUES ('2025-06-15', '7109672728', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-06-15', '7448780492', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-06-15', '8109639716', 0, 2);
INSERT INTO `statistics_info` VALUES ('2025-06-16', '3468294921', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-06-16', '6000280342', 0, 40);
INSERT INTO `statistics_info` VALUES ('2025-06-16', '6000280342', 1, 1);
INSERT INTO `statistics_info` VALUES ('2025-06-16', '7109672728', 0, 2);
INSERT INTO `statistics_info` VALUES ('2025-06-16', '7448780492', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-06-16', '8109639716', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-06-17', '2966552614', 0, 2);
INSERT INTO `statistics_info` VALUES ('2025-06-17', '3468294921', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-06-17', '6000280342', 0, 36);
INSERT INTO `statistics_info` VALUES ('2025-06-17', '6906269948', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-06-17', '7109672728', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-06-17', '7448780492', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-06-17', '8109639716', 0, 2);
INSERT INTO `statistics_info` VALUES ('2025-06-17', '8388663345', 0, 3);
INSERT INTO `statistics_info` VALUES ('2025-06-17', '9259306097', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-06-18', '2966552614', 0, 3);
INSERT INTO `statistics_info` VALUES ('2025-06-18', '3468294921', 0, 4);
INSERT INTO `statistics_info` VALUES ('2025-06-18', '3468294921', 5, 1);
INSERT INTO `statistics_info` VALUES ('2025-06-18', '6000280342', 0, 29);
INSERT INTO `statistics_info` VALUES ('2025-06-18', '6000280342', 1, 1);
INSERT INTO `statistics_info` VALUES ('2025-06-18', '7109672728', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-06-18', '8109639716', 0, 2);
INSERT INTO `statistics_info` VALUES ('2025-06-18', '8388663345', 0, 2);
INSERT INTO `statistics_info` VALUES ('2025-06-19', '2966552614', 0, 2);
INSERT INTO `statistics_info` VALUES ('2025-06-19', '3468294921', 0, 3);
INSERT INTO `statistics_info` VALUES ('2025-06-19', '6000280342', 0, 34);
INSERT INTO `statistics_info` VALUES ('2025-06-19', '6000280342', 1, 1);
INSERT INTO `statistics_info` VALUES ('2025-06-19', '6000280342', 5, 1);
INSERT INTO `statistics_info` VALUES ('2025-06-19', '6906269948', 0, 4);
INSERT INTO `statistics_info` VALUES ('2025-06-19', '7109672728', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-06-19', '7262267689', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-06-19', '7448780492', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-06-19', '8109639716', 0, 3);
INSERT INTO `statistics_info` VALUES ('2025-06-20', '3468294921', 0, 4);
INSERT INTO `statistics_info` VALUES ('2025-06-20', '6000280342', 0, 22);
INSERT INTO `statistics_info` VALUES ('2025-06-20', '6000280342', 2, 1);
INSERT INTO `statistics_info` VALUES ('2025-06-20', '6000280342', 3, 1);
INSERT INTO `statistics_info` VALUES ('2025-06-20', '6000280342', 4, 1);
INSERT INTO `statistics_info` VALUES ('2025-06-20', '6906269948', 0, 3);
INSERT INTO `statistics_info` VALUES ('2025-06-20', '7109672728', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-06-20', '7262267689', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-06-20', '8109639716', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-06-20', '8388663345', 0, 2);
INSERT INTO `statistics_info` VALUES ('2025-06-20', '9259306097', 0, 2);
INSERT INTO `statistics_info` VALUES ('2025-06-21', '3468294921', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-06-21', '6000280342', 0, 22);
INSERT INTO `statistics_info` VALUES ('2025-06-21', '6000280342', 1, 1);
INSERT INTO `statistics_info` VALUES ('2025-06-21', '6000280342', 5, 3);
INSERT INTO `statistics_info` VALUES ('2025-06-21', '7109672728', 0, 2);
INSERT INTO `statistics_info` VALUES ('2025-06-21', '7448780492', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-06-21', '8109639716', 0, 3);
INSERT INTO `statistics_info` VALUES ('2025-06-21', '8388663345', 0, 3);
INSERT INTO `statistics_info` VALUES ('2025-06-22', '2966552614', 0, 4);
INSERT INTO `statistics_info` VALUES ('2025-06-22', '3468294921', 0, 2);
INSERT INTO `statistics_info` VALUES ('2025-06-22', '6000280342', 0, 38);
INSERT INTO `statistics_info` VALUES ('2025-06-22', '6000280342', 1, 1);
INSERT INTO `statistics_info` VALUES ('2025-06-22', '7448780492', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-06-22', '8109639716', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-06-22', '8388663345', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-06-23', '2966552614', 0, 3);
INSERT INTO `statistics_info` VALUES ('2025-06-23', '3468294921', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-06-23', '6000280342', 0, 37);
INSERT INTO `statistics_info` VALUES ('2025-06-23', '7109672728', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-06-23', '7262267689', 0, 2);
INSERT INTO `statistics_info` VALUES ('2025-06-23', '8109639716', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-06-23', '8388663345', 0, 2);
INSERT INTO `statistics_info` VALUES ('2025-06-24', '3468294921', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-06-24', '3468294921', 5, 1);
INSERT INTO `statistics_info` VALUES ('2025-06-24', '6000280342', 0, 42);
INSERT INTO `statistics_info` VALUES ('2025-06-24', '6000280342', 1, 1);
INSERT INTO `statistics_info` VALUES ('2025-06-24', '6000280342', 2, 1);
INSERT INTO `statistics_info` VALUES ('2025-06-24', '6000280342', 3, 1);
INSERT INTO `statistics_info` VALUES ('2025-06-24', '6000280342', 4, 2);
INSERT INTO `statistics_info` VALUES ('2025-06-24', '6000280342', 5, 1);
INSERT INTO `statistics_info` VALUES ('2025-06-24', '6906269948', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-06-24', '7109672728', 0, 2);
INSERT INTO `statistics_info` VALUES ('2025-06-24', '7448780492', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-06-24', '8109639716', 0, 2);
INSERT INTO `statistics_info` VALUES ('2025-06-24', '8388663345', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-06-24', '9259306097', 0, 2);
INSERT INTO `statistics_info` VALUES ('2025-06-25', '2966552614', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-06-25', '3468294921', 0, 3);
INSERT INTO `statistics_info` VALUES ('2025-06-25', '3468294921', 5, 2);
INSERT INTO `statistics_info` VALUES ('2025-06-25', '6000280342', 0, 37);
INSERT INTO `statistics_info` VALUES ('2025-06-25', '6000280342', 5, 5);
INSERT INTO `statistics_info` VALUES ('2025-06-25', '6906269948', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-06-25', '7109672728', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-06-25', '7262267689', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-06-25', '8109639716', 0, 6);
INSERT INTO `statistics_info` VALUES ('2025-06-26', '2966552614', 0, 3);
INSERT INTO `statistics_info` VALUES ('2025-06-26', '6000280342', 0, 42);
INSERT INTO `statistics_info` VALUES ('2025-06-26', '6000280342', 1, 1);
INSERT INTO `statistics_info` VALUES ('2025-06-26', '6906269948', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-06-26', '6906269948', 5, 1);
INSERT INTO `statistics_info` VALUES ('2025-06-26', '7109672728', 0, 3);
INSERT INTO `statistics_info` VALUES ('2025-06-26', '7448780492', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-06-26', '8109639716', 0, 4);
INSERT INTO `statistics_info` VALUES ('2025-06-26', '8388663345', 0, 2);
INSERT INTO `statistics_info` VALUES ('2025-06-26', '9259306097', 0, 8);
INSERT INTO `statistics_info` VALUES ('2025-06-27', '2966552614', 0, 2);
INSERT INTO `statistics_info` VALUES ('2025-06-27', '6000280342', 0, 33);
INSERT INTO `statistics_info` VALUES ('2025-06-27', '6906269948', 0, 2);
INSERT INTO `statistics_info` VALUES ('2025-06-27', '7262267689', 0, 2);
INSERT INTO `statistics_info` VALUES ('2025-06-27', '7448780492', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-06-27', '7448780492', 5, 1);
INSERT INTO `statistics_info` VALUES ('2025-06-27', '8109639716', 0, 8);
INSERT INTO `statistics_info` VALUES ('2025-06-27', '8388663345', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-06-27', '9259306097', 0, 3);
INSERT INTO `statistics_info` VALUES ('2025-06-28', '2966552614', 0, 2);
INSERT INTO `statistics_info` VALUES ('2025-06-28', '3468294921', 0, 2);
INSERT INTO `statistics_info` VALUES ('2025-06-28', '6000280342', 0, 35);
INSERT INTO `statistics_info` VALUES ('2025-06-28', '6000280342', 1, 1);
INSERT INTO `statistics_info` VALUES ('2025-06-28', '6906269948', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-06-28', '7109672728', 0, 4);
INSERT INTO `statistics_info` VALUES ('2025-06-28', '7262267689', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-06-28', '7448780492', 0, 4);
INSERT INTO `statistics_info` VALUES ('2025-06-28', '8109639716', 0, 4);
INSERT INTO `statistics_info` VALUES ('2025-06-28', '9259306097', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-06-29', '2966552614', 0, 3);
INSERT INTO `statistics_info` VALUES ('2025-06-29', '6000280342', 0, 51);
INSERT INTO `statistics_info` VALUES ('2025-06-29', '6000280342', 1, 1);
INSERT INTO `statistics_info` VALUES ('2025-06-29', '6906269948', 0, 2);
INSERT INTO `statistics_info` VALUES ('2025-06-29', '6906269948', 4, 1);
INSERT INTO `statistics_info` VALUES ('2025-06-29', '7109672728', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-06-29', '7109672728', 5, 3);
INSERT INTO `statistics_info` VALUES ('2025-06-29', '7262267689', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-06-29', '7448780492', 0, 3);
INSERT INTO `statistics_info` VALUES ('2025-06-29', '8109639716', 0, 5);
INSERT INTO `statistics_info` VALUES ('2025-06-29', '8388663345', 0, 2);
INSERT INTO `statistics_info` VALUES ('2025-06-30', '2966552614', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-06-30', '3468294921', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-06-30', '6000280342', 0, 26);
INSERT INTO `statistics_info` VALUES ('2025-06-30', '7262267689', 0, 2);
INSERT INTO `statistics_info` VALUES ('2025-06-30', '8109639716', 0, 2);
INSERT INTO `statistics_info` VALUES ('2025-06-30', '8388663345', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-06-30', '9259306097', 0, 2);
INSERT INTO `statistics_info` VALUES ('2025-07-01', '2966552614', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-07-01', '3468294921', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-07-01', '6000280342', 0, 20);
INSERT INTO `statistics_info` VALUES ('2025-07-01', '6000280342', 5, 1);
INSERT INTO `statistics_info` VALUES ('2025-07-01', '7109672728', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-07-01', '8109639716', 0, 4);
INSERT INTO `statistics_info` VALUES ('2025-07-01', '9259306097', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-07-02', '2966552614', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-07-02', '6000280342', 0, 35);
INSERT INTO `statistics_info` VALUES ('2025-07-02', '6906269948', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-07-02', '7109672728', 0, 4);
INSERT INTO `statistics_info` VALUES ('2025-07-02', '7262267689', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-07-02', '7448780492', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-07-02', '7448780492', 5, 1);
INSERT INTO `statistics_info` VALUES ('2025-07-02', '8109639716', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-07-02', '8388663345', 0, 3);
INSERT INTO `statistics_info` VALUES ('2025-07-02', '9259306097', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-07-03', '2966552614', 0, 2);
INSERT INTO `statistics_info` VALUES ('2025-07-03', '2966552614', 3, 1);
INSERT INTO `statistics_info` VALUES ('2025-07-03', '2966552614', 4, 2);
INSERT INTO `statistics_info` VALUES ('2025-07-03', '2966552614', 5, 1);
INSERT INTO `statistics_info` VALUES ('2025-07-03', '3468294921', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-07-03', '6000280342', 0, 15);
INSERT INTO `statistics_info` VALUES ('2025-07-03', '7109672728', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-07-03', '8109639716', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-07-03', '9259306097', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-07-04', '3468294921', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-07-04', '6000280342', 0, 18);
INSERT INTO `statistics_info` VALUES ('2025-07-04', '7109672728', 0, 2);
INSERT INTO `statistics_info` VALUES ('2025-07-04', '8388663345', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-07-05', '2966552614', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-07-05', '3468294921', 0, 2);
INSERT INTO `statistics_info` VALUES ('2025-07-05', '6000280342', 0, 32);
INSERT INTO `statistics_info` VALUES ('2025-07-05', '6906269948', 0, 2);
INSERT INTO `statistics_info` VALUES ('2025-07-05', '7448780492', 0, 2);
INSERT INTO `statistics_info` VALUES ('2025-07-05', '8109639716', 0, 2);
INSERT INTO `statistics_info` VALUES ('2025-07-05', '8388663345', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-07-06', '2966552614', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-07-06', '6000280342', 0, 16);
INSERT INTO `statistics_info` VALUES ('2025-07-06', '6000280342', 2, 1);
INSERT INTO `statistics_info` VALUES ('2025-07-06', '6000280342', 3, 1);
INSERT INTO `statistics_info` VALUES ('2025-07-06', '6000280342', 4, 2);
INSERT INTO `statistics_info` VALUES ('2025-07-06', '6000280342', 5, 1);
INSERT INTO `statistics_info` VALUES ('2025-07-06', '6906269948', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-07-06', '7109672728', 0, 2);
INSERT INTO `statistics_info` VALUES ('2025-07-06', '7109672728', 2, 1);
INSERT INTO `statistics_info` VALUES ('2025-07-06', '7109672728', 4, 1);
INSERT INTO `statistics_info` VALUES ('2025-07-06', '7109672728', 5, 1);
INSERT INTO `statistics_info` VALUES ('2025-07-06', '7262267689', 0, 3);
INSERT INTO `statistics_info` VALUES ('2025-07-06', '7448780492', 0, 2);
INSERT INTO `statistics_info` VALUES ('2025-07-06', '7448780492', 5, 1);
INSERT INTO `statistics_info` VALUES ('2025-07-06', '8388663345', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-07-06', '8388663345', 2, 1);
INSERT INTO `statistics_info` VALUES ('2025-07-06', '8388663345', 3, 1);
INSERT INTO `statistics_info` VALUES ('2025-07-06', '8388663345', 5, 2);
INSERT INTO `statistics_info` VALUES ('2025-07-06', '9259306097', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-07-07', '2966552614', 0, 3);
INSERT INTO `statistics_info` VALUES ('2025-07-07', '3468294921', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-07-07', '6000280342', 0, 34);
INSERT INTO `statistics_info` VALUES ('2025-07-07', '6906269948', 0, 3);
INSERT INTO `statistics_info` VALUES ('2025-07-07', '6906269948', 2, 1);
INSERT INTO `statistics_info` VALUES ('2025-07-07', '6906269948', 3, 1);
INSERT INTO `statistics_info` VALUES ('2025-07-07', '7109672728', 0, 6);
INSERT INTO `statistics_info` VALUES ('2025-07-07', '8109639716', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-07-07', '8388663345', 0, 4);
INSERT INTO `statistics_info` VALUES ('2025-07-08', '3468294921', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-07-08', '6000280342', 0, 35);
INSERT INTO `statistics_info` VALUES ('2025-07-08', '6000280342', 1, 1);
INSERT INTO `statistics_info` VALUES ('2025-07-08', '6000280342', 5, 3);
INSERT INTO `statistics_info` VALUES ('2025-07-08', '6906269948', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-07-08', '7109672728', 0, 3);
INSERT INTO `statistics_info` VALUES ('2025-07-08', '7262267689', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-07-08', '8109639716', 0, 2);
INSERT INTO `statistics_info` VALUES ('2025-07-08', '9259306097', 0, 2);
INSERT INTO `statistics_info` VALUES ('2025-07-09', '3468294921', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-07-09', '3468294921', 4, 2);
INSERT INTO `statistics_info` VALUES ('2025-07-09', '6000280342', 0, 16);
INSERT INTO `statistics_info` VALUES ('2025-07-09', '7109672728', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-07-09', '8109639716', 0, 2);
INSERT INTO `statistics_info` VALUES ('2025-07-09', '8109639716', 1, 1);
INSERT INTO `statistics_info` VALUES ('2025-07-09', '8109639716', 2, 1);
INSERT INTO `statistics_info` VALUES ('2025-07-09', '8388663345', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-07-10', '3468294921', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-07-10', '6000280342', 0, 19);
INSERT INTO `statistics_info` VALUES ('2025-07-10', '7109672728', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-07-10', '8109639716', 0, 2);
INSERT INTO `statistics_info` VALUES ('2025-07-10', '8388663345', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-07-11', '2966552614', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-07-11', '3468294921', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-07-11', '6000280342', 0, 13);
INSERT INTO `statistics_info` VALUES ('2025-07-11', '6906269948', 0, 5);
INSERT INTO `statistics_info` VALUES ('2025-07-11', '6906269948', 2, 1);
INSERT INTO `statistics_info` VALUES ('2025-07-11', '7109672728', 0, 2);
INSERT INTO `statistics_info` VALUES ('2025-07-11', '7109672728', 2, 1);
INSERT INTO `statistics_info` VALUES ('2025-07-11', '7262267689', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-07-11', '8109639716', 0, 6);
INSERT INTO `statistics_info` VALUES ('2025-07-11', '8388663345', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-07-11', '9259306097', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-07-12', '2966552614', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-07-12', '3468294921', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-07-12', '6000280342', 0, 18);
INSERT INTO `statistics_info` VALUES ('2025-07-12', '6906269948', 0, 3);
INSERT INTO `statistics_info` VALUES ('2025-07-12', '7109672728', 0, 2);
INSERT INTO `statistics_info` VALUES ('2025-07-12', '7448780492', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-07-12', '8388663345', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-07-12', '9259306097', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-07-13', '2966552614', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-07-13', '6000280342', 0, 14);
INSERT INTO `statistics_info` VALUES ('2025-07-13', '6906269948', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-07-13', '7109672728', 0, 2);
INSERT INTO `statistics_info` VALUES ('2025-07-13', '7109672728', 5, 3);
INSERT INTO `statistics_info` VALUES ('2025-07-13', '7262267689', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-07-13', '8109639716', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-07-13', '8388663345', 0, 2);
INSERT INTO `statistics_info` VALUES ('2025-07-13', '9259306097', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-07-14', '3468294921', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-07-14', '6000280342', 0, 21);
INSERT INTO `statistics_info` VALUES ('2025-07-14', '6000280342', 5, 1);
INSERT INTO `statistics_info` VALUES ('2025-07-14', '7109672728', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-07-14', '9259306097', 0, 2);
INSERT INTO `statistics_info` VALUES ('2025-07-14', '9259306097', 1, 1);
INSERT INTO `statistics_info` VALUES ('2025-07-15', '3468294921', 0, 3);
INSERT INTO `statistics_info` VALUES ('2025-07-15', '6000280342', 0, 18);
INSERT INTO `statistics_info` VALUES ('2025-07-15', '7109672728', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-07-15', '7448780492', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-07-16', '6000280342', 0, 24);
INSERT INTO `statistics_info` VALUES ('2025-07-16', '6906269948', 0, 3);
INSERT INTO `statistics_info` VALUES ('2025-07-16', '7109672728', 0, 4);
INSERT INTO `statistics_info` VALUES ('2025-07-17', '6000280342', 0, 30);
INSERT INTO `statistics_info` VALUES ('2025-07-17', '6906269948', 0, 3);
INSERT INTO `statistics_info` VALUES ('2025-07-17', '7109672728', 0, 2);
INSERT INTO `statistics_info` VALUES ('2025-07-17', '7262267689', 0, 2);
INSERT INTO `statistics_info` VALUES ('2025-07-17', '8109639716', 0, 4);
INSERT INTO `statistics_info` VALUES ('2025-07-17', '8388663345', 0, 3);
INSERT INTO `statistics_info` VALUES ('2025-07-18', '2966552614', 0, 2);
INSERT INTO `statistics_info` VALUES ('2025-07-18', '6000280342', 0, 26);
INSERT INTO `statistics_info` VALUES ('2025-07-18', '6906269948', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-07-18', '7109672728', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-07-18', '8109639716', 0, 2);
INSERT INTO `statistics_info` VALUES ('2025-07-18', '8388663345', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-07-18', '9259306097', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-07-19', '6000280342', 0, 13);
INSERT INTO `statistics_info` VALUES ('2025-07-19', '6000280342', 1, 1);
INSERT INTO `statistics_info` VALUES ('2025-07-19', '6906269948', 0, 2);
INSERT INTO `statistics_info` VALUES ('2025-07-19', '7109672728', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-07-19', '7262267689', 0, 2);
INSERT INTO `statistics_info` VALUES ('2025-07-19', '8109639716', 0, 3);
INSERT INTO `statistics_info` VALUES ('2025-07-19', '8109639716', 1, 1);
INSERT INTO `statistics_info` VALUES ('2025-07-19', '8388663345', 0, 4);
INSERT INTO `statistics_info` VALUES ('2025-07-19', '8388663345', 1, 1);
INSERT INTO `statistics_info` VALUES ('2025-07-19', '9259306097', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-07-19', '9259306097', 3, 1);
INSERT INTO `statistics_info` VALUES ('2025-07-20', '6000280342', 0, 15);
INSERT INTO `statistics_info` VALUES ('2025-07-20', '6000280342', 5, 1);
INSERT INTO `statistics_info` VALUES ('2025-07-20', '7109672728', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-07-21', '2966552614', 0, 2);
INSERT INTO `statistics_info` VALUES ('2025-07-21', '6000280342', 0, 36);
INSERT INTO `statistics_info` VALUES ('2025-07-21', '6000280342', 5, 1);
INSERT INTO `statistics_info` VALUES ('2025-07-21', '6906269948', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-07-21', '7109672728', 0, 4);
INSERT INTO `statistics_info` VALUES ('2025-07-21', '7262267689', 0, 3);
INSERT INTO `statistics_info` VALUES ('2025-07-21', '7448780492', 0, 2);
INSERT INTO `statistics_info` VALUES ('2025-07-21', '8109639716', 0, 2);
INSERT INTO `statistics_info` VALUES ('2025-07-21', '8388663345', 0, 2);
INSERT INTO `statistics_info` VALUES ('2025-07-21', '9259306097', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-07-22', '2966552614', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-07-22', '6000280342', 0, 13);
INSERT INTO `statistics_info` VALUES ('2025-07-22', '6000280342', 5, 1);
INSERT INTO `statistics_info` VALUES ('2025-07-22', '6906269948', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-07-22', '7262267689', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-07-22', '7448780492', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-07-22', '8109639716', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-07-22', '8388663345', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-07-22', '9259306097', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-07-23', '2966552614', 0, 3);
INSERT INTO `statistics_info` VALUES ('2025-07-23', '6000280342', 0, 24);
INSERT INTO `statistics_info` VALUES ('2025-07-23', '6906269948', 0, 2);
INSERT INTO `statistics_info` VALUES ('2025-07-23', '7109672728', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-07-23', '8109639716', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-07-23', '8388663345', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-07-23', '9259306097', 0, 2);
INSERT INTO `statistics_info` VALUES ('2025-07-24', '6000280342', 0, 12);
INSERT INTO `statistics_info` VALUES ('2025-07-24', '6906269948', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-07-24', '7262267689', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-07-25', '2966552614', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-07-25', '6000280342', 0, 27);
INSERT INTO `statistics_info` VALUES ('2025-07-25', '6000280342', 2, 2);
INSERT INTO `statistics_info` VALUES ('2025-07-25', '6000280342', 3, 2);
INSERT INTO `statistics_info` VALUES ('2025-07-25', '6000280342', 4, 10);
INSERT INTO `statistics_info` VALUES ('2025-07-25', '7262267689', 0, 2);
INSERT INTO `statistics_info` VALUES ('2025-07-25', '9259306097', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-07-26', '6000280342', 0, 27);
INSERT INTO `statistics_info` VALUES ('2025-07-26', '6000280342', 1, 2);
INSERT INTO `statistics_info` VALUES ('2025-07-26', '6000280342', 5, 1);
INSERT INTO `statistics_info` VALUES ('2025-07-26', '7262267689', 0, 2);
INSERT INTO `statistics_info` VALUES ('2025-07-26', '8109639716', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-07-26', '8388663345', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-07-26', '9259306097', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-07-27', '6000280342', 0, 16);
INSERT INTO `statistics_info` VALUES ('2025-07-27', '6000280342', 5, 2);
INSERT INTO `statistics_info` VALUES ('2025-07-27', '7109672728', 0, 2);
INSERT INTO `statistics_info` VALUES ('2025-07-28', '2966552614', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-07-28', '6000280342', 0, 17);
INSERT INTO `statistics_info` VALUES ('2025-07-28', '6906269948', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-07-28', '8388663345', 0, 4);
INSERT INTO `statistics_info` VALUES ('2025-07-29', '6000280342', 0, 11);
INSERT INTO `statistics_info` VALUES ('2025-07-29', '8109639716', 0, 2);
INSERT INTO `statistics_info` VALUES ('2025-07-30', '2966552614', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-07-30', '6000280342', 0, 26);
INSERT INTO `statistics_info` VALUES ('2025-07-30', '6906269948', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-07-30', '7109672728', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-07-30', '7262267689', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-07-30', '7448780492', 0, 1);
INSERT INTO `statistics_info` VALUES ('2025-07-30', '8109639716', 0, 5);
INSERT INTO `statistics_info` VALUES ('2025-07-30', '8109639716', 2, 1);
INSERT INTO `statistics_info` VALUES ('2025-07-30', '8388663345', 0, 1);

-- ----------------------------
-- Table structure for user_action
-- ----------------------------
DROP TABLE IF EXISTS `user_action`;
CREATE TABLE `user_action`  (
  `action_id` int(11) NOT NULL AUTO_INCREMENT COMMENT '自增ID',
  `video_id` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '视频ID',
  `video_user_id` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '视频用户ID',
  `comment_id` int(11) NOT NULL DEFAULT 0 COMMENT '评论ID',
  `action_type` tinyint(1) NOT NULL COMMENT '0:评论喜欢点赞 1:讨厌评论 2:视频点赞 3:视频收藏 4:视频投币 ',
  `action_count` int(11) NOT NULL COMMENT '数量',
  `user_id` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '用户ID',
  `action_time` datetime NOT NULL COMMENT '操作时间',
  PRIMARY KEY (`action_id`) USING BTREE,
  UNIQUE INDEX `idx_key_video_comment_type_user`(`video_id`, `comment_id`, `action_type`, `user_id`) USING BTREE,
  INDEX `idx_video_id`(`video_id`) USING BTREE,
  INDEX `idx_user_id`(`user_id`) USING BTREE,
  INDEX `idx_type`(`action_type`) USING BTREE,
  INDEX `idx_action_time`(`action_time`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2058 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '用户行为 点赞、评论' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of user_action
-- ----------------------------
INSERT INTO `user_action` VALUES (3, 's9ipekfOoz', '6000280342', 1, 0, 1, '6000280342', '2024-08-04 11:23:24');
INSERT INTO `user_action` VALUES (4, '1C3eMLtSHF', '6000280342', 0, 3, 1, '6000280342', '2024-08-04 16:24:10');
INSERT INTO `user_action` VALUES (6, 'ga2OzFlvgf', '6000280342', 0, 3, 1, '6000280342', '2024-08-04 16:24:20');
INSERT INTO `user_action` VALUES (74, 'TX14mRRRPB', '6000280342', 2, 0, 1, '6000280342', '2024-09-07 11:12:28');
INSERT INTO `user_action` VALUES (280, 'TX14mRRRPB', '6000280342', 0, 3, 1, '6000280342', '2024-10-14 09:54:26');
INSERT INTO `user_action` VALUES (336, '2DZLyRCfu2', '6000280342', 0, 3, 1, '6000280342', '2024-10-23 18:47:33');
INSERT INTO `user_action` VALUES (337, '2DZLyRCfu2', '6000280342', 0, 2, 1, '6000280342', '2024-10-23 18:47:34');
INSERT INTO `user_action` VALUES (346, 'su8ntDFjzo', '6000280342', 0, 2, 1, '6000280342', '2024-10-24 12:10:03');
INSERT INTO `user_action` VALUES (347, 'su8ntDFjzo', '6000280342', 0, 3, 1, '6000280342', '2024-10-24 12:10:04');
INSERT INTO `user_action` VALUES (567, 's9ipekfOoz', '6000280342', 0, 2, 1, '6000280342', '2024-12-14 11:17:32');
INSERT INTO `user_action` VALUES (568, 's9ipekfOoz', '6000280342', 0, 3, 1, '6000280342', '2024-12-14 11:17:32');
INSERT INTO `user_action` VALUES (573, 'IIpVQt3w3m', '6000280342', 171, 0, 1, '6000280342', '2024-12-14 12:09:01');
INSERT INTO `user_action` VALUES (574, 'IIpVQt3w3m', '6000280342', 0, 2, 1, '6000280342', '2024-12-14 12:09:05');
INSERT INTO `user_action` VALUES (575, 'IIpVQt3w3m', '6000280342', 0, 3, 1, '6000280342', '2024-12-14 12:09:06');
INSERT INTO `user_action` VALUES (576, 'xBagyQHXQx', '6000280342', 0, 2, 1, '6000280342', '2024-12-14 15:14:33');
INSERT INTO `user_action` VALUES (577, 'xBagyQHXQx', '6000280342', 0, 3, 1, '6000280342', '2024-12-14 15:14:35');
INSERT INTO `user_action` VALUES (578, 'xBagyQHXQx', '6000280342', 172, 0, 1, '6000280342', '2024-12-14 15:15:20');
INSERT INTO `user_action` VALUES (693, 'TX14mRRRPB', '6000280342', 0, 2, 1, '6000280342', '2025-01-18 11:00:22');

-- ----------------------------
-- Table structure for user_focus
-- ----------------------------
DROP TABLE IF EXISTS `user_focus`;
CREATE TABLE `user_focus`  (
  `user_id` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '用户ID',
  `focus_user_id` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '用户ID',
  `focus_time` datetime NULL DEFAULT NULL,
  PRIMARY KEY (`user_id`, `focus_user_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of user_focus
-- ----------------------------
INSERT INTO `user_focus` VALUES ('6000280342', '7724216690', '2024-08-04 16:30:07');

-- ----------------------------
-- Table structure for user_info
-- ----------------------------
DROP TABLE IF EXISTS `user_info`;
CREATE TABLE `user_info`  (
  `user_id` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '0' COMMENT '用户ID',
  `nick_name` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '昵称',
  `avatar` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '头像',
  `email` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '邮箱',
  `password` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '密码',
  `sex` tinyint(1) NULL DEFAULT NULL COMMENT '0:女 1:男 2:保密',
  `birthday` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '出生日期',
  `school` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '学校',
  `person_introduction` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '个人简介',
  `join_time` datetime NULL DEFAULT NULL COMMENT '加入时间',
  `last_login_time` datetime NULL DEFAULT NULL COMMENT '最后登录时间',
  `last_login_ip` varchar(15) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '最后登录IP',
  `status` tinyint(4) NULL DEFAULT NULL COMMENT '0:禁用 1:正常',
  `notice_info` varchar(300) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '空间公告',
  `total_coin_count` int(11) NULL DEFAULT 0 COMMENT '硬币总数量',
  `current_coin_count` int(11) NULL DEFAULT 0 COMMENT '当前硬币数',
  `theme` tinyint(1) NULL DEFAULT NULL COMMENT '主题',
  PRIMARY KEY (`user_id`) USING BTREE,
  UNIQUE INDEX `key_email`(`email`) USING BTREE,
  UNIQUE INDEX `key_nick_name`(`nick_name`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '用户信息' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of user_info
-- ----------------------------
INSERT INTO `user_info` VALUES ('6000280342', '程序员老罗', 'cover/20240803/07BTZFo7NSckK4A7l7tAeMtSE685Z1.png', 'test@qq.com', '47ec2dd791e31e2ef2076caf64ed9b3d', 1, '2000-02-01', '美团大学', '00后程序员', '2024-08-03 17:16:03', '2026-03-09 09:31:50', '0:0:0:0:0:0:0:1', 1, '给个关注，看关注能不能超过阿B', 396, 381, 10);

-- ----------------------------
-- Table structure for user_message
-- ----------------------------
DROP TABLE IF EXISTS `user_message`;
CREATE TABLE `user_message`  (
  `message_id` int(11) NOT NULL AUTO_INCREMENT,
  `user_id` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '用户ID',
  `video_id` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '视频ID',
  `message_type` tinyint(1) NULL DEFAULT NULL COMMENT '消息类型',
  `send_user_id` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '发送人ID',
  `read_type` tinyint(1) NULL DEFAULT NULL COMMENT '0:未读 1:已读',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `extend_json` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '扩展信息',
  PRIMARY KEY (`message_id`) USING BTREE,
  INDEX `idx_user_id`(`user_id`) USING BTREE,
  INDEX `idx_read_type`(`read_type`) USING BTREE,
  INDEX `idx_message_type`(`message_type`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 782 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '用户消息表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of user_message
-- ----------------------------

-- ----------------------------
-- Table structure for user_video_list
-- ----------------------------
DROP TABLE IF EXISTS `user_video_list`;
CREATE TABLE `user_video_list`  (
  `list_id` int(11) NOT NULL COMMENT '列表ID',
  `list_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '列表名称',
  `list_description` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '描述',
  `user_id` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '用户ID',
  `sort` tinyint(4) NOT NULL COMMENT '排序',
  `video_ids` varchar(300) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '视频id',
  PRIMARY KEY (`list_id`) USING BTREE,
  INDEX `idx_user_id`(`user_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '用户视频列表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of user_video_list
-- ----------------------------

-- ----------------------------
-- Table structure for user_video_series
-- ----------------------------
DROP TABLE IF EXISTS `user_video_series`;
CREATE TABLE `user_video_series`  (
  `series_id` int(11) NOT NULL AUTO_INCREMENT COMMENT '列表ID',
  `series_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '列表名称',
  `series_description` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '描述',
  `user_id` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '用户ID',
  `sort` tinyint(4) NOT NULL COMMENT '排序',
  `update_time` timestamp NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`series_id`) USING BTREE,
  INDEX `idx_user_id`(`user_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 9 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '用户视频序列归档' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of user_video_series
-- ----------------------------
INSERT INTO `user_video_series` VALUES (1, '周星驰', '周星驰经典视频', '6000280342', 1, '2024-12-14 15:17:19');
INSERT INTO `user_video_series` VALUES (2, '赵本山锦集', NULL, '6000280342', 2, '2024-12-14 15:17:19');

-- ----------------------------
-- Table structure for user_video_series_video
-- ----------------------------
DROP TABLE IF EXISTS `user_video_series_video`;
CREATE TABLE `user_video_series_video`  (
  `series_id` int(11) NOT NULL COMMENT '列表ID',
  `video_id` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '视频ID',
  `user_id` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '用户ID',
  `sort` tinyint(4) NOT NULL COMMENT '排序',
  PRIMARY KEY (`series_id`, `video_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of user_video_series_video
-- ----------------------------
INSERT INTO `user_video_series_video` VALUES (1, '3PShXWI8iZ', '6000280342', 37);
INSERT INTO `user_video_series_video` VALUES (1, 'cwTeDdppig', '6000280342', 38);
INSERT INTO `user_video_series_video` VALUES (1, 'ga2OzFlvgf', '6000280342', 36);
INSERT INTO `user_video_series_video` VALUES (1, 'IIpVQt3w3m', '6000280342', 39);
INSERT INTO `user_video_series_video` VALUES (1, 'KKiscX7ShN', '6000280342', 40);
INSERT INTO `user_video_series_video` VALUES (1, 'P5NaGwN9mw', '6000280342', 41);
INSERT INTO `user_video_series_video` VALUES (1, 'rDJ4S2AiwV', '6000280342', 42);
INSERT INTO `user_video_series_video` VALUES (2, 'lAMuyJt73a', '6000280342', 5);
INSERT INTO `user_video_series_video` VALUES (2, 'TX14mRRRPB', '6000280342', 6);

-- ----------------------------
-- Table structure for video_comment
-- ----------------------------
DROP TABLE IF EXISTS `video_comment`;
CREATE TABLE `video_comment`  (
  `comment_id` int(11) NOT NULL AUTO_INCREMENT COMMENT '评论ID',
  `p_comment_id` int(11) NOT NULL COMMENT '父级评论ID',
  `video_id` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '视频ID',
  `video_user_id` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '视频用户ID',
  `content` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '回复内容',
  `img_path` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '图片',
  `user_id` varchar(15) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '用户ID',
  `reply_user_id` varchar(15) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '回复人ID',
  `top_type` tinyint(4) NULL DEFAULT 0 COMMENT '0:未置顶  1:置顶',
  `post_time` datetime NOT NULL COMMENT '发布时间',
  `like_count` int(11) NULL DEFAULT 0 COMMENT '喜欢数量',
  `hate_count` int(11) NULL DEFAULT 0 COMMENT '讨厌数量',
  PRIMARY KEY (`comment_id`) USING BTREE,
  INDEX `idx_post_time`(`post_time`) USING BTREE,
  INDEX `idx_top`(`top_type`) USING BTREE,
  INDEX `idx_p_id`(`p_comment_id`) USING BTREE,
  INDEX `idx_user_id`(`user_id`) USING BTREE,
  INDEX `idx_video_id`(`video_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 690 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '评论' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of video_comment
-- ----------------------------
INSERT INTO `video_comment` VALUES (1, 0, 's9ipekfOoz', '6000280342', '落叶归根，很经典的电影，值得再次回顾', '', '6000280342', NULL, 0, '2024-08-04 11:22:42', 3, 1);
INSERT INTO `video_comment` VALUES (26, 0, 'Wnbndhjsmp', '6000280342', '😁', '', '6000280342', NULL, 0, '2024-08-28 17:32:30', 1, 0);
INSERT INTO `video_comment` VALUES (27, 2, 'TX14mRRRPB', '6000280342', '好好好', NULL, '6000280342', NULL, 0, '2024-09-07 14:07:23', 3, 0);
INSERT INTO `video_comment` VALUES (168, 0, 's9ipekfOoz', '6000280342', '前端 演示评论😁', 'cover/20241214/a61xcJEOPD4I9Z8VWvDts2DdPMHcgl.png', '6000280342', NULL, 0, '2024-12-14 10:59:57', 1, 0);
INSERT INTO `video_comment` VALUES (169, 0, 's9ipekfOoz', '6000280342', '前端演示', 'cover/20241214/OHFwlJu2movsojlXz1Oo515Xv3Dxn6.jpg', '6000280342', NULL, 0, '2024-12-14 11:18:02', 0, 1);
INSERT INTO `video_comment` VALUES (172, 0, 'xBagyQHXQx', '6000280342', '前端演示😀', 'cover/20241214/HykTMcGMc105wYsV4ehnYf59HvOqxW.jpg', '6000280342', NULL, 0, '2024-12-14 15:15:10', 1, 0);
INSERT INTO `video_comment` VALUES (186, 0, 'BtR5ljfEwK', '6000280342', '雀氏牛逼', '', '6000280342', NULL, 0, '2024-12-21 09:08:08', 3, 0);
INSERT INTO `video_comment` VALUES (220, 0, 'TX14mRRRPB', '6000280342', '哈哈', 'cover/20250119/kG5K2WlX4ZnUj0KanZXgIbRKThEIxQ.png', '6000280342', NULL, 0, '2025-01-19 10:09:15', 0, 0);

-- ----------------------------
-- Table structure for video_danmu
-- ----------------------------
DROP TABLE IF EXISTS `video_danmu`;
CREATE TABLE `video_danmu`  (
  `danmu_id` int(11) NOT NULL AUTO_INCREMENT COMMENT '自增ID',
  `video_id` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '视频ID',
  `file_id` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '唯一ID',
  `user_id` varchar(15) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '用户ID',
  `post_time` datetime NULL DEFAULT NULL COMMENT '发布时间',
  `text` varchar(300) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '内容',
  `mode` tinyint(1) NULL DEFAULT NULL COMMENT '展示位置',
  `color` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '颜色',
  `time` int(11) NULL DEFAULT NULL COMMENT '展示时间',
  PRIMARY KEY (`danmu_id`) USING BTREE,
  INDEX `idx_file_id`(`file_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 318 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '视频弹幕' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of video_danmu
-- ----------------------------
INSERT INTO `video_danmu` VALUES (1, 's9ipekfOoz', 'af101pGpOaoHr7Y5VepX', '6000280342', '2024-08-04 11:19:28', '落叶归根，赵老师的经典之作', 0, '#FFFFFF', 8);
INSERT INTO `video_danmu` VALUES (5, 'TX14mRRRPB', '3gx9u0cDTAl2GdNjg0gM', '6000280342', '2024-08-10 10:02:49', '00后们也喜欢赵老师？', 0, '#FFFFFF', 30);
INSERT INTO `video_danmu` VALUES (107, 's9ipekfOoz', 'af101pGpOaoHr7Y5VepX', '6000280342', '2024-12-14 10:59:18', '6666', 0, '#FFFFFF', 1);
INSERT INTO `video_danmu` VALUES (108, 's9ipekfOoz', 'af101pGpOaoHr7Y5VepX', '6000280342', '2024-12-14 11:17:14', '66666666', 0, '#FFFFFF', 2);
INSERT INTO `video_danmu` VALUES (109, 'SOIBB7kK1h', '4aCHzgDt4LIQpx2B8AfM', '6000280342', '2024-12-14 11:44:33', '6666', 0, '#FFFFFF', 2);
INSERT INTO `video_danmu` VALUES (110, 'IIpVQt3w3m', 'KA2Yh9QjYa9XVGstNwFE', '6000280342', '2024-12-14 12:08:26', '666666', 0, '#FFFFFF', 1);
INSERT INTO `video_danmu` VALUES (111, 'xBagyQHXQx', 'LYKQjAlG58vpskti5Pra', '6000280342', '2024-12-14 15:14:20', '6666', 0, '#FFFFFF', 2);

-- ----------------------------
-- Table structure for video_info
-- ----------------------------
DROP TABLE IF EXISTS `video_info`;
CREATE TABLE `video_info`  (
  `video_id` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '视频ID',
  `video_cover` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '视频封面',
  `video_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '视频名称',
  `user_id` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '用户ID',
  `create_time` datetime NOT NULL COMMENT '创建时间',
  `last_update_time` datetime NOT NULL COMMENT '最后更新时间',
  `p_category_id` int(11) NOT NULL COMMENT '父级分类ID',
  `category_id` int(11) NULL DEFAULT NULL COMMENT '分类ID',
  `post_type` tinyint(4) NOT NULL COMMENT '0:自制作  1:转载',
  `origin_info` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '原资源说明',
  `tags` varchar(300) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '标签',
  `introduction` varchar(2000) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '简介',
  `interaction` varchar(5) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '互动设置',
  `duration` int(11) NULL DEFAULT 0 COMMENT '持续时间（秒）',
  `play_count` int(11) NULL DEFAULT 0 COMMENT '播放数量',
  `like_count` int(11) NULL DEFAULT 0 COMMENT '点赞数量',
  `danmu_count` int(11) NULL DEFAULT 0 COMMENT '弹幕数量',
  `comment_count` int(11) NULL DEFAULT 0 COMMENT '评论数量',
  `coin_count` int(11) NULL DEFAULT 0 COMMENT '投币数量',
  `collect_count` int(11) NULL DEFAULT 0 COMMENT '收藏数量',
  `recommend_type` tinyint(1) NULL DEFAULT 0 COMMENT '是否推荐0:未推荐  1:已推荐',
  `last_play_time` datetime NULL DEFAULT NULL COMMENT '最后播放时间',
  PRIMARY KEY (`video_id`) USING BTREE,
  INDEX `idx_create_time`(`create_time`) USING BTREE,
  INDEX `idx_user_id`(`user_id`) USING BTREE,
  INDEX `idx_category_id`(`category_id`) USING BTREE,
  INDEX `idx_pcategory_id`(`p_category_id`) USING BTREE,
  INDEX `idx_recommend_type`(`recommend_type`) USING BTREE,
  INDEX `idx_last_update_time`(`last_play_time`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '视频信息' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of video_info
-- ----------------------------
INSERT INTO `video_info` VALUES ('1C3eMLtSHF', 'cover/20240803/oZg4BxlmOTwQ2R8q7ALDguvcHMJckM.png', '暴力街区跑酷经典片段', '6000280342', '2024-08-03 18:36:58', '2024-08-03 18:36:58', 2, NULL, 0, NULL, '暴力街区,跑酷', NULL, NULL, 187, 168, 2, 1, 0, 1, 2, 1, '2026-02-26 06:34:56');
INSERT INTO `video_info` VALUES ('3PShXWI8iZ', 'cover/20240803/jjHnoUdE95TxwvpJZ4amEIWO1lRv4D.png', '大话西游之帮主灭火 周星驰', '6000280342', '2024-08-03 19:38:44', '2024-08-03 19:38:44', 2, NULL, 0, NULL, '周星驰', NULL, NULL, 160, 207, 1, 0, 3, 0, 1, 0, '2026-03-07 09:55:01');
INSERT INTO `video_info` VALUES ('5xhvZL3FKj', 'cover/20240803/WjtkTZ7ZujdDR5oUYjoXSpoEBOdMsJ.png', '美人鱼经典搞笑片段', '6000280342', '2024-08-03 19:18:18', '2024-08-03 19:23:14', 2, NULL, 0, NULL, '美人鱼,搞笑', '', '', 257, 464, 2, 5, 3, 4, 1, 0, '2026-03-07 09:57:13');
INSERT INTO `video_info` VALUES ('6sNDMoOR9F', 'cover/20240803/5Ht2HsjVMwH4O6jW5fgTzq8XjpJyYK.png', '据说这是新疆伊犁，实在太美', '6000280342', '2024-08-03 21:15:31', '2024-08-03 21:15:31', 14, NULL, 0, NULL, '新疆,美景', NULL, NULL, 18, 236, 1, 0, 0, 0, 1, 0, '2026-03-07 15:30:44');
INSERT INTO `video_info` VALUES ('8hn7yC78m8', 'cover/20240803/tmgIbWXVZSXpTQAKyqfCioOJD5Otev.png', '庆余年对诗名场面', '6000280342', '2024-08-03 18:50:20', '2024-08-03 18:50:20', 2, NULL, 0, NULL, '庆余年,诗名', NULL, NULL, 344, 185, 1, 2, 1, 1, 0, 0, '2026-03-07 10:54:36');
INSERT INTO `video_info` VALUES ('BtR5ljfEwK', 'cover/20241217/AArtuGWUlgneg0ohF3vsa3A2jZ5Whm.png', '经典NBA-麦迪时刻 35秒13分', '6000280342', '2024-12-17 15:39:15', '2024-12-17 15:39:15', 8, 26, 0, NULL, 'NBA,麦迪', NULL, NULL, 60, 1202, 9, 11, 5, 14, 13, 1, '2026-03-08 09:57:59');
INSERT INTO `video_info` VALUES ('cwTeDdppig', 'cover/20240803/quOSc0qV7jEAfoMa8R2z37GTO7c0QF.png', '很多爱情还是抵不过门当户对吧 周星驰', '6000280342', '2024-08-03 19:44:01', '2024-08-03 19:44:01', 2, NULL, 0, NULL, '周星驰', NULL, NULL, 140, 570, 4, 1, 9, 2, 5, 1, '2026-03-09 09:31:09');
INSERT INTO `video_info` VALUES ('ga2OzFlvgf', 'cover/20240803/H9RIMCrx9nXHSXbh8F6FMsTPuYEVkv.png', '盘点周星驰电影中的经典泡妞名场面', '6000280342', '2024-08-03 18:56:49', '2024-08-03 18:56:49', 2, NULL, 0, NULL, '周星驰,泡妞', NULL, NULL, 220, 624, 4, 0, 3, 7, 5, 1, '2026-03-07 15:19:41');
INSERT INTO `video_info` VALUES ('IIpVQt3w3m', 'cover/20240803/BdrZ0pikEu7t5xYNB1UvxHDoqQXjDO.png', '还有王法吗？还有法律吗？功夫', '6000280342', '2024-08-03 20:03:38', '2024-08-03 20:03:38', 2, NULL, 0, NULL, '周星驰', NULL, NULL, 144, 350, 10, 6, 5, 4, 5, 0, '2026-03-07 09:54:40');
INSERT INTO `video_info` VALUES ('KKiscX7ShN', 'cover/20240803/b2ZiaPbDGsuDUs34D2jDBoJCsskhhA.png', '你想勒索我我不怕 周星驰', '6000280342', '2024-08-03 20:10:00', '2024-08-03 20:10:00', 2, NULL, 0, NULL, '周星驰', NULL, NULL, 60, 1530, 13, 23, 12, 15, 11, 1, '2026-03-08 00:19:20');
INSERT INTO `video_info` VALUES ('lAMuyJt73a', 'cover/20240803/lWgkQ0IqQCDSzZ57iQW7LMrOHcxWf9.png', '落叶归根搞笑场面#赵本山', '6000280342', '2024-08-03 20:33:12', '2024-08-03 20:33:12', 11, NULL, 0, NULL, '落叶归根,,赵本山,搞笑', NULL, NULL, 60, 4410, 35, 50, 48, 48, 37, 1, '2026-03-09 09:30:57');
INSERT INTO `video_info` VALUES ('lDcAbeOWM2', 'cover/20240803/PJzb4tJVUeihYixmlfF0G7xYJ8iF59.png', '这地方适合养老', '6000280342', '2024-08-03 21:19:53', '2024-08-03 21:19:53', 14, NULL, 0, NULL, '养老', NULL, NULL, 15, 241, 0, 0, 0, 2, 2, 0, '2026-03-07 15:27:30');
INSERT INTO `video_info` VALUES ('mF4hTOvjM8', 'cover/20240803/DQ7GZawFjMyTdbZvN4KqFUAbdCl91o.png', '小时候的回忆，放学路上', '6000280342', '2024-08-03 21:11:58', '2024-08-03 21:11:58', 17, NULL, 0, NULL, '农村', NULL, NULL, 7, 138, 2, 1, 0, 2, 2, 0, '2026-01-24 14:47:52');
INSERT INTO `video_info` VALUES ('oiK7PgFtrM', 'cover/20240804/MfO33lbSiTuoi2VMQTA4w0svLHXw5T.png', '如愿', '6000280342', '2024-08-04 11:38:21', '2024-08-04 11:38:21', 9, NULL, 0, NULL, '歌曲如愿', NULL, NULL, 265, 845, 4, 7, 6, 3, 3, 0, '2026-03-09 09:34:51');
INSERT INTO `video_info` VALUES ('P5NaGwN9mw', 'cover/20240803/9O32s2qbeiXGzItNjYdDuyBcoeT8T1.png', '短暂交错 终是遗憾与不甘周星驰经典片段', '6000280342', '2024-08-03 19:03:54', '2024-08-03 19:03:54', 2, NULL, 0, NULL, '周星驰,经典电影', NULL, NULL, 139, 190, 1, 1, 1, 3, 2, 0, '2026-03-07 09:57:49');
INSERT INTO `video_info` VALUES ('rDJ4S2AiwV', 'cover/20240803/DEOFI1kJpqtAS48RX16mQYq9bl5KLy.png', '曾几何时，我们也是这样过#生活不易', '6000280342', '2024-08-03 19:08:42', '2024-08-03 19:08:42', 2, NULL, 0, NULL, '周星驰电影', NULL, NULL, 27, 111, 3, 2, 0, 5, 2, 0, '2026-02-21 09:38:34');
INSERT INTO `video_info` VALUES ('RHecPQnsl8', 'cover/20240803/mgMryJeGbWHvckkxPsn0Ls0V4HKQt2.png', '天下无贼打劫片段#刘德华 范伟', '6000280342', '2024-08-03 20:54:06', '2024-08-03 20:54:06', 11, NULL, 0, NULL, '天下无贼,刘德华', NULL, NULL, 193, 395, 5, 0, 0, 6, 5, 1, '2026-03-07 14:38:29');
INSERT INTO `video_info` VALUES ('s9ipekfOoz', 'cover/20240803/Mr0EBnKctOwyxukdnlzt61qZPJWSkq.png', '郭德纲打劫 落叶归根 赵本山', '6000280342', '2024-08-03 20:34:05', '2024-08-03 20:34:05', 11, NULL, 0, NULL, '郭德纲,落叶归根', NULL, NULL, 174, 624, 8, 14, 6, 11, 9, 1, '2026-03-07 14:46:40');
INSERT INTO `video_info` VALUES ('SOIBB7kK1h', 'cover/20240803/Y0huJIgsjjTUU8ZRbhqbFqnBYWqXFC.png', '乌蝇哥名场面纯享版 张学友', '6000280342', '2024-08-03 19:55:57', '2024-08-03 19:55:57', 2, NULL, 0, NULL, '乌蝇哥,张学友', NULL, NULL, 94, 1189, 13, 6, 8, 32, 11, 1, '2026-03-07 15:09:57');
INSERT INTO `video_info` VALUES ('TX14mRRRPB', 'cover/20240803/TRLO2Ja2kcYV3GtdWQRbqtWRq8FacR.png', '不差钱、就差钱 赵本山经典小品', '6000280342', '2024-08-03 20:43:04', '2024-08-03 22:01:13', 11, NULL, 0, NULL, '不差钱,就差钱,赵本山', '', '', 1872, 3793, 32, 53, 34, 44, 26, 1, '2026-03-07 14:41:38');
INSERT INTO `video_info` VALUES ('tzRZSvVdN4', 'cover/20240803/iSYBUildH8mgjWZ92JNuoYgGH2gCEP.png', '如果洒脱有段位 周星驰演技炸裂瞬间', '6000280342', '2024-08-03 19:40:31', '2024-08-03 19:40:31', 2, NULL, 0, NULL, '周星驰', NULL, NULL, 29, 417, 6, 3, 1, 6, 5, 1, '2026-03-07 15:19:29');
INSERT INTO `video_info` VALUES ('Wm6XjXy0Ws', 'cover/20240803/5DQXjm3HnTPQ1KJcvj94QqRr4SfpLP.png', '这样的田园生活实在令人羡慕，等娃都大了，我就会农村去啦', '6000280342', '2024-08-03 21:25:55', '2024-08-03 21:25:55', 14, NULL, 0, NULL, '田园生活,农村生活', NULL, NULL, 67, 379, 3, 4, 6, 6, 4, 0, '2026-03-07 15:29:44');
INSERT INTO `video_info` VALUES ('Wnbndhjsmp', 'cover/20240803/I04VRoT5bhZ7KdJLtzIczzGaSI4hHq.png', '天龙八部 乔峰三兄弟少林战群雄', '6000280342', '2024-08-03 18:41:43', '2024-08-03 18:41:43', 2, NULL, 0, NULL, '天龙八部,经典老电影,黄日华', NULL, NULL, 314, 218, 1, 2, 5, 0, 0, 0, '2026-02-12 08:34:18');
INSERT INTO `video_info` VALUES ('xBagyQHXQx', 'cover/20240803/bqcG5yPEHhz28LCCN6W4aoYvZwIiLf.png', '人在囧途搞笑片段#王宝强 徐峥', '6000280342', '2024-08-03 21:08:41', '2024-08-03 21:08:41', 11, NULL, 0, NULL, '王宝强 ,搞笑', NULL, NULL, 177, 448, 7, 5, 6, 13, 5, 1, '2026-03-07 14:33:43');
INSERT INTO `video_info` VALUES ('xVFfbPVwYU', 'cover/20240803/XxniN4t54rMxv7RR8ZcMZyRmJxrrpT.png', '不去上班行不行，我养你呀周星驰经典片段', '6000280342', '2024-08-03 19:28:44', '2024-08-03 19:28:44', 3, NULL, 0, NULL, '周星驰,喜剧之王', NULL, NULL, 110, 472, 7, 4, 5, 10, 6, 0, '2026-03-07 09:56:02');
INSERT INTO `video_info` VALUES ('ZR40FzOb2y', 'cover/20240803/EbqI8fPhl9dFVpvW98nbzkZW40V6ZG.png', 'only，you大话西游经典片段 周星驰经典', '6000280342', '2024-08-03 19:33:10', '2024-08-03 19:33:10', 2, NULL, 0, NULL, '周星驰', NULL, NULL, 134, 248, 1, 2, 1, 2, 0, 0, '2026-03-07 09:55:34');

-- ----------------------------
-- Table structure for video_info_file
-- ----------------------------
DROP TABLE IF EXISTS `video_info_file`;
CREATE TABLE `video_info_file`  (
  `file_id` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '唯一ID',
  `user_id` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '用户ID',
  `video_id` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '视频ID',
  `file_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '文件名',
  `file_index` int(11) NOT NULL COMMENT '文件索引',
  `file_size` bigint(20) NULL DEFAULT NULL COMMENT '文件大小',
  `file_path` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '文件路径',
  `duration` int(11) NULL DEFAULT NULL COMMENT '持续时间（秒）',
  PRIMARY KEY (`file_id`) USING BTREE,
  INDEX `idx_video_id`(`video_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '视频文件信息' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of video_info_file
-- ----------------------------
INSERT INTO `video_info_file` VALUES ('2JaRUrGk9tmVQoAoxmpH', '6000280342', 'lDcAbeOWM2', '下载 (36)', 1, 5634033, 'video/20240803/60002803425KQDPxUzRXMUJYc', 15);
INSERT INTO `video_info_file` VALUES ('2QZb9QCVj6ylQE5IzAqt', '6000280342', '1C3eMLtSHF', '下载', 1, 13938232, 'video/20240803/6000280342seD2EopqJoqBZRZ', 187);
INSERT INTO `video_info_file` VALUES ('3gx9u0cDTAl2GdNjg0gM', '6000280342', 'TX14mRRRPB', '不差钱', 1, 127457931, 'video/20240803/60002803424iESCEB0OsIrQ6O', 1392);
INSERT INTO `video_info_file` VALUES ('4aCHzgDt4LIQpx2B8AfM', '6000280342', 'SOIBB7kK1h', '下载 (20)', 1, 14916976, 'video/20240803/60002803428yki1Hw9g07bSi3', 94);
INSERT INTO `video_info_file` VALUES ('6sG1PV4DPNiDX3Nl1Qch', '6000280342', '3PShXWI8iZ', '下载 (15)', 1, 20484892, 'video/20240803/6000280342LAcxdQFZ8pdSG2n', 160);
INSERT INTO `video_info_file` VALUES ('af101pGpOaoHr7Y5VepX', '6000280342', 's9ipekfOoz', '下载 (25)', 1, 17370060, 'video/20240803/6000280342rnwcFHr9svnMBPy', 174);
INSERT INTO `video_info_file` VALUES ('Avq4LArBK7znOfCYBHj4', '6000280342', 'KKiscX7ShN', '下载 (23)', 1, 8755054, 'video/20240803/6000280342fCbhj34PBLstaJ3', 60);
INSERT INTO `video_info_file` VALUES ('C9RjsWu4plACp7j4rMYu', '6000280342', 'P5NaGwN9mw', '下载 (5)', 1, 26742569, 'video/20240803/6000280342HrUj3V8mxzr6e17', 139);
INSERT INTO `video_info_file` VALUES ('DI8Ui7uMqEIN1ypBD0YW', '6000280342', 'mF4hTOvjM8', '下载 (34)', 1, 981522, 'video/20240803/6000280342uAvgTKyQuF93pfT', 7);
INSERT INTO `video_info_file` VALUES ('ERcXZ3UkefcwGRacLueO', '6000280342', 'xVFfbPVwYU', '下载 (12)', 1, 16029738, 'video/20240803/6000280342tVapYkWHLtIxXRv', 110);
INSERT INTO `video_info_file` VALUES ('gOwLerRcBScyE97iNpGR', '6000280342', '6sNDMoOR9F', '下载 (35)', 1, 3651648, 'video/20240803/6000280342SBVKDSwaoU7WNKm', 18);
INSERT INTO `video_info_file` VALUES ('iolDVFJUiOFymn2UqUG7', '6000280342', '5xhvZL3FKj', '下载 (10)', 2, 11497942, 'video/20240803/6000280342oDmXfG6Vh8vBOcY', 51);
INSERT INTO `video_info_file` VALUES ('iQvmD6KcpZzdc75flPne', '6000280342', 'cwTeDdppig', '下载 (18)', 1, 19468769, 'video/20240803/6000280342TpimoCWOTi2zp2P', 140);
INSERT INTO `video_info_file` VALUES ('KA2Yh9QjYa9XVGstNwFE', '6000280342', 'IIpVQt3w3m', '下载 (22)', 1, 27619275, 'video/20240803/6000280342wMsiReGcO4tVnsj', 144);
INSERT INTO `video_info_file` VALUES ('LYKQjAlG58vpskti5Pra', '6000280342', 'xBagyQHXQx', '下载 (33)', 1, 22489825, 'video/20240803/60002803420uasiZDoVCCeNAo', 177);
INSERT INTO `video_info_file` VALUES ('M4aPJvCvkgR7EjRChUYF', '6000280342', 'lAMuyJt73a', '下载 (27)', 1, 16091482, 'video/20240803/6000280342jWGyqsHGHlndfVh', 60);
INSERT INTO `video_info_file` VALUES ('MCLcqMg7vRYmHT2mfYTx', '6000280342', 'TX14mRRRPB', '就差钱', 2, 38043282, 'video/20240803/6000280342hNNuIk3eAjgfc4t', 480);
INSERT INTO `video_info_file` VALUES ('meWb0vkhsHxTAv3McJnA', '6000280342', 'BtR5ljfEwK', '18049183d1efbe24a08f4674ea7f2467_wz_transcode', 1, 10560977, 'video/20241217/6000280342youWGU7buRjYJuD', 60);
INSERT INTO `video_info_file` VALUES ('mVbwxMVZCfO6rH88qyh4', '6000280342', '5xhvZL3FKj', '下载 (7)', 1, 16061826, 'video/20240803/6000280342BA87N3bk5LGotAX', 206);
INSERT INTO `video_info_file` VALUES ('oIPBXHD98WC8KnNcLEXt', '6000280342', 'ZR40FzOb2y', '下载 (14)', 1, 13999105, 'video/20240803/6000280342QFnsJ4ClkhcqVZI', 134);
INSERT INTO `video_info_file` VALUES ('QRmBI0irltVQQtBCvLcH', '6000280342', 'RHecPQnsl8', '下载 (32)', 1, 32277449, 'video/20240803/6000280342Jnw7rxq4bXpwP45', 193);
INSERT INTO `video_info_file` VALUES ('qwbe7ZFOUwBGlqQeLfyC', '6000280342', 'ga2OzFlvgf', '下载 (4)', 1, 53970499, 'video/20240803/600028034263D75sw3CFIJdh6', 220);
INSERT INTO `video_info_file` VALUES ('sRbjhSZipXmOU2lBDCTG', '6000280342', 'oiK7PgFtrM', '03. 如愿', 1, 5985545, 'video/20240804/60002803426HlzPkqALxsyJ17', 265);
INSERT INTO `video_info_file` VALUES ('ulVGvollOBrOu38EPa5c', '6000280342', 'Wnbndhjsmp', '下载 (1)', 1, 41161140, 'video/20240803/6000280342j1ruCR1INMZdt5s', 314);
INSERT INTO `video_info_file` VALUES ('uUMtBram104rSW2nuyFR', '6000280342', 'rDJ4S2AiwV', '下载 (6)', 1, 6885192, 'video/20240803/6000280342LzSErLXzsEAEHkl', 27);
INSERT INTO `video_info_file` VALUES ('WaAYIO3yMMWU2FgYQhDR', '6000280342', '8hn7yC78m8', '下载 (2)', 1, 72600095, 'video/20240803/6000280342qTyWjheQB0ogoZd', 344);
INSERT INTO `video_info_file` VALUES ('WWWnZ2l3DIKIzv4xO6qv', '6000280342', 'tzRZSvVdN4', '下载 (17)', 1, 6679252, 'video/20240803/6000280342mQAE5oOUVwhui3F', 29);
INSERT INTO `video_info_file` VALUES ('YWak6q8hME1JpAthBXcu', '6000280342', 'Wm6XjXy0Ws', '下载 (37)', 1, 17327284, 'video/20240803/6000280342w1tZuxxqELwCCNr', 67);

-- ----------------------------
-- Table structure for video_info_file_post
-- ----------------------------
DROP TABLE IF EXISTS `video_info_file_post`;
CREATE TABLE `video_info_file_post`  (
  `file_id` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '唯一ID',
  `upload_id` varchar(15) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '上传ID',
  `user_id` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '用户ID',
  `video_id` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '视频ID',
  `file_index` int(11) NOT NULL COMMENT '文件索引',
  `file_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '文件名',
  `file_size` bigint(20) NULL DEFAULT NULL COMMENT '文件大小',
  `file_path` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '文件路径',
  `update_type` tinyint(4) NULL DEFAULT NULL COMMENT '0:无更新 1:有更新',
  `transfer_result` tinyint(4) NULL DEFAULT NULL COMMENT '0:转码中 1:转码成功 2:转码失败',
  `duration` int(11) NULL DEFAULT NULL COMMENT '持续时间（秒）',
  PRIMARY KEY (`file_id`) USING BTREE,
  UNIQUE INDEX `idx_key_upload_id`(`upload_id`, `user_id`) USING BTREE,
  INDEX `idx_video_id`(`video_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '视频文件信息' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of video_info_file_post
-- ----------------------------
INSERT INTO `video_info_file_post` VALUES ('2JaRUrGk9tmVQoAoxmpH', '5KQDPxUzRXMUJYc', '6000280342', 'lDcAbeOWM2', 1, '下载 (36)', 5634033, 'video/20240803/60002803425KQDPxUzRXMUJYc', 0, 1, 15);
INSERT INTO `video_info_file_post` VALUES ('2QZb9QCVj6ylQE5IzAqt', 'seD2EopqJoqBZRZ', '6000280342', '1C3eMLtSHF', 1, '下载', 13938232, 'video/20240803/6000280342seD2EopqJoqBZRZ', 0, 1, 187);
INSERT INTO `video_info_file_post` VALUES ('3gx9u0cDTAl2GdNjg0gM', '4iESCEB0OsIrQ6O', '6000280342', 'TX14mRRRPB', 1, '不差钱', 127457931, 'video/20240803/60002803424iESCEB0OsIrQ6O', 0, 1, 1392);
INSERT INTO `video_info_file_post` VALUES ('4aCHzgDt4LIQpx2B8AfM', '8yki1Hw9g07bSi3', '6000280342', 'SOIBB7kK1h', 1, '下载 (20)', 14916976, 'video/20240803/60002803428yki1Hw9g07bSi3', 0, 1, 94);
INSERT INTO `video_info_file_post` VALUES ('6sG1PV4DPNiDX3Nl1Qch', 'LAcxdQFZ8pdSG2n', '6000280342', '3PShXWI8iZ', 1, '下载 (15)', 20484892, 'video/20240803/6000280342LAcxdQFZ8pdSG2n', 0, 1, 160);
INSERT INTO `video_info_file_post` VALUES ('af101pGpOaoHr7Y5VepX', 'rnwcFHr9svnMBPy', '6000280342', 's9ipekfOoz', 1, '下载 (25)', 17370060, 'video/20240803/6000280342rnwcFHr9svnMBPy', 0, 1, 174);
INSERT INTO `video_info_file_post` VALUES ('Avq4LArBK7znOfCYBHj4', 'fCbhj34PBLstaJ3', '6000280342', 'KKiscX7ShN', 1, '下载 (23)', 8755054, 'video/20240803/6000280342fCbhj34PBLstaJ3', 0, 1, 60);
INSERT INTO `video_info_file_post` VALUES ('C9RjsWu4plACp7j4rMYu', 'HrUj3V8mxzr6e17', '6000280342', 'P5NaGwN9mw', 1, '下载 (5)', 26742569, 'video/20240803/6000280342HrUj3V8mxzr6e17', 0, 1, 139);
INSERT INTO `video_info_file_post` VALUES ('DI8Ui7uMqEIN1ypBD0YW', 'uAvgTKyQuF93pfT', '6000280342', 'mF4hTOvjM8', 1, '下载 (34)', 981522, 'video/20240803/6000280342uAvgTKyQuF93pfT', 0, 1, 7);
INSERT INTO `video_info_file_post` VALUES ('ERcXZ3UkefcwGRacLueO', 'tVapYkWHLtIxXRv', '6000280342', 'xVFfbPVwYU', 1, '下载 (12)', 16029738, 'video/20240803/6000280342tVapYkWHLtIxXRv', 0, 1, 110);
INSERT INTO `video_info_file_post` VALUES ('gOwLerRcBScyE97iNpGR', 'SBVKDSwaoU7WNKm', '6000280342', '6sNDMoOR9F', 1, '下载 (35)', 3651648, 'video/20240803/6000280342SBVKDSwaoU7WNKm', 0, 1, 18);
INSERT INTO `video_info_file_post` VALUES ('iolDVFJUiOFymn2UqUG7', 'oDmXfG6Vh8vBOcY', '6000280342', '5xhvZL3FKj', 2, '郑总出场', 11497942, 'video/20240803/6000280342oDmXfG6Vh8vBOcY', 0, 1, 51);
INSERT INTO `video_info_file_post` VALUES ('iQvmD6KcpZzdc75flPne', 'TpimoCWOTi2zp2P', '6000280342', 'cwTeDdppig', 1, '下载 (18)', 19468769, 'video/20240803/6000280342TpimoCWOTi2zp2P', 0, 1, 140);
INSERT INTO `video_info_file_post` VALUES ('KA2Yh9QjYa9XVGstNwFE', 'wMsiReGcO4tVnsj', '6000280342', 'IIpVQt3w3m', 1, '下载 (22)', 27619275, 'video/20240803/6000280342wMsiReGcO4tVnsj', 0, 1, 144);
INSERT INTO `video_info_file_post` VALUES ('LYKQjAlG58vpskti5Pra', '0uasiZDoVCCeNAo', '6000280342', 'xBagyQHXQx', 1, '下载 (33)', 22489825, 'video/20240803/60002803420uasiZDoVCCeNAo', 0, 1, 177);
INSERT INTO `video_info_file_post` VALUES ('M4aPJvCvkgR7EjRChUYF', 'jWGyqsHGHlndfVh', '6000280342', 'lAMuyJt73a', 1, '下载 (27)', 16091482, 'video/20240803/6000280342jWGyqsHGHlndfVh', 0, 1, 60);
INSERT INTO `video_info_file_post` VALUES ('MCLcqMg7vRYmHT2mfYTx', 'hNNuIk3eAjgfc4t', '6000280342', 'TX14mRRRPB', 2, '就差钱', 38043282, 'video/20240803/6000280342hNNuIk3eAjgfc4t', 0, 1, 480);
INSERT INTO `video_info_file_post` VALUES ('meWb0vkhsHxTAv3McJnA', 'youWGU7buRjYJuD', '6000280342', 'BtR5ljfEwK', 1, '18049183d1efbe24a08f4674ea7f2467_wz_transcode', 10560977, 'video/20241217/6000280342youWGU7buRjYJuD', 0, 1, 60);
INSERT INTO `video_info_file_post` VALUES ('mVbwxMVZCfO6rH88qyh4', 'BA87N3bk5LGotAX', '6000280342', '5xhvZL3FKj', 1, '表情表出处', 16061826, 'video/20240803/6000280342BA87N3bk5LGotAX', 0, 1, 206);
INSERT INTO `video_info_file_post` VALUES ('oIPBXHD98WC8KnNcLEXt', 'QFnsJ4ClkhcqVZI', '6000280342', 'ZR40FzOb2y', 1, '下载 (14)', 13999105, 'video/20240803/6000280342QFnsJ4ClkhcqVZI', 0, 1, 134);
INSERT INTO `video_info_file_post` VALUES ('QRmBI0irltVQQtBCvLcH', 'Jnw7rxq4bXpwP45', '6000280342', 'RHecPQnsl8', 1, '下载 (32)', 32277449, 'video/20240803/6000280342Jnw7rxq4bXpwP45', 0, 1, 193);
INSERT INTO `video_info_file_post` VALUES ('qwbe7ZFOUwBGlqQeLfyC', '63D75sw3CFIJdh6', '6000280342', 'ga2OzFlvgf', 1, '下载 (4)', 53970499, 'video/20240803/600028034263D75sw3CFIJdh6', 0, 1, 220);
INSERT INTO `video_info_file_post` VALUES ('sRbjhSZipXmOU2lBDCTG', '6HlzPkqALxsyJ17', '6000280342', 'oiK7PgFtrM', 1, '03. 如愿', 5985545, 'video/20240804/60002803426HlzPkqALxsyJ17', 0, 1, 265);
INSERT INTO `video_info_file_post` VALUES ('ulVGvollOBrOu38EPa5c', 'j1ruCR1INMZdt5s', '6000280342', 'Wnbndhjsmp', 1, '下载 (1)', 41161140, 'video/20240803/6000280342j1ruCR1INMZdt5s', 0, 1, 314);
INSERT INTO `video_info_file_post` VALUES ('uUMtBram104rSW2nuyFR', 'LzSErLXzsEAEHkl', '6000280342', 'rDJ4S2AiwV', 1, '下载 (6)', 6885192, 'video/20240803/6000280342LzSErLXzsEAEHkl', 0, 1, 27);
INSERT INTO `video_info_file_post` VALUES ('WaAYIO3yMMWU2FgYQhDR', 'qTyWjheQB0ogoZd', '6000280342', '8hn7yC78m8', 1, '下载 (2)', 72600095, 'video/20240803/6000280342qTyWjheQB0ogoZd', 0, 1, 344);
INSERT INTO `video_info_file_post` VALUES ('WWWnZ2l3DIKIzv4xO6qv', 'mQAE5oOUVwhui3F', '6000280342', 'tzRZSvVdN4', 1, '下载 (17)', 6679252, 'video/20240803/6000280342mQAE5oOUVwhui3F', 0, 1, 29);
INSERT INTO `video_info_file_post` VALUES ('YWak6q8hME1JpAthBXcu', 'w1tZuxxqELwCCNr', '6000280342', 'Wm6XjXy0Ws', 1, '下载 (37)', 17327284, 'video/20240803/6000280342w1tZuxxqELwCCNr', 0, 1, 67);

-- ----------------------------
-- Table structure for video_info_post
-- ----------------------------
DROP TABLE IF EXISTS `video_info_post`;
CREATE TABLE `video_info_post`  (
  `video_id` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '0' COMMENT '视频ID',
  `video_cover` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '视频封面',
  `video_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '视频名称',
  `user_id` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '用户ID',
  `create_time` datetime NOT NULL COMMENT '创建时间',
  `last_update_time` datetime NOT NULL COMMENT '最后更新时间',
  `p_category_id` int(11) NOT NULL COMMENT '父级分类ID',
  `category_id` int(11) NULL DEFAULT NULL COMMENT '分类ID',
  `status` tinyint(1) NOT NULL COMMENT '0:转码中 1转码失败 2:待审核 3:审核成功 4:审核失败',
  `post_type` tinyint(4) NOT NULL COMMENT '0:自制作  1:转载',
  `origin_info` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '原资源说明',
  `tags` varchar(300) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '标签',
  `introduction` varchar(2000) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '简介',
  `interaction` varchar(5) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '互动设置',
  `duration` int(11) NULL DEFAULT NULL COMMENT '持续时间（秒）',
  PRIMARY KEY (`video_id`) USING BTREE,
  INDEX `idx_create_time`(`create_time`) USING BTREE,
  INDEX `idx_user_id`(`user_id`) USING BTREE,
  INDEX `idx_category_id`(`category_id`) USING BTREE,
  INDEX `idx_pcategory_id`(`p_category_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '视频信息' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of video_info_post
-- ----------------------------
INSERT INTO `video_info_post` VALUES ('1C3eMLtSHF', 'cover/20240803/oZg4BxlmOTwQ2R8q7ALDguvcHMJckM.png', '暴力街区跑酷经典片段', '6000280342', '2024-08-03 18:36:58', '2024-08-03 18:36:58', 2, NULL, 3, 0, NULL, '暴力街区,跑酷', NULL, NULL, 187);
INSERT INTO `video_info_post` VALUES ('3PShXWI8iZ', 'cover/20240803/jjHnoUdE95TxwvpJZ4amEIWO1lRv4D.png', '大话西游之帮主灭火 周星驰', '6000280342', '2024-08-03 19:38:44', '2024-08-03 19:38:44', 2, NULL, 3, 0, NULL, '周星驰', NULL, NULL, 160);
INSERT INTO `video_info_post` VALUES ('5xhvZL3FKj', 'cover/20240803/WjtkTZ7ZujdDR5oUYjoXSpoEBOdMsJ.png', '美人鱼经典搞笑片段', '6000280342', '2024-08-03 19:18:18', '2024-08-10 09:40:03', 2, NULL, 3, 0, NULL, '美人鱼,搞笑', '', '', 257);
INSERT INTO `video_info_post` VALUES ('6sNDMoOR9F', 'cover/20240803/5Ht2HsjVMwH4O6jW5fgTzq8XjpJyYK.png', '据说这是新疆伊犁，实在太美', '6000280342', '2024-08-03 21:15:31', '2024-08-03 21:15:31', 14, NULL, 3, 0, NULL, '新疆,美景', NULL, NULL, 18);
INSERT INTO `video_info_post` VALUES ('8hn7yC78m8', 'cover/20240803/tmgIbWXVZSXpTQAKyqfCioOJD5Otev.png', '庆余年对诗名场面', '6000280342', '2024-08-03 18:50:20', '2024-08-03 18:50:20', 2, NULL, 3, 0, NULL, '庆余年,诗名', NULL, NULL, 344);
INSERT INTO `video_info_post` VALUES ('BtR5ljfEwK', 'cover/20241217/AArtuGWUlgneg0ohF3vsa3A2jZ5Whm.png', '经典NBA-麦迪时刻 35秒13分', '6000280342', '2024-12-17 15:39:15', '2024-12-17 15:39:15', 8, 26, 3, 0, NULL, 'NBA,麦迪', NULL, NULL, 60);
INSERT INTO `video_info_post` VALUES ('cwTeDdppig', 'cover/20240803/quOSc0qV7jEAfoMa8R2z37GTO7c0QF.png', '很多爱情还是抵不过门当户对吧 周星驰', '6000280342', '2024-08-03 19:44:01', '2024-08-03 19:44:01', 2, NULL, 3, 0, NULL, '周星驰', NULL, NULL, 140);
INSERT INTO `video_info_post` VALUES ('ga2OzFlvgf', 'cover/20240803/H9RIMCrx9nXHSXbh8F6FMsTPuYEVkv.png', '盘点周星驰电影中的经典泡妞名场面', '6000280342', '2024-08-03 18:56:49', '2024-08-03 18:56:49', 2, NULL, 3, 0, NULL, '周星驰,泡妞', NULL, NULL, 220);
INSERT INTO `video_info_post` VALUES ('IIpVQt3w3m', 'cover/20240803/BdrZ0pikEu7t5xYNB1UvxHDoqQXjDO.png', '还有王法吗？还有法律吗？功夫', '6000280342', '2024-08-03 20:03:38', '2024-08-03 20:03:38', 2, NULL, 3, 0, NULL, '周星驰', NULL, NULL, 144);
INSERT INTO `video_info_post` VALUES ('KKiscX7ShN', 'cover/20240803/b2ZiaPbDGsuDUs34D2jDBoJCsskhhA.png', '你想勒索我我不怕 周星驰', '6000280342', '2024-08-03 20:10:00', '2024-08-03 20:10:00', 2, NULL, 3, 0, NULL, '周星驰', NULL, NULL, 60);
INSERT INTO `video_info_post` VALUES ('lAMuyJt73a', 'cover/20240803/lWgkQ0IqQCDSzZ57iQW7LMrOHcxWf9.png', '落叶归根搞笑场面#赵本山', '6000280342', '2024-08-03 20:33:12', '2024-08-03 20:33:12', 11, NULL, 3, 0, NULL, '落叶归根,,赵本山,搞笑', NULL, NULL, 60);
INSERT INTO `video_info_post` VALUES ('lDcAbeOWM2', 'cover/20240803/PJzb4tJVUeihYixmlfF0G7xYJ8iF59.png', '这地方适合养老', '6000280342', '2024-08-03 21:19:53', '2024-08-03 21:19:53', 14, NULL, 3, 0, NULL, '养老', NULL, NULL, 15);
INSERT INTO `video_info_post` VALUES ('mF4hTOvjM8', 'cover/20240803/DQ7GZawFjMyTdbZvN4KqFUAbdCl91o.png', '小时候的回忆，放学路上', '6000280342', '2024-08-03 21:11:58', '2024-08-03 21:11:58', 17, NULL, 3, 0, NULL, '农村', NULL, NULL, 7);
INSERT INTO `video_info_post` VALUES ('oiK7PgFtrM', 'cover/20240804/MfO33lbSiTuoi2VMQTA4w0svLHXw5T.png', '如愿', '6000280342', '2024-08-04 11:38:21', '2024-08-04 11:38:21', 9, NULL, 3, 0, NULL, '歌曲如愿', NULL, NULL, 265);
INSERT INTO `video_info_post` VALUES ('P5NaGwN9mw', 'cover/20240803/9O32s2qbeiXGzItNjYdDuyBcoeT8T1.png', '短暂交错 终是遗憾与不甘周星驰经典片段', '6000280342', '2024-08-03 19:03:54', '2024-08-03 19:03:54', 2, NULL, 3, 0, NULL, '周星驰,经典电影', NULL, NULL, 139);
INSERT INTO `video_info_post` VALUES ('rDJ4S2AiwV', 'cover/20240803/DEOFI1kJpqtAS48RX16mQYq9bl5KLy.png', '曾几何时，我们也是这样过#生活不易', '6000280342', '2024-08-03 19:08:42', '2024-08-03 19:08:42', 2, NULL, 3, 0, NULL, '周星驰电影', NULL, NULL, 27);
INSERT INTO `video_info_post` VALUES ('RHecPQnsl8', 'cover/20240803/mgMryJeGbWHvckkxPsn0Ls0V4HKQt2.png', '天下无贼打劫片段#刘德华 范伟', '6000280342', '2024-08-03 20:54:06', '2024-08-03 20:54:06', 11, NULL, 3, 0, NULL, '天下无贼,刘德华', NULL, NULL, 193);
INSERT INTO `video_info_post` VALUES ('s9ipekfOoz', 'cover/20240803/Mr0EBnKctOwyxukdnlzt61qZPJWSkq.png', '郭德纲打劫 落叶归根 赵本山', '6000280342', '2024-08-03 20:34:05', '2024-08-03 20:34:05', 11, NULL, 3, 0, NULL, '郭德纲,落叶归根', NULL, NULL, 174);
INSERT INTO `video_info_post` VALUES ('SOIBB7kK1h', 'cover/20240803/Y0huJIgsjjTUU8ZRbhqbFqnBYWqXFC.png', '乌蝇哥名场面纯享版 张学友', '6000280342', '2024-08-03 19:55:57', '2024-08-03 19:55:57', 2, NULL, 3, 0, NULL, '乌蝇哥,张学友', NULL, NULL, 94);
INSERT INTO `video_info_post` VALUES ('TX14mRRRPB', 'cover/20240803/TRLO2Ja2kcYV3GtdWQRbqtWRq8FacR.png', '不差钱、就差钱 赵本山经典小品', '6000280342', '2024-08-03 20:43:04', '2024-08-03 22:01:13', 11, NULL, 3, 0, NULL, '不差钱,就差钱,赵本山', '', '', 1872);
INSERT INTO `video_info_post` VALUES ('tzRZSvVdN4', 'cover/20240803/iSYBUildH8mgjWZ92JNuoYgGH2gCEP.png', '如果洒脱有段位 周星驰演技炸裂瞬间', '6000280342', '2024-08-03 19:40:31', '2024-08-03 19:40:31', 2, NULL, 3, 0, NULL, '周星驰', NULL, NULL, 29);
INSERT INTO `video_info_post` VALUES ('Wm6XjXy0Ws', 'cover/20240803/5DQXjm3HnTPQ1KJcvj94QqRr4SfpLP.png', '这样的田园生活实在令人羡慕，等娃都大了，我就会农村去啦', '6000280342', '2024-08-03 21:25:55', '2024-08-03 21:25:55', 14, NULL, 3, 0, NULL, '田园生活,农村生活', NULL, NULL, 67);
INSERT INTO `video_info_post` VALUES ('Wnbndhjsmp', 'cover/20240803/I04VRoT5bhZ7KdJLtzIczzGaSI4hHq.png', '天龙八部 乔峰三兄弟少林战群雄', '6000280342', '2024-08-03 18:41:43', '2024-08-03 18:41:43', 2, NULL, 3, 0, NULL, '天龙八部,经典老电影,黄日华', NULL, NULL, 314);
INSERT INTO `video_info_post` VALUES ('xBagyQHXQx', 'cover/20240803/bqcG5yPEHhz28LCCN6W4aoYvZwIiLf.png', '人在囧途搞笑片段#王宝强 徐峥', '6000280342', '2024-08-03 21:08:41', '2024-08-03 21:08:41', 11, NULL, 3, 0, NULL, '王宝强 ,搞笑', NULL, NULL, 177);
INSERT INTO `video_info_post` VALUES ('xVFfbPVwYU', 'cover/20240803/XxniN4t54rMxv7RR8ZcMZyRmJxrrpT.png', '不去上班行不行，我养你呀周星驰经典片段', '6000280342', '2024-08-03 19:28:44', '2024-08-03 19:28:44', 3, NULL, 3, 0, NULL, '周星驰,喜剧之王', NULL, NULL, 110);
INSERT INTO `video_info_post` VALUES ('ZR40FzOb2y', 'cover/20240803/EbqI8fPhl9dFVpvW98nbzkZW40V6ZG.png', 'only，you大话西游经典片段 周星驰经典', '6000280342', '2024-08-03 19:33:10', '2024-08-03 19:33:10', 2, NULL, 3, 0, NULL, '周星驰', NULL, NULL, 134);

-- ----------------------------
-- Table structure for video_play_history
-- ----------------------------
DROP TABLE IF EXISTS `video_play_history`;
CREATE TABLE `video_play_history`  (
  `user_id` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '用户ID',
  `video_id` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '视频ID',
  `file_index` int(11) NOT NULL COMMENT '文件索引',
  `last_update_time` datetime NOT NULL COMMENT '最后更新时间',
  PRIMARY KEY (`user_id`(4), `video_id`) USING BTREE,
  INDEX `idx_video_id`(`video_id`) USING BTREE,
  INDEX `idx_user_id`(`user_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '视频播放历史' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of video_play_history
-- ----------------------------
INSERT INTO `video_play_history` VALUES ('6000280342', '1C3eMLtSHF', 1, '2024-08-04 16:24:09');
INSERT INTO `video_play_history` VALUES ('6000280342', '2DZLyRCfu2', 1, '2024-11-05 12:30:50');
INSERT INTO `video_play_history` VALUES ('6000280342', '3PShXWI8iZ', 1, '2024-08-03 22:02:14');
INSERT INTO `video_play_history` VALUES ('6000280342', '5xhvZL3FKj', 1, '2024-08-10 09:40:58');
INSERT INTO `video_play_history` VALUES ('6000280342', '6Z1AgLJ1oT', 1, '2026-02-12 17:48:23');
INSERT INTO `video_play_history` VALUES ('6000280342', '7RmQsgYgbh', 1, '2024-12-04 09:11:34');
INSERT INTO `video_play_history` VALUES ('6000280342', '8hn7yC78m8', 1, '2024-10-13 14:40:07');
INSERT INTO `video_play_history` VALUES ('6000280342', 'BtR5ljfEwK', 1, '2026-02-12 17:49:26');
INSERT INTO `video_play_history` VALUES ('6000280342', 'BUJEEG5HEw', 1, '2024-12-14 12:21:08');
INSERT INTO `video_play_history` VALUES ('6000280342', 'cwTeDdppig', 1, '2025-01-05 09:10:10');
INSERT INTO `video_play_history` VALUES ('6000280342', 'ga2OzFlvgf', 1, '2025-01-01 21:49:04');
INSERT INTO `video_play_history` VALUES ('6000280342', 'i4cJBSV7Eo', 1, '2025-01-14 10:53:00');
INSERT INTO `video_play_history` VALUES ('6000280342', 'IIpVQt3w3m', 1, '2024-12-22 10:13:41');
INSERT INTO `video_play_history` VALUES ('6000280342', 'KKiscX7ShN', 1, '2025-01-05 09:10:07');
INSERT INTO `video_play_history` VALUES ('6000280342', 'lAMuyJt73a', 1, '2025-01-19 17:20:47');
INSERT INTO `video_play_history` VALUES ('6000280342', 'lDcAbeOWM2', 1, '2024-08-06 10:10:30');
INSERT INTO `video_play_history` VALUES ('6000280342', 'mF4hTOvjM8', 1, '2024-08-04 10:14:14');
INSERT INTO `video_play_history` VALUES ('6000280342', 'oiK7PgFtrM', 1, '2026-03-09 09:34:52');
INSERT INTO `video_play_history` VALUES ('6000280342', 'P5NaGwN9mw', 1, '2024-08-03 22:02:36');
INSERT INTO `video_play_history` VALUES ('6000280342', 'pXR51JxPga', 1, '2025-01-18 09:53:43');
INSERT INTO `video_play_history` VALUES ('6000280342', 'rDJ4S2AiwV', 1, '2025-01-05 08:36:02');
INSERT INTO `video_play_history` VALUES ('6000280342', 'RHecPQnsl8', 1, '2025-01-05 09:10:18');
INSERT INTO `video_play_history` VALUES ('6000280342', 's9ipekfOoz', 1, '2025-01-18 17:03:15');
INSERT INTO `video_play_history` VALUES ('6000280342', 'SOIBB7kK1h', 1, '2024-12-14 15:11:33');
INSERT INTO `video_play_history` VALUES ('6000280342', 'su8ntDFjzo', 1, '2024-10-27 16:46:12');
INSERT INTO `video_play_history` VALUES ('6000280342', 'TX14mRRRPB', 1, '2025-01-22 17:44:55');
INSERT INTO `video_play_history` VALUES ('6000280342', 'tzRZSvVdN4', 1, '2025-01-18 10:13:40');
INSERT INTO `video_play_history` VALUES ('6000280342', 'Wm6XjXy0Ws', 1, '2024-10-15 14:23:12');
INSERT INTO `video_play_history` VALUES ('6000280342', 'Wnbndhjsmp', 1, '2024-10-13 14:40:19');
INSERT INTO `video_play_history` VALUES ('6000280342', 'X0IVkuseem', 1, '2025-01-08 17:01:59');
INSERT INTO `video_play_history` VALUES ('6000280342', 'xBagyQHXQx', 1, '2024-12-14 21:06:16');
INSERT INTO `video_play_history` VALUES ('6000280342', 'xVFfbPVwYU', 1, '2024-08-10 22:37:37');
INSERT INTO `video_play_history` VALUES ('6000280342', 'ZR40FzOb2y', 1, '2024-08-03 22:02:26');

SET FOREIGN_KEY_CHECKS = 1;
