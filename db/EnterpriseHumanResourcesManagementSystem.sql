/*
Navicat MySQL Data Transfer

Source Server         : MySQL
Source Server Version : 50560
Source Host           : localhost:3306
Source Database       : enterprisehumanresourcesmanagementsystem

Target Server Type    : MYSQL
Target Server Version : 50560
File Encoding         : 65001

Date: 2024-06-11 16:26:52
*/

SET FOREIGN_KEY_CHECKS=0;

-- ----------------------------
-- Table structure for address
-- ----------------------------
DROP TABLE IF EXISTS `address`;
CREATE TABLE `address` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `userid` bigint(20) NOT NULL COMMENT '用户id',
  `address` varchar(200) NOT NULL COMMENT '地址',
  `name` varchar(200) NOT NULL COMMENT '收货人',
  `phone` varchar(200) NOT NULL COMMENT '电话',
  `isdefault` varchar(200) NOT NULL COMMENT '是否默认地址[是/否]',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8 COMMENT='地址';

-- ----------------------------
-- Records of address
-- ----------------------------
INSERT INTO `address` VALUES ('1', '2024-03-06 17:49:21', '11', '宇宙银河系金星1号', '金某', '13823888881', '是');
INSERT INTO `address` VALUES ('2', '2024-03-06 17:49:21', '12', '宇宙银河系木星1号', '木某', '13823888882', '是');
INSERT INTO `address` VALUES ('3', '2024-03-06 17:49:21', '13', '宇宙银河系水星1号', '水某', '13823888883', '是');
INSERT INTO `address` VALUES ('4', '2024-03-06 17:49:21', '14', '宇宙银河系火星1号', '火某', '13823888884', '是');
INSERT INTO `address` VALUES ('5', '2024-03-06 17:49:21', '15', '宇宙银河系土星1号', '土某', '13823888885', '是');
INSERT INTO `address` VALUES ('6', '2024-03-06 17:49:21', '16', '宇宙银河系月球1号', '月某', '13823888886', '是');
INSERT INTO `address` VALUES ('7', '2024-03-06 17:49:21', '17', '宇宙银河系黑洞1号', '黑某', '13823888887', '是');
INSERT INTO `address` VALUES ('8', '2024-03-06 17:49:21', '18', '宇宙银河系地球1号', '地某', '13823888888', '是');

