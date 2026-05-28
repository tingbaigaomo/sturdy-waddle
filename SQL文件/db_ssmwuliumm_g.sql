/*
Navicat MySQL Data Transfer

Source Server         : localhost_3306
Source Server Version : 50521
Source Host           : localhost:3306
Source Database       : db_ssmwuliumm_g

Target Server Type    : MYSQL
Target Server Version : 50521
File Encoding         : 65001

Date: 2018-04-09 16:46:47
*/
DROP DATABASE IF EXISTS db_ssmwuliumm_g ;
CREATE DATABASE db_ssmwuliumm_g CHARACTER SET utf8;
use db_ssmwuliumm_g ;

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for `t_admin`
-- ----------------------------
DROP TABLE IF EXISTS `t_admin`;
CREATE TABLE `t_admin` (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT 'ID',
  `username` varchar(50) DEFAULT NULL COMMENT '用户名',
  `userpwd` varchar(50) DEFAULT NULL COMMENT '密码',
  `identity` varchar(50) DEFAULT NULL COMMENT '身份',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8 COMMENT='管理员';

-- ----------------------------
-- Records of t_admin
-- ----------------------------
INSERT INTO `t_admin` VALUES ('1', 'admin', 'admin', '管理员');

-- ----------------------------
-- Table structure for `t_dqorder`
-- ----------------------------
DROP TABLE IF EXISTS `t_dqorder`;
CREATE TABLE `t_dqorder` (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT 'ID',
  `orderno` varchar(50) DEFAULT NULL COMMENT '快递编号',
  `userid` int(11) DEFAULT NULL COMMENT '用户ID',
  `content` varchar(500) DEFAULT NULL COMMENT '快递描述',
  `username` varchar(50) DEFAULT NULL COMMENT '用户名',
  `userphone` varchar(50) DEFAULT NULL COMMENT '联系电话',
  `shijian` varchar(50) DEFAULT NULL COMMENT '时间',
  `status` int(11) DEFAULT NULL COMMENT '状态',
  `yname` varchar(50) DEFAULT NULL COMMENT '送物品人员名称',
  `yphone` varchar(50) DEFAULT NULL COMMENT '送物品人员电话',
  `yid` int(11) DEFAULT NULL COMMENT '雇员ID',
  `pingjia` varchar(50) DEFAULT NULL COMMENT '客户评价',
  `pingjia2` varchar(50) DEFAULT NULL COMMENT '快递员评价',
  `pingfen` int(11) DEFAULT NULL COMMENT '客户评分',
  `pingfen2` int(11) DEFAULT NULL COMMENT '快递员评分',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8 COMMENT='代取件';

-- ----------------------------
-- Records of t_dqorder
-- ----------------------------
INSERT INTO `t_dqorder` VALUES ('5', '20001', '1', '服装', '张飞', '12345673213', '2018-03-11', '1', '1', '1', '8', null, null, null, null);
INSERT INTO `t_dqorder` VALUES ('6', '20002', '1', '服装', '张飞', '12345673213', '2018-03-11', '3', '李四', '13813467878', '2', '很好', '这个人不错', null, null);
INSERT INTO `t_dqorder` VALUES ('7', '20003', '1', 'ddddd', '张飞', '12345673213', '2018-03-11', '2', '李四', '13813467878', '2', '很好！', '这个人不错', '3', null);
INSERT INTO `t_dqorder` VALUES ('8', '20005', '1', 'ddddd', '张飞', '12345673213', '2018-03-11', '1', '李四', '13813467878', '2', null, null, null, null);

-- ----------------------------
-- Table structure for `t_gonggao`
-- ----------------------------
DROP TABLE IF EXISTS `t_gonggao`;
CREATE TABLE `t_gonggao` (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT 'ID',
  `biaoti` varchar(255) DEFAULT NULL COMMENT '标题',
  `neirong` varchar(8000) DEFAULT NULL COMMENT '内容',
  `shijian` varchar(50) DEFAULT NULL COMMENT '发布时间',
  `type` int(11) DEFAULT NULL COMMENT '公告类型',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8 COMMENT='公告信息';

-- ----------------------------
-- Records of t_gonggao
-- ----------------------------
INSERT INTO `t_gonggao` VALUES ('1', '公告内容11', '公告内容11公告内容11公告内容11公告内容11公告内容11公告内容11公告内容11公告内容11公告内容11公告内容11公告内容11公告内容11公告内容11公告内容11公告内容11公告内容11公告内容11公告内容11公告内容11公告内容11公告内容11公告内容11公告内容11公告内容11公告内容11公告内容11公告内容11公告内容11公告内容11公告内容11公告内容11公告内容11公告内容11公告内容11公告内容11公告内容11公告内容11公告内容11公告内容11公告内容11公告内容11公告内容11公告内容11公告内容11公告内容11公告内容11公告内容11公告内容11公告内容11', '2017-12-07', '0');
INSERT INTO `t_gonggao` VALUES ('2', '公告内容2222', '公告内容2222公告内容2222公告内容2222公告内容2222公告内容2222公告内容2222公告内容2222公告内容2222公告内容2222公告内容2222公告内容2222公告内容2222公告内容2222公告内容2222公告内容2222公告内容2222公告内容2222公告内容2222公告内容2222公告内容2222公告内容2222公告内容2222公告内容2222公告内容2222公告内容2222公告内容2222公告内容2222公告内容2222公告内容2222', '2017-12-07 00:00', null);

-- ----------------------------
-- Table structure for `t_order`
-- ----------------------------
DROP TABLE IF EXISTS `t_order`;
CREATE TABLE `t_order` (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT 'ID',
  `orderno` varchar(50) DEFAULT NULL COMMENT '快递编号',
  `yuangongid` int(11) DEFAULT NULL COMMENT '用户ID',
  `content` varchar(500) DEFAULT NULL COMMENT '快递描述',
  `username` varchar(50) DEFAULT NULL COMMENT '客户名',
  `userphone` varchar(50) DEFAULT NULL COMMENT '客户联系电话',
  `shijian` varchar(50) DEFAULT NULL COMMENT '时间',
  `status` int(11) DEFAULT NULL COMMENT '状态',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8 COMMENT='快递订单';

-- ----------------------------
-- Records of t_order
-- ----------------------------
INSERT INTO `t_order` VALUES ('6', '20001', '1', '快递衣服', '李四', '13888888888', '2018-03-11', '1');
INSERT INTO `t_order` VALUES ('7', '20002', '1', '快递东西', '张三', '13999999999', '2018-03-11', '0');
INSERT INTO `t_order` VALUES ('8', '快递', '1', 'ddddd', '张飞', '13888888888', '2018-03-11', '0');

-- ----------------------------
-- Table structure for `t_user`
-- ----------------------------
DROP TABLE IF EXISTS `t_user`;
CREATE TABLE `t_user` (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT 'ID',
  `loginname` varchar(50) DEFAULT NULL COMMENT '登录名',
  `pwd` varchar(50) DEFAULT NULL COMMENT '密码',
  `realname` varchar(50) DEFAULT NULL COMMENT '真实姓名',
  `address` varchar(50) DEFAULT NULL COMMENT '地址',
  `sex` varchar(50) DEFAULT NULL COMMENT '性别',
  `tel` varchar(50) DEFAULT NULL COMMENT '电话',
  `age` int(11) DEFAULT NULL COMMENT '年龄',
  `status` varchar(50) DEFAULT NULL COMMENT '用户状态',
  `fujian` varchar(50) DEFAULT NULL COMMENT '头像',
  `email` varchar(50) DEFAULT NULL COMMENT '邮箱',
  `shijian` varchar(50) DEFAULT NULL COMMENT '创建时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8 COMMENT='客户';

-- ----------------------------
-- Records of t_user
-- ----------------------------
INSERT INTO `t_user` VALUES ('1', 'gtest1', '1', '张飞', '广东省珠海市', '男', '12345673213', '33', '使用中', '/upload/tou1.jpg', '295199087@qq.com', '2018-02-03');
INSERT INTO `t_user` VALUES ('2', 'gtest2', '1', '李四', '江苏省南京市1111', '男', '13813467878', '22', '使用中', '/upload/tou2.jpg', '33399087@qq.com', '2019-02-01');
INSERT INTO `t_user` VALUES ('3', 'gtest3', '1', '王五', '四川省成都市', '男', '13678899977', '22', '使用中', '/upload/tou3.jpg', '222199087@qq.com', '2020-02-03');
INSERT INTO `t_user` VALUES ('4', 'gtest4', '1', '刘东', '四川省成都市', '男', '13678899977', '23', '使用中', '/upload/tou2.jpg', '115199087@qq.com', '2020-02-03');
INSERT INTO `t_user` VALUES ('5', 'gtest5', '1', '王六', '四川省成都市', '男', '13814332878', '22', '使用中', '/upload/tou3.jpg', '295199087@qq.com', '2020-02-03');
INSERT INTO `t_user` VALUES ('6', '11', '11', '11', '11', '1122', '11', '11', null, null, '11', '11');
INSERT INTO `t_user` VALUES ('7', '1', '1', '1', '1', '1', '1', '1', null, null, '1', '1');
INSERT INTO `t_user` VALUES ('8', '1', '1', '1', '1', '1', '1', '1', null, null, '1', '1');
INSERT INTO `t_user` VALUES ('9', '11', '111', '1', '1', '1122', '13888888888', '11', null, null, '11', '1');

-- ----------------------------
-- Table structure for `t_yuangong`
-- ----------------------------
DROP TABLE IF EXISTS `t_yuangong`;
CREATE TABLE `t_yuangong` (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT 'ID',
  `loginname` varchar(50) DEFAULT NULL COMMENT '用户编号',
  `pwd` varchar(50) DEFAULT NULL COMMENT '密码',
  `realname` varchar(50) DEFAULT NULL COMMENT '真实姓名',
  `address` varchar(50) DEFAULT NULL COMMENT '地址',
  `sex` varchar(50) DEFAULT NULL COMMENT '性别',
  `tel` varchar(50) DEFAULT NULL COMMENT '电话',
  `age` int(11) DEFAULT NULL COMMENT '年龄',
  `zhiwei` varchar(50) DEFAULT NULL COMMENT '职务',
  `xueli` varchar(50) DEFAULT NULL COMMENT '学历',
  `bumen` varchar(50) DEFAULT NULL COMMENT '部门信息',
  `status` varchar(50) DEFAULT NULL COMMENT '用户状态',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8 COMMENT='用户信息';

-- ----------------------------
-- Records of t_yuangong
-- ----------------------------
INSERT INTO `t_yuangong` VALUES ('1', 'S_2018001', '1', '张飞', '广东省珠海市', '男', '12345673213', '22', '清洁工', '本科', '开发部', '使用中');
INSERT INTO `t_yuangong` VALUES ('2', 'S_2018002', '1', '李四', '江苏省南京市', '男', '13813467878', '22', '人事', '本科', '开发部', '使用中');
INSERT INTO `t_yuangong` VALUES ('3', 'S_2018003', '1', '王五', '四川省成都市', '男', '13678899977', '22', '后勤人员', '本科', '业务部', '使用中');
INSERT INTO `t_yuangong` VALUES ('4', 'S_2018004', '1', '刘东', '四川省成都市', '男', '13678899977', '23', '后勤人员', '初中', '销售部', '使用中');
