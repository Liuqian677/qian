/*
 Navicat Premium Dump SQL

 Source Server         : mysql5_3308
 Source Server Type    : MySQL
 Source Server Version : 50726 (5.7.26)
 Source Host           : localhost:3308
 Source Schema         : studentcourseselection

 Target Server Type    : MySQL
 Target Server Version : 50726 (5.7.26)
 File Encoding         : 65001

 Date: 29/11/2025 18:31:33
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for course
-- ----------------------------
DROP TABLE IF EXISTS `course`;
CREATE TABLE `course`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `course_no` varchar(20) CHARACTER SET utf8 COLLATE utf8_estonian_ci NOT NULL,
  `name` varchar(100) CHARACTER SET utf8 COLLATE utf8_estonian_ci NOT NULL,
  `teacher` varchar(100) CHARACTER SET utf8 COLLATE utf8_estonian_ci NULL DEFAULT NULL,
  `credit` int(11) NULL DEFAULT NULL,
  `max_students` int(11) NULL DEFAULT NULL,
  `selected_count` int(11) NULL DEFAULT 0,
  `status` varchar(20) CHARACTER SET utf8 COLLATE utf8_estonian_ci NULL DEFAULT 'AVAILABLE',
  `description` text CHARACTER SET utf8 COLLATE utf8_estonian_ci NULL,
  `create_time` datetime NULL DEFAULT NULL,
  `update_time` datetime NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `course_no`(`course_no`) USING BTREE
) ENGINE = MyISAM AUTO_INCREMENT = 7 CHARACTER SET = utf8 COLLATE = utf8_estonian_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of course
-- ----------------------------
INSERT INTO `course` VALUES (1, 'CS001', '数据库原理', '张老师', 3, 60, -1, 'AVAILABLE', '学习数据库基本原理和SQL语言', '2025-11-29 17:23:35', '2025-11-29 17:23:35');
INSERT INTO `course` VALUES (2, 'CS002', '数据结构', '李老师', 4, 50, 0, 'AVAILABLE', '学习常用数据结构和算法', '2025-11-29 17:23:35', '2025-11-29 17:23:35');
INSERT INTO `course` VALUES (3, 'MA001', '高等数学', '王老师', 5, 100, 0, 'AVAILABLE', '大学高等数学课程', '2025-11-29 17:23:35', '2025-11-29 17:23:35');
INSERT INTO `course` VALUES (4, 'EN001', '大学英语', '陈老师', 2, 80, 0, 'AVAILABLE', '大学英语基础课程', '2025-11-29 17:23:35', '2025-11-29 17:23:35');
INSERT INTO `course` VALUES (5, 'PH001', '大学物理', '刘老师', 3, 70, 0, 'AVAILABLE', '大学物理基础课程', '2025-11-29 17:23:35', '2025-11-29 17:23:35');
INSERT INTO `course` VALUES (6, 'CS003', 'Java程序设计', '赵老师', 3, 40, 0, 'AVAILABLE', 'Java语言编程基础', '2025-11-29 17:23:35', '2025-11-29 17:23:35');

-- ----------------------------
-- Table structure for selection
-- ----------------------------
DROP TABLE IF EXISTS `selection`;
CREATE TABLE `selection`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `student_id` bigint(20) NOT NULL,
  `course_id` bigint(20) NOT NULL,
  `select_time` datetime NULL DEFAULT NULL,
  `status` varchar(20) CHARACTER SET utf8 COLLATE utf8_estonian_ci NULL DEFAULT 'SELECTED',
  `valid` tinyint(1) NULL DEFAULT 1,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `student_id`(`student_id`) USING BTREE,
  INDEX `course_id`(`course_id`) USING BTREE
) ENGINE = MyISAM AUTO_INCREMENT = 9 CHARACTER SET = utf8 COLLATE = utf8_estonian_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of selection
-- ----------------------------
INSERT INTO `selection` VALUES (1, 1, 1, '2025-11-29 17:23:35', 'WITHDRAWN', 0);
INSERT INTO `selection` VALUES (2, 1, 2, '2025-11-29 17:23:35', 'SELECTED', 1);
INSERT INTO `selection` VALUES (3, 2, 1, '2025-11-29 17:23:35', 'SELECTED', 1);
INSERT INTO `selection` VALUES (4, 2, 3, '2025-11-29 17:23:35', 'SELECTED', 1);
INSERT INTO `selection` VALUES (5, 3, 2, '2025-11-29 17:23:35', 'SELECTED', 1);
INSERT INTO `selection` VALUES (6, 3, 4, '2025-11-29 17:23:35', 'SELECTED', 1);
INSERT INTO `selection` VALUES (7, 4, 5, '2025-11-29 17:23:35', 'SELECTED', 1);
INSERT INTO `selection` VALUES (8, 5, 6, '2025-11-29 17:23:35', 'SELECTED', 1);

-- ----------------------------
-- Table structure for student
-- ----------------------------
DROP TABLE IF EXISTS `student`;
CREATE TABLE `student`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `student_no` varchar(20) CHARACTER SET utf8 COLLATE utf8_estonian_ci NOT NULL,
  `name` varchar(100) CHARACTER SET utf8 COLLATE utf8_estonian_ci NOT NULL,
  `gender` varchar(10) CHARACTER SET utf8 COLLATE utf8_estonian_ci NULL DEFAULT NULL,
  `class_name` varchar(50) CHARACTER SET utf8 COLLATE utf8_estonian_ci NULL DEFAULT NULL,
  `phone` varchar(20) CHARACTER SET utf8 COLLATE utf8_estonian_ci NULL DEFAULT NULL,
  `email` varchar(100) CHARACTER SET utf8 COLLATE utf8_estonian_ci NULL DEFAULT NULL,
  `status` varchar(20) CHARACTER SET utf8 COLLATE utf8_estonian_ci NULL DEFAULT 'ACTIVE',
  `create_time` datetime NULL DEFAULT NULL,
  `update_time` datetime NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `student_no`(`student_no`) USING BTREE
) ENGINE = MyISAM AUTO_INCREMENT = 6 CHARACTER SET = utf8 COLLATE = utf8_estonian_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of student
-- ----------------------------
INSERT INTO `student` VALUES (1, '2024001', '张三', '男', '计算机1班', '13800138001', 'zhangsan@example.com', 'ACTIVE', '2025-11-29 17:23:35', '2025-11-29 17:23:35');
INSERT INTO `student` VALUES (2, '2024002', '李四', '女', '计算机1班', '13800138002', 'lisi@example.com', 'ACTIVE', '2025-11-29 17:23:35', '2025-11-29 17:23:35');
INSERT INTO `student` VALUES (3, '2024003', '王五', '男', '计算机2班', '13800138003', 'wangwu@example.com', 'ACTIVE', '2025-11-29 17:23:35', '2025-11-29 17:23:35');
INSERT INTO `student` VALUES (4, '2024004', '赵六', '女', '软件工程1班', '13800138004', 'zhaoliu@example.com', 'ACTIVE', '2025-11-29 17:23:35', '2025-11-29 17:23:35');
INSERT INTO `student` VALUES (5, '2024005', '钱七', '男', '网络工程1班', '13800138005', 'qianqi@example.com', 'ACTIVE', '2025-11-29 17:23:35', '2025-11-29 17:23:35');

-- ----------------------------
-- Table structure for user
-- ----------------------------
DROP TABLE IF EXISTS `user`;
CREATE TABLE `user`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `username` varchar(50) CHARACTER SET utf8 COLLATE utf8_estonian_ci NOT NULL,
  `password` varchar(255) CHARACTER SET utf8 COLLATE utf8_estonian_ci NOT NULL,
  `name` varchar(100) CHARACTER SET utf8 COLLATE utf8_estonian_ci NOT NULL,
  `role` varchar(20) CHARACTER SET utf8 COLLATE utf8_estonian_ci NOT NULL,
  `active` tinyint(1) NULL DEFAULT 1,
  `create_time` datetime NULL DEFAULT NULL,
  `update_time` datetime NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `username`(`username`) USING BTREE
) ENGINE = MyISAM AUTO_INCREMENT = 10 CHARACTER SET = utf8 COLLATE = utf8_estonian_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of user
-- ----------------------------
INSERT INTO `user` VALUES (1, 'sysadmin', '123456', '系统管理员', 'ADMIN', 1, '2025-11-29 17:23:35', '2025-11-29 17:23:35');
INSERT INTO `user` VALUES (2, 'zhang_teacher', '123456', '张老师', 'TEACHER', 1, '2025-11-29 17:23:35', '2025-11-29 17:23:35');
INSERT INTO `user` VALUES (3, 'li_teacher', '123456', '李老师', 'TEACHER', 1, '2025-11-29 17:23:35', '2025-11-29 17:23:35');
INSERT INTO `user` VALUES (4, 'wang_teacher', '123456', '王老师', 'TEACHER', 1, '2025-11-29 17:23:35', '2025-11-29 17:23:35');
INSERT INTO `user` VALUES (5, 'stu_2024001', '123456', '张三', 'STUDENT', 1, '2025-11-29 17:23:35', '2025-11-29 17:23:35');
INSERT INTO `user` VALUES (6, 'stu_2024002', '123456', '李四', 'STUDENT', 1, '2025-11-29 17:23:35', '2025-11-29 17:23:35');
INSERT INTO `user` VALUES (7, 'stu_2024003', '123456', '王五', 'STUDENT', 1, '2025-11-29 17:23:35', '2025-11-29 17:23:35');
INSERT INTO `user` VALUES (8, 'stu_2024004', '123456', '赵六', 'STUDENT', 1, '2025-11-29 17:23:35', '2025-11-29 17:23:35');
INSERT INTO `user` VALUES (9, 'stu_2024005', '123456', '钱七', 'STUDENT', 1, '2025-11-29 17:23:35', '2025-11-29 17:23:35');

SET FOREIGN_KEY_CHECKS = 1;