-- ----------------------------
-- Table structure for bumen
-- ----------------------------
DROP TABLE IF EXISTS `bumen`;
CREATE TABLE `bumen` (
  `id` int(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `bumen` varchar(20) NOT NULL COMMENT '部门名称',
  `renshu` varchar(20) DEFAULT NULL COMMENT '人数',
  `zhuguan` varchar(20) DEFAULT NULL COMMENT '主管',
  `jingli` varchar(20) DEFAULT NULL COMMENT '经理',
  `bumendianhua` varchar(20) DEFAULT NULL COMMENT '部门电话',
  PRIMARY KEY (`id`),
  UNIQUE KEY `bumen` (`bumen`)
) ENGINE=InnoDB AUTO_INCREMENT=51 DEFAULT CHARSET=utf8 COMMENT='部门';

-- ----------------------------
-- Records of bumen
-- ----------------------------
INSERT INTO `bumen` VALUES ('41', '2024-03-06 17:49:21', '人事部', '8', '李明', '罗南扬', '15766668881');
INSERT INTO `bumen` VALUES ('42', '2024-03-06 17:49:21', '运营部', '8', '张莉', '杨恭乔', '15766668882');
INSERT INTO `bumen` VALUES ('43', '2024-03-06 17:49:21', '财务部', '5', '李斯', '李如睿', '15766668883');
INSERT INTO `bumen` VALUES ('44', '2024-03-06 17:49:21', '销售部', '11', '刘康', '崔志颖', '15766668884');
INSERT INTO `bumen` VALUES ('45', '2024-03-06 17:49:21', '技术部', '8', '王坤', '刘怡雨', '15766668885');
INSERT INTO `bumen` VALUES ('46', '2024-03-06 17:49:21', '后勤部', '11', '张静怡', '袁宗翰', '15766668886');
INSERT INTO `bumen` VALUES ('47', '2024-03-06 17:49:21', '品控部', '7', '林文彦', '廖凯英', '15766668887');
INSERT INTO `bumen` VALUES ('48', '2024-03-06 17:49:21', '客服部', '7', '许梦恩', '郭佑霖', '15766668888');
INSERT INTO `bumen` VALUES ('50', '2024-06-03 17:57:45', '物流部', '1', '', '', '18323881112');

-- ----------------------------
-- Table structure for config
-- ----------------------------
DROP TABLE IF EXISTS `config`;
CREATE TABLE `config` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `name` varchar(100) NOT NULL COMMENT '配置参数名称',
  `value` varchar(100) DEFAULT NULL COMMENT '配置参数值',
  `url` varchar(500) DEFAULT NULL COMMENT 'url',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8 COMMENT='配置文件';

-- ----------------------------
-- Records of config
-- ----------------------------
INSERT INTO `config` VALUES ('1', 'picture1', 'upload/picture1.jpg', null);
INSERT INTO `config` VALUES ('2', 'picture2', 'upload/picture2.jpg', null);
INSERT INTO `config` VALUES ('3', 'picture3', 'upload/picture3.jpg', null);

-- ----------------------------
-- Table structure for dakadengji
-- ----------------------------
DROP TABLE IF EXISTS `dakadengji`;
CREATE TABLE `dakadengji` (
  `id` int(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `yuangonggonghao` varchar(20) NOT NULL COMMENT '员工工号',
  `yuangongxingming` varchar(20) NOT NULL COMMENT '员工姓名',
  `tiwen` double(10,0) DEFAULT NULL COMMENT '体温',
  `qiandaoleixing` varchar(20) NOT NULL COMMENT '签到类型',
  `dengjishijian` datetime DEFAULT NULL COMMENT '登记时间',
  `beizhu` longtext COMMENT '备注',
  `bumen` varchar(20) NOT NULL COMMENT '部门',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=105 DEFAULT CHARSET=utf8 COMMENT='打卡登记';

-- ----------------------------
-- Records of dakadengji
-- ----------------------------
INSERT INTO `dakadengji` VALUES ('91', '2024-03-06 17:49:21', '20001', '张三', '36', '请假', '2024-03-06 17:49:21', '有事', '人事部');
INSERT INTO `dakadengji` VALUES ('92', '2024-03-06 17:49:21', '20002', '王宝泉', '37', '签到', '2024-03-06 17:49:21', '有事', '运营部');
INSERT INTO `dakadengji` VALUES ('93', '2024-03-06 17:49:21', '20003', '李华祥', '37', '签到', '2024-03-06 17:49:21', '', '财务部');
INSERT INTO `dakadengji` VALUES ('94', '2024-03-06 17:49:21', '20004', '张猛', '37', '请假', '2024-03-06 17:49:21', '有事', '销售部');
INSERT INTO `dakadengji` VALUES ('95', '2024-03-06 17:49:21', '20005', '张萌', '38', '请假', '2024-03-06 17:49:21', '生病', '技术部');
INSERT INTO `dakadengji` VALUES ('96', '2024-03-06 17:49:21', '20006', '刘泽涛', '36', '请假', '2024-03-06 17:49:21', '无', '后勤部');
INSERT INTO `dakadengji` VALUES ('97', '2024-03-06 17:49:21', '20007', '李华', '36', '请假', '2024-03-06 17:49:21', '无', '品控部');
INSERT INTO `dakadengji` VALUES ('98', '2024-03-06 17:49:21', '20008', '李德馨', '37', '请假', '2024-03-06 17:49:21', '无', '客服部');
INSERT INTO `dakadengji` VALUES ('103', '2024-04-21 10:38:19', '20010', '龚尧莞', '36', '签到', '2024-04-21 10:38:04', '', '人事部');
INSERT INTO `dakadengji` VALUES ('104', '2024-06-03 17:55:12', '20001', '张三', '36', '签到', '2024-06-03 17:55:03', '', '人事部');

-- ----------------------------
-- Table structure for gongzixinxi
-- ----------------------------
DROP TABLE IF EXISTS `gongzixinxi`;
CREATE TABLE `gongzixinxi` (
  `id` int(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `yuangonggonghao` varchar(20) NOT NULL COMMENT '员工工号',
  `yuangongxingming` varchar(20) NOT NULL COMMENT '姓名',
  `jibengongzi` double(20,0) DEFAULT NULL COMMENT '基本工资',
  `canbu` double(20,0) DEFAULT NULL COMMENT '餐补',
  `jiaotongbutie` double(20,0) DEFAULT NULL COMMENT '交通补贴',
  `wuxianyijin` double(20,0) DEFAULT NULL COMMENT '五险一金',
  `chidao` double(20,0) DEFAULT NULL COMMENT '迟到',
  `zaotui` double(20,0) DEFAULT NULL COMMENT '早退',
  `bingjia` double(20,0) NOT NULL COMMENT '病假',
  `quanqinjiangjin` double(20,0) DEFAULT NULL COMMENT '全勤奖金',
  `gerensuodeshui` double(20,0) NOT NULL COMMENT '个人所得税',
  `shifagongzi` double(20,0) DEFAULT NULL COMMENT '实发工资',
  `dengjishijian` datetime DEFAULT NULL COMMENT '登记时间',
  `bumen` varchar(20) NOT NULL COMMENT '部门',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=148 DEFAULT CHARSET=utf8 COMMENT='工资信息';

-- ----------------------------
-- Records of gongzixinxi
-- ----------------------------
INSERT INTO `gongzixinxi` VALUES ('71', '2024-03-06 17:49:21', '20001', '张三', '3000', '500', '200', '300', '100', '0', '0', '0', '100', '3800', '2024-03-06 17:49:21', '人事部');
INSERT INTO `gongzixinxi` VALUES ('72', '2024-03-06 17:49:21', '20002', '王宝泉', '4000', '500', '300', '300', '100', '0', '0', '0', '200', '4800', '2024-03-06 17:49:21', '运营部');
INSERT INTO `gongzixinxi` VALUES ('73', '2024-03-06 17:49:21', '20003', '李华祥', '3000', '500', '200', '300', '100', '100', '0', '0', '100', '3700', '2024-03-06 17:49:21', '财务部');
INSERT INTO `gongzixinxi` VALUES ('74', '2024-03-06 17:49:21', '20004', '张猛', '5000', '500', '400', '300', '200', '0', '0', '0', '300', '5700', '2024-03-06 17:49:21', '销售部');
INSERT INTO `gongzixinxi` VALUES ('75', '2024-03-06 17:49:21', '20005', '张萌', '4000', '500', '300', '300', '100', '0', '0', '0', '200', '4800', '2024-03-06 17:49:21', '技术部');
INSERT INTO `gongzixinxi` VALUES ('76', '2024-03-06 17:49:21', '20006', '刘泽涛', '3000', '500', '200', '300', '0', '0', '0', '500', '100', '4400', '2024-03-06 17:49:21', '后勤部');
INSERT INTO `gongzixinxi` VALUES ('77', '2024-03-06 17:49:21', '20007', '李华', '6000', '500', '500', '300', '0', '0', '0', '500', '400', '7400', '2024-03-06 17:49:21', '品控部');
INSERT INTO `gongzixinxi` VALUES ('78', '2024-03-06 17:49:21', '20008', '李德馨', '6000', '500', '500', '300', '0', '0', '0', '500', '400', '7400', '2024-03-06 17:49:21', '客服部');
INSERT INTO `gongzixinxi` VALUES ('79', '2024-03-06 17:49:21', '10001', '李明', '7000', '500', '600', '300', '0', '0', '0', '500', '500', '8400', '2024-03-06 17:49:21', '人事部');
INSERT INTO `gongzixinxi` VALUES ('80', '2024-03-06 17:49:21', '10002', '张莉', '7000', '500', '600', '300', '0', '0', '0', '500', '500', '8400', '2024-03-06 17:49:21', '运营部');
INSERT INTO `gongzixinxi` VALUES ('81', '2024-03-06 17:49:21', '10003', '李斯', '7000', '500', '600', '300', '0', '0', '0', '500', '500', '8400', '2024-03-06 17:49:21', '财务部');
INSERT INTO `gongzixinxi` VALUES ('82', '2024-03-06 17:49:21', '10004', '刘康', '7000', '500', '600', '300', '0', '0', '0', '500', '500', '8400', '2024-03-06 17:49:21', '销售部');
INSERT INTO `gongzixinxi` VALUES ('83', '2024-03-06 17:49:21', '10005', '王坤', '7000', '500', '600', '300', '0', '0', '0', '500', '500', '8400', '2024-03-06 17:49:21', '技术部');
INSERT INTO `gongzixinxi` VALUES ('84', '2024-03-06 17:49:21', '10006', '张静怡', '7000', '500', '600', '300', '0', '0', '0', '500', '500', '8400', '2024-03-06 17:49:21', '后勤部');
INSERT INTO `gongzixinxi` VALUES ('85', '2024-03-06 17:49:21', '10007', '林文彦', '7000', '500', '600', '300', '0', '0', '0', '500', '500', '8400', '2024-03-06 17:49:21', '品控部');
INSERT INTO `gongzixinxi` VALUES ('86', '2024-03-06 17:49:21', '10008', '许梦恩', '7000', '500', '600', '300', '0', '0', '0', '500', '500', '8400', '2024-03-06 17:49:21', '客服部');
INSERT INTO `gongzixinxi` VALUES ('87', '2024-04-18 12:03:44', '20009', '龙家锐', '3000', '500', '200', '300', '100', '0', '0', '0', '100', '1298', '2024-03-06 17:49:21', '人事部');
INSERT INTO `gongzixinxi` VALUES ('88', '2024-04-18 12:03:44', '20010', '龚尧莞', '4000', '500', '300', '300', '100', '0', '0', '0', '200', '4800', '2024-03-06 17:49:21', '人事部');
INSERT INTO `gongzixinxi` VALUES ('89', '2024-04-18 12:03:45', '20011', '齐新燕', '3000', '500', '200', '300', '100', '100', '0', '0', '100', '3700', '2024-03-06 17:49:21', '人事部');
INSERT INTO `gongzixinxi` VALUES ('90', '2024-04-18 12:03:45', '20012', '车少飞', '5000', '500', '400', '300', '200', '0', '0', '0', '300', '5700', '2024-03-06 17:49:21', '人事部');
INSERT INTO `gongzixinxi` VALUES ('91', '2024-04-18 12:03:46', '20013', '龙家铸', '4000', '500', '300', '300', '100', '0', '0', '0', '200', '4800', '2024-03-06 17:49:21', '人事部');
INSERT INTO `gongzixinxi` VALUES ('92', '2024-04-18 12:03:46', '20014', '赖鸿华', '4000', '500', '200', '300', '0', '0', '0', '500', '100', '5400', '2024-03-06 17:49:21', '人事部');
INSERT INTO `gongzixinxi` VALUES ('93', '2024-04-18 12:03:46', '20015', '龙宣霖', '6000', '500', '500', '300', '0', '0', '0', '500', '400', '7400', '2024-03-06 17:49:21', '人事部');
INSERT INTO `gongzixinxi` VALUES ('94', '2024-04-18 12:03:47', '20016', '齐晓巍', '6000', '500', '500', '300', '0', '0', '0', '500', '400', '7400', '2024-03-06 17:49:21', '运营部');
INSERT INTO `gongzixinxi` VALUES ('95', '2024-04-18 12:03:47', '20017', '连俊勤', '4000', '500', '200', '300', '100', '0', '0', '0', '100', '4800', '2024-03-06 17:49:21', '运营部');
INSERT INTO `gongzixinxi` VALUES ('96', '2024-04-18 12:03:47', '20018', '齐明星', '4000', '500', '300', '300', '100', '0', '0', '0', '200', '2400', '2024-03-06 17:49:21', '运营部');
INSERT INTO `gongzixinxi` VALUES ('97', '2024-04-18 12:03:48', '20019', '黄相杰', '3000', '500', '200', '300', '100', '100', '0', '0', '100', '3700', '2024-03-06 17:49:21', '运营部');
INSERT INTO `gongzixinxi` VALUES ('98', '2024-04-18 12:03:48', '20020', '龚小虎', '5000', '500', '400', '300', '200', '0', '0', '0', '300', '5700', '2024-03-06 17:49:21', '运营部');
INSERT INTO `gongzixinxi` VALUES ('99', '2024-04-18 12:03:48', '20021', '连传杰', '4000', '500', '300', '300', '100', '0', '0', '0', '200', '4800', '2024-03-06 17:49:21', '运营部');
INSERT INTO `gongzixinxi` VALUES ('100', '2024-04-18 12:03:49', '20022', '龙川凤', '3000', '500', '200', '300', '100', '0', '0', '0', '100', '3800', '2024-03-06 17:49:21', '财务部');
INSERT INTO `gongzixinxi` VALUES ('101', '2024-04-18 12:03:49', '20023', '黄益泉', '4000', '500', '300', '300', '100', '0', '0', '0', '200', '2400', '2024-03-06 17:49:21', '财务部');
INSERT INTO `gongzixinxi` VALUES ('102', '2024-04-18 12:03:49', '20024', '黄益波', '3000', '500', '200', '300', '100', '100', '0', '0', '100', '3700', '2024-03-06 17:49:21', '财务部');
INSERT INTO `gongzixinxi` VALUES ('103', '2024-04-18 12:03:49', '20025', '米培燕', '5000', '500', '400', '300', '200', '0', '0', '0', '300', '5700', '2024-03-06 17:49:21', '销售部');
INSERT INTO `gongzixinxi` VALUES ('104', '2024-04-18 12:03:50', '20026', '连保健', '4000', '500', '300', '300', '100', '0', '0', '0', '200', '4800', '2024-03-06 17:49:21', '销售部');
INSERT INTO `gongzixinxi` VALUES ('105', '2024-04-18 12:03:50', '20027', '齐旺梅', '3000', '500', '200', '300', '100', '0', '0', '0', '100', '3800', '2024-03-06 17:49:21', '销售部');
INSERT INTO `gongzixinxi` VALUES ('106', '2024-04-18 12:03:51', '20028', '章小艾', '3000', '500', '200', '300', '100', '0', '0', '0', '100', '3800', '2024-03-06 17:49:21', '销售部');
INSERT INTO `gongzixinxi` VALUES ('107', '2024-04-18 12:03:51', '20029', '刘晨', '3000', '500', '200', '300', '100', '0', '0', '0', '100', '3800', '2024-03-06 17:49:21', '销售部');
INSERT INTO `gongzixinxi` VALUES ('108', '2024-04-18 12:03:51', '20030', '李德刚', '3000', '500', '200', '300', '100', '0', '0', '0', '100', '3800', '2024-03-06 17:49:21', '销售部');
INSERT INTO `gongzixinxi` VALUES ('109', '2024-04-18 12:03:52', '20031', '王小敏', '3000', '500', '200', '300', '100', '0', '0', '0', '100', '3800', '2024-03-06 17:49:21', '销售部');
INSERT INTO `gongzixinxi` VALUES ('110', '2024-04-18 12:03:52', '20032', '黄小琥', '3000', '500', '200', '300', '100', '0', '0', '0', '100', '3800', '2024-03-06 17:49:21', '销售部');
INSERT INTO `gongzixinxi` VALUES ('111', '2024-04-18 12:03:52', '20033', '张六红', '3000', '500', '200', '300', '100', '0', '0', '0', '100', '3800', '2024-03-06 17:49:21', '销售部');
INSERT INTO `gongzixinxi` VALUES ('112', '2024-04-18 12:03:53', '20034', '黄文望', '6000', '500', '500', '300', '0', '0', '0', '500', '400', '7400', '2024-03-06 17:49:21', '技术部');
INSERT INTO `gongzixinxi` VALUES ('113', '2024-04-18 12:03:53', '20035', '陆展博', '3000', '500', '200', '300', '100', '0', '0', '0', '100', '3800', '2024-03-06 17:49:21', '技术部');
INSERT INTO `gongzixinxi` VALUES ('114', '2024-04-18 12:03:53', '20036', '刘凯', '4000', '500', '300', '300', '100', '0', '0', '0', '200', '4800', '2024-03-06 17:49:21', '技术部');
INSERT INTO `gongzixinxi` VALUES ('115', '2024-04-18 12:03:54', '20037', '李杰', '3000', '500', '200', '300', '100', '100', '0', '0', '100', '3700', '2024-03-06 17:49:21', '技术部');
INSERT INTO `gongzixinxi` VALUES ('116', '2024-04-18 12:03:54', '20038', '张夏', '5000', '500', '400', '300', '200', '0', '0', '0', '300', '5700', '2024-03-06 17:49:21', '技术部');
INSERT INTO `gongzixinxi` VALUES ('117', '2024-04-18 12:03:54', '20039', '张梦', '3000', '500', '200', '300', '100', '100', '0', '0', '100', '3700', '2024-03-06 17:49:21', '技术部');
INSERT INTO `gongzixinxi` VALUES ('118', '2024-04-18 12:03:55', '20040', '吴若', '6000', '500', '500', '300', '0', '0', '0', '500', '400', '7400', '2024-03-06 17:49:21', '后勤部');
INSERT INTO `gongzixinxi` VALUES ('119', '2024-04-18 12:03:55', '20041', '吴雨霏', '3000', '500', '200', '300', '100', '0', '0', '0', '100', '3800', '2024-03-06 17:49:21', '后勤部');
INSERT INTO `gongzixinxi` VALUES ('120', '2024-04-18 12:03:55', '20042', '张山', '4000', '500', '300', '300', '100', '0', '0', '0', '200', '4800', '2024-03-06 17:49:21', '后勤部');
INSERT INTO `gongzixinxi` VALUES ('121', '2024-04-18 12:03:56', '20043', '张东八', '3000', '500', '200', '300', '100', '100', '0', '0', '100', '3700', '2024-03-06 17:49:21', '后勤部');
INSERT INTO `gongzixinxi` VALUES ('122', '2024-04-18 12:03:57', '20044', '陈春', '5000', '500', '400', '300', '200', '0', '0', '0', '300', '5700', '2024-03-06 17:49:21', '后勤部');
INSERT INTO `gongzixinxi` VALUES ('123', '2024-04-18 12:04:17', '20045', '陈飞翔', '3000', '500', '200', '300', '100', '100', '0', '0', '100', '3700', '2024-03-06 17:49:21', '后勤部');
INSERT INTO `gongzixinxi` VALUES ('124', '2024-04-18 12:04:33', '20046', '王大诺', '3000', '500', '200', '300', '100', '100', '0', '0', '100', '3700', '2024-03-06 17:49:21', '后勤部');
INSERT INTO `gongzixinxi` VALUES ('125', '2024-04-18 12:04:33', '20047', '王小菜', '3000', '500', '200', '300', '100', '100', '0', '0', '100', '3700', '2024-03-06 17:49:21', '后勤部');
INSERT INTO `gongzixinxi` VALUES ('126', '2024-04-18 12:04:34', '20048', '张佳佳', '6000', '500', '500', '300', '0', '0', '0', '500', '400', '7400', '2024-03-06 17:49:21', '品控部');
INSERT INTO `gongzixinxi` VALUES ('127', '2024-04-18 12:04:34', '20049', '张佳暖', '3000', '500', '200', '300', '100', '0', '0', '0', '100', '3800', '2024-03-06 17:49:21', '品控部');
INSERT INTO `gongzixinxi` VALUES ('128', '2024-04-18 12:04:34', '20050', '叶静漪', '4000', '500', '300', '300', '100', '0', '0', '0', '200', '4800', '2024-03-06 17:49:21', '品控部');
INSERT INTO `gongzixinxi` VALUES ('129', '2024-04-18 12:04:35', '20052', '陈俊铭', '3000', '500', '200', '300', '100', '100', '0', '0', '100', '3700', '2024-03-06 17:49:21', '品控部');
INSERT INTO `gongzixinxi` VALUES ('130', '2024-04-18 12:04:35', '20053', '胡宇文', '5000', '500', '400', '300', '200', '0', '0', '0', '300', '5700', '2024-03-06 17:49:21', '品控部');
INSERT INTO `gongzixinxi` VALUES ('131', '2024-04-18 12:04:47', '20054', '刘培', '6000', '500', '500', '300', '0', '0', '0', '500', '400', '7400', '2024-03-06 17:49:21', '客服部');
INSERT INTO `gongzixinxi` VALUES ('132', '2024-04-18 12:04:51', '20055', '李翰林', '3000', '500', '200', '300', '100', '0', '0', '0', '100', '3800', '2024-03-06 17:49:21', '客服部');
INSERT INTO `gongzixinxi` VALUES ('133', '2024-04-18 12:04:52', '20056', '杨蒙', '4000', '500', '300', '300', '100', '0', '0', '0', '200', '4800', '2024-03-06 17:49:21', '客服部');
INSERT INTO `gongzixinxi` VALUES ('134', '2024-04-18 12:04:52', '20057', '吕士奇', '3000', '500', '200', '300', '100', '100', '0', '0', '100', '3700', '2024-03-06 17:49:21', '客服部');
INSERT INTO `gongzixinxi` VALUES ('144', '2024-04-20 15:06:57', '20011', '齐新燕', '4000', '0', '0', '0', '0', '0', '0', '0', '0', '4000', '2024-04-20 15:06:34', '人事部');
INSERT INTO `gongzixinxi` VALUES ('146', '2024-04-20 21:39:57', '20017', '连俊勤', '3000', '0', '0', '0', '0', '0', '0', '0', '0', '3000', '2024-04-20 21:39:51', '运营部');
INSERT INTO `gongzixinxi` VALUES ('147', '2024-06-03 17:09:43', '20010', '龚尧莞', '3000', '0', '0', '0', '0', '0', '0', '0', '0', '3000', '2024-06-03 17:09:32', '人事部');

-- ----------------------------
-- Table structure for jiangchengxinxi
-- ----------------------------
DROP TABLE IF EXISTS `jiangchengxinxi`;
CREATE TABLE `jiangchengxinxi` (
  `id` int(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `yuangonggonghao` varchar(20) NOT NULL COMMENT '员工工号',
  `yuangongxingming` varchar(20) NOT NULL COMMENT '员工姓名',
  `bumen` varchar(20) NOT NULL COMMENT '部门',
  `jiangchengleixing` varchar(10) NOT NULL COMMENT '奖惩类型',
  `fabushijian` datetime DEFAULT NULL COMMENT '发布时间',
  `jiangchengneirong` longtext COMMENT '奖惩内容',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=110 DEFAULT CHARSET=utf8 COMMENT='奖惩信息';

-- ----------------------------
-- Records of jiangchengxinxi
-- ----------------------------
INSERT INTO `jiangchengxinxi` VALUES ('101', '2024-03-06 17:49:21', '20001', '张三', '人事部', '奖励', '2024-03-06 17:49:21', '奖惩内容1');
INSERT INTO `jiangchengxinxi` VALUES ('102', '2024-03-06 17:49:21', '20002', '王宝泉', '运营部', '奖励', '2024-03-06 17:49:21', '奖惩内容2');
INSERT INTO `jiangchengxinxi` VALUES ('103', '2024-03-06 17:49:21', '20003', '李华祥', '财务部', '奖励', '2024-03-06 17:49:21', '奖惩内容3');
INSERT INTO `jiangchengxinxi` VALUES ('104', '2024-03-06 17:49:21', '20004', '张猛', '销售部', '奖励', '2024-03-06 17:49:21', '奖惩内容4');
INSERT INTO `jiangchengxinxi` VALUES ('105', '2024-03-06 17:49:21', '20005', '张萌', '技术部', '惩罚', '2024-03-06 17:49:21', '<p>奖惩内容5</p>');
INSERT INTO `jiangchengxinxi` VALUES ('106', '2024-03-06 17:49:21', '20006', '刘泽涛', '后勤部', '奖励', '2024-03-06 17:49:21', '奖惩内容6');
INSERT INTO `jiangchengxinxi` VALUES ('107', '2024-03-06 17:49:21', '20007', '李华', '品控部', '奖励', '2024-03-06 17:49:21', '奖惩内容7');
INSERT INTO `jiangchengxinxi` VALUES ('108', '2024-03-06 17:49:21', '20008', '李德馨', '客服部', '惩罚', '2024-03-06 17:49:21', '<p>奖惩内容8</p>');
INSERT INTO `jiangchengxinxi` VALUES ('109', '2024-04-21 10:37:19', '20010', '龚尧莞', '人事部', '奖励', '2024-04-21 10:37:11', '');

-- ----------------------------
-- Table structure for kaoqinxinxi
-- ----------------------------
DROP TABLE IF EXISTS `kaoqinxinxi`;
CREATE TABLE `kaoqinxinxi` (
  `id` int(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `yuangonggonghao` varchar(20) NOT NULL COMMENT '员工工号',
  `yuangongxingming` varchar(20) NOT NULL COMMENT '员工姓名',
  `bumen` varchar(20) NOT NULL COMMENT '部门',
  `chuqinshijian` varchar(20) DEFAULT NULL COMMENT '出勤时间',
  `qingjiatianshu` varchar(20) DEFAULT NULL COMMENT '请假天数',
  `pingshijiaban` varchar(20) DEFAULT NULL COMMENT '平时加班',
  `zhoumojiaban` varchar(20) DEFAULT NULL COMMENT '周末加班',
  `jiejiarijiaban` varchar(20) DEFAULT NULL COMMENT '节假日加班',
  `chidaocishu` varchar(20) DEFAULT NULL COMMENT '迟到次数',
  `zaotuicishu` varchar(20) DEFAULT NULL COMMENT '早退次数',
  `queqintianshu` varchar(20) DEFAULT NULL COMMENT '缺勤天数',
  `chuchatianshu` varchar(20) DEFAULT NULL COMMENT '出差天数',
  `dengjishijian` datetime DEFAULT NULL COMMENT '登记时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=115 DEFAULT CHARSET=utf8 COMMENT='考勤信息';

-- ----------------------------
-- Records of kaoqinxinxi
-- ----------------------------
INSERT INTO `kaoqinxinxi` VALUES ('51', '2024-03-06 17:49:21', '20001', '张三', '人事部', '29', '1', '2', '0', '0', '1', '0', '0', '0', '2024-03-06 17:49:21');
INSERT INTO `kaoqinxinxi` VALUES ('52', '2024-03-06 17:49:21', '20002', '王宝泉', '运营部', '30', '0', '1', '0', '0', '1', '1', '0', '2', '2024-03-06 17:49:21');
INSERT INTO `kaoqinxinxi` VALUES ('53', '2024-03-06 17:49:21', '20003', '李华祥', '财务部', '27', '3', '0', '1', '0', '0', '0', '0', '2', '2024-03-06 17:49:21');
INSERT INTO `kaoqinxinxi` VALUES ('54', '2024-03-06 17:49:21', '20004', '张猛', '销售部', '30', '0', '0', '0', '0', '0', '0', '0', '0', '2024-03-06 17:49:21');
INSERT INTO `kaoqinxinxi` VALUES ('55', '2024-03-06 17:49:21', '20005', '张萌', '技术部', '30', '0', '0', '0', '0', '0', '0', '0', '3', '2024-03-06 17:49:21');
INSERT INTO `kaoqinxinxi` VALUES ('56', '2024-03-06 17:49:21', '20006', '刘泽涛', '后勤部', '30', '0', '2', '0', '0', '0', '0', '0', '0', '2024-03-06 17:49:21');
INSERT INTO `kaoqinxinxi` VALUES ('57', '2024-03-06 17:49:21', '20007', '李华', '品控部', '30', '0', '0', '0', '0', '0', '1', '0', '7', '2024-03-06 17:49:21');
INSERT INTO `kaoqinxinxi` VALUES ('58', '2024-03-06 17:49:21', '20008', '李德馨', '客服部', '28', '2', '1', '0', '0', '0', '0', '0', '0', '2024-03-06 17:49:21');
INSERT INTO `kaoqinxinxi` VALUES ('59', '2024-04-18 12:16:56', '10001', '李明', '人事部', '29', '1', '2', '0', '0', '1', '0', '0', '0', '2024-03-06 17:49:21');
INSERT INTO `kaoqinxinxi` VALUES ('60', '2024-04-18 12:16:57', '10002', '张莉', '运营部', '30', '0', '1', '0', '0', '1', '1', '0', '2', '2024-03-06 17:49:21');
INSERT INTO `kaoqinxinxi` VALUES ('61', '2024-04-18 12:16:57', '10003', '李斯', '财务部', '27', '3', '0', '1', '0', '0', '0', '0', '2', '2024-03-06 17:49:21');
INSERT INTO `kaoqinxinxi` VALUES ('62', '2024-04-18 12:16:57', '10004', '刘康', '销售部', '30', '0', '0', '0', '0', '0', '0', '0', '0', '2024-03-06 17:49:21');
INSERT INTO `kaoqinxinxi` VALUES ('63', '2024-04-18 12:16:58', '10005', '王坤', '技术部', '30', '0', '0', '0', '0', '0', '0', '0', '3', '2024-03-06 17:49:21');
INSERT INTO `kaoqinxinxi` VALUES ('64', '2024-04-18 12:16:58', '10006', '张静怡', '后勤部', '30', '0', '2', '0', '0', '0', '0', '0', '0', '2024-03-06 17:49:21');
INSERT INTO `kaoqinxinxi` VALUES ('65', '2024-04-18 12:16:58', '10007', '林文彦', '品控部', '30', '0', '0', '0', '0', '0', '1', '0', '7', '2024-03-06 17:49:21');
INSERT INTO `kaoqinxinxi` VALUES ('66', '2024-04-18 12:16:59', '10008', '许梦恩', '客服部', '28', '2', '1', '0', '0', '0', '0', '0', '0', '2024-03-06 17:49:21');
INSERT INTO `kaoqinxinxi` VALUES ('67', '2024-04-18 12:16:59', '20009', '龙家锐', '人事部', '29', '1', '2', '0', '0', '1', '0', '0', '0', '2024-03-06 17:49:21');
INSERT INTO `kaoqinxinxi` VALUES ('68', '2024-04-18 12:16:59', '20010', '龚尧莞', '人事部', '30', '0', '1', '0', '0', '1', '1', '0', '2', '2024-03-06 17:49:21');
INSERT INTO `kaoqinxinxi` VALUES ('69', '2024-04-18 12:17:00', '20011', '齐新燕', '人事部', '27', '3', '0', '1', '0', '0', '0', '0', '2', '2024-03-06 17:49:21');
INSERT INTO `kaoqinxinxi` VALUES ('70', '2024-04-18 12:17:00', '20012', '车少飞', '人事部', '30', '0', '0', '0', '0', '0', '0', '0', '0', '2024-03-06 17:49:21');
INSERT INTO `kaoqinxinxi` VALUES ('71', '2024-04-18 12:17:00', '20013', '龙家铸', '人事部', '30', '0', '0', '0', '0', '0', '0', '0', '3', '2024-03-06 17:49:21');
INSERT INTO `kaoqinxinxi` VALUES ('72', '2024-04-18 12:17:00', '20014', '赖鸿华', '人事部', '30', '0', '2', '0', '0', '0', '0', '0', '0', '2024-03-06 17:49:21');
INSERT INTO `kaoqinxinxi` VALUES ('73', '2024-04-18 12:17:01', '20015', '龙宣霖', '人事部', '30', '0', '0', '0', '0', '0', '1', '0', '7', '2024-03-06 17:49:21');
INSERT INTO `kaoqinxinxi` VALUES ('74', '2024-04-18 12:17:01', '20016', '齐晓巍', '运营部', '28', '2', '1', '0', '0', '0', '0', '0', '0', '2024-03-06 17:49:21');
INSERT INTO `kaoqinxinxi` VALUES ('75', '2024-04-18 12:17:01', '20017', '连俊勤', '运营部', '29', '1', '2', '0', '0', '1', '0', '0', '0', '2024-03-06 17:49:21');
INSERT INTO `kaoqinxinxi` VALUES ('76', '2024-04-18 12:17:01', '20018', '齐明星', '运营部', '30', '0', '1', '0', '0', '1', '1', '0', '2', '2024-03-06 17:49:21');
INSERT INTO `kaoqinxinxi` VALUES ('77', '2024-04-18 12:17:01', '20019', '黄相杰', '运营部', '27', '3', '0', '1', '0', '0', '0', '0', '2', '2024-03-06 17:49:21');
INSERT INTO `kaoqinxinxi` VALUES ('78', '2024-04-18 12:17:02', '20020', '龚小虎', '运营部', '30', '0', '0', '0', '0', '0', '0', '0', '0', '2024-03-06 17:49:21');
INSERT INTO `kaoqinxinxi` VALUES ('79', '2024-04-18 12:17:02', '20021', '连传杰', '运营部', '30', '0', '0', '0', '0', '0', '0', '0', '3', '2024-03-06 17:49:21');
INSERT INTO `kaoqinxinxi` VALUES ('80', '2024-04-18 12:17:02', '20022', '龙川凤', '财务部', '30', '0', '2', '0', '0', '0', '0', '0', '0', '2024-03-06 17:49:21');
INSERT INTO `kaoqinxinxi` VALUES ('81', '2024-04-18 12:17:03', '20023', '黄益泉', '财务部', '30', '0', '0', '0', '0', '0', '1', '0', '7', '2024-03-06 17:49:21');
INSERT INTO `kaoqinxinxi` VALUES ('82', '2024-04-18 12:17:03', '20024', '黄益波', '财务部', '28', '2', '1', '0', '0', '0', '0', '0', '0', '2024-03-06 17:49:21');
INSERT INTO `kaoqinxinxi` VALUES ('83', '2024-04-18 12:17:03', '20025', '米培燕', '销售部', '29', '1', '2', '0', '0', '1', '0', '0', '0', '2024-03-06 17:49:21');
INSERT INTO `kaoqinxinxi` VALUES ('84', '2024-04-18 12:17:03', '20026', '连保健', '销售部', '30', '0', '1', '0', '0', '1', '1', '0', '2', '2024-03-06 17:49:21');
INSERT INTO `kaoqinxinxi` VALUES ('85', '2024-04-18 12:17:04', '20027', '齐旺梅', '销售部', '27', '3', '0', '1', '0', '0', '0', '0', '2', '2024-03-06 17:49:21');
INSERT INTO `kaoqinxinxi` VALUES ('86', '2024-04-18 12:17:04', '20028', '章小艾', '销售部', '30', '0', '0', '0', '0', '0', '0', '0', '0', '2024-03-06 17:49:21');
INSERT INTO `kaoqinxinxi` VALUES ('87', '2024-04-18 12:17:04', '20029', '刘晨', '销售部', '30', '0', '0', '0', '0', '0', '0', '0', '3', '2024-03-06 17:49:21');
INSERT INTO `kaoqinxinxi` VALUES ('88', '2024-04-18 12:17:04', '20030', '李德刚', '销售部', '30', '0', '2', '0', '0', '0', '0', '0', '0', '2024-03-06 17:49:21');
INSERT INTO `kaoqinxinxi` VALUES ('89', '2024-04-18 12:17:05', '20031', '王小敏', '销售部', '30', '0', '0', '0', '0', '0', '1', '0', '7', '2024-03-06 17:49:21');
INSERT INTO `kaoqinxinxi` VALUES ('90', '2024-04-18 12:17:05', '20032', '黄小琥', '销售部', '28', '2', '1', '0', '0', '0', '0', '0', '0', '2024-03-06 17:49:21');
INSERT INTO `kaoqinxinxi` VALUES ('91', '2024-04-18 12:17:05', '20033', '张六红', '销售部', '29', '1', '2', '0', '0', '1', '0', '0', '0', '2024-03-06 17:49:21');
INSERT INTO `kaoqinxinxi` VALUES ('92', '2024-04-18 12:17:05', '20034', '黄文望', '技术部', '30', '0', '1', '0', '0', '1', '1', '0', '2', '2024-03-06 17:49:21');
INSERT INTO `kaoqinxinxi` VALUES ('93', '2024-04-18 12:17:05', '20035', '陆展博', '技术部', '27', '3', '0', '1', '0', '0', '0', '0', '2', '2024-03-06 17:49:21');
INSERT INTO `kaoqinxinxi` VALUES ('94', '2024-04-18 12:17:06', '20036', '刘凯', '技术部', '30', '0', '0', '0', '0', '0', '0', '0', '0', '2024-03-06 17:49:21');
INSERT INTO `kaoqinxinxi` VALUES ('95', '2024-04-18 12:17:06', '20037', '李杰', '技术部', '30', '0', '0', '0', '0', '0', '0', '0', '3', '2024-03-06 17:49:21');
INSERT INTO `kaoqinxinxi` VALUES ('96', '2024-04-18 12:17:06', '20038', '张夏', '技术部', '30', '0', '2', '0', '0', '0', '0', '0', '0', '2024-03-06 17:49:21');
INSERT INTO `kaoqinxinxi` VALUES ('97', '2024-04-18 12:17:06', '20039', '张梦', '技术部', '30', '0', '0', '0', '0', '0', '1', '0', '7', '2024-03-06 17:49:21');
INSERT INTO `kaoqinxinxi` VALUES ('98', '2024-04-18 12:17:07', '20040', '吴若', '后勤部', '28', '2', '1', '0', '0', '0', '0', '0', '0', '2024-03-06 17:49:21');
INSERT INTO `kaoqinxinxi` VALUES ('99', '2024-04-18 12:17:07', '20041', '吴雨霏', '后勤部', '29', '1', '2', '0', '0', '1', '0', '0', '0', '2024-03-06 17:49:21');
INSERT INTO `kaoqinxinxi` VALUES ('100', '2024-04-18 12:17:07', '20042', '张山', '后勤部', '30', '0', '1', '0', '0', '1', '1', '0', '2', '2024-03-06 17:49:21');
INSERT INTO `kaoqinxinxi` VALUES ('101', '2024-04-18 12:17:07', '20043', '张东八', '后勤部', '27', '3', '0', '1', '0', '0', '0', '0', '2', '2024-03-06 17:49:21');
INSERT INTO `kaoqinxinxi` VALUES ('102', '2024-04-18 12:17:07', '20044', '陈春', '后勤部', '30', '0', '0', '0', '0', '0', '0', '0', '0', '2024-03-06 17:49:21');
INSERT INTO `kaoqinxinxi` VALUES ('103', '2024-04-18 12:17:08', '20045', '陈飞翔', '后勤部', '30', '0', '0', '0', '0', '0', '0', '0', '3', '2024-03-06 17:49:21');
INSERT INTO `kaoqinxinxi` VALUES ('104', '2024-04-18 12:17:08', '20046', '王大诺', '后勤部', '30', '0', '2', '0', '0', '0', '0', '0', '0', '2024-03-06 17:49:21');
INSERT INTO `kaoqinxinxi` VALUES ('105', '2024-04-18 12:17:08', '20047', '王小菜', '后勤部', '30', '0', '0', '0', '0', '0', '1', '0', '7', '2024-03-06 17:49:21');
INSERT INTO `kaoqinxinxi` VALUES ('106', '2024-04-18 12:17:08', '20048', '张佳佳', '品控部', '28', '2', '1', '0', '0', '0', '0', '0', '0', '2024-03-06 17:49:21');
INSERT INTO `kaoqinxinxi` VALUES ('107', '2024-04-18 12:17:09', '20049', '张佳暖', '品控部', '29', '1', '2', '0', '0', '1', '0', '0', '0', '2024-03-06 17:49:21');
INSERT INTO `kaoqinxinxi` VALUES ('108', '2024-04-18 12:17:09', '20050', '叶静漪', '品控部', '30', '0', '1', '0', '0', '1', '1', '0', '2', '2024-03-06 17:49:21');
INSERT INTO `kaoqinxinxi` VALUES ('109', '2024-04-18 12:17:09', '20052', '陈俊铭', '品控部', '27', '3', '0', '1', '0', '0', '0', '0', '2', '2024-03-06 17:49:21');
INSERT INTO `kaoqinxinxi` VALUES ('110', '2024-04-18 12:17:09', '20053', '胡宇文', '品控部', '30', '0', '0', '0', '0', '0', '0', '0', '0', '2024-03-06 17:49:21');
INSERT INTO `kaoqinxinxi` VALUES ('111', '2024-04-18 12:17:13', '20054', '刘培', '客服部', '30', '0', '0', '0', '0', '0', '0', '0', '3', '2024-03-06 17:49:21');
INSERT INTO `kaoqinxinxi` VALUES ('112', '2024-04-18 12:17:13', '20055', '李翰林', '客服部', '30', '0', '2', '0', '0', '0', '0', '0', '0', '2024-03-06 17:49:21');
INSERT INTO `kaoqinxinxi` VALUES ('113', '2024-04-18 12:17:13', '20056', '杨蒙', '客服部', '30', '0', '0', '0', '0', '0', '1', '0', '7', '2024-03-06 17:49:21');
INSERT INTO `kaoqinxinxi` VALUES ('114', '2024-04-18 12:17:13', '20057', '吕士奇', '客服部', '28', '2', '1', '0', '0', '0', '0', '0', '0', '2024-03-06 17:49:21');

-- ----------------------------
-- Table structure for puguan
-- ----------------------------
DROP TABLE IF EXISTS `puguan`;
CREATE TABLE `puguan` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `zhanghao` varchar(200) DEFAULT NULL COMMENT '账号',
  `xingming` varchar(200) DEFAULT NULL COMMENT '姓名',
  `mima` varchar(200) DEFAULT NULL COMMENT '密码',
  `dianhua` varchar(200) DEFAULT NULL COMMENT '电话',
  `touxiang` longtext COMMENT '头像',
  PRIMARY KEY (`id`),
  UNIQUE KEY `zhanghao` (`zhanghao`)
) ENGINE=InnoDB AUTO_INCREMENT=1713624346533 DEFAULT CHARSET=utf8 COMMENT='普管';

-- ----------------------------
-- Records of puguan
-- ----------------------------
INSERT INTO `puguan` VALUES ('11', '2024-03-06 17:49:21', '10001', '李明', '123456', '13823888881', 'upload/puguan_touxiang1.jpg');
INSERT INTO `puguan` VALUES ('12', '2024-03-06 17:49:21', '10002', '张莉', '123456', '13823888882', 'upload/puguan_touxiang2.jpg');
INSERT INTO `puguan` VALUES ('13', '2024-03-06 17:49:21', '10003', '李斯', '123456', '13823888883', 'upload/puguan_touxiang3.jpg');
INSERT INTO `puguan` VALUES ('14', '2024-03-06 17:49:21', '10004', '刘康', '123456', '13823888884', 'upload/puguan_touxiang4.jpg');
INSERT INTO `puguan` VALUES ('15', '2024-03-06 17:49:21', '10005', '王坤', '123456', '13823888885', 'upload/puguan_touxiang5.jpg');
INSERT INTO `puguan` VALUES ('16', '2024-04-16 15:36:00', '10006', '张静怡', '123456', '13823888886', 'upload/puguan_touxiang6.jpg');
INSERT INTO `puguan` VALUES ('17', '2024-04-16 15:36:09', '10007', '林文彦', '123456', '13823888887', 'upload/puguan_touxiang7.jpg');
INSERT INTO `puguan` VALUES ('18', '2024-04-16 15:36:14', '10008', '许梦恩', '123456', '13823888888', 'upload/puguan_touxiang8.jpg');
INSERT INTO `puguan` VALUES ('1713624346532', '2024-04-20 22:45:46', '80001', '小明', '123456', '18899998888', '');

-- ----------------------------
-- Table structure for qingjiashenqing
-- ----------------------------
DROP TABLE IF EXISTS `qingjiashenqing`;
CREATE TABLE `qingjiashenqing` (
  `id` int(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `qingjiabianhao` varchar(50) DEFAULT NULL COMMENT '请假编号',
  `qingjialeixing` varchar(20) NOT NULL COMMENT '请假类型',
  `yuangonggonghao` varchar(20) NOT NULL COMMENT '员工工号',
  `yuangongxingming` varchar(20) NOT NULL COMMENT '员工姓名',
  `bumen` varchar(20) NOT NULL COMMENT '部门',
  `qingjiatianshu` int(10) NOT NULL COMMENT '请假天数',
  `kaishishijian` date DEFAULT NULL COMMENT '开始时间',
  `jieshushijian` date DEFAULT NULL COMMENT '结束时间',
  `shenqingshijian` datetime DEFAULT NULL COMMENT '申请时间',
  `qingjialiyou` longtext COMMENT '请假理由',
  `sfsh` varchar(20) NOT NULL DEFAULT '待审核' COMMENT '是否审核',
  `shhf` longtext COMMENT '审核回复',
  PRIMARY KEY (`id`),
  UNIQUE KEY `qingjiabianhao` (`qingjiabianhao`)
) ENGINE=InnoDB AUTO_INCREMENT=96 DEFAULT CHARSET=utf8 COMMENT='请假申请';

-- ----------------------------
-- Records of qingjiashenqing
-- ----------------------------
INSERT INTO `qingjiashenqing` VALUES ('81', '2024-03-06 17:49:21', '1111111111', '年假', '20001', '张三', '人事部', '1', '2024-03-06', '2024-03-06', '2024-03-06 17:49:21', '有事', '是', '');
INSERT INTO `qingjiashenqing` VALUES ('82', '2024-03-06 17:49:21', '2222222222', '年假', '20002', '王宝泉', '运营部', '2', '2024-03-06', '2024-03-06', '2024-03-06 17:49:21', '家里有事', '是', '');
INSERT INTO `qingjiashenqing` VALUES ('83', '2024-03-06 17:49:21', '3333333333', '年假', '20003', '李华祥', '财务部', '3', '2024-03-06', '2024-03-06', '2024-03-06 17:49:21', '有事', '是', '');
INSERT INTO `qingjiashenqing` VALUES ('84', '2024-03-06 17:49:21', '4444444444', '年假', '20004', '张猛', '销售部', '1', '2024-03-06', '2024-03-06', '2024-03-06 17:49:21', '有事', '是', '');
INSERT INTO `qingjiashenqing` VALUES ('85', '2024-03-06 17:49:21', '5555555555', '年假', '20005', '张萌', '技术部', '2', '2024-03-06', '2024-03-06', '2024-03-06 17:49:21', '有事', '是', '');
INSERT INTO `qingjiashenqing` VALUES ('86', '2024-03-06 17:49:21', '6666666666', '年假', '20006', '刘泽涛', '后勤部', '1', '2024-03-06', '2024-03-06', '2024-03-06 17:49:21', '请假理由6', '是', '');
INSERT INTO `qingjiashenqing` VALUES ('87', '2024-03-06 17:49:21', '7777777777', '年假', '20007', '李华', '品控部', '2', '2024-03-06', '2024-03-06', '2024-03-06 17:49:21', '请假理由7', '是', '');
INSERT INTO `qingjiashenqing` VALUES ('88', '2024-03-06 17:49:21', '8888888888', '年假', '20008', '李德馨', '客服部', '1', '2024-03-06', '2024-03-06', '2024-03-06 17:49:21', '请假理由8', '是', '');
INSERT INTO `qingjiashenqing` VALUES ('92', '2024-04-16 17:43:22', '1713260578887', '病假', '20001', '张三', '人事部', '3', '2024-04-16', '2024-04-18', '2024-04-16 17:42:58', '生病', '是', '');
INSERT INTO `qingjiashenqing` VALUES ('94', '2024-04-19 21:47:16', '1713534420688', '年假', '20001', '张三', '人事部', '2', '2024-04-20', '2024-04-22', '2024-04-19 21:47:00', '', '否', '');
INSERT INTO `qingjiashenqing` VALUES ('95', '2024-06-03 17:54:55', '1717408478764', '', '20001', '张三', '人事部', '1', '2024-06-03', '2024-06-04', '2024-06-03 17:54:38', '生病', '是', '');

-- ----------------------------
-- Table structure for renshidiaodong
-- ----------------------------
DROP TABLE IF EXISTS `renshidiaodong`;
CREATE TABLE `renshidiaodong` (
  `id` int(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `yuangonggonghao` varchar(20) NOT NULL COMMENT '员工工号',
  `yuangongxingming` varchar(20) NOT NULL COMMENT '员工姓名',
  `xingbie` varchar(10) DEFAULT NULL COMMENT '性别',
  `bumen` varchar(20) DEFAULT NULL COMMENT '部门',
  `diaodongleixing` varchar(20) DEFAULT NULL COMMENT '调动类型',
  `diaodongbumen` varchar(20) NOT NULL COMMENT '调动部门',
  `diaodongzhiwei` varchar(20) NOT NULL COMMENT '调动职位',
  `diaodongneirong` longtext COMMENT '调动内容',
  `diaodongriqi` datetime DEFAULT NULL COMMENT '调动日期',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=128 DEFAULT CHARSET=utf8 COMMENT='人事调动';

-- ----------------------------
-- Records of renshidiaodong
-- ----------------------------
INSERT INTO `renshidiaodong` VALUES ('111', '2024-03-06 17:49:21', '20001', '张三', '男', '人事部', '晋升', '人事部', '普通员工', '转正', '2024-03-06 17:49:21');
INSERT INTO `renshidiaodong` VALUES ('112', '2024-03-06 17:49:21', '20002', '王宝泉', '男', '运营部', '晋升', '运营部', '组长', '组长', '2024-03-06 17:49:21');
INSERT INTO `renshidiaodong` VALUES ('113', '2024-03-06 17:49:21', '20003', '李华祥', '男', '财务部', '晋升', '财务部', '普通员工', '转正', '2024-03-06 17:49:21');
INSERT INTO `renshidiaodong` VALUES ('114', '2024-03-06 17:49:21', '20004', '张猛', '男', '销售部', '晋升', '销售部', '主任', '主任', '2024-03-06 17:49:21');
INSERT INTO `renshidiaodong` VALUES ('115', '2024-03-06 17:49:21', '20005', '张萌', '女', '技术部', '晋升', '技术部', '组长', '组长', '2024-03-06 17:49:21');
INSERT INTO `renshidiaodong` VALUES ('116', '2024-03-06 17:49:21', '20006', '刘泽涛', '男', '后勤部', '晋升', '后勤部', '普通员工', '转正', '2024-03-06 17:49:21');
INSERT INTO `renshidiaodong` VALUES ('117', '2024-03-06 17:49:21', '20007', '李华', '女', '品控部', '晋升', '品控部', '经理', '经理', '2024-03-06 17:49:21');
INSERT INTO `renshidiaodong` VALUES ('118', '2024-03-06 17:49:21', '20008', '李德馨', '女', '客服部', '晋升', '客服部', '经理', '经理', '2024-03-06 17:49:21');
INSERT INTO `renshidiaodong` VALUES ('119', '2024-04-20 15:09:06', '20011', '齐新燕', '男', '人事部', '调岗', '客服部', '组长', '', '2024-04-20 15:08:35');
INSERT INTO `renshidiaodong` VALUES ('122', '2024-04-20 19:42:43', '10000001', '10000001', '男', '技术部', '调岗', '后勤部', '组长', '', '2024-04-20 19:39:23');
INSERT INTO `renshidiaodong` VALUES ('123', '2024-04-20 21:33:31', '20017', '连俊勤', '男', '运营部', '晋升', '运营部', '组长', '', '2024-04-20 21:32:57');
INSERT INTO `renshidiaodong` VALUES ('124', '2024-04-20 21:39:21', '20017', '连俊勤', '男', '运营部', '降职', '运营部', '普通员工', '', '2024-04-20 21:39:00');
INSERT INTO `renshidiaodong` VALUES ('125', '2024-06-03 17:17:56', '20009', '龙家锐', '男', '人事部', '晋升', '人事部', '组长', '', '2024-06-03 17:17:27');
INSERT INTO `renshidiaodong` VALUES ('126', '2024-06-03 17:19:03', '20009', '龙家锐', '男', '人事部', '降职', '人事部', '普通员工', '', '2024-06-03 17:18:45');
INSERT INTO `renshidiaodong` VALUES ('127', '2024-06-03 17:50:14', '20014', '赖鸿华', '男', '人事部', '晋升', '人事部', '组长', '', '2024-06-03 17:49:52');

-- ----------------------------
-- Table structure for token
-- ----------------------------
DROP TABLE IF EXISTS `token`;
CREATE TABLE `token` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `userid` bigint(20) NOT NULL COMMENT '用户id',
  `username` varchar(100) NOT NULL COMMENT '用户名',
  `tablename` varchar(100) DEFAULT NULL COMMENT '表名',
  `role` varchar(100) DEFAULT NULL COMMENT '角色',
  `token` varchar(200) NOT NULL COMMENT '密码',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '新增时间',
  `expiratedtime` timestamp NULL DEFAULT NULL COMMENT '过期时间',
  `bumen` varchar(200) DEFAULT NULL COMMENT '部门',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=18 DEFAULT CHARSET=utf8 COMMENT='token表';

-- ----------------------------
-- Records of token
-- ----------------------------
INSERT INTO `token` VALUES ('1', '1', 'admin', 'users', '管理员', 'czqhhofc3bif5h3z9nkf8nanf2t20ao3', '2024-03-06 17:50:32', '2024-06-03 18:56:49', '');
INSERT INTO `token` VALUES ('2', '11', '10001', 'puguan', '管理员', '350639bmr1sal24ydeb7igrtkr5fu28g', '2024-03-11 11:52:22', '2024-04-20 22:43:01', '人事部');
INSERT INTO `token` VALUES ('3', '21', '20001', 'yuangong', '员工', 'mgfhkfvrjgvlqh03pyws282nhor0kzto', '2024-03-11 11:53:40', '2024-06-03 18:54:23', '');
INSERT INTO `token` VALUES ('4', '22', '王宝泉', 'yuangong', '员工', 'sa26b2v96r49gv33q1sdt6r8l643m1ns', '2024-03-11 13:38:42', '2024-03-11 14:50:49', null);
INSERT INTO `token` VALUES ('5', '63', '20035', 'yuangong', '员工', '7yhjy3938m5a0k3mdwqydzd9fljacdgk', '2024-04-19 21:11:45', '2024-04-19 22:12:46', '');
INSERT INTO `token` VALUES ('7', '1713541065740', '1003', 'yuangong', '员工', 'tw6vx702y373c1te2wu5et51qm6ywhc8', '2024-04-20 21:26:05', '2024-04-20 22:28:24', '');
INSERT INTO `token` VALUES ('8', '1713541012663', '1002', 'yuangong', '员工', 'v49eqtwf0o0b3y40i62877etjujwhiqf', '2024-04-20 21:30:05', '2024-04-20 22:30:05', '');
INSERT INTO `token` VALUES ('9', '12', '10002', 'puguan', '管理员', 'uv5ncait51w4ucv74o7pr1frvpcbeb3a', '2024-04-20 21:30:59', '2024-04-20 22:30:59', '运营部');
INSERT INTO `token` VALUES ('10', '29', '10001', 'puguan', '管理员', 'wlyothvwa5dugeeu72yfpy8ar8mip6xx', '2024-04-20 22:41:07', '2024-06-03 22:23:32', '人事部');
INSERT INTO `token` VALUES ('11', '1713624346519', '80001', 'puguan', '管理员', 'cystink8j9q7leoxpp1wvocyzt8br9l2', '2024-04-20 22:46:24', '2024-04-20 23:47:13', '物流部');
INSERT INTO `token` VALUES ('12', '38', '20010', 'yuangong', '员工', 'o0f765ucy0dgx6eplv6zxkp5eklulb3d', '2024-04-21 10:37:44', '2024-04-21 11:37:44', '');
INSERT INTO `token` VALUES ('13', '30', '10002', 'puguan', '管理员', 'ck8zb6xu7mpxec35wmldmsqdlywit5r1', '2024-04-21 10:41:44', '2024-04-21 12:56:03', '运营部');
INSERT INTO `token` VALUES ('14', '31', '10003', 'puguan', '管理员', 'acuc7ilhw2i3qv5cpjbtpc8e12hwuwnv', '2024-04-21 10:52:15', '2024-04-21 11:52:15', '财务部');
INSERT INTO `token` VALUES ('15', '32', '10004', 'puguan', '管理员', 'b64uw0k31ftktrkkj1guaacp9cci5a6b', '2024-04-21 10:53:24', '2024-04-21 11:53:24', '销售部');
INSERT INTO `token` VALUES ('16', '37', '20009', 'yuangong', '员工', '0ewsp0ia7uap4sdesfdt0y1qjcvmve59', '2024-06-03 17:24:53', '2024-06-03 18:24:53', '');
INSERT INTO `token` VALUES ('17', '1717408709533', '90001', 'yuangong', '员工', 'q06ebnc58cx2z722gf4frzo8kqytpkc2', '2024-06-03 17:59:00', '2024-06-03 18:59:00', '');

-- ----------------------------
-- Table structure for users
-- ----------------------------
DROP TABLE IF EXISTS `users`;
CREATE TABLE `users` (
  `id` int(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `username` varchar(20) NOT NULL COMMENT '用户名',
  `password` varchar(10) NOT NULL COMMENT '密码',
  `image` varchar(200) DEFAULT NULL COMMENT '头像',
  `role` varchar(20) DEFAULT '管理员' COMMENT '角色',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '新增时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8 COMMENT='用户表';

-- ----------------------------
-- Records of users
-- ----------------------------
INSERT INTO `users` VALUES ('1', 'admin', 'admin', 'upload/image1.jpg', '管理员', '2024-03-06 17:49:21');

-- ----------------------------
-- Table structure for wenjianfenlei
-- ----------------------------
DROP TABLE IF EXISTS `wenjianfenlei`;
CREATE TABLE `wenjianfenlei` (
  `id` int(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `wenjianfenlei` varchar(20) DEFAULT NULL COMMENT '文件分类',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=129 DEFAULT CHARSET=utf8 COMMENT='文件分类';

-- ----------------------------
-- Records of wenjianfenlei
-- ----------------------------
INSERT INTO `wenjianfenlei` VALUES ('121', '2024-03-06 17:49:21', '合同文件');
INSERT INTO `wenjianfenlei` VALUES ('122', '2024-03-06 17:49:21', '行政文件');
INSERT INTO `wenjianfenlei` VALUES ('123', '2024-03-06 17:49:21', '财务文件');
INSERT INTO `wenjianfenlei` VALUES ('124', '2024-03-06 17:49:21', '技术文件');
INSERT INTO `wenjianfenlei` VALUES ('125', '2024-03-06 17:49:21', '归档文件');
INSERT INTO `wenjianfenlei` VALUES ('126', '2024-03-06 17:49:21', '拟定文件');
INSERT INTO `wenjianfenlei` VALUES ('127', '2024-03-06 17:49:21', '审批文件');
INSERT INTO `wenjianfenlei` VALUES ('128', '2024-03-06 17:49:21', '执行文件');

-- ----------------------------
-- Table structure for wenjianxinxi
-- ----------------------------
DROP TABLE IF EXISTS `wenjianxinxi`;
CREATE TABLE `wenjianxinxi` (
  `id` int(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `biaoti` varchar(20) DEFAULT NULL COMMENT '标题',
  `wenjianfenlei` varchar(20) DEFAULT NULL COMMENT '文件分类',
  `shijian` datetime DEFAULT NULL COMMENT '时间',
  `jianjie` longtext COMMENT '简介',
  `fujian` longtext COMMENT '附件',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=142 DEFAULT CHARSET=utf8 COMMENT='文件信息';

-- ----------------------------
-- Records of wenjianxinxi
-- ----------------------------
INSERT INTO `wenjianxinxi` VALUES ('131', '2024-03-06 17:49:21', '合同', '合同文件', '2024-03-06 17:49:21', '合同', 'upload/1709718723915.doc');
INSERT INTO `wenjianxinxi` VALUES ('132', '2024-03-06 17:49:21', '行政', '行政文件', '2024-03-06 17:49:21', '行政', 'upload/1710131473899.txt');
INSERT INTO `wenjianxinxi` VALUES ('133', '2024-03-06 17:49:21', '财务', '财务文件', '2024-03-06 17:49:21', '财务', 'upload/1710132005115.docx');
INSERT INTO `wenjianxinxi` VALUES ('134', '2024-03-06 17:49:21', '技术', '技术文件', '2024-03-06 17:49:21', '技术', 'upload/1710133550963.docx');
INSERT INTO `wenjianxinxi` VALUES ('135', '2024-03-06 17:49:21', '归档', '归档文件', '2024-03-06 17:49:21', '归档', '');
INSERT INTO `wenjianxinxi` VALUES ('136', '2024-03-06 17:49:21', '拟定', '拟定文件', '2024-03-06 17:49:21', '拟定', '');
INSERT INTO `wenjianxinxi` VALUES ('137', '2024-03-06 17:49:21', '审批', '审批文件', '2024-03-06 17:49:21', '审批', '');
INSERT INTO `wenjianxinxi` VALUES ('138', '2024-03-06 17:49:21', '执行', '执行文件', '2024-03-06 17:49:21', '执行', '');
INSERT INTO `wenjianxinxi` VALUES ('140', '2024-06-03 17:22:59', '合同1', '合同文件', '2024-06-03 17:22:22', '', 'upload/1717406574719.docx');
INSERT INTO `wenjianxinxi` VALUES ('141', '2024-06-03 17:52:42', '合同2', '合同文件', '2024-06-03 17:52:24', '', 'upload/1717408357349.docx');

-- ----------------------------
-- Table structure for yuangong
-- ----------------------------
DROP TABLE IF EXISTS `yuangong`;
CREATE TABLE `yuangong` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `yuangonggonghao` varchar(20) DEFAULT NULL COMMENT '员工工号',
  `yuangongxingming` varchar(20) DEFAULT NULL COMMENT '员工姓名',
  `mima` varchar(10) DEFAULT NULL COMMENT '密码',
  `bumen` varchar(20) DEFAULT NULL COMMENT '部门',
  `xingbie` varchar(10) DEFAULT NULL COMMENT '性别',
  `lianxidianhua` varchar(20) DEFAULT NULL COMMENT '联系电话',
  `touxiang` varchar(200) DEFAULT NULL COMMENT '头像',
  `zhiwei` varchar(20) DEFAULT NULL COMMENT '职位',
  `jibengongzi` double(20,0) DEFAULT NULL COMMENT '基本工资',
  PRIMARY KEY (`id`),
  UNIQUE KEY `yuangonggonghao` (`yuangonggonghao`),
  KEY `yuangongxingming` (`yuangongxingming`,`bumen`,`xingbie`,`lianxidianhua`,`zhiwei`,`jibengongzi`),
  KEY `yuangongxingming_2` (`yuangongxingming`,`bumen`,`xingbie`,`lianxidianhua`,`zhiwei`)
) ENGINE=InnoDB AUTO_INCREMENT=1717408709534 DEFAULT CHARSET=utf8 COMMENT='员工';

-- ----------------------------
-- Records of yuangong
-- ----------------------------
INSERT INTO `yuangong` VALUES ('21', '2024-03-06 17:49:21', '20001', '张三', '123456', '人事部', '男', '18323881111', '', '普通员工', '3000');
INSERT INTO `yuangong` VALUES ('22', '2024-03-06 17:49:21', '20002', '王宝泉', '123456', '运营部', '男', '18723888882', 'upload/yuangong_touxiang2.jpg', '组长', '4000');
INSERT INTO `yuangong` VALUES ('23', '2024-03-06 17:49:21', '20003', '李华祥', '123456', '财务部', '男', '18723888883', 'upload/yuangong_touxiang3.jpg', '普通员工', '3000');
INSERT INTO `yuangong` VALUES ('24', '2024-03-06 17:49:21', '20004', '张猛', '123456', '销售部', '男', '18723888884', 'upload/yuangong_touxiang4.jpg', '主任', '5000');
INSERT INTO `yuangong` VALUES ('25', '2024-03-06 17:49:21', '20005', '张萌', '123456', '技术部', '女', '18723888885', 'upload/yuangong_touxiang5.jpg', '组长', '4000');
INSERT INTO `yuangong` VALUES ('26', '2024-03-06 17:49:21', '20006', '刘泽涛', '123456', '后勤部', '男', '18723888886', 'upload/yuangong_touxiang6.jpg', '普通员工', '3000');
INSERT INTO `yuangong` VALUES ('27', '2024-03-06 17:49:21', '20007', '李华', '123456', '品控部', '女', '18723888887', 'upload/yuangong_touxiang7.jpg', '经理', '6000');
INSERT INTO `yuangong` VALUES ('28', '2024-03-06 17:49:21', '20008', '李德馨', '123456', '客服部', '女', '18723888888', 'upload/yuangong_touxiang8.jpg', '经理', '6000');
INSERT INTO `yuangong` VALUES ('29', '2024-04-18 10:49:59', '10001', '李明', '123456', '人事部', '男', '15723888881', 'upload/1713776062340.figure1', '主管', '10000');
INSERT INTO `yuangong` VALUES ('30', '2024-04-18 10:50:04', '10002', '张莉', '123456', '运营部', '女', '13823888882', 'upload/puguan_touxiang2.jpg', '主管', '7000');
INSERT INTO `yuangong` VALUES ('31', '2024-04-18 10:50:08', '10003', '李斯', '123456', '财务部', '男', '13823888883', 'upload/puguan_touxiang3.jpg', '主管', '7000');
INSERT INTO `yuangong` VALUES ('32', '2024-04-18 10:50:14', '10004', '刘康', '123456', '销售部', '男', '13823888884', 'upload/puguan_touxiang4.jpg', '主管', '7000');
INSERT INTO `yuangong` VALUES ('33', '2024-04-18 10:50:18', '10005', '王坤', '123456', '技术部', '男', '13823888885', 'upload/puguan_touxiang5.jpg', '主管', '7000');
INSERT INTO `yuangong` VALUES ('34', '2024-04-18 10:50:22', '10006', '张静怡', '123456', '后勤部', '女', '13823888886', 'upload/puguan_touxiang6.jpg', '主管', '7000');
INSERT INTO `yuangong` VALUES ('35', '2024-04-18 10:50:26', '10007', '林文彦', '123456', '品控部', '男', '13823888887', 'upload/puguan_touxiang7.jpg', '主管', '7000');
INSERT INTO `yuangong` VALUES ('36', '2024-04-18 10:50:47', '10008', '许梦恩', '123456', '客服部', '女', '15723888888', 'upload/puguan_touxiang8.jpg', '主管', '7000');
INSERT INTO `yuangong` VALUES ('37', '2024-04-18 11:05:35', '20009', '龙家锐', '123456', '人事部', '男', '18723888811', 'upload/yuangong_touxiang1.jpg', '普通员工', '3000');
INSERT INTO `yuangong` VALUES ('38', '2024-04-18 11:05:43', '20010', '龚尧莞', '123456', '人事部', '男', '18723888812', 'upload/yuangong_touxiang2.jpg', '普通员工', '3000');
INSERT INTO `yuangong` VALUES ('39', '2024-04-18 11:05:49', '20011', '齐新燕', '123456', '客服部', '男', '18723888813', 'upload/yuangong_touxiang3.jpg', '组长', '4000');
INSERT INTO `yuangong` VALUES ('40', '2024-04-18 11:05:54', '20012', '车少飞', '123456', '人事部', '男', '18723888814', 'upload/yuangong_touxiang4.jpg', '主任', '5000');
INSERT INTO `yuangong` VALUES ('41', '2024-04-18 11:06:00', '20013', '龙家铸', '123456', '人事部', '女', '18723888815', 'upload/yuangong_touxiang5.jpg', '主任', '5000');
INSERT INTO `yuangong` VALUES ('42', '2024-04-18 11:06:09', '20014', '赖鸿华', '123456', '人事部', '男', '18723888816', 'upload/yuangong_touxiang6.jpg', '组长', '4000');
INSERT INTO `yuangong` VALUES ('43', '2024-04-18 11:06:17', '20015', '龙宣霖', '123456', '人事部', '女', '18723888817', 'upload/yuangong_touxiang7.jpg', '经理', '6000');
INSERT INTO `yuangong` VALUES ('44', '2024-04-18 11:08:08', '20016', '齐晓巍', '123456', '运营部', '女', '18723888818', 'upload/yuangong_touxiang8.jpg', '经理', '6000');
INSERT INTO `yuangong` VALUES ('45', '2024-04-18 11:08:13', '20017', '连俊勤', '123456', '运营部', '男', '18723888819', 'upload/yuangong_touxiang1.jpg', '普通员工', '3000');
INSERT INTO `yuangong` VALUES ('46', '2024-04-18 11:08:18', '20018', '齐明星', '123456', '运营部', '女', '18723888821', 'upload/yuangong_touxiang2.jpg', '组长', '4000');
INSERT INTO `yuangong` VALUES ('47', '2024-04-18 11:08:23', '20019', '黄相杰', '123456', '运营部', '男', '18723888822', 'upload/yuangong_touxiang3.jpg', '普通员工', '3000');
INSERT INTO `yuangong` VALUES ('48', '2024-04-18 11:08:37', '20020', '龚小虎', '123456', '运营部', '男', '18723888823', 'upload/yuangong_touxiang4.jpg', '主任', '5000');
INSERT INTO `yuangong` VALUES ('49', '2024-04-18 11:09:14', '20021', '连传杰', '123456', '运营部', '男', '18723888824', 'upload/yuangong_touxiang5.jpg', '组长', '4000');
INSERT INTO `yuangong` VALUES ('50', '2024-04-18 11:15:05', '20022', '龙川凤', '123456', '财务部', '男', '18723888825', 'upload/yuangong_touxiang1.jpg', '普通员工', '3000');
INSERT INTO `yuangong` VALUES ('51', '2024-04-18 11:15:09', '20023', '黄益泉', '123456', '财务部', '男', '18723888826', 'upload/yuangong_touxiang2.jpg', '组长', '4000');
INSERT INTO `yuangong` VALUES ('52', '2024-04-18 11:15:16', '20024', '黄益波', '123456', '财务部', '男', '18723888827', 'upload/yuangong_touxiang3.jpg', '普通员工', '3000');
INSERT INTO `yuangong` VALUES ('53', '2024-04-18 11:17:03', '20025', '米培燕', '123456', '销售部', '男', '18723888828', 'upload/yuangong_touxiang4.jpg', '主任', '5000');
INSERT INTO `yuangong` VALUES ('54', '2024-04-18 11:17:08', '20026', '连保健', '123456', '销售部', '女', '18723888829', 'upload/yuangong_touxiang5.jpg', '组长', '4000');
INSERT INTO `yuangong` VALUES ('55', '2024-04-18 11:17:26', '20027', '齐旺梅', '123456', '销售部', '男', '18723888831', 'upload/yuangong_touxiang6.jpg', '普通员工', '3000');
INSERT INTO `yuangong` VALUES ('56', '2024-04-18 11:17:30', '20028', '章小艾', '123456', '销售部', '女', '18723888832', 'upload/yuangong_touxiang7.jpg', '普通员工', '3000');
INSERT INTO `yuangong` VALUES ('57', '2024-04-18 11:17:33', '20029', '刘晨', '123456', '销售部', '女', '18723888833', 'upload/yuangong_touxiang8.jpg', '普通员工', '3000');
INSERT INTO `yuangong` VALUES ('58', '2024-04-18 11:17:36', '20030', '李德刚', '123456', '销售部', '男', '18723888834', 'upload/yuangong_touxiang1.jpg', '普通员工', '3000');
INSERT INTO `yuangong` VALUES ('59', '2024-04-18 11:17:39', '20031', '王小敏', '123456', '销售部', '女', '18723888835', 'upload/yuangong_touxiang2.jpg', '普通员工', '3000');
INSERT INTO `yuangong` VALUES ('60', '2024-04-18 11:17:43', '20032', '黄小琥', '123456', '销售部', '男', '18723888836', 'upload/yuangong_touxiang3.jpg', '普通员工', '3000');
INSERT INTO `yuangong` VALUES ('61', '2024-04-18 11:17:56', '20033', '张六红', '123456', '销售部', '男', '18723888837', 'upload/yuangong_touxiang4.jpg', '普通员工', '3000');
INSERT INTO `yuangong` VALUES ('62', '2024-04-18 11:19:48', '20034', '黄文望', '123456', '技术部', '男', '18723888838', 'upload/yuangong_touxiang5.jpg', '经理', '6000');
INSERT INTO `yuangong` VALUES ('63', '2024-04-18 11:19:52', '20035', '陆展博', '123456', '技术部', '女', '18723888839', 'upload/yuangong_touxiang6.jpg', '普通员工', '3000');
INSERT INTO `yuangong` VALUES ('64', '2024-04-18 11:19:56', '20036', '刘凯', '123456', '技术部', '男', '18723888841', 'upload/yuangong_touxiang7.jpg', '组长', '4000');
INSERT INTO `yuangong` VALUES ('65', '2024-04-18 11:20:00', '20037', '李杰', '123456', '技术部', '女', '18723888842', 'upload/yuangong_touxiang1.jpg', '普通员工', '3000');
INSERT INTO `yuangong` VALUES ('66', '2024-04-18 11:20:04', '20038', '张夏', '123456', '技术部', '男', '18723888843', 'upload/yuangong_touxiang2.jpg', '主任', '5000');
INSERT INTO `yuangong` VALUES ('67', '2024-04-18 11:20:10', '20039', '张梦', '123456', '技术部', '男', '18723888844', 'upload/yuangong_touxiang3.jpg', '普通员工', '3000');
INSERT INTO `yuangong` VALUES ('68', '2024-04-18 11:45:38', '20040', '吴若', '123456', '后勤部', '男', '18723888845', 'upload/yuangong_touxiang4.jpg', '经理', '6000');
INSERT INTO `yuangong` VALUES ('69', '2024-04-18 11:45:42', '20041', '吴雨霏', '123456', '后勤部', '男', '18723888846', 'upload/yuangong_touxiang5.jpg', '普通员工', '3000');
INSERT INTO `yuangong` VALUES ('70', '2024-04-18 11:45:45', '20042', '张山', '123456', '后勤部', '女', '18723888847', 'upload/yuangong_touxiang6.jpg', '组长', '4000');
INSERT INTO `yuangong` VALUES ('71', '2024-04-18 11:45:56', '20043', '张东八', '123456', '后勤部', '男', '18723888848', 'upload/yuangong_touxiang7.jpg', '普通员工', '3000');
INSERT INTO `yuangong` VALUES ('72', '2024-04-18 11:46:00', '20044', '陈春', '123456', '后勤部', '女', '18723888849', 'upload/yuangong_touxiang8.jpg', '主任', '5000');
INSERT INTO `yuangong` VALUES ('73', '2024-04-18 11:46:04', '20045', '陈飞翔', '123456', '后勤部', '女', '18723888851', 'upload/yuangong_touxiang1.jpg', '普通员工', '3000');
INSERT INTO `yuangong` VALUES ('74', '2024-04-18 11:46:11', '20046', '王大诺', '123456', '后勤部', '男', '18723888852', 'upload/yuangong_touxiang2.jpg', '普通员工', '3000');
INSERT INTO `yuangong` VALUES ('75', '2024-04-18 11:46:16', '20047', '王小菜', '123456', '后勤部', '女', '18723888853', 'upload/yuangong_touxiang3.jpg', '普通员工', '3000');
INSERT INTO `yuangong` VALUES ('76', '2024-04-18 11:48:43', '20048', '张佳佳', '123456', '品控部', '男', '18723888854', 'upload/yuangong_touxiang4.jpg', '经理', '6000');
INSERT INTO `yuangong` VALUES ('77', '2024-04-18 11:48:46', '20049', '张佳暖', '123456', '品控部', '男', '18723888855', 'upload/yuangong_touxiang5.jpg', '普通员工', '3000');
INSERT INTO `yuangong` VALUES ('78', '2024-04-18 11:48:50', '20050', '叶静漪', '123456', '品控部', '男', '18723888856', 'upload/yuangong_touxiang6.jpg', '组长', '4000');
INSERT INTO `yuangong` VALUES ('79', '2024-04-18 11:48:55', '20052', '陈俊铭', '123456', '品控部', '男', '18723888857', 'upload/yuangong_touxiang7.jpg', '普通员工', '3000');
INSERT INTO `yuangong` VALUES ('80', '2024-04-18 11:49:04', '20053', '胡宇文', '123456', '品控部', '男', '18723888858', 'upload/yuangong_touxiang8.jpg', '主任', '5000');
INSERT INTO `yuangong` VALUES ('81', '2024-04-18 11:55:50', '20054', '刘培', '123456', '客服部', '女', '18723888859', 'upload/yuangong_touxiang1.jpg', '经理', '6000');
INSERT INTO `yuangong` VALUES ('82', '2024-04-18 11:55:54', '20055', '李翰林', '123456', '客服部', '男', '18723888861', 'upload/yuangong_touxiang2.jpg', '普通员工', '3000');
INSERT INTO `yuangong` VALUES ('83', '2024-04-18 11:55:57', '20056', '杨蒙', '123456', '客服部', '女', '18723888862', 'upload/yuangong_touxiang3.jpg', '组长', '4000');
INSERT INTO `yuangong` VALUES ('84', '2024-04-18 11:56:06', '20057', '吕士奇', '123456', '客服部', '男', '18723888863', 'upload/yuangong_touxiang4.jpg', '普通员工', '3000');
INSERT INTO `yuangong` VALUES ('1717408709533', '2024-06-03 17:58:29', '90001', '小明', '123456', '物流部', '男', '18323881109', '', '普通员工', '3000');

-- ----------------------------
-- Table structure for yuangongdangan
-- ----------------------------
DROP TABLE IF EXISTS `yuangongdangan`;
CREATE TABLE `yuangongdangan` (
  `id` int(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `yuangonggonghao` varchar(20) DEFAULT NULL COMMENT '员工工号',
  `yuangongxingming` varchar(20) DEFAULT NULL COMMENT '员工姓名',
  `bumen` varchar(20) DEFAULT NULL COMMENT '部门',
  `xingbie` varchar(20) DEFAULT NULL COMMENT '性别',
  `lianxidianhua` varchar(20) DEFAULT NULL COMMENT '联系电话',
  `zhiwei` varchar(20) DEFAULT NULL COMMENT '职位',
  `jibengongzi` double(20,0) DEFAULT NULL COMMENT '基本工资',
  `touxiang` varchar(200) DEFAULT NULL COMMENT '头像',
  `zhuangtai` varchar(20) DEFAULT NULL COMMENT '状态',
  `gongzuojingli` longtext COMMENT '工作经历',
  `peixunjilu` longtext COMMENT '培训记录',
  `jixiaopinggu` longtext COMMENT '绩效评估',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=207 DEFAULT CHARSET=utf8 COMMENT='员工档案';

-- ----------------------------
-- Records of yuangongdangan
-- ----------------------------
INSERT INTO `yuangongdangan` VALUES ('141', '2024-03-06 17:49:21', '20001', '张三', '人事部', '男', '18323881111', '普通员工', '3000', '', '在职', '人事', '人事', '优秀');
INSERT INTO `yuangongdangan` VALUES ('142', '2024-03-06 17:49:21', '20002', '王宝泉', '运营部', '男', '18723888882', '组长', '4000', 'upload/yuangong_touxiang2.jpg', '在职', '运营', '运营', '良好');
INSERT INTO `yuangongdangan` VALUES ('143', '2024-03-06 17:49:21', '20003', '李华祥', '财务部', '男', '18723888883', '普通员工', '3000', 'upload/yuangong_touxiang3.jpg', '在职', '财务', '财务', '优秀');
INSERT INTO `yuangongdangan` VALUES ('144', '2024-03-06 17:49:21', '20004', '张猛', '销售部', '男', '18723888884', '主任', '5000', 'upload/yuangong_touxiang4.jpg', '在职', '销售', '销售', '良好');
INSERT INTO `yuangongdangan` VALUES ('145', '2024-03-06 17:49:21', '20005', '张萌', '技术部', '女', '18723888885', '组长', '4000', 'upload/yuangong_touxiang5.jpg', '在职', '技术', '技术', '及格');
INSERT INTO `yuangongdangan` VALUES ('146', '2024-03-06 17:49:21', '20006', '刘泽涛', '后勤部', '男', '18723888886', '普通员工', '3000', 'upload/yuangong_touxiang6.jpg', '在职', '后勤', '后勤', '优秀');
INSERT INTO `yuangongdangan` VALUES ('147', '2024-03-06 17:49:21', '20007', '李华', '品控部', '女', '18723888887', '经理', '6000', 'upload/yuangong_touxiang7.jpg', '在职', '品控', '品控', '优秀');
INSERT INTO `yuangongdangan` VALUES ('148', '2024-03-06 17:49:21', '20008', '李德馨', '客服部', '女', '18723888888', '经理', '6000', 'upload/yuangong_touxiang8.jpg', '在职', '客服', '客服', '良好');
INSERT INTO `yuangongdangan` VALUES ('150', '2024-04-18 12:21:31', '10002', '张莉', '运营部', '女', '13823888882', '主管', '7000', 'upload/puguan_touxiang2.jpg', '在职', '运营', '运营', '良好');
INSERT INTO `yuangongdangan` VALUES ('151', '2024-04-18 12:21:32', '10003', '李斯', '财务部', '男', '13823888883', '主管', '7000', 'upload/puguan_touxiang3.jpg', '在职', '财务', '财务', '优秀');
INSERT INTO `yuangongdangan` VALUES ('152', '2024-04-18 12:21:32', '10004', '刘康', '销售部', '男', '13823888884', '主管', '7000', 'upload/puguan_touxiang4.jpg', '在职', '销售', '销售', '良好');
INSERT INTO `yuangongdangan` VALUES ('153', '2024-04-18 12:21:32', '10005', '王坤', '技术部', '男', '13823888885', '主管', '7000', 'upload/puguan_touxiang5.jpg', '在职', '技术', '技术', '及格');
INSERT INTO `yuangongdangan` VALUES ('154', '2024-04-18 12:21:32', '10006', '张静怡', '后勤部', '女', '13823888886', '主管', '7000', 'upload/puguan_touxiang6.jpg', '在职', '后勤', '后勤', '优秀');
INSERT INTO `yuangongdangan` VALUES ('155', '2024-04-18 12:21:32', '10007', '林文彦', '品控部', '男', '13823888887', '主管', '7000', 'upload/puguan_touxiang7.jpg', '在职', '品控', '品控', '优秀');
INSERT INTO `yuangongdangan` VALUES ('156', '2024-04-18 12:21:33', '10008', '许梦恩', '客服部', '女', '15723888888', '主管', '7000', 'upload/puguan_touxiang8.jpg', '在职', '客服', '客服', '良好');
INSERT INTO `yuangongdangan` VALUES ('157', '2024-04-18 12:21:33', '20009', '龙家锐', '人事部', '男', '18723888811', '普通员工', '3000', 'upload/yuangong_touxiang1.jpg', '在职', '<p>人事</p>', '<p>人事</p>', '<p>优秀</p>');
INSERT INTO `yuangongdangan` VALUES ('158', '2024-04-18 12:21:33', '20010', '龚尧莞', '人事部', '男', '18723888812', '普通员工', '3000', 'upload/yuangong_touxiang2.jpg', '在职', '<p>人事</p>', '<p>人事</p>', '<p>良好</p>');
INSERT INTO `yuangongdangan` VALUES ('159', '2024-04-18 12:21:34', '20011', '齐新燕', '客服部', '男', '18723888813', '组长', '4000', 'upload/yuangong_touxiang3.jpg', '在职', '人事', '人事', '优秀');
INSERT INTO `yuangongdangan` VALUES ('160', '2024-04-18 12:21:34', '20012', '车少飞', '人事部', '男', '18723888814', '主任', '5000', 'upload/yuangong_touxiang4.jpg', '在职', '人事', '人事', '良好');
INSERT INTO `yuangongdangan` VALUES ('161', '2024-04-18 12:21:34', '20013', '龙家铸', '人事部', '女', '18723888815', '主任', '5000', 'upload/yuangong_touxiang5.jpg', '在职', '人事', '人事', '及格');
INSERT INTO `yuangongdangan` VALUES ('162', '2024-04-18 12:21:35', '20014', '赖鸿华', '人事部', '男', '18723888816', '组长', '4000', 'upload/yuangong_touxiang6.jpg', '在职', '人事', '人事', '优秀');
INSERT INTO `yuangongdangan` VALUES ('163', '2024-04-18 12:21:35', '20015', '龙宣霖', '人事部', '女', '18723888817', '经理', '6000', 'upload/yuangong_touxiang7.jpg', '在职', '人事', '人事', '优秀');
INSERT INTO `yuangongdangan` VALUES ('164', '2024-04-18 12:21:35', '20016', '齐晓巍', '运营部', '女', '18723888818', '经理', '6000', 'upload/yuangong_touxiang8.jpg', '在职', '运营', '运营', '良好');
INSERT INTO `yuangongdangan` VALUES ('165', '2024-04-18 12:21:35', '20017', '连俊勤', '运营部', '男', '18723888819', '普通员工', '3000', 'upload/yuangong_touxiang1.jpg', '在职', '运营', '运营', '优秀');
INSERT INTO `yuangongdangan` VALUES ('166', '2024-04-18 12:21:36', '20018', '齐明星', '运营部', '女', '18723888821', '组长', '4000', 'upload/yuangong_touxiang2.jpg', '在职', '运营', '运营', '良好');
INSERT INTO `yuangongdangan` VALUES ('167', '2024-04-18 12:21:36', '20019', '黄相杰', '运营部', '男', '18723888822', '普通员工', '3000', 'upload/yuangong_touxiang3.jpg', '在职', '运营', '运营', '优秀');
INSERT INTO `yuangongdangan` VALUES ('168', '2024-04-18 12:21:37', '20020', '龚小虎', '运营部', '男', '18723888823', '主任', '5000', 'upload/yuangong_touxiang4.jpg', '在职', '运营', '运营', '良好');
INSERT INTO `yuangongdangan` VALUES ('169', '2024-04-18 12:21:37', '20021', '连传杰', '运营部', '男', '18723888824', '组长', '4000', 'upload/yuangong_touxiang5.jpg', '在职', '运营', '运营', '及格');
INSERT INTO `yuangongdangan` VALUES ('170', '2024-04-18 12:21:38', '20022', '龙川凤', '财务部', '男', '18723888825', '普通员工', '3000', 'upload/yuangong_touxiang1.jpg', '在职', '财务', '财务', '优秀');
INSERT INTO `yuangongdangan` VALUES ('171', '2024-04-18 12:21:38', '20023', '黄益泉', '财务部', '男', '18723888826', '组长', '4000', 'upload/yuangong_touxiang2.jpg', '在职', '财务', '财务', '优秀');
INSERT INTO `yuangongdangan` VALUES ('172', '2024-04-18 12:21:38', '20024', '黄益波', '财务部', '男', '18723888827', '普通员工', '3000', 'upload/yuangong_touxiang3.jpg', '在职', '财务', '财务', '良好');
INSERT INTO `yuangongdangan` VALUES ('173', '2024-04-18 12:21:38', '20025', '米培燕', '销售部', '男', '18723888828', '主任', '5000', 'upload/yuangong_touxiang4.jpg', '在职', '销售', '销售', '优秀');
INSERT INTO `yuangongdangan` VALUES ('174', '2024-04-18 12:21:39', '20026', '连保健', '销售部', '女', '18723888829', '组长', '4000', 'upload/yuangong_touxiang5.jpg', '在职', '销售', '销售', '良好');
INSERT INTO `yuangongdangan` VALUES ('175', '2024-04-18 12:21:39', '20027', '齐旺梅', '销售部', '男', '18723888831', '普通员工', '3000', 'upload/yuangong_touxiang6.jpg', '在职', '销售', '销售', '优秀');
INSERT INTO `yuangongdangan` VALUES ('176', '2024-04-18 12:21:39', '20028', '章小艾', '销售部', '女', '18723888832', '普通员工', '3000', 'upload/yuangong_touxiang7.jpg', '在职', '销售', '销售', '良好');
INSERT INTO `yuangongdangan` VALUES ('177', '2024-04-18 12:21:39', '20029', '刘晨', '销售部', '女', '18723888833', '普通员工', '3000', 'upload/yuangong_touxiang8.jpg', '在职', '销售', '销售', '及格');
INSERT INTO `yuangongdangan` VALUES ('178', '2024-04-18 12:21:40', '20030', '李德刚', '销售部', '男', '18723888834', '普通员工', '3000', 'upload/yuangong_touxiang1.jpg', '在职', '销售', '销售', '优秀');
INSERT INTO `yuangongdangan` VALUES ('179', '2024-04-18 12:21:40', '20031', '王小敏', '销售部', '女', '18723888835', '普通员工', '3000', 'upload/yuangong_touxiang2.jpg', '在职', '销售', '销售', '优秀');
INSERT INTO `yuangongdangan` VALUES ('180', '2024-04-18 12:21:40', '20032', '黄小琥', '销售部', '男', '18723888836', '普通员工', '3000', 'upload/yuangong_touxiang3.jpg', '在职', '销售', '销售', '良好');
INSERT INTO `yuangongdangan` VALUES ('181', '2024-04-18 12:21:40', '20033', '张六红', '销售部', '男', '18723888837', '普通员工', '3000', 'upload/yuangong_touxiang4.jpg', '在职', '销售', '销售', '优秀');
INSERT INTO `yuangongdangan` VALUES ('182', '2024-04-18 12:21:40', '20034', '黄文望', '技术部', '男', '18723888838', '经理', '6000', 'upload/yuangong_touxiang5.jpg', '在职', '技术', '技术', '良好');
INSERT INTO `yuangongdangan` VALUES ('183', '2024-04-18 12:21:41', '20035', '陆展博', '技术部', '女', '18723888839', '普通员工', '3000', 'upload/yuangong_touxiang6.jpg', '在职', '技术', '技术', '优秀');
INSERT INTO `yuangongdangan` VALUES ('184', '2024-04-18 12:21:41', '20036', '刘凯', '技术部', '男', '18723888841', '组长', '4000', 'upload/yuangong_touxiang7.jpg', '在职', '技术', '技术', '良好');
INSERT INTO `yuangongdangan` VALUES ('185', '2024-04-18 12:21:41', '20037', '李杰', '技术部', '女', '18723888842', '普通员工', '3000', 'upload/yuangong_touxiang1.jpg', '在职', '技术', '技术', '及格');
INSERT INTO `yuangongdangan` VALUES ('186', '2024-04-18 12:21:41', '20038', '张夏', '技术部', '男', '18723888843', '主任', '5000', 'upload/yuangong_touxiang2.jpg', '在职', '技术', '技术', '优秀');
INSERT INTO `yuangongdangan` VALUES ('187', '2024-04-18 12:21:42', '20039', '张梦', '技术部', '男', '18723888844', '普通员工', '3000', 'upload/yuangong_touxiang3.jpg', '在职', '技术', '技术', '优秀');
INSERT INTO `yuangongdangan` VALUES ('188', '2024-04-18 12:21:42', '20040', '吴若', '后勤部', '男', '18723888845', '经理', '6000', 'upload/yuangong_touxiang4.jpg', '在职', '后勤', '后勤', '良好');
INSERT INTO `yuangongdangan` VALUES ('189', '2024-04-18 12:21:42', '20041', '吴雨霏', '后勤部', '男', '18723888846', '普通员工', '3000', 'upload/yuangong_touxiang5.jpg', '在职', '后勤', '后勤', '优秀');
INSERT INTO `yuangongdangan` VALUES ('190', '2024-04-18 12:21:43', '20042', '张山', '后勤部', '女', '18723888847', '组长', '4000', 'upload/yuangong_touxiang6.jpg', '在职', '后勤', '后勤', '良好');
INSERT INTO `yuangongdangan` VALUES ('191', '2024-04-18 12:21:43', '20043', '张东八', '后勤部', '男', '18723888848', '普通员工', '3000', 'upload/yuangong_touxiang7.jpg', '在职', '后勤', '后勤', '优秀');
INSERT INTO `yuangongdangan` VALUES ('192', '2024-04-18 12:21:43', '20044', '陈春', '后勤部', '女', '18723888849', '主任', '5000', 'upload/yuangong_touxiang8.jpg', '在职', '后勤', '后勤', '良好');
INSERT INTO `yuangongdangan` VALUES ('193', '2024-04-18 12:21:43', '20045', '陈飞翔', '后勤部', '女', '18723888851', '普通员工', '3000', 'upload/yuangong_touxiang1.jpg', '在职', '后勤', '后勤', '及格');
INSERT INTO `yuangongdangan` VALUES ('194', '2024-04-18 12:21:43', '20046', '王大诺', '后勤部', '男', '18723888852', '普通员工', '3000', 'upload/yuangong_touxiang2.jpg', '在职', '后勤', '后勤', '优秀');
INSERT INTO `yuangongdangan` VALUES ('195', '2024-04-18 12:21:44', '20047', '王小菜', '后勤部', '女', '18723888853', '普通员工', '3000', 'upload/yuangong_touxiang3.jpg', '在职', '后勤', '后勤', '优秀');
INSERT INTO `yuangongdangan` VALUES ('196', '2024-04-18 12:21:44', '20048', '张佳佳', '品控部', '男', '18723888854', '经理', '6000', 'upload/yuangong_touxiang4.jpg', '在职', '品控', '品控', '良好');
INSERT INTO `yuangongdangan` VALUES ('197', '2024-04-18 12:21:44', '20049', '张佳暖', '品控部', '男', '18723888855', '普通员工', '3000', 'upload/yuangong_touxiang5.jpg', '在职', '品控', '品控', '优秀');
INSERT INTO `yuangongdangan` VALUES ('198', '2024-04-18 12:21:44', '20050', '叶静漪', '品控部', '男', '18723888856', '组长', '4000', 'upload/yuangong_touxiang6.jpg', '在职', '品控', '品控', '良好');
INSERT INTO `yuangongdangan` VALUES ('199', '2024-04-18 12:21:45', '20052', '陈俊铭', '品控部', '男', '18723888857', '普通员工', '3000', 'upload/yuangong_touxiang7.jpg', '在职', '品控', '品控', '优秀');
INSERT INTO `yuangongdangan` VALUES ('200', '2024-04-18 12:21:45', '20053', '胡宇文', '品控部', '男', '18723888858', '主任', '5000', 'upload/yuangong_touxiang8.jpg', '在职', '品控', '品控', '良好');
INSERT INTO `yuangongdangan` VALUES ('201', '2024-04-18 12:21:45', '20054', '刘培', '客服部', '女', '18723888859', '经理', '6000', 'upload/yuangong_touxiang1.jpg', '在职', '客服', '客服', '及格');
INSERT INTO `yuangongdangan` VALUES ('202', '2024-04-18 12:21:45', '20055', '李翰林', '客服部', '男', '18723888861', '普通员工', '3000', 'upload/yuangong_touxiang2.jpg', '在职', '客服', '客服', '优秀');
INSERT INTO `yuangongdangan` VALUES ('203', '2024-04-18 12:21:45', '20056', '杨蒙', '客服部', '女', '18723888862', '组长', '4000', 'upload/yuangong_touxiang3.jpg', '在职', '客服', '客服', '优秀');
INSERT INTO `yuangongdangan` VALUES ('204', '2024-04-18 12:21:46', '20057', '吕士奇', '客服部', '男', '18723888863', '普通员工', '3000', 'upload/yuangong_touxiang4.jpg', '在职', '客服', '客服', '良好');
INSERT INTO `yuangongdangan` VALUES ('206', '2024-04-19 20:30:53', '10001', '李明', '人事部', '男', '15723888881', '主管', '10000', 'upload/1713776062340.figure1', '在职', '', '', '');

-- ----------------------------
-- Table structure for yuangongkaohe
-- ----------------------------
DROP TABLE IF EXISTS `yuangongkaohe`;
CREATE TABLE `yuangongkaohe` (
  `id` int(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `yuangonggonghao` varchar(20) NOT NULL COMMENT '员工工号',
  `yuangongxingming` varchar(20) NOT NULL COMMENT '员工姓名',
  `bumen` varchar(20) DEFAULT NULL COMMENT '部门',
  `zhiwei` varchar(20) DEFAULT NULL COMMENT '职位',
  `kaoheriqi` date DEFAULT NULL COMMENT '考核日期',
  `kaoheneirong` longtext COMMENT '考核内容',
  `jixiao` longtext COMMENT '绩效',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=73 DEFAULT CHARSET=utf8 COMMENT='员工考核';

-- ----------------------------
-- Records of yuangongkaohe
-- ----------------------------
INSERT INTO `yuangongkaohe` VALUES ('61', '2024-03-06 17:49:21', '20001', '张三', '人事部', '普通员工', '2024-03-06', '<p>考核内容4</p>', '绩效1');
INSERT INTO `yuangongkaohe` VALUES ('62', '2024-03-06 17:49:21', '20002', '王宝泉', '运营部', '组长', '2024-03-06', '考核内容2', '绩效2');
INSERT INTO `yuangongkaohe` VALUES ('64', '2024-03-06 17:49:21', '20003', '李华祥', '财务部', '普通员工', '2024-03-06', '考核内容4', '绩效4');
INSERT INTO `yuangongkaohe` VALUES ('65', '2024-03-06 17:49:21', '20004', '张猛', '销售部', '主任', '2024-03-06', '考核内容5', '绩效5');
INSERT INTO `yuangongkaohe` VALUES ('66', '2024-03-06 17:49:21', '20005', '张萌', '技术部', '组长', '2024-03-06', '考核内容6', '绩效6');
INSERT INTO `yuangongkaohe` VALUES ('67', '2024-03-06 17:49:21', '20006', '刘泽涛', '后勤部', '普通员工', '2024-03-06', '考核内容7', '绩效7');
INSERT INTO `yuangongkaohe` VALUES ('68', '2024-03-06 17:49:21', '20007', '李华', '品控部', '经理', '2024-03-06', '考核内容8', '绩效8');
INSERT INTO `yuangongkaohe` VALUES ('69', '2024-04-19 20:12:14', '20015', '龙宣霖', '人事部', '经理', '2024-04-19', '', '');
INSERT INTO `yuangongkaohe` VALUES ('70', '2024-04-19 21:42:34', '20009', '龙家锐', '人事部', '普通员工', '2024-04-19', '', '');
INSERT INTO `yuangongkaohe` VALUES ('71', '2024-04-21 10:35:57', '20010', '龚尧莞', '人事部', '普通员工', '2024-04-21', '', '');
INSERT INTO `yuangongkaohe` VALUES ('72', '2024-06-03 21:24:29', '20013', '龙家铸', '人事部', '主任', '2024-06-03', '', '');

-- ----------------------------
-- Table structure for zhiwei
-- ----------------------------
DROP TABLE IF EXISTS `zhiwei`;
CREATE TABLE `zhiwei` (
  `id` int(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `zhiwei` varchar(20) NOT NULL COMMENT '职位',
  `zhiweizhize` longtext COMMENT '职位职责',
  `yaoqiu` longtext COMMENT '要求',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=39 DEFAULT CHARSET=utf8 COMMENT='职位';

-- ----------------------------
-- Records of zhiwei
-- ----------------------------
INSERT INTO `zhiwei` VALUES ('31', '2024-03-06 17:49:21', '董事长', '最高领导者', '选举出来');
INSERT INTO `zhiwei` VALUES ('32', '2024-03-06 17:49:21', '总裁', '管理', '认真工作');
INSERT INTO `zhiwei` VALUES ('33', '2024-03-06 17:49:21', '总经理', '管理', '认真工作');
INSERT INTO `zhiwei` VALUES ('34', '2024-03-06 17:49:21', '主管', '监管', '认真工作');
INSERT INTO `zhiwei` VALUES ('35', '2024-03-06 17:49:21', '经理', '负责本部门', '认真工作');
INSERT INTO `zhiwei` VALUES ('36', '2024-03-06 17:49:21', '主任', '管理组长和员工', '认真工作');
INSERT INTO `zhiwei` VALUES ('37', '2024-03-06 17:49:21', '组长', '负责本组', '认真工作');
INSERT INTO `zhiwei` VALUES ('38', '2024-03-06 17:49:21', '普通员工', '完成基本工作', '认真工作');
