/*
 Navicat Premium Dump SQL

 Source Server         : 阿里云ECS
 Source Server Type    : MySQL
 Source Server Version : 80040 (8.0.40)
 Source Host           : localhost:3306
 Source Schema         : ssml1ro4

 Target Server Type    : MySQL
 Target Server Version : 80040 (8.0.40)
 File Encoding         : 65001

 Date: 10/05/2026 21:00:32
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for changdi
-- ----------------------------
DROP TABLE IF EXISTS `changdi`;
CREATE TABLE `changdi`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `changdibianhao` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '场地编号',
  `changdimingcheng` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '场地名称',
  `changdiweizhi` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '场地位置',
  `shifoukongxian` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '是否空闲',
  `tupian` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '图片',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 97 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci COMMENT = '场地' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of changdi
-- ----------------------------
INSERT INTO `changdi` VALUES (47, '2026-04-16 13:24:35', 'CD202604001', '社区文化活动中心A厅', '海珠区新港街道怡乐路社区服务中心1层A厅', '是', 'http://localhost:8080/ssml1ro4/upload/changdi_a01.jpg');
INSERT INTO `changdi` VALUES (48, '2026-04-16 13:24:35', 'CD202604002', '社区文化活动中心B厅', '海珠区新港街道怡乐路社区服务中心2层B厅', '否', 'http://localhost:8080/ssml1ro4/upload/changdi_a02.jpg');
INSERT INTO `changdi` VALUES (49, '2026-04-16 13:24:35', 'CD202604003', '长者日间照料活动室', '海珠区新港街道敬老巷12号1层', '是', 'http://localhost:8080/ssml1ro4/upload/changdi_a03.jpg');
INSERT INTO `changdi` VALUES (50, '2026-04-16 13:24:35', 'CD202604004', '青少年阅览室', '海珠区新港街道文华里8号2层', '是', 'http://localhost:8080/ssml1ro4/upload/changdi_a04.jpg');
INSERT INTO `changdi` VALUES (51, '2026-04-16 13:24:35', 'CD202604005', '社区书画室', '海珠区新港街道艺苑路31号3层', '否', 'http://localhost:8080/ssml1ro4/upload/changdi_a05.jpg');
INSERT INTO `changdi` VALUES (52, '2026-04-16 13:24:35', 'CD202604006', '多功能报告厅', '海珠区新港街道文化广场南楼4层', '否', 'http://localhost:8080/ssml1ro4/upload/changdi_a06.jpg');
INSERT INTO `changdi` VALUES (53, '2026-04-16 13:24:35', 'CD202604007', '室内羽毛球馆1号场', '天河区员村街道社区体育中心1层', '是', 'http://localhost:8080/ssml1ro4/upload/changdi_b01.jpg');
INSERT INTO `changdi` VALUES (54, '2026-04-16 13:24:35', 'CD202604008', '室内羽毛球馆2号场', '天河区员村街道社区体育中心1层', '否', 'http://localhost:8080/ssml1ro4/upload/changdi_b02.jpg');
INSERT INTO `changdi` VALUES (55, '2026-04-16 13:24:35', 'CD202604009', '室内羽毛球馆3号场', '天河区员村街道社区体育中心1层', '是', 'http://localhost:8080/ssml1ro4/upload/changdi_b03.jpg');
INSERT INTO `changdi` VALUES (56, '2026-04-16 13:24:35', 'CD202604010', '乒乓球训练室', '天河区员村街道员村二横路29号2层', '是', 'http://localhost:8080/ssml1ro4/upload/changdi_b04.jpg');
INSERT INTO `changdi` VALUES (57, '2026-04-16 13:24:35', 'CD202604011', '瑜伽舞蹈室', '天河区员村街道社区体育中心3层', '否', 'http://localhost:8080/ssml1ro4/upload/changdi_b05.jpg');
INSERT INTO `changdi` VALUES (58, '2026-04-16 13:24:35', 'CD202604012', '健身器械房', '天河区员村街道社区体育中心2层', '是', 'http://localhost:8080/ssml1ro4/upload/changdi_b06.jpg');
INSERT INTO `changdi` VALUES (59, '2026-04-16 13:24:35', 'CD202604013', '社区会议室101', '越秀区东山街道东华东路社区党群中心1层', '是', 'http://localhost:8080/ssml1ro4/upload/changdi_c01.jpg');
INSERT INTO `changdi` VALUES (60, '2026-04-16 13:24:35', 'CD202604014', '社区会议室202', '越秀区东山街道东华东路社区党群中心2层', '否', 'http://localhost:8080/ssml1ro4/upload/changdi_c02.jpg');
INSERT INTO `changdi` VALUES (61, '2026-04-16 13:24:35', 'CD202604015', '网格议事厅', '越秀区东山街道龟岗大马路66号3层', '是', 'http://localhost:8080/ssml1ro4/upload/changdi_c03.jpg');
INSERT INTO `changdi` VALUES (62, '2026-04-16 13:24:35', 'CD202604016', '志愿者培训教室', '越秀区东山街道寺右新马路42号2层', '是', 'http://localhost:8080/ssml1ro4/upload/changdi_c04.jpg');
INSERT INTO `changdi` VALUES (63, '2026-04-16 13:24:35', 'CD202604017', '社区心理咨询室', '越秀区东山街道中山一路65号1层', '否', 'http://localhost:8080/ssml1ro4/upload/changdi_c05.jpg');
INSERT INTO `changdi` VALUES (64, '2026-04-16 13:24:35', 'CD202604018', '邻里调解室', '越秀区东山街道明月一路19号1层', '是', 'http://localhost:8080/ssml1ro4/upload/changdi_c06.jpg');
INSERT INTO `changdi` VALUES (65, '2026-04-16 13:24:35', 'CD202604019', '非遗展示厅', '荔湾区逢源街道龙津西路社区文化站1层', '否', 'http://localhost:8080/ssml1ro4/upload/changdi_d01.jpg');
INSERT INTO `changdi` VALUES (66, '2026-04-16 13:24:35', 'CD202604020', '粤剧排练厅', '荔湾区逢源街道泮塘五约48号2层', '是', 'http://localhost:8080/ssml1ro4/upload/changdi_d02.jpg');
INSERT INTO `changdi` VALUES (67, '2026-04-16 13:24:35', 'CD202604021', '社区手作工坊', '荔湾区逢源街道恩宁路永庆坊片区3层', '是', 'http://localhost:8080/ssml1ro4/upload/changdi_d03.jpg');
INSERT INTO `changdi` VALUES (68, '2026-04-16 13:24:35', 'CD202604022', '社区电影放映室', '荔湾区逢源街道多宝路86号4层', '否', 'http://localhost:8080/ssml1ro4/upload/changdi_d04.jpg');
INSERT INTO `changdi` VALUES (69, '2026-04-16 13:24:35', 'CD202604023', '儿童绘本活动室', '荔湾区逢源街道文昌南路28号2层', '是', 'http://localhost:8080/ssml1ro4/upload/changdi_d05.jpg');
INSERT INTO `changdi` VALUES (70, '2026-04-16 13:24:35', 'CD202604024', '社区科普教室', '荔湾区逢源街道蓬莱路33号3层', '是', 'http://localhost:8080/ssml1ro4/upload/changdi_d06.jpg');
INSERT INTO `changdi` VALUES (71, '2026-04-16 13:24:35', 'CD202604025', '社区共享厨房', '白云区景泰街道云苑路社区综合服务中心1层', '否', 'http://localhost:8080/ssml1ro4/upload/changdi_e01.jpg');
INSERT INTO `changdi` VALUES (72, '2026-04-16 13:24:35', 'CD202604026', '烘焙实训室', '白云区景泰街道云苑直街21号2层', '是', 'http://localhost:8080/ssml1ro4/upload/changdi_e02.jpg');
INSERT INTO `changdi` VALUES (73, '2026-04-16 13:24:35', 'CD202604027', '公益课堂教室1', '白云区景泰街道金钟横路65号3层', '是', 'http://localhost:8080/ssml1ro4/upload/changdi_e03.jpg');
INSERT INTO `changdi` VALUES (74, '2026-04-16 13:24:35', 'CD202604028', '公益课堂教室2', '白云区景泰街道金钟横路65号3层', '否', 'http://localhost:8080/ssml1ro4/upload/changdi_e04.jpg');
INSERT INTO `changdi` VALUES (75, '2026-04-16 13:24:35', 'CD202604029', '社区合唱排练室', '白云区景泰街道机场路社区文化楼4层', '是', 'http://localhost:8080/ssml1ro4/upload/changdi_e05.jpg');
INSERT INTO `changdi` VALUES (76, '2026-04-16 13:24:35', 'CD202604030', '社区乐器训练室', '白云区景泰街道机场路社区文化楼4层', '是', 'http://localhost:8080/ssml1ro4/upload/changdi_e06.jpg');
INSERT INTO `changdi` VALUES (77, '2026-04-16 13:24:35', 'CD202604031', '居民议事会客厅', '番禺区市桥街道光明北路社区党群中心1层', '否', 'http://localhost:8080/ssml1ro4/upload/changdi_f01.jpg');
INSERT INTO `changdi` VALUES (78, '2026-04-16 13:24:35', 'CD202604032', '居民阅读共享空间', '番禺区市桥街道德兴路88号2层', '是', 'http://localhost:8080/ssml1ro4/upload/changdi_f02.jpg');
INSERT INTO `changdi` VALUES (79, '2026-04-16 13:24:35', 'CD202604033', '妇女儿童活动室', '番禺区市桥街道平康路56号2层', '是', 'http://localhost:8080/ssml1ro4/upload/changdi_f03.jpg');
INSERT INTO `changdi` VALUES (80, '2026-04-16 13:24:35', 'CD202604034', '家庭教育指导室', '番禺区市桥街道环城中路72号3层', '否', 'http://localhost:8080/ssml1ro4/upload/changdi_f04.jpg');
INSERT INTO `changdi` VALUES (81, '2026-04-16 13:24:35', 'CD202604035', '社区应急培训室', '番禺区市桥街道捷进中路11号1层', '是', 'http://localhost:8080/ssml1ro4/upload/changdi_f05.jpg');
INSERT INTO `changdi` VALUES (82, '2026-04-16 13:24:35', 'CD202604036', '消防演练教室', '番禺区市桥街道捷进中路11号1层', '是', 'http://localhost:8080/ssml1ro4/upload/changdi_f06.jpg');
INSERT INTO `changdi` VALUES (83, '2026-04-16 13:24:35', 'CD202604037', '社区屋顶花园活动区', '黄埔区大沙街道港湾路社区服务站屋顶', '否', 'http://localhost:8080/ssml1ro4/upload/changdi_g01.jpg');
INSERT INTO `changdi` VALUES (84, '2026-04-16 13:24:35', 'CD202604038', '社区露天电影广场', '黄埔区大沙街道丰乐中路社区广场', '是', 'http://localhost:8080/ssml1ro4/upload/changdi_g02.jpg');
INSERT INTO `changdi` VALUES (85, '2026-04-16 13:24:35', 'CD202604039', '社区亲子运动场', '黄埔区大沙街道大沙东路文体公园内', '是', 'http://localhost:8080/ssml1ro4/upload/changdi_g03.jpg');
INSERT INTO `changdi` VALUES (86, '2026-04-16 13:24:35', 'CD202604040', '社区健康小屋', '黄埔区大沙街道开创大道社区卫生站旁', '否', 'http://localhost:8080/ssml1ro4/upload/changdi_g04.jpg');
INSERT INTO `changdi` VALUES (87, '2026-04-16 13:24:35', 'CD202604041', '社区智能学习舱', '黄埔区大沙街道科学大道创新社区2层', '是', 'http://localhost:8080/ssml1ro4/upload/changdi_g05.jpg');
INSERT INTO `changdi` VALUES (88, '2026-04-16 13:24:35', 'CD202604042', '社区法律服务室', '黄埔区大沙街道科学大道创新社区1层', '是', 'http://localhost:8080/ssml1ro4/upload/changdi_g06.jpg');
INSERT INTO `changdi` VALUES (89, '2026-04-16 13:24:35', 'CD202604043', '社区长跑集结点', '南沙区黄阁镇麒麟新城全民健身步道北入口', '是', 'http://localhost:8080/ssml1ro4/upload/changdi_h01.jpg');
INSERT INTO `changdi` VALUES (90, '2026-04-16 13:24:35', 'CD202604044', '社区足球训练场', '南沙区黄阁镇凤凰大道体育公园3号场', '否', 'http://localhost:8080/ssml1ro4/upload/changdi_h02.jpg');
INSERT INTO `changdi` VALUES (91, '2026-04-16 13:24:35', 'CD202604045', '社区篮球半场A区', '南沙区黄阁镇市南公路邻里体育公园A区', '是', 'http://localhost:8080/ssml1ro4/upload/changdi_h03.jpg');
INSERT INTO `changdi` VALUES (92, '2026-04-16 13:24:35', 'CD202604046', '社区篮球半场B区', '南沙区黄阁镇市南公路邻里体育公园B区', '否', 'http://localhost:8080/ssml1ro4/upload/changdi_h04.jpg');
INSERT INTO `changdi` VALUES (93, '2026-04-16 13:24:35', 'CD202604047', '社区慢病管理教室', '南沙区黄阁镇进港大道社区健康中心2层', '是', 'http://localhost:8080/ssml1ro4/upload/changdi_h05.jpg');
INSERT INTO `changdi` VALUES (94, '2026-04-16 13:24:35', 'CD202604048', '社区康复训练室', '南沙区黄阁镇进港大道社区健康中心3层', '是', 'http://localhost:8080/ssml1ro4/upload/changdi_h06.jpg');
INSERT INTO `changdi` VALUES (95, '2026-04-16 13:24:35', 'CD202604049', '社区创客实验室', '增城区荔城街道荔景大道青年社区学院4层', '否', 'http://localhost:8080/ssml1ro4/upload/changdi_i01.jpg');
INSERT INTO `changdi` VALUES (96, '2026-04-16 13:24:35', 'CD202604050', '社区就业培训室', '增城区荔城街道荔景大道青年社区学院3层', '是', 'http://localhost:8080/ssml1ro4/upload/changdi_i02.jpg');

-- ----------------------------
-- Table structure for chengguo_pinglun
-- ----------------------------
DROP TABLE IF EXISTS `chengguo_pinglun`;
CREATE TABLE `chengguo_pinglun`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `refid` bigint NOT NULL COMMENT '关联成果ID',
  `userid` bigint NOT NULL COMMENT '评论人ID',
  `nickname` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '评论人昵称',
  `content` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '评论内容',
  `reply` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL COMMENT '管理员回复',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 59 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '成果评论表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of chengguo_pinglun
-- ----------------------------
INSERT INTO `chengguo_pinglun` VALUES (1, '2025-09-16 09:20:00', 1, 10001, '小明同学', '冠军实至名归！原创歌曲真的太好听了', '感谢关注，歌曲MV已在音乐社账号发布');
INSERT INTO `chengguo_pinglun` VALUES (2, '2025-09-16 14:30:00', 1, 10002, '音乐达人', '决赛现场氛围拉满，每个选手都很棒', NULL);
INSERT INTO `chengguo_pinglun` VALUES (3, '2025-09-21 10:15:00', 2, 10003, '新生小李', '迎新晚会太精彩了，特别是那个舞蹈', NULL);
INSERT INTO `chengguo_pinglun` VALUES (4, '2025-09-21 16:45:00', 2, 10004, '艺术团团长', '感谢大家的支持，明年会更好', '期待明年的演出');
INSERT INTO `chengguo_pinglun` VALUES (5, '2025-10-08 15:30:00', 3, 10005, '体院学子', '无人机表演太震撼了，信息工程学院牛', NULL);
INSERT INTO `chengguo_pinglun` VALUES (6, '2025-10-09 08:20:00', 3, 10006, '汉服爱好者', '汉服方阵真的是全场最佳，传统文化yyds', NULL);
INSERT INTO `chengguo_pinglun` VALUES (7, '2025-10-13 11:00:00', 4, 10007, '手工爱好者', '剪纸艺术太美了，希望以后多办这样的活动', '已纳入下学期非遗体验计划');
INSERT INTO `chengguo_pinglun` VALUES (8, '2025-10-19 09:40:00', 5, 10008, '辩论小白', '辩论赛全程直播看了，经济学院太厉害了', NULL);
INSERT INTO `chengguo_pinglun` VALUES (9, '2025-10-26 14:20:00', 6, 10009, '志愿者小张', '3000小时的服务时长，大家辛苦了', NULL);
INSERT INTO `chengguo_pinglun` VALUES (10, '2025-10-26 20:10:00', 6, 10010, '社区王阿姨', '感谢同学们来我们社区做志愿服务', '应该的，以后还会常来');
INSERT INTO `chengguo_pinglun` VALUES (11, '2025-11-02 10:30:00', 7, 10011, '摄影爱好者', '420幅作品，每一幅都是用心之作', NULL);
INSERT INTO `chengguo_pinglun` VALUES (12, '2025-11-03 16:50:00', 7, 10012, '美术生', '获奖作品已经在图书馆展出了，快去打卡', '周末去看了，真的很棒');
INSERT INTO `chengguo_pinglun` VALUES (13, '2025-11-09 12:00:00', 8, 10013, '篮球迷', '亚军也是英雄！明年一定夺冠', NULL);
INSERT INTO `chengguo_pinglun` VALUES (14, '2025-11-09 18:30:00', 8, 10014, '张伟', '感谢大家的支持，我们会继续努力的', '队长加油，明年看你的');
INSERT INTO `chengguo_pinglun` VALUES (15, '2025-11-16 09:15:00', 9, 10015, '陶艺新手', '第一次做陶瓷，虽然歪歪扭扭的但很开心', '每个作品都有独特的美');
INSERT INTO `chengguo_pinglun` VALUES (16, '2025-11-23 11:20:00', 10, 10016, '英语课代表', '用英语讲中国故事，这个主题太好了', NULL);
INSERT INTO `chengguo_pinglun` VALUES (17, '2025-11-30 15:40:00', 11, 10017, '环保达人', '垃圾分类从校园做起，带动全社会', NULL);
INSERT INTO `chengguo_pinglun` VALUES (18, '2025-12-06 09:30:00', 12, 10018, '文艺委员', '文化艺术节每年最期待的盛事', '今年节目单已出，都很精彩');
INSERT INTO `chengguo_pinglun` VALUES (19, '2025-12-11 14:10:00', 13, 10019, '长跑爱好者', '18分32秒，这个成绩太强了', NULL);
INSERT INTO `chengguo_pinglun` VALUES (20, '2025-12-19 10:50:00', 14, 10020, '美术学院小刘', '手绘地图册太精致了，三个月的心血', '已收藏一本，值得珍藏');
INSERT INTO `chengguo_pinglun` VALUES (21, '2025-12-23 08:40:00', 15, 10021, '数学学院', '全国一等奖，为我们学院感到骄傲', NULL);
INSERT INTO `chengguo_pinglun` VALUES (22, '2025-12-29 16:20:00', 16, 10022, '爱心人士', '800件冬衣，1200册书，满满的温暖', NULL);
INSERT INTO `chengguo_pinglun` VALUES (23, '2026-01-06 11:30:00', 17, 10023, '跨年达人', '民乐团的春节序曲听哭了，太有年味了', NULL);
INSERT INTO `chengguo_pinglun` VALUES (24, '2026-01-11 09:00:00', 18, 10024, '羽毛球小王子', '决赛现场座无虚席，气氛太好了', '明年一定要去现场');
INSERT INTO `chengguo_pinglun` VALUES (25, '2026-01-19 14:30:00', 19, 10025, '传统文化爱好者', '中国结编织课太有意思了，想继续学', '下期课程预计在三月份开放报名');
INSERT INTO `chengguo_pinglun` VALUES (26, '2026-01-23 10:20:00', 20, 10026, '创业小白', '45个项目，12个专利，太厉害了', NULL);
INSERT INTO `chengguo_pinglun` VALUES (27, '2026-03-01 09:10:00', 21, 10027, '青年志愿者', '100场志愿活动，全年计划太充实了', NULL);
INSERT INTO `chengguo_pinglun` VALUES (28, '2026-03-06 15:40:00', 22, 10028, '合唱团粉丝', '在希望的田野上，这首经典永不过时', NULL);
INSERT INTO `chengguo_pinglun` VALUES (29, '2026-03-11 11:20:00', 23, 10029, '足球迷', '14粒进球，李飞同学就是校园梅西', NULL);
INSERT INTO `chengguo_pinglun` VALUES (30, '2026-03-16 10:00:00', 24, 10030, '环保女孩', '旧衣改造太有创意了，我也要做环保袋', '课程作品已上传社团公众号');
INSERT INTO `chengguo_pinglun` VALUES (31, '2026-03-21 14:50:00', 25, 10031, '科技宅', '服务陪伴机器人好可爱，想拥有一台', NULL);
INSERT INTO `chengguo_pinglun` VALUES (32, '2026-03-26 09:30:00', 26, 10032, '社工学子', '关爱孤寡老人是我们应该做的', NULL);
INSERT INTO `chengguo_pinglun` VALUES (33, '2026-03-29 16:10:00', 27, 10033, '话剧迷', '首演三场座无虚席，没抢到最后场的票', '可以考虑加演一场');
INSERT INTO `chengguo_pinglun` VALUES (34, '2026-04-02 10:40:00', 28, 10034, '乒乓达人', '4:2逆转，周磊太厉害了', NULL);
INSERT INTO `chengguo_pinglun` VALUES (35, '2026-04-06 13:20:00', 29, 10035, '文学少女', '手抄报和书签都好精致，想去图书馆看展', '展览持续到本月底');
INSERT INTO `chengguo_pinglun` VALUES (36, '2026-04-11 09:50:00', 30, 10036, '英语学霸', '全国特等奖，历史性的突破', '郑晓同学是我们的骄傲');
INSERT INTO `chengguo_pinglun` VALUES (37, '2026-04-16 15:30:00', 31, 10037, '绿色使者', '250棵树，校园越来越美了', NULL);
INSERT INTO `chengguo_pinglun` VALUES (38, '2026-04-19 11:00:00', 32, 10038, '舞蹈爱好者', '街舞队的表演太炸了，现场燃爆了', NULL);
INSERT INTO `chengguo_pinglun` VALUES (39, '2026-04-21 14:40:00', 33, 10039, '排球粉丝', '黄丽同学最佳进攻，实至名归', NULL);
INSERT INTO `chengguo_pinglun` VALUES (40, '2026-04-23 10:20:00', 34, 10040, '纸艺达人', '衍纸作品太精细了，每个细节都是功夫', '社团正在招新，欢迎加入');
INSERT INTO `chengguo_pinglun` VALUES (41, '2026-04-26 16:00:00', 35, 10041, '学术狂人', '3件全国一等奖，创历史新高', NULL);
INSERT INTO `chengguo_pinglun` VALUES (42, '2026-04-29 09:10:00', 36, 10042, '热血青年', '350人献血11万毫升，为师生们点赞', NULL);
INSERT INTO `chengguo_pinglun` VALUES (43, '2026-05-02 14:30:00', 37, 10043, '文艺青年', '青春追梦人，全场最佳节目', '信息工程学院yyds');
INSERT INTO `chengguo_pinglun` VALUES (44, '2026-05-05 11:40:00', 38, 10044, '户外爱好者', '定向越野太好玩了，明年我也要参加', NULL);
INSERT INTO `chengguo_pinglun` VALUES (45, '2026-05-07 09:20:00', 39, 10045, '手工小姐姐', '扎染作品每一件都是独一无二的艺术品', NULL);
INSERT INTO `chengguo_pinglun` VALUES (46, '2026-05-09 15:50:00', 40, 10046, '毕业班学长', 'AI智能助教系统，毕业后想创业这个', NULL);
INSERT INTO `chengguo_pinglun` VALUES (47, '2026-05-11 10:30:00', 41, 10047, '心理委员', '800人次参与，心理健康真的很重要', '学校已增设心理咨询热线');
INSERT INTO `chengguo_pinglun` VALUES (48, '2026-05-13 14:20:00', 42, 10048, '民谣老青年', '同桌的你，唱出了多少人的青春回忆', NULL);
INSERT INTO `chengguo_pinglun` VALUES (49, '2026-05-15 09:40:00', 43, 10049, '太极小白', '太极剑好优雅，想学但感觉很难', '太极协会每周三下午有体验课');
INSERT INTO `chengguo_pinglun` VALUES (50, '2026-05-17 16:30:00', 44, 10050, '皮具爱好者', '手工皮具钱包太精致了，比买的还好用', NULL);
INSERT INTO `chengguo_pinglun` VALUES (51, '2026-05-19 11:10:00', 45, 10001, '教育学子', '全国一等奖，师范生太牛了', NULL);
INSERT INTO `chengguo_pinglun` VALUES (52, '2026-05-21 14:00:00', 46, 10002, '公益达人', '3200元善款，每一分都是爱心', NULL);
INSERT INTO `chengguo_pinglun` VALUES (53, '2026-05-23 10:50:00', 47, 10003, '毕业生', '24小时5万播放量，我们的青春被记录了', 'MV链接已转发到班级群');
INSERT INTO `chengguo_pinglun` VALUES (54, '2026-05-23 18:20:00', 47, 10004, '传媒学子', '不说再见，但毕业真的要再见了', '泪目了');
INSERT INTO `chengguo_pinglun` VALUES (55, '2026-05-25 09:30:00', 48, 10005, '游泳健将', '8个项目60多人，游泳比赛越来越受欢迎', NULL);
INSERT INTO `chengguo_pinglun` VALUES (56, '2026-05-27 14:40:00', 49, 10006, '化学女孩', '用专业知识做手工皂，学以致用的典范', '成品已上架社团义卖摊位');
INSERT INTO `chengguo_pinglun` VALUES (57, '2026-05-29 10:15:00', 50, 10007, '电竞少年', '超新星战队冠军！计算机学院电竞实力杠杠的', NULL);
INSERT INTO `chengguo_pinglun` VALUES (58, '2026-05-29 16:30:00', 50, 10008, '游戏达人', '32支队伍参赛，这个规模比想象中大', NULL);

-- ----------------------------
-- Table structure for chengguo_zhanshi
-- ----------------------------
DROP TABLE IF EXISTS `chengguo_zhanshi`;
CREATE TABLE `chengguo_zhanshi`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `biaoti` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '展示标题',
  `leixing` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '其他' COMMENT '活动类型(文艺/体育/手工等)',
  `jianjie` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL COMMENT '活动简介',
  `tupian` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '展示图片/视频封面',
  `shipin` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '展示视频',
  `liulanliang` int NULL DEFAULT 0 COMMENT '浏览量',
  `dianzanliang` int NULL DEFAULT 0 COMMENT '点赞量',
  `zhiding` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '否' COMMENT '是否置顶推荐',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 51 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '成果展示' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of chengguo_zhanshi
-- ----------------------------
INSERT INTO `chengguo_zhanshi` VALUES (1, '2025-09-15 10:30:00', '校园十佳歌手大赛决赛精彩回顾', '文艺', '本届校园十佳歌手大赛历时两个月，从初赛、复赛到半决赛共有超过200名同学参与。决赛现场10位选手倾情献唱，最终来自计算机科学专业的大三学生李明以一首原创歌曲斩获冠军。', 'https://picsum.photos/seed/campus_showcase_01/800/600', '', 1283, 256, '是');
INSERT INTO `chengguo_zhanshi` VALUES (2, '2025-09-20 14:00:00', '迎新晚会节目集锦——青春启航', '文艺', '2025级迎新晚会在学校大礼堂隆重举行，各学院精心准备了舞蹈、小品、合唱等15个节目，充分展现了新生的青春活力和创造力。', 'https://picsum.photos/seed/campus_showcase_02/800/600', '', 987, 189, '否');
INSERT INTO `chengguo_zhanshi` VALUES (3, '2025-10-08 09:15:00', '校运会开幕式——各学院方阵创意展示', '体育', '本年度校运会开幕式上，22个学院代表方阵以各具特色的创意入场，其中信息工程学院的无人机编队表演和艺术学院的汉服方阵成为全场焦点。', 'https://picsum.photos/seed/campus_showcase_03/800/600', '', 2105, 412, '是');
INSERT INTO `chengguo_zhanshi` VALUES (4, '2025-10-12 16:40:00', '传统剪纸艺术进校园——非遗文化体验活动', '手工', '学校邀请省级非遗传承人张秀芳老师来校开展剪纸艺术工作坊，50余名同学亲身体验了传统剪纸的制作过程，完成作品80余幅。', 'https://picsum.photos/seed/campus_showcase_04/800/600', '', 654, 143, '否');
INSERT INTO `chengguo_zhanshi` VALUES (5, '2025-10-18 11:20:00', '大学生辩论赛冠军争夺战回顾', '学术', '本届大学生辩论赛以人工智能是否将取代人类工作为辩题，经过五轮激烈角逐，经济学院代表队最终夺冠，最佳辩手由法学院的王芳同学获得。', 'https://picsum.photos/seed/campus_showcase_05/800/600', '', 876, 201, '否');
INSERT INTO `chengguo_zhanshi` VALUES (6, '2025-10-25 08:50:00', '社区志愿服务月活动总结', '志愿服务', '十月份志愿服务月期间，全校共有600余名师生参与社区志愿服务活动，累计服务时长超过3000小时，覆盖周边5个社区。', 'https://picsum.photos/seed/campus_showcase_06/800/600', '', 542, 98, '否');
INSERT INTO `chengguo_zhanshi` VALUES (7, '2025-11-01 13:30:00', '第三届校园摄影大赛获奖作品展示', '文艺', '第三届校园摄影大赛共收到参赛作品420余幅，经过专业评审，最终评选出一等奖3名、二等奖8名、三等奖15名。作品以校园风光和人文纪实为主。', 'https://picsum.photos/seed/campus_showcase_07/800/600', '', 1567, 334, '是');
INSERT INTO `chengguo_zhanshi` VALUES (8, '2025-11-08 10:00:00', '校篮球队勇夺省级联赛亚军', '体育', '我校篮球队在2025年省级大学生篮球联赛中一路过关斩将，最终在决赛中以68:72惜败，获得亚军。队长张伟同学场均贡献22.5分，入选赛事最佳阵容。', 'https://picsum.photos/seed/campus_showcase_08/800/600', '', 1890, 387, '是');
INSERT INTO `chengguo_zhanshi` VALUES (9, '2025-11-15 15:20:00', '手工陶艺工坊——同学们的首件陶瓷作品', '手工', '艺术学院陶艺实验室面向全校开放体验课程，为期两周的活动吸引了120名同学参与，每人完成了一件手工陶瓷作品，涵盖茶杯、花瓶、碗等多种器型。', 'https://picsum.photos/seed/campus_showcase_09/800/600', '', 432, 87, '否');
INSERT INTO `chengguo_zhanshi` VALUES (10, '2025-11-22 09:40:00', '英语演讲比赛决赛——用世界语言讲中国故事', '学术', '第十届英语演讲比赛以文化传承与创新为主题，参赛选手用流利的英语讲述中国文化故事。外国语学院的刘洋同学凭借京剧的时尚表达获得特等奖。', 'https://picsum.photos/seed/campus_showcase_10/800/600', '', 723, 156, '否');
INSERT INTO `chengguo_zhanshi` VALUES (11, '2025-11-29 14:10:00', '校园垃圾分类科普宣传成果展', '志愿服务', '环保社团组织的绿色校园垃圾分类科普宣传活动，通过海报展示、互动游戏和知识竞赛等形式，覆盖全校85%以上的师生，有效提升了垃圾分类意识。', 'https://picsum.photos/seed/campus_showcase_11/800/600', '', 389, 72, '否');
INSERT INTO `chengguo_zhanshi` VALUES (12, '2025-12-05 16:50:00', '校园文化艺术节开幕式大型文艺汇演', '文艺', '一年一度的校园文化艺术节正式拉开帷幕，开幕式汇演包含民族舞蹈、交响乐演奏、诗朗诵等多个节目，展现了学校深厚的文化底蕴。', 'https://picsum.photos/seed/campus_showcase_12/800/600', '', 1456, 298, '否');
INSERT INTO `chengguo_zhanshi` VALUES (13, '2025-12-10 11:30:00', '冬季长跑比赛——用脚步丈量校园', '体育', '第五届冬季校园长跑比赛在田径场举行，男子组5公里冠军由体育学院赵强同学以18分32秒的成绩获得，女子组3公里冠军为教育学院的陈静同学。', 'https://picsum.photos/seed/campus_showcase_13/800/600', '', 612, 124, '否');
INSERT INTO `chengguo_zhanshi` VALUES (14, '2025-12-18 08:20:00', '学生手绘校园地图册发布', '手工', '由美术学院20名学生耗时三个月手绘完成的校园地图册正式发布。地图册包含校园建筑、景观、植物等精细手绘插画40余幅，兼具实用性和艺术性。', 'https://picsum.photos/seed/campus_showcase_14/800/600', '', 891, 203, '否');
INSERT INTO `chengguo_zhanshi` VALUES (15, '2025-12-22 15:40:00', '大学生数学建模竞赛全国一等奖获奖团队', '学术', '由数学科学学院三名本科生组成的参赛队在全国大学生数学建模竞赛中荣获全国一等奖，他们建立的优化模型为解决城市交通拥堵问题提供了新思路。', 'https://picsum.photos/seed/campus_showcase_15/800/600', '', 1034, 245, '是');
INSERT INTO `chengguo_zhanshi` VALUES (16, '2025-12-28 10:15:00', '暖冬行动——师生为山区孩子送温暖', '志愿服务', '学校工会和学生会联合发起暖冬行动，共募集冬衣800余件、书籍1200余册及学习用品若干，全部捐赠给西部山区的三所小学。', 'https://picsum.photos/seed/campus_showcase_16/800/600', '', 765, 167, '否');
INSERT INTO `chengguo_zhanshi` VALUES (17, '2026-01-05 13:00:00', '元旦晚会精彩节目回顾——辞旧迎新', '文艺', '元旦晚会上各社团联袂献艺，街舞社的齐舞表演、动漫社的cosplay走秀和民乐团的合奏春节序曲等节目赢得了阵阵掌声。', 'https://picsum.photos/seed/campus_showcase_17/800/600', '', 1123, 234, '否');
INSERT INTO `chengguo_zhanshi` VALUES (18, '2026-01-10 09:30:00', '校园羽毛球锦标赛圆满收官', '体育', '为期一周的校园羽毛球锦标赛共设男单、女单、男双、女双和混双五个项目，吸引了150余名羽毛球爱好者参赛，决赛现场座无虚席。', 'https://picsum.photos/seed/campus_showcase_18/800/600', '', 534, 96, '否');
INSERT INTO `chengguo_zhanshi` VALUES (19, '2026-01-18 14:50:00', '中国结编织工作坊——指尖上的传统之美', '手工', '传统文化社团邀请手工达人孙丽同学开设中国结编织课程，从基础平结到复杂的盘长结，25名学员在四次课程后都能独立完成精美的中国结作品。', 'https://picsum.photos/seed/campus_showcase_19/800/600', '', 345, 78, '否');
INSERT INTO `chengguo_zhanshi` VALUES (20, '2026-01-22 11:10:00', '大学生创新创业项目结题成果展', '学术', '2025年度大学生创新创业训练计划共有45个项目顺利结题，涵盖智能硬件、在线教育、文化创意等多个领域，其中12个项目已获得专利受理。', 'https://picsum.photos/seed/campus_showcase_20/800/600', '', 967, 210, '是');
INSERT INTO `chengguo_zhanshi` VALUES (21, '2026-02-28 08:40:00', '学雷锋志愿服务月启动仪式', '志愿服务', '三月学雷锋月启动仪式上，校青年志愿者协会发布了全年志愿服务计划，预计全年将组织超过100场志愿活动，涵盖支教、环保、助老等多个方向。', 'https://picsum.photos/seed/campus_showcase_21/800/600', '', 456, 89, '否');
INSERT INTO `chengguo_zhanshi` VALUES (22, '2026-03-05 16:20:00', '校园春季合唱比赛——歌声里的青春', '文艺', '唱响春天校园合唱比赛吸引了18个学院代表队的参与，各队自选曲目涵盖经典红歌、流行歌曲和原创曲目，最终音乐学院合唱团以获得一等奖。', 'https://picsum.photos/seed/campus_showcase_22/800/600', '', 1345, 278, '否');
INSERT INTO `chengguo_zhanshi` VALUES (23, '2026-03-10 10:30:00', '春季校园足球联赛精彩瞬间', '体育', '春季校园足球联赛小组赛阶段共进行了36场比赛，进球数达到128个。机械工程学院队以全胜战绩挺进半决赛，前锋李飞同学以14粒进球领跑射手榜。', 'https://picsum.photos/seed/campus_showcase_23/800/600', '', 876, 189, '否');
INSERT INTO `chengguo_zhanshi` VALUES (24, '2026-03-15 13:50:00', '布艺手工课程——旧衣改造创意设计', '手工', '设计学院开展的旧物新生布艺手工课程，引导同学们将废旧衣物改造成环保袋、杯垫、抱枕等生活用品，共完成作品200余件。', 'https://picsum.photos/seed/campus_showcase_24/800/600', '', 523, 112, '否');
INSERT INTO `chengguo_zhanshi` VALUES (25, '2026-03-20 09:00:00', '学术科技节之机器人展示体验活动', '学术', '学术科技节期间，工程实训中心展出了学生自主设计制作的6款机器人，包括扫地机器人、巡检机器人和服务陪伴机器人，吸引了众多同学前来体验互动。', 'https://picsum.photos/seed/campus_showcase_25/800/600', '', 1678, 356, '是');
INSERT INTO `chengguo_zhanshi` VALUES (26, '2026-03-25 15:30:00', '关爱孤寡老人——走进社区送温暖', '志愿服务', '社工学院组织30名志愿者走进周边社区，为15户孤寡老人送去生活用品和陪伴服务，帮助打扫卫生、整理房间，并为老人们表演了精心准备的小节目。', 'https://picsum.photos/seed/campus_showcase_26/800/600', '', 412, 87, '否');
INSERT INTO `chengguo_zhanshi` VALUES (27, '2026-03-28 11:40:00', '校园原创话剧青春答卷首演成功', '文艺', '由学生自编自导自演的原创话剧青春答卷在学校艺术中心首演，该剧以大学生真实生活为背景，讲述了四个室友从入学到毕业的成长故事，首演三场座无虚席。', 'https://picsum.photos/seed/campus_showcase_27/800/600', '', 1890, 423, '是');
INSERT INTO `chengguo_zhanshi` VALUES (28, '2026-04-01 08:15:00', '校园乒乓球争霸赛——谁是球王', '体育', '校园乒乓球争霸赛经过三轮淘汰赛决出最终球王，来自材料学院的周磊同学在决赛中4:2逆转卫冕冠军，夺得个人首个校园乒乓球冠军头衔。', 'https://picsum.photos/seed/campus_showcase_28/800/600', '', 567, 134, '否');
INSERT INTO `chengguo_zhanshi` VALUES (29, '2026-04-05 14:20:00', '清明主题手抄报与书签制作活动', '手工', '图书馆联合文学社举办了清明主题手抄报和书签制作活动，同学们以经典古诗词为灵感，创作了80余幅精美的手抄报和手绘书签。', 'https://picsum.photos/seed/campus_showcase_29/800/600', '', 298, 65, '否');
INSERT INTO `chengguo_zhanshi` VALUES (30, '2026-04-10 10:00:00', '全国大学英语竞赛获奖学子风采', '学术', '在2025年全国大学生英语竞赛中，我校共有8名同学获奖，其中外国语学院的郑晓同学获得非英语专业组全国特等奖，实现了我校在该赛事中的历史性突破。', 'https://picsum.photos/seed/campus_showcase_30/800/600', '', 1123, 267, '否');
INSERT INTO `chengguo_zhanshi` VALUES (31, '2026-04-15 16:30:00', '义务植树活动——为校园添一抹新绿', '志愿服务', '校团委组织200余名师生参与校园及周边植树活动，共栽种樱花树30棵、桂花树20棵及各色花卉苗木200余株，进一步美化了校园生态环境。', 'https://picsum.photos/seed/campus_showcase_31/800/600', '', 634, 145, '否');
INSERT INTO `chengguo_zhanshi` VALUES (32, '2026-04-18 09:20:00', '校园舞蹈大赛——舞动青春', '文艺', '第五届校园舞蹈大赛设有民族舞、现代舞、街舞和拉丁舞四个组别，共26支队伍参赛。体育学院街舞队以高难度动作和完美编排获得全场最高分。', 'https://picsum.photos/seed/campus_showcase_32/800/600', '', 1456, 312, '是');
INSERT INTO `chengguo_zhanshi` VALUES (33, '2026-04-20 13:40:00', '女子排球邀请赛——拼搏到底', '体育', '校女子排球队在市级高校排球邀请赛中表现优异，小组赛中以4胜1负的战绩出线，最终获得季军。主攻手黄丽同学获评最佳进攻球员。', 'https://picsum.photos/seed/campus_showcase_33/800/600', '', 723, 156, '否');
INSERT INTO `chengguo_zhanshi` VALUES (34, '2026-04-22 11:00:00', '衍纸艺术展——纸艺的无限可能', '手工', '美术学院衍纸社团举办的春季衍纸艺术展展出作品60余幅，涵盖装饰画、立体摆件和首饰等多个品类，精美细腻的工艺让参观者赞叹不已。', 'https://picsum.photos/seed/campus_showcase_34/800/600', '', 456, 98, '否');
INSERT INTO `chengguo_zhanshi` VALUES (35, '2026-04-25 15:10:00', '挑战杯课外学术科技作品竞赛获奖展示', '学术', '我校选送的15件作品在第19届挑战杯全国大学生课外学术科技作品竞赛中取得优异成绩，其中3件获全国一等奖、5件获二等奖，获奖数量创历史新高。', 'https://picsum.photos/seed/campus_showcase_35/800/600', '', 2034, 445, '是');
INSERT INTO `chengguo_zhanshi` VALUES (36, '2026-04-28 08:30:00', '无偿献血活动——热血传递爱心', '志愿服务', '校红十字会联合市中心血站开展的无偿献血活动吸引了350余名师生参与，共采集血液112000毫升，较去年增长15%。', 'https://picsum.photos/seed/campus_showcase_36/800/600', '', 812, 198, '否');
INSERT INTO `chengguo_zhanshi` VALUES (37, '2026-05-01 14:00:00', '五四青年节文艺汇演——青春告白祖国', '文艺', '为庆祝五四青年节，学校举办了青春告白祖国主题文艺汇演，各学院选送的20个节目精彩纷呈，其中信息工程学院的大型歌舞获得观众最喜爱节目奖。', 'https://picsum.photos/seed/campus_showcase_37/800/600', '', 1678, 367, '是');
INSERT INTO `chengguo_zhanshi` VALUES (38, '2026-05-04 10:40:00', '校园定向越野赛——智力与体力的双重挑战', '体育', '校园定向越野赛设置12个打卡点，参赛选手需要在最短时间内找到所有打卡点并完成指定任务。由体育教育学院组成的三支队伍包揽了前三名。', 'https://picsum.photos/seed/campus_showcase_38/800/600', '', 534, 112, '否');
INSERT INTO `chengguo_zhanshi` VALUES (39, '2026-05-06 16:15:00', '扎染体验课——蓝与白的艺术碰撞', '手工', '艺术学院非遗工坊开设了扎染体验课，从布料扎法到靛蓝染色，40名学员在老师的指导下完成了各自的扎染作品，围巾、T恤和桌布等作品色彩斑斓。', 'https://picsum.photos/seed/campus_showcase_39/800/600', '', 378, 82, '否');
INSERT INTO `chengguo_zhanshi` VALUES (40, '2026-05-08 09:50:00', '优秀毕业设计抢先看——2026届毕业成果展', '学术', '2026届毕业设计中期检查中涌现出一批优秀作品：建筑学院的微型社区规划模型、计算机学院的AI智能助教系统、传媒学院的交互式数据新闻等。', 'https://picsum.photos/seed/campus_showcase_40/800/600', '', 1345, 289, '否');
INSERT INTO `chengguo_zhanshi` VALUES (41, '2026-05-10 13:20:00', '心理健康月主题宣传活动成果', '志愿服务', '心理协会在心理健康月期间开展了倾听你我主题活动，包括心理健康讲座、心理沙龙、解压游园会等系列活动，参与师生超过800人次。', 'https://picsum.photos/seed/campus_showcase_41/800/600', '', 567, 123, '否');
INSERT INTO `chengguo_zhanshi` VALUES (42, '2026-05-12 11:30:00', '校园民谣吉他弹唱会——那些年的歌声', '文艺', '吉他社在草坪上举办了民谣吉他弹唱会，以那些年为主题，演唱了同桌的你、睡在我上铺的兄弟等经典校园民谣，吸引了300余名师生驻足聆听。', 'https://picsum.photos/seed/campus_showcase_42/800/600', '', 945, 210, '否');
INSERT INTO `chengguo_zhanshi` VALUES (43, '2026-05-14 15:50:00', '校园太极剑比赛——刚柔并济', '体育', '体育教学部举办的校园太极剑比赛吸引了60余名太极爱好者参赛，选手们分别展示了二十四式太极剑和四十二式太极剑套路。', 'https://picsum.photos/seed/campus_showcase_43/800/600', '', 423, 95, '否');
INSERT INTO `chengguo_zhanshi` VALUES (44, '2026-05-16 08:40:00', '学生手工皮具作品展——匠心手作', '手工', '手工皮具社团期末作品展展出了同学们在学期内制作的钱包、卡包、笔记本封面和腰带等皮具作品50余件，每件作品都体现了同学们的耐心和匠心。', 'https://picsum.photos/seed/campus_showcase_44/800/600', '', 389, 87, '否');
INSERT INTO `chengguo_zhanshi` VALUES (45, '2026-05-18 14:10:00', '全国师范生教学技能大赛获奖展示', '学术', '教育科学学院选派的5名师范生在全国师范生教学技能大赛中全部获奖，其中李晓萌同学凭借生动有趣的初中生物微课展示获得全国一等奖。', 'https://picsum.photos/seed/campus_showcase_45/800/600', '', 876, 198, '否');
INSERT INTO `chengguo_zhanshi` VALUES (46, '2026-05-20 10:20:00', '爱心义卖活动——善款助力乡村教育', '志愿服务', '学生会组织的爱心义卖活动共募集善款3200余元，所有善款将用于资助西部乡村学校购买图书和学习用品。', 'https://picsum.photos/seed/campus_showcase_46/800/600', '', 512, 115, '否');
INSERT INTO `chengguo_zhanshi` VALUES (47, '2026-05-22 16:30:00', '毕业季MV不说再见——属于我们的青春纪念', '文艺', '传媒学院毕业生自主创作的毕业MV不说再见在校园各大平台上线后24小时内播放量突破5万次，歌曲以校园四季风景为背景，记录了大学四年的点点滴滴。', 'https://picsum.photos/seed/campus_showcase_47/800/600', '', 5230, 1089, '是');
INSERT INTO `chengguo_zhanshi` VALUES (48, '2026-05-24 09:00:00', '校园游泳锦标赛——碧波竞渡', '体育', '校游泳馆承办了年度校园游泳锦标赛，设有自由泳、蛙泳、蝶泳和仰泳四个泳姿的男女组别共8个项目，60余名游泳选手在水中展开激烈角逐。', 'https://picsum.photos/seed/campus_showcase_48/800/600', '', 678, 145, '否');
INSERT INTO `chengguo_zhanshi` VALUES (49, '2026-05-26 13:30:00', '手工皂制作工坊——天然护肤新体验', '手工', '化学学院社团利用专业知识开设了手工皂制作工坊，同学们学习冷制皂的原理和技法，选用橄榄油、椰子油和天然植物精油制作手工皂。', 'https://picsum.photos/seed/campus_showcase_49/800/600', '', 345, 76, '否');
INSERT INTO `chengguo_zhanshi` VALUES (50, '2026-05-28 11:50:00', '校园电子竞技友谊赛——峡谷对决', '体育', '由学生自主组织的校园电子竞技友谊赛吸引了32支队伍报名参赛，比赛项目涵盖英雄联盟和王者荣耀。最终由计算机学院组成的超新星战队获得总冠军。', 'https://picsum.photos/seed/campus_showcase_50/800/600', '', 1567, 380, '否');

-- ----------------------------
-- Table structure for config
-- ----------------------------
DROP TABLE IF EXISTS `config`;
CREATE TABLE `config`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `name` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '配置参数名称',
  `value` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '配置参数值',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 4 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci COMMENT = '配置文件' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of config
-- ----------------------------
INSERT INTO `config` VALUES (1, 'picture1', 'http://localhost:8080/ssml1ro4/upload/picture1.jpg');
INSERT INTO `config` VALUES (2, 'picture2', 'http://localhost:8080/ssml1ro4/upload/picture2.jpg');
INSERT INTO `config` VALUES (3, 'picture3', 'http://localhost:8080/ssml1ro4/upload/picture3.jpg');

-- ----------------------------
-- Table structure for forum_bankuai
-- ----------------------------
DROP TABLE IF EXISTS `forum_bankuai`;
CREATE TABLE `forum_bankuai`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `mingcheng` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '板块名称',
  `miaoshu` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '板块描述',
  `paixu` int NULL DEFAULT 0 COMMENT '排序',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 4 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '论坛板块' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of forum_bankuai
-- ----------------------------
INSERT INTO `forum_bankuai` VALUES (1, '2026-04-14 21:32:10', '活动交流', '社区内各个线上下线活动的讨论集散地', 1);
INSERT INTO `forum_bankuai` VALUES (2, '2026-04-14 21:32:10', '建议反馈', '对物业和社区管理的意见建议', 2);
INSERT INTO `forum_bankuai` VALUES (3, '2026-04-14 21:32:10', '兴趣圈子', '寻找志同道合的邻居', 3);

-- ----------------------------
-- Table structure for forum_tiezi
-- ----------------------------
DROP TABLE IF EXISTS `forum_tiezi`;
CREATE TABLE `forum_tiezi`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `bankuai_id` bigint NOT NULL COMMENT '所属板块',
  `title` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '帖子标题',
  `content` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '帖子内容',
  `parentid` bigint NULL DEFAULT 0 COMMENT '父节点id(如果用于回帖的设计,0为主帖)',
  `userid` bigint NOT NULL COMMENT '发布者ID',
  `username` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '发布者昵称',
  `isdone` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '开放' COMMENT '状态(开放/关闭)',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1776320014088 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '社区论坛帖子' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of forum_tiezi
-- ----------------------------
INSERT INTO `forum_tiezi` VALUES (1, '2026-04-16 12:32:02', 1, '周末运动会报名和分组建议 #1', '大家好，这次运动会如果按楼栋分组会更方便，接力赛和拔河项目也更好组织。欢迎大家留言说说自己的想法。 这条帖子是测试数据，用于展示列表、分页和回复功能。', 0, 11, '薛浩', '开放');
INSERT INTO `forum_tiezi` VALUES (2, '2026-04-16 12:32:02', 1, '本周读书分享会讨论帖 #2', '读书分享会定在周五晚上，推荐大家提前准备一本最近在看的书，现场可以交换读后感。 这条帖子是测试数据，用于展示列表、分页和回复功能。', 0, 12, '韩妍', '开放');
INSERT INTO `forum_tiezi` VALUES (3, '2026-04-16 12:32:02', 2, '小区电梯维保情况反馈 #3', '今天早上1号楼电梯运行有轻微异响，已经联系物业登记，建议晚高峰前再做一次检查。 这条帖子是测试数据，用于展示列表、分页和回复功能。', 0, 13, '郑宏', '开放');
INSERT INTO `forum_tiezi` VALUES (4, '2026-04-16 12:32:02', 2, '地下车库照明优化建议 #4', '车库南侧拐角处灯光偏暗，晚上骑车经过不太安全，建议增加感应灯或调整照明角度。 这条帖子是测试数据，用于展示列表、分页和回复功能。', 0, 14, '苏紫萱', '开放');
INSERT INTO `forum_tiezi` VALUES (5, '2026-04-16 12:32:02', 3, '阳台种花经验交流 #5', '我最近在阳台种了月季和薄荷，发现通风和光照很重要，大家可以分享一下自己种得比较好的品种。 这条帖子是测试数据，用于展示列表、分页和回复功能。', 0, 15, '黎梓豪', '开放');
INSERT INTO `forum_tiezi` VALUES (6, '2026-04-16 12:32:02', 3, '有没有一起学摄影的邻居 #6', '最近想练习手机摄影，尤其是夜景和人像，有没有住附近的朋友愿意周末一起交流？ 这条帖子是测试数据，用于展示列表、分页和回复功能。', 0, 16, '曹玲', '开放');
INSERT INTO `forum_tiezi` VALUES (7, '2026-04-16 12:32:02', 1, '周末运动会报名和分组建议 #7', '大家好，这次运动会如果按楼栋分组会更方便，接力赛和拔河项目也更好组织。欢迎大家留言说说自己的想法。 这条帖子是测试数据，用于展示列表、分页和回复功能。', 0, 11, '薛浩', '开放');
INSERT INTO `forum_tiezi` VALUES (8, '2026-04-16 12:32:02', 1, '本周读书分享会讨论帖 #8', '读书分享会定在周五晚上，推荐大家提前准备一本最近在看的书，现场可以交换读后感。 这条帖子是测试数据，用于展示列表、分页和回复功能。', 0, 12, '韩妍', '开放');
INSERT INTO `forum_tiezi` VALUES (9, '2026-04-16 12:32:02', 2, '小区电梯维保情况反馈 #9', '今天早上1号楼电梯运行有轻微异响，已经联系物业登记，建议晚高峰前再做一次检查。 这条帖子是测试数据，用于展示列表、分页和回复功能。', 0, 13, '郑宏', '开放');
INSERT INTO `forum_tiezi` VALUES (10, '2026-04-16 12:32:02', 2, '地下车库照明优化建议 #10', '车库南侧拐角处灯光偏暗，晚上骑车经过不太安全，建议增加感应灯或调整照明角度。 这条帖子是测试数据，用于展示列表、分页和回复功能。', 0, 14, '苏紫萱', '开放');
INSERT INTO `forum_tiezi` VALUES (11, '2026-04-16 12:32:02', 3, '阳台种花经验交流 #11', '我最近在阳台种了月季和薄荷，发现通风和光照很重要，大家可以分享一下自己种得比较好的品种。 这条帖子是测试数据，用于展示列表、分页和回复功能。', 0, 15, '黎梓豪', '开放');
INSERT INTO `forum_tiezi` VALUES (12, '2026-04-16 12:32:02', 3, '有没有一起学摄影的邻居 #12', '最近想练习手机摄影，尤其是夜景和人像，有没有住附近的朋友愿意周末一起交流？ 这条帖子是测试数据，用于展示列表、分页和回复功能。', 0, 16, '曹玲', '开放');
INSERT INTO `forum_tiezi` VALUES (13, '2026-04-16 12:32:02', 1, '周末运动会报名和分组建议 #13', '大家好，这次运动会如果按楼栋分组会更方便，接力赛和拔河项目也更好组织。欢迎大家留言说说自己的想法。 这条帖子是测试数据，用于展示列表、分页和回复功能。', 0, 11, '薛浩', '开放');
INSERT INTO `forum_tiezi` VALUES (14, '2026-04-16 12:32:02', 1, '本周读书分享会讨论帖 #14', '读书分享会定在周五晚上，推荐大家提前准备一本最近在看的书，现场可以交换读后感。 这条帖子是测试数据，用于展示列表、分页和回复功能。', 0, 12, '韩妍', '开放');
INSERT INTO `forum_tiezi` VALUES (15, '2026-04-16 12:32:02', 2, '小区电梯维保情况反馈 #15', '今天早上1号楼电梯运行有轻微异响，已经联系物业登记，建议晚高峰前再做一次检查。 这条帖子是测试数据，用于展示列表、分页和回复功能。', 0, 13, '郑宏', '开放');
INSERT INTO `forum_tiezi` VALUES (16, '2026-04-16 12:32:02', 2, '地下车库照明优化建议 #16', '车库南侧拐角处灯光偏暗，晚上骑车经过不太安全，建议增加感应灯或调整照明角度。 这条帖子是测试数据，用于展示列表、分页和回复功能。', 0, 14, '苏紫萱', '开放');
INSERT INTO `forum_tiezi` VALUES (17, '2026-04-16 12:32:02', 3, '阳台种花经验交流 #17', '我最近在阳台种了月季和薄荷，发现通风和光照很重要，大家可以分享一下自己种得比较好的品种。 这条帖子是测试数据，用于展示列表、分页和回复功能。', 0, 15, '黎梓豪', '开放');
INSERT INTO `forum_tiezi` VALUES (18, '2026-04-16 12:32:02', 3, '有没有一起学摄影的邻居 #18', '最近想练习手机摄影，尤其是夜景和人像，有没有住附近的朋友愿意周末一起交流？ 这条帖子是测试数据，用于展示列表、分页和回复功能。', 0, 16, '曹玲', '开放');
INSERT INTO `forum_tiezi` VALUES (19, '2026-04-16 12:32:02', 1, '周末运动会报名和分组建议 #19', '大家好，这次运动会如果按楼栋分组会更方便，接力赛和拔河项目也更好组织。欢迎大家留言说说自己的想法。 这条帖子是测试数据，用于展示列表、分页和回复功能。', 0, 11, '薛浩', '开放');
INSERT INTO `forum_tiezi` VALUES (20, '2026-04-16 12:32:02', 1, '本周读书分享会讨论帖 #20', '读书分享会定在周五晚上，推荐大家提前准备一本最近在看的书，现场可以交换读后感。 这条帖子是测试数据，用于展示列表、分页和回复功能。', 0, 12, '韩妍', '开放');
INSERT INTO `forum_tiezi` VALUES (21, '2026-04-16 12:32:02', 2, '小区电梯维保情况反馈 #21', '今天早上1号楼电梯运行有轻微异响，已经联系物业登记，建议晚高峰前再做一次检查。 这条帖子是测试数据，用于展示列表、分页和回复功能。', 0, 13, '郑宏', '开放');
INSERT INTO `forum_tiezi` VALUES (22, '2026-04-16 12:32:02', 2, '地下车库照明优化建议 #22', '车库南侧拐角处灯光偏暗，晚上骑车经过不太安全，建议增加感应灯或调整照明角度。 这条帖子是测试数据，用于展示列表、分页和回复功能。', 0, 14, '苏紫萱', '开放');
INSERT INTO `forum_tiezi` VALUES (23, '2026-04-16 12:32:02', 3, '阳台种花经验交流 #23', '我最近在阳台种了月季和薄荷，发现通风和光照很重要，大家可以分享一下自己种得比较好的品种。 这条帖子是测试数据，用于展示列表、分页和回复功能。', 0, 15, '黎梓豪', '开放');
INSERT INTO `forum_tiezi` VALUES (24, '2026-04-16 12:32:02', 3, '有没有一起学摄影的邻居 #24', '最近想练习手机摄影，尤其是夜景和人像，有没有住附近的朋友愿意周末一起交流？ 这条帖子是测试数据，用于展示列表、分页和回复功能。', 0, 16, '曹玲', '开放');
INSERT INTO `forum_tiezi` VALUES (25, '2026-04-16 12:32:02', 1, '周末运动会报名和分组建议 #25', '大家好，这次运动会如果按楼栋分组会更方便，接力赛和拔河项目也更好组织。欢迎大家留言说说自己的想法。 这条帖子是测试数据，用于展示列表、分页和回复功能。', 0, 11, '薛浩', '开放');
INSERT INTO `forum_tiezi` VALUES (26, '2026-04-16 12:32:02', 1, '本周读书分享会讨论帖 #26', '读书分享会定在周五晚上，推荐大家提前准备一本最近在看的书，现场可以交换读后感。 这条帖子是测试数据，用于展示列表、分页和回复功能。', 0, 12, '韩妍', '开放');
INSERT INTO `forum_tiezi` VALUES (27, '2026-04-16 12:32:02', 2, '小区电梯维保情况反馈 #27', '今天早上1号楼电梯运行有轻微异响，已经联系物业登记，建议晚高峰前再做一次检查。 这条帖子是测试数据，用于展示列表、分页和回复功能。', 0, 13, '郑宏', '开放');
INSERT INTO `forum_tiezi` VALUES (28, '2026-04-16 12:32:02', 2, '地下车库照明优化建议 #28', '车库南侧拐角处灯光偏暗，晚上骑车经过不太安全，建议增加感应灯或调整照明角度。 这条帖子是测试数据，用于展示列表、分页和回复功能。', 0, 14, '苏紫萱', '开放');
INSERT INTO `forum_tiezi` VALUES (29, '2026-04-16 12:32:02', 3, '阳台种花经验交流 #29', '我最近在阳台种了月季和薄荷，发现通风和光照很重要，大家可以分享一下自己种得比较好的品种。 这条帖子是测试数据，用于展示列表、分页和回复功能。', 0, 15, '黎梓豪', '开放');
INSERT INTO `forum_tiezi` VALUES (30, '2026-04-16 12:32:02', 3, '有没有一起学摄影的邻居 #30', '最近想练习手机摄影，尤其是夜景和人像，有没有住附近的朋友愿意周末一起交流？ 这条帖子是测试数据，用于展示列表、分页和回复功能。', 0, 16, '曹玲', '开放');
INSERT INTO `forum_tiezi` VALUES (31, '2026-04-16 12:32:02', 1, '周末运动会报名和分组建议 #31', '大家好，这次运动会如果按楼栋分组会更方便，接力赛和拔河项目也更好组织。欢迎大家留言说说自己的想法。 这条帖子是测试数据，用于展示列表、分页和回复功能。', 0, 11, '薛浩', '开放');
INSERT INTO `forum_tiezi` VALUES (32, '2026-04-16 12:32:02', 1, '本周读书分享会讨论帖 #32', '读书分享会定在周五晚上，推荐大家提前准备一本最近在看的书，现场可以交换读后感。 这条帖子是测试数据，用于展示列表、分页和回复功能。', 0, 12, '韩妍', '开放');
INSERT INTO `forum_tiezi` VALUES (33, '2026-04-16 12:32:02', 2, '小区电梯维保情况反馈 #33', '今天早上1号楼电梯运行有轻微异响，已经联系物业登记，建议晚高峰前再做一次检查。 这条帖子是测试数据，用于展示列表、分页和回复功能。', 0, 13, '郑宏', '开放');
INSERT INTO `forum_tiezi` VALUES (34, '2026-04-16 12:32:02', 2, '地下车库照明优化建议 #34', '车库南侧拐角处灯光偏暗，晚上骑车经过不太安全，建议增加感应灯或调整照明角度。 这条帖子是测试数据，用于展示列表、分页和回复功能。', 0, 14, '苏紫萱', '开放');
INSERT INTO `forum_tiezi` VALUES (35, '2026-04-16 12:32:02', 3, '阳台种花经验交流 #35', '我最近在阳台种了月季和薄荷，发现通风和光照很重要，大家可以分享一下自己种得比较好的品种。 这条帖子是测试数据，用于展示列表、分页和回复功能。', 0, 15, '黎梓豪', '开放');
INSERT INTO `forum_tiezi` VALUES (36, '2026-04-16 12:32:02', 3, '有没有一起学摄影的邻居 #36', '最近想练习手机摄影，尤其是夜景和人像，有没有住附近的朋友愿意周末一起交流？ 这条帖子是测试数据，用于展示列表、分页和回复功能。', 0, 16, '曹玲', '开放');
INSERT INTO `forum_tiezi` VALUES (37, '2026-04-16 12:32:02', 1, '周末运动会报名和分组建议 #37', '大家好，这次运动会如果按楼栋分组会更方便，接力赛和拔河项目也更好组织。欢迎大家留言说说自己的想法。 这条帖子是测试数据，用于展示列表、分页和回复功能。', 0, 11, '薛浩', '开放');
INSERT INTO `forum_tiezi` VALUES (38, '2026-04-16 12:32:02', 1, '本周读书分享会讨论帖 #38', '读书分享会定在周五晚上，推荐大家提前准备一本最近在看的书，现场可以交换读后感。 这条帖子是测试数据，用于展示列表、分页和回复功能。', 0, 12, '韩妍', '开放');
INSERT INTO `forum_tiezi` VALUES (39, '2026-04-16 12:32:02', 2, '小区电梯维保情况反馈 #39', '今天早上1号楼电梯运行有轻微异响，已经联系物业登记，建议晚高峰前再做一次检查。 这条帖子是测试数据，用于展示列表、分页和回复功能。', 0, 13, '郑宏', '开放');
INSERT INTO `forum_tiezi` VALUES (40, '2026-04-16 12:32:02', 2, '地下车库照明优化建议 #40', '车库南侧拐角处灯光偏暗，晚上骑车经过不太安全，建议增加感应灯或调整照明角度。 这条帖子是测试数据，用于展示列表、分页和回复功能。', 0, 14, '苏紫萱', '开放');
INSERT INTO `forum_tiezi` VALUES (41, '2026-04-16 12:32:02', 3, '阳台种花经验交流 #41', '我最近在阳台种了月季和薄荷，发现通风和光照很重要，大家可以分享一下自己种得比较好的品种。 这条帖子是测试数据，用于展示列表、分页和回复功能。', 0, 15, '黎梓豪', '开放');
INSERT INTO `forum_tiezi` VALUES (42, '2026-04-16 12:32:02', 3, '有没有一起学摄影的邻居 #42', '最近想练习手机摄影，尤其是夜景和人像，有没有住附近的朋友愿意周末一起交流？ 这条帖子是测试数据，用于展示列表、分页和回复功能。', 0, 16, '曹玲', '开放');
INSERT INTO `forum_tiezi` VALUES (43, '2026-04-16 12:32:02', 1, '周末运动会报名和分组建议 #43', '大家好，这次运动会如果按楼栋分组会更方便，接力赛和拔河项目也更好组织。欢迎大家留言说说自己的想法。 这条帖子是测试数据，用于展示列表、分页和回复功能。', 0, 11, '薛浩', '开放');
INSERT INTO `forum_tiezi` VALUES (44, '2026-04-16 12:32:02', 1, '本周读书分享会讨论帖 #44', '读书分享会定在周五晚上，推荐大家提前准备一本最近在看的书，现场可以交换读后感。 这条帖子是测试数据，用于展示列表、分页和回复功能。', 0, 12, '韩妍', '开放');
INSERT INTO `forum_tiezi` VALUES (45, '2026-04-16 12:32:02', 2, '小区电梯维保情况反馈 #45', '今天早上1号楼电梯运行有轻微异响，已经联系物业登记，建议晚高峰前再做一次检查。 这条帖子是测试数据，用于展示列表、分页和回复功能。', 0, 13, '郑宏', '开放');
INSERT INTO `forum_tiezi` VALUES (46, '2026-04-16 12:32:02', 2, '地下车库照明优化建议 #46', '车库南侧拐角处灯光偏暗，晚上骑车经过不太安全，建议增加感应灯或调整照明角度。 这条帖子是测试数据，用于展示列表、分页和回复功能。', 0, 14, '苏紫萱', '开放');
INSERT INTO `forum_tiezi` VALUES (47, '2026-04-16 12:32:02', 3, '阳台种花经验交流 #47', '我最近在阳台种了月季和薄荷，发现通风和光照很重要，大家可以分享一下自己种得比较好的品种。 这条帖子是测试数据，用于展示列表、分页和回复功能。', 0, 15, '黎梓豪', '开放');
INSERT INTO `forum_tiezi` VALUES (48, '2026-04-16 12:32:02', 3, '有没有一起学摄影的邻居 #48', '最近想练习手机摄影，尤其是夜景和人像，有没有住附近的朋友愿意周末一起交流？ 这条帖子是测试数据，用于展示列表、分页和回复功能。', 0, 16, '曹玲', '开放');
INSERT INTO `forum_tiezi` VALUES (49, '2026-04-16 12:32:02', 1, '周末运动会报名和分组建议 #49', '大家好，这次运动会如果按楼栋分组会更方便，接力赛和拔河项目也更好组织。欢迎大家留言说说自己的想法。 这条帖子是测试数据，用于展示列表、分页和回复功能。', 0, 11, '薛浩', '开放');
INSERT INTO `forum_tiezi` VALUES (50, '2026-04-16 12:32:02', 1, '本周读书分享会讨论帖 #50', '读书分享会定在周五晚上，推荐大家提前准备一本最近在看的书，现场可以交换读后感。 这条帖子是测试数据，用于展示列表、分页和回复功能。', 0, 12, '韩妍', '开放');
INSERT INTO `forum_tiezi` VALUES (51, '2026-04-16 12:32:02', 1, '回复：周末运动会报名和分组建议', '这个建议挺实用的，按楼栋分组确实更容易统计人数。 这是第1条回复测试内容。', 1, 11, '薛浩', '开放');
INSERT INTO `forum_tiezi` VALUES (52, '2026-04-16 12:32:02', 1, '回复：本周读书分享会讨论帖', '读书分享会我可以带一本散文集过去，现场交流应该很有意思。 这是第2条回复测试内容。', 2, 12, '韩妍', '开放');
INSERT INTO `forum_tiezi` VALUES (53, '2026-04-16 12:32:02', 2, '回复：小区电梯维保情况反馈', '电梯异响最好尽快处理，安全第一，感谢反馈。 这是第3条回复测试内容。', 3, 13, '郑宏', '开放');
INSERT INTO `forum_tiezi` VALUES (54, '2026-04-16 12:32:02', 2, '回复：地下车库照明优化建议', '车库照明我也觉得偏暗，晚上停车时确实不太方便。 这是第4条回复测试内容。', 4, 14, '苏紫萱', '开放');
INSERT INTO `forum_tiezi` VALUES (55, '2026-04-16 12:32:02', 3, '回复：阳台种花经验交流', '月季我也种过，夏天注意浇水频率，薄荷长得很快。 这是第5条回复测试内容。', 5, 15, '黎梓豪', '开放');
INSERT INTO `forum_tiezi` VALUES (56, '2026-04-16 12:32:02', 3, '回复：有没有一起学摄影的邻居', '手机摄影我感兴趣，可以周末一起出去拍社区夜景。 这是第6条回复测试内容。', 6, 16, '曹玲', '开放');
INSERT INTO `forum_tiezi` VALUES (57, '2026-04-16 12:32:02', 1, '回复：周末运动会报名和分组建议', '这个建议挺实用的，按楼栋分组确实更容易统计人数。 这是第7条回复测试内容。', 7, 11, '薛浩', '开放');
INSERT INTO `forum_tiezi` VALUES (58, '2026-04-16 12:32:02', 1, '回复：本周读书分享会讨论帖', '读书分享会我可以带一本散文集过去，现场交流应该很有意思。 这是第8条回复测试内容。', 8, 12, '韩妍', '开放');
INSERT INTO `forum_tiezi` VALUES (59, '2026-04-16 12:32:02', 2, '回复：小区电梯维保情况反馈', '电梯异响最好尽快处理，安全第一，感谢反馈。 这是第9条回复测试内容。', 9, 13, '郑宏', '开放');
INSERT INTO `forum_tiezi` VALUES (60, '2026-04-16 12:32:02', 2, '回复：地下车库照明优化建议', '车库照明我也觉得偏暗，晚上停车时确实不太方便。 这是第10条回复测试内容。', 10, 14, '苏紫萱', '开放');
INSERT INTO `forum_tiezi` VALUES (61, '2026-04-16 12:32:02', 3, '回复：阳台种花经验交流', '月季我也种过，夏天注意浇水频率，薄荷长得很快。 这是第11条回复测试内容。', 1, 15, '黎梓豪', '开放');
INSERT INTO `forum_tiezi` VALUES (62, '2026-04-16 12:32:02', 3, '回复：有没有一起学摄影的邻居', '手机摄影我感兴趣，可以周末一起出去拍社区夜景。 这是第12条回复测试内容。', 2, 16, '曹玲', '开放');
INSERT INTO `forum_tiezi` VALUES (63, '2026-04-16 12:32:02', 1, '回复：周末运动会报名和分组建议', '这个建议挺实用的，按楼栋分组确实更容易统计人数。 这是第13条回复测试内容。', 3, 11, '薛浩', '开放');
INSERT INTO `forum_tiezi` VALUES (64, '2026-04-16 12:32:02', 1, '回复：本周读书分享会讨论帖', '读书分享会我可以带一本散文集过去，现场交流应该很有意思。 这是第14条回复测试内容。', 4, 12, '韩妍', '开放');
INSERT INTO `forum_tiezi` VALUES (65, '2026-04-16 12:32:02', 2, '回复：小区电梯维保情况反馈', '电梯异响最好尽快处理，安全第一，感谢反馈。 这是第15条回复测试内容。', 5, 13, '郑宏', '开放');
INSERT INTO `forum_tiezi` VALUES (66, '2026-04-16 12:32:02', 2, '回复：地下车库照明优化建议', '车库照明我也觉得偏暗，晚上停车时确实不太方便。 这是第16条回复测试内容。', 6, 14, '苏紫萱', '开放');
INSERT INTO `forum_tiezi` VALUES (67, '2026-04-16 12:32:02', 3, '回复：阳台种花经验交流', '月季我也种过，夏天注意浇水频率，薄荷长得很快。 这是第17条回复测试内容。', 7, 15, '黎梓豪', '开放');
INSERT INTO `forum_tiezi` VALUES (68, '2026-04-16 12:32:02', 3, '回复：有没有一起学摄影的邻居', '手机摄影我感兴趣，可以周末一起出去拍社区夜景。 这是第18条回复测试内容。', 8, 16, '曹玲', '开放');
INSERT INTO `forum_tiezi` VALUES (69, '2026-04-16 12:32:02', 1, '回复：周末运动会报名和分组建议', '这个建议挺实用的，按楼栋分组确实更容易统计人数。 这是第19条回复测试内容。', 9, 11, '薛浩', '开放');
INSERT INTO `forum_tiezi` VALUES (70, '2026-04-16 12:32:02', 1, '回复：本周读书分享会讨论帖', '读书分享会我可以带一本散文集过去，现场交流应该很有意思。 这是第20条回复测试内容。', 10, 12, '韩妍', '开放');
INSERT INTO `forum_tiezi` VALUES (1776319475509, '2026-04-16 14:04:34', 1, '回归测试帖子', '测试内容', 0, 2, '1', '开放');
INSERT INTO `forum_tiezi` VALUES (1776320014087, '2026-04-16 14:13:33', 1, '测试正常', 'x', 0, 2, '1', '开放');

-- ----------------------------
-- Table structure for huodongbaoming
-- ----------------------------
DROP TABLE IF EXISTS `huodongbaoming`;
CREATE TABLE `huodongbaoming`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `huodongbiaoti` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '活动标题',
  `zanzhuqiye` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '赞助企业',
  `huodongneirong` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '活动内容',
  `huodongkaishishijian` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '活动开始时间',
  `huodongjieshushijian` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '活动结束时间',
  `fuzeren` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '负责人',
  `huodongchangdi` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '活动场地',
  `zhaopian` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '照片',
  `xuehao` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '用户名',
  `xingming` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '姓名',
  `baomingshijian` date NULL DEFAULT NULL COMMENT '报名时间',
  `sfsh` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT '否' COMMENT '是否审核',
  `shhf` longtext CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL COMMENT '审核回复',
  `userid` bigint NULL DEFAULT NULL COMMENT '用户id',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1776317405418 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci COMMENT = '活动报名' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of huodongbaoming
-- ----------------------------
INSERT INTO `huodongbaoming` VALUES (187, '2026-04-14 21:10:26', '还是艺术沙龙', '立信电子传媒有限公司', '', '2026-12-04 21:02:26', '2026-12-05 08:02:26', '吴桂兰', '艺术街区中心校区W座', 'https://picsum.photos/seed/9/400/300', '20250496', '邹睿', '2026-04-14', '待审核', NULL, 14);
INSERT INTO `huodongbaoming` VALUES (188, '2026-04-14 21:10:26', '还是艺术沙龙', '立信电子传媒有限公司', '', '2026-12-04 21:02:26', '2026-12-05 08:02:26', '吴桂兰', '艺术街区中心校区W座', 'https://picsum.photos/seed/9/400/300', '20220401', '姜婷', '2026-04-14', '是', NULL, 15);
INSERT INTO `huodongbaoming` VALUES (189, '2026-04-14 21:10:26', '同时文化联欢会', '时空盒数字科技有限公司', '', '2027-02-19 16:33:16', '2027-02-20 11:33:16', '刘丽', '学校大礼堂c座', 'https://picsum.photos/seed/7/400/300', '20230251', '周浩然', '2026-04-14', '是', NULL, 12);
INSERT INTO `huodongbaoming` VALUES (190, '2026-04-14 21:10:26', '同时文化联欢会', '时空盒数字科技有限公司', '', '2027-02-19 16:33:16', '2027-02-20 11:33:16', '刘丽', '学校大礼堂c座', 'https://picsum.photos/seed/7/400/300', '20220130', '乔紫萱', '2026-04-14', '否', NULL, 13);
INSERT INTO `huodongbaoming` VALUES (191, '2026-04-14 21:10:26', '首页志愿者研讨会', '东方峻景传媒有限公司', '', '2025-11-05 20:32:56', '2025-11-06 20:32:56', '赵东', '文化广场F座', 'https://picsum.photos/seed/3/400/300', '20240543', '苏杰', '2026-04-14', '否', NULL, 13);
INSERT INTO `huodongbaoming` VALUES (192, '2026-04-14 21:10:26', '首页志愿者研讨会', '东方峻景传媒有限公司', '', '2025-11-05 20:32:56', '2025-11-06 20:32:56', '赵东', '文化广场F座', 'https://picsum.photos/seed/3/400/300', '20230830', '赖梦瑶', '2026-04-14', '是', NULL, 11);
INSERT INTO `huodongbaoming` VALUES (193, '2026-04-14 21:10:26', '如此英语日', '创汇信息有限公司', '', '2025-12-26 22:01:06', '2025-12-28 04:01:06', '刘秀荣', '艺术街区中心校区k座', 'https://picsum.photos/seed/12/400/300', '20220397', '顾宇航', '2026-04-14', '待审核', NULL, 16);
INSERT INTO `huodongbaoming` VALUES (194, '2026-04-14 21:10:26', '如此英语日', '创汇信息有限公司', '', '2025-12-26 22:01:06', '2025-12-28 04:01:06', '刘秀荣', '艺术街区中心校区k座', 'https://picsum.photos/seed/12/400/300', '20220643', '薛露', '2026-04-14', '待审核', NULL, 13);
INSERT INTO `huodongbaoming` VALUES (195, '2026-04-14 21:10:26', '发展编程公开课', '网新恒天网络有限公司', '', '2026-07-15 12:55:39', '2026-07-16 01:55:39', '陈辉', '文化广场a座', 'https://picsum.photos/seed/3/400/300', '20250696', '易博文', '2026-04-14', '否', NULL, 15);
INSERT INTO `huodongbaoming` VALUES (196, '2026-04-14 21:10:26', '发展编程公开课', '网新恒天网络有限公司', '', '2026-07-15 12:55:39', '2026-07-16 01:55:39', '陈辉', '文化广场a座', 'https://picsum.photos/seed/3/400/300', '20250327', '孙露', '2026-04-14', '否', NULL, 13);
INSERT INTO `huodongbaoming` VALUES (197, '2026-04-14 21:10:26', '但是科技日', '创汇网络有限公司', '', '2026-10-04 02:39:37', '2026-10-06 00:39:37', '冯博', '创业园区3号楼C座', 'https://picsum.photos/seed/10/400/300', '20230435', '卢瑞泽', '2026-04-14', '是', NULL, 12);
INSERT INTO `huodongbaoming` VALUES (198, '2026-04-14 21:10:26', '但是科技日', '创汇网络有限公司', '', '2026-10-04 02:39:37', '2026-10-06 00:39:37', '冯博', '创业园区3号楼C座', 'https://picsum.photos/seed/10/400/300', '20240905', '尹佳', '2026-04-14', '是', NULL, 14);
INSERT INTO `huodongbaoming` VALUES (199, '2026-04-14 21:10:26', '得到英语研讨会', '明腾科技有限公司', '', '2027-02-28 20:50:35', '2027-03-01 06:50:35', '王敏', '学校大礼堂X座', 'https://picsum.photos/seed/11/400/300', '20220103', '文文', '2026-04-14', '待审核', NULL, 15);
INSERT INTO `huodongbaoming` VALUES (200, '2026-04-14 21:10:26', '得到英语研讨会', '明腾科技有限公司', '', '2027-02-28 20:50:35', '2027-03-01 06:50:35', '王敏', '学校大礼堂X座', 'https://picsum.photos/seed/11/400/300', '20230470', '蔡思琪', '2026-04-14', '是', NULL, 16);
INSERT INTO `huodongbaoming` VALUES (201, '2026-04-14 21:10:26', '影响英语联欢会', 'MBP软件传媒有限公司', '', '2025-06-01 21:41:56', '2025-06-03 04:41:56', '吕华', '省体育馆N座', 'https://picsum.photos/seed/15/400/300', '20240830', '万博', '2026-04-14', '否', NULL, 11);
INSERT INTO `huodongbaoming` VALUES (202, '2026-04-14 21:10:26', '影响英语联欢会', 'MBP软件传媒有限公司', '', '2025-06-01 21:41:56', '2025-06-03 04:41:56', '吕华', '省体育馆N座', 'https://picsum.photos/seed/15/400/300', '20250545', '余磊', '2026-04-14', '否', NULL, 14);
INSERT INTO `huodongbaoming` VALUES (203, '2026-04-14 21:10:26', '国内艺术节', '七喜信息有限公司', '', '2026-07-29 07:21:43', '2026-07-30 08:21:43', '李秀梅', '市立图书馆C座', 'https://picsum.photos/seed/9/400/300', '20250821', '兰璐', '2026-04-14', '待审核', NULL, 14);
INSERT INTO `huodongbaoming` VALUES (204, '2026-04-14 21:10:26', '国内艺术节', '七喜信息有限公司', '', '2026-07-29 07:21:43', '2026-07-30 08:21:43', '李秀梅', '市立图书馆C座', 'https://picsum.photos/seed/9/400/300', '20220978', '薛伟', '2026-04-14', '否', NULL, 12);
INSERT INTO `huodongbaoming` VALUES (205, '2026-04-14 21:10:26', '大家英语沙龙', '创汇信息有限公司', '', '2026-09-30 23:48:57', '2026-10-02 04:48:57', '张明', '市立图书馆t座', 'https://picsum.photos/seed/15/400/300', '20250459', '赵菲', '2026-04-14', '待审核', NULL, 11);
INSERT INTO `huodongbaoming` VALUES (206, '2026-04-14 21:10:26', '大家英语沙龙', '创汇信息有限公司', '', '2026-09-30 23:48:57', '2026-10-02 04:48:57', '张明', '市立图书馆t座', 'https://picsum.photos/seed/15/400/300', '20240614', '黎瑞泽', '2026-04-14', '否', NULL, 14);
INSERT INTO `huodongbaoming` VALUES (207, '2026-04-14 21:10:26', '主要篮球日', '四通传媒有限公司', '', '2025-10-03 11:02:28', '2025-10-05 05:02:28', '包强', '文化广场m座', 'https://picsum.photos/seed/10/400/300', '20250901', '程菲', '2026-04-14', '待审核', NULL, 15);
INSERT INTO `huodongbaoming` VALUES (208, '2026-04-14 21:10:26', '主要篮球日', '四通传媒有限公司', '', '2025-10-03 11:02:28', '2025-10-05 05:02:28', '包强', '文化广场m座', 'https://picsum.photos/seed/10/400/300', '20250542', '常志强', '2026-04-14', '是', NULL, 16);
INSERT INTO `huodongbaoming` VALUES (209, '2026-04-14 21:10:26', '功能环保展览', '天开信息有限公司', '', '2026-02-16 12:00:48', '2026-02-17 19:00:48', '郭健', '城市科技馆x座', 'https://picsum.photos/seed/9/400/300', '20250413', '徐婉婷', '2026-04-14', '否', NULL, 11);
INSERT INTO `huodongbaoming` VALUES (210, '2026-04-14 21:10:26', '功能环保展览', '天开信息有限公司', '', '2026-02-16 12:00:48', '2026-02-17 19:00:48', '郭健', '城市科技馆x座', 'https://picsum.photos/seed/9/400/300', '20250332', '邱飞', '2026-04-14', '待审核', NULL, 15);
INSERT INTO `huodongbaoming` VALUES (211, '2026-04-14 21:10:26', '实现校园友谊赛', '菊风公司信息有限公司', '', '2026-09-23 12:28:37', '2026-09-23 20:28:37', '王桂荣', '市立图书馆A座', 'https://picsum.photos/seed/9/400/300', '20250523', '吴蓉', '2026-04-14', '是', NULL, 15);
INSERT INTO `huodongbaoming` VALUES (212, '2026-04-14 21:10:26', '实现校园友谊赛', '菊风公司信息有限公司', '', '2026-09-23 12:28:37', '2026-09-23 20:28:37', '王桂荣', '市立图书馆A座', 'https://picsum.photos/seed/9/400/300', '20230522', '乔哲', '2026-04-14', '否', NULL, 14);
INSERT INTO `huodongbaoming` VALUES (213, '2026-04-14 21:10:26', '表示关爱研讨会', '济南亿次元网络有限公司', '', '2025-07-26 12:30:36', '2025-07-28 02:30:36', '萧利', '城市科技馆w座', 'https://picsum.photos/seed/19/400/300', '20220923', '方露', '2026-04-14', '待审核', NULL, 13);
INSERT INTO `huodongbaoming` VALUES (214, '2026-04-14 21:10:26', '表示关爱研讨会', '济南亿次元网络有限公司', '', '2025-07-26 12:30:36', '2025-07-28 02:30:36', '萧利', '城市科技馆w座', 'https://picsum.photos/seed/19/400/300', '20240213', '易辉', '2026-04-14', '否', NULL, 11);
INSERT INTO `huodongbaoming` VALUES (215, '2026-04-14 21:10:26', '一个艺术大赛', '东方峻景传媒有限公司', '', '2026-07-24 15:34:41', '2026-07-25 17:34:41', '冯坤', '创业园区3号楼s座', 'https://picsum.photos/seed/8/400/300', '20250606', '梁梓萱', '2026-04-14', '是', NULL, 11);
INSERT INTO `huodongbaoming` VALUES (216, '2026-04-14 21:10:26', '一个艺术大赛', '东方峻景传媒有限公司', '', '2026-07-24 15:34:41', '2026-07-25 17:34:41', '冯坤', '创业园区3号楼s座', 'https://picsum.photos/seed/8/400/300', '20240306', '樊彦', '2026-04-14', '是', NULL, 12);
INSERT INTO `huodongbaoming` VALUES (217, '2026-04-14 21:10:26', '知道志愿者周', '诺依曼软件网络有限公司', '', '2026-02-22 04:05:01', '2026-02-23 07:05:01', '陈华', '学校大礼堂L座', 'https://picsum.photos/seed/1/400/300', '20240109', '殷婷', '2026-04-14', '待审核', NULL, 13);
INSERT INTO `huodongbaoming` VALUES (218, '2026-04-14 21:10:26', '知道志愿者周', '诺依曼软件网络有限公司', '', '2026-02-22 04:05:01', '2026-02-23 07:05:01', '陈华', '学校大礼堂L座', 'https://picsum.photos/seed/1/400/300', '20240614', '雷梓豪', '2026-04-14', '否', NULL, 15);
INSERT INTO `huodongbaoming` VALUES (219, '2026-04-14 21:10:26', '项目文化联欢会', '快讯信息有限公司', '', '2026-08-07 00:07:45', '2026-08-08 18:07:45', '郑楠', '艺术街区中心校区g座', 'https://picsum.photos/seed/15/400/300', '20250549', '常雅婷', '2026-04-14', '是', NULL, 13);
INSERT INTO `huodongbaoming` VALUES (220, '2026-04-14 21:10:26', '项目文化联欢会', '快讯信息有限公司', '', '2026-08-07 00:07:45', '2026-08-08 18:07:45', '郑楠', '艺术街区中心校区g座', 'https://picsum.photos/seed/15/400/300', '20220297', '易强', '2026-04-14', '待审核', NULL, 12);
INSERT INTO `huodongbaoming` VALUES (221, '2026-04-14 21:10:26', '主题科技大赛', '创亿网络有限公司', '', '2026-11-05 23:38:19', '2026-11-06 04:38:19', '朱华', '城市科技馆e座', 'https://picsum.photos/seed/8/400/300', '20230890', '钟婷', '2026-04-14', '否', NULL, 16);
INSERT INTO `huodongbaoming` VALUES (222, '2026-04-14 21:10:26', '主题科技大赛', '创亿网络有限公司', '', '2026-11-05 23:38:19', '2026-11-06 04:38:19', '朱华', '城市科技馆e座', 'https://picsum.photos/seed/8/400/300', '20250126', '江亮', '2026-04-14', '否', NULL, 13);
INSERT INTO `huodongbaoming` VALUES (223, '2026-04-14 21:10:26', '出现关爱公开课', '鸿睿思博信息有限公司', '', '2026-06-04 06:20:02', '2026-06-05 11:20:02', '罗博', '社区活动中心L座', 'https://picsum.photos/seed/12/400/300', '20220270', '董悦', '2026-04-14', '否', NULL, 11);
INSERT INTO `huodongbaoming` VALUES (224, '2026-04-14 21:10:26', '出现关爱公开课', '鸿睿思博信息有限公司', '', '2026-06-04 06:20:02', '2026-06-05 11:20:02', '罗博', '社区活动中心L座', 'https://picsum.photos/seed/12/400/300', '20230929', '王晨', '2026-04-14', '否', NULL, 16);
INSERT INTO `huodongbaoming` VALUES (225, '2026-04-14 21:10:26', '威望创新节', '趋势科技有限公司', '', '2027-04-13 07:36:52', '2027-04-15 07:36:52', '彭桂芳', '市立图书馆g座', 'https://picsum.photos/seed/8/400/300', '20220882', '程妍', '2026-04-14', '是', NULL, 14);
INSERT INTO `huodongbaoming` VALUES (226, '2026-04-14 21:10:26', '威望创新节', '趋势科技有限公司', '', '2027-04-13 07:36:52', '2027-04-15 07:36:52', '彭桂芳', '市立图书馆g座', 'https://picsum.photos/seed/8/400/300', '20220656', '江伟', '2026-04-14', '否', NULL, 13);
INSERT INTO `huodongbaoming` VALUES (227, '2026-04-14 21:10:26', '一种环保讲座', '创联世纪传媒有限公司', '', '2026-07-20 03:48:58', '2026-07-20 16:48:58', '田玉', '创业园区3号楼i座', 'https://picsum.photos/seed/16/400/300', '20250596', '段雯', '2026-04-14', '是', NULL, 14);
INSERT INTO `huodongbaoming` VALUES (228, '2026-04-14 21:10:26', '一种环保讲座', '创联世纪传媒有限公司', '', '2026-07-20 03:48:58', '2026-07-20 16:48:58', '田玉', '创业园区3号楼i座', 'https://picsum.photos/seed/16/400/300', '20250416', '崔梓豪', '2026-04-14', '是', NULL, 13);
INSERT INTO `huodongbaoming` VALUES (229, '2026-04-14 21:10:26', '名称英语研讨会', '新格林耐特传媒有限公司', '', '2027-02-09 23:47:26', '2027-02-11 10:47:26', '林淑英', '艺术街区中心校区s座', 'https://picsum.photos/seed/1/400/300', '20230341', '石雨桐', '2026-04-14', '待审核', NULL, 12);
INSERT INTO `huodongbaoming` VALUES (230, '2026-04-14 21:10:26', '名称英语研讨会', '新格林耐特传媒有限公司', '', '2027-02-09 23:47:26', '2027-02-11 10:47:26', '林淑英', '艺术街区中心校区s座', 'https://picsum.photos/seed/1/400/300', '20230608', '彭勇', '2026-04-14', '待审核', NULL, 14);
INSERT INTO `huodongbaoming` VALUES (231, '2026-04-14 21:10:26', '情况书法研讨会', '思优科技有限公司', '', '2025-10-24 02:48:57', '2025-10-24 18:48:57', '冯磊', '省体育馆f座', 'https://picsum.photos/seed/12/400/300', '20230964', '陆娜', '2026-04-14', '待审核', NULL, 12);
INSERT INTO `huodongbaoming` VALUES (232, '2026-04-14 21:10:26', '情况书法研讨会', '思优科技有限公司', '', '2025-10-24 02:48:57', '2025-10-24 18:48:57', '冯磊', '省体育馆f座', 'https://picsum.photos/seed/12/400/300', '20220396', '魏博', '2026-04-14', '待审核', NULL, 14);
INSERT INTO `huodongbaoming` VALUES (233, '2026-04-14 21:10:26', '技术篮球友谊赛', '四通网络有限公司', '', '2026-12-04 23:46:09', '2026-12-06 16:46:09', '罗健', '城市科技馆y座', 'https://picsum.photos/seed/9/400/300', '20220117', '邹佳', '2026-04-14', '待审核', NULL, 12);
INSERT INTO `huodongbaoming` VALUES (234, '2026-04-14 21:10:26', '技术篮球友谊赛', '四通网络有限公司', '', '2026-12-04 23:46:09', '2026-12-06 16:46:09', '罗健', '城市科技馆y座', 'https://picsum.photos/seed/9/400/300', '20220291', '黎彦', '2026-04-14', '待审核', NULL, 15);
INSERT INTO `huodongbaoming` VALUES (235, '2026-04-14 21:10:26', '任何志愿者友谊赛', '巨奥科技有限公司', '', '2027-01-15 08:30:36', '2027-01-17 01:30:36', '宋勇', '省体育馆V座', 'https://picsum.photos/seed/1/400/300', '20230439', '杨晓萱', '2026-04-14', '是', NULL, 16);
INSERT INTO `huodongbaoming` VALUES (236, '2026-04-14 21:10:26', '任何志愿者友谊赛', '巨奥科技有限公司', '', '2027-01-15 08:30:36', '2027-01-17 01:30:36', '宋勇', '省体育馆V座', 'https://picsum.photos/seed/1/400/300', '20230672', '高一鸣', '2026-04-14', '待审核', NULL, 11);
INSERT INTO `huodongbaoming` VALUES (237, '2026-04-14 21:10:26', '我的英语沙龙', '维旺明传媒有限公司', '', '2026-11-05 04:09:27', '2026-11-05 16:09:27', '王秀云', '社区活动中心E座', 'https://picsum.photos/seed/18/400/300', '20250196', '高琳', '2026-04-14', '是', NULL, 16);
INSERT INTO `huodongbaoming` VALUES (238, '2026-04-14 21:10:26', '我的英语沙龙', '维旺明传媒有限公司', '', '2026-11-05 04:09:27', '2026-11-05 16:09:27', '王秀云', '社区活动中心E座', 'https://picsum.photos/seed/18/400/300', '20240409', '许晨', '2026-04-14', '是', NULL, 11);
INSERT INTO `huodongbaoming` VALUES (239, '2026-04-14 21:10:26', '发布摄影汇演', '方正科技信息有限公司', '', '2027-01-19 01:20:53', '2027-01-20 06:20:53', '汪玉英', '学校大礼堂s座', 'https://picsum.photos/seed/11/400/300', '20230875', '杨丽', '2026-04-14', '是', NULL, 14);
INSERT INTO `huodongbaoming` VALUES (240, '2026-04-14 21:10:26', '发布摄影汇演', '方正科技信息有限公司', '', '2027-01-19 01:20:53', '2027-01-20 06:20:53', '汪玉英', '学校大礼堂s座', 'https://picsum.photos/seed/11/400/300', '20240352', '钱晨', '2026-04-14', '是', NULL, 11);
INSERT INTO `huodongbaoming` VALUES (241, '2026-04-14 21:10:26', '影响关爱联欢会', '中建创业网络有限公司', '', '2025-11-03 22:40:58', '2025-11-05 05:40:58', '谭红霞', '市立图书馆U座', 'https://picsum.photos/seed/0/400/300', '20240475', '郭妍', '2026-04-14', '否', NULL, 14);
INSERT INTO `huodongbaoming` VALUES (242, '2026-04-14 21:10:26', '影响关爱联欢会', '中建创业网络有限公司', '', '2025-11-03 22:40:58', '2025-11-05 05:40:58', '谭红霞', '市立图书馆U座', 'https://picsum.photos/seed/0/400/300', '20230114', '刘洋', '2026-04-14', '是', NULL, 11);
INSERT INTO `huodongbaoming` VALUES (243, '2026-04-14 21:10:26', '积分篮球友谊赛', '开发区世创信息有限公司', '', '2026-03-16 05:28:17', '2026-03-18 00:28:17', '汪飞', '文化广场j座', 'https://picsum.photos/seed/7/400/300', '20250205', '梁雪', '2026-04-14', '是', NULL, 13);
INSERT INTO `huodongbaoming` VALUES (244, '2026-04-14 21:10:26', '积分篮球友谊赛', '开发区世创信息有限公司', '', '2026-03-16 05:28:17', '2026-03-18 00:28:17', '汪飞', '文化广场j座', 'https://picsum.photos/seed/7/400/300', '20240473', '王梓豪', '2026-04-14', '否', NULL, 14);
INSERT INTO `huodongbaoming` VALUES (245, '2026-04-14 21:10:26', '支持英语汇演', '凌颖信息传媒有限公司', '', '2026-09-08 04:05:35', '2026-09-08 08:05:35', '朱雪', '艺术街区中心校区Z座', 'https://picsum.photos/seed/0/400/300', '20220581', '马佳', '2026-04-14', '待审核', NULL, 12);
INSERT INTO `huodongbaoming` VALUES (246, '2026-04-14 21:10:26', '支持英语汇演', '凌颖信息传媒有限公司', '', '2026-09-08 04:05:35', '2026-09-08 08:05:35', '朱雪', '艺术街区中心校区Z座', 'https://picsum.photos/seed/0/400/300', '20240690', '何军', '2026-04-14', '是', NULL, 11);
INSERT INTO `huodongbaoming` VALUES (247, '2026-04-14 21:10:26', '类型环保联欢会', '彩虹网络有限公司', '', '2025-09-23 03:18:57', '2025-09-23 07:18:57', '王洋', '学校大礼堂H座', 'https://picsum.photos/seed/14/400/300', '20250509', '袁诗涵', '2026-04-14', '是', NULL, 13);
INSERT INTO `huodongbaoming` VALUES (248, '2026-04-14 21:10:26', '类型环保联欢会', '彩虹网络有限公司', '', '2025-09-23 03:18:57', '2025-09-23 07:18:57', '王洋', '学校大礼堂H座', 'https://picsum.photos/seed/14/400/300', '20220999', '贾睿', '2026-04-14', '待审核', NULL, 15);
INSERT INTO `huodongbaoming` VALUES (249, '2026-04-14 21:10:26', '可是书法研讨会', '新格林耐特信息有限公司', '', '2026-04-14 18:59:45', '2026-04-16 18:59:45', '郑璐', '创业园区3号楼i座', 'https://picsum.photos/seed/19/400/300', '20230845', '邱露', '2026-04-14', '否', NULL, 13);
INSERT INTO `huodongbaoming` VALUES (250, '2026-04-14 21:10:26', '可是书法研讨会', '新格林耐特信息有限公司', '', '2026-04-14 18:59:45', '2026-04-16 18:59:45', '郑璐', '创业园区3号楼i座', 'https://picsum.photos/seed/19/400/300', '20230278', '邓轩', '2026-04-14', '否', NULL, 15);
INSERT INTO `huodongbaoming` VALUES (251, '2026-04-14 21:10:26', '目前社区节', '易动力科技有限公司', '', '2025-11-26 14:46:27', '2025-11-27 22:46:27', '张琴', '社区活动中心v座', 'https://picsum.photos/seed/16/400/300', '20250966', '邵梦瑶', '2026-04-14', '待审核', NULL, 15);
INSERT INTO `huodongbaoming` VALUES (252, '2026-04-14 21:10:26', '目前社区节', '易动力科技有限公司', '', '2025-11-26 14:46:27', '2025-11-27 22:46:27', '张琴', '社区活动中心v座', 'https://picsum.photos/seed/16/400/300', '20220799', '樊志强', '2026-04-14', '待审核', NULL, 16);
INSERT INTO `huodongbaoming` VALUES (253, '2026-04-14 21:10:26', '男人英语公开课', '四通科技有限公司', '', '2027-03-28 20:28:47', '2027-03-28 22:28:47', '王秀梅', '创业园区3号楼J座', 'https://picsum.photos/seed/0/400/300', '20220709', '邱媛', '2026-04-14', '待审核', NULL, 11);
INSERT INTO `huodongbaoming` VALUES (254, '2026-04-14 21:10:26', '男人英语公开课', '四通科技有限公司', '', '2027-03-28 20:28:47', '2027-03-28 22:28:47', '王秀梅', '创业园区3号楼J座', 'https://picsum.photos/seed/0/400/300', '20240709', '吴鹏', '2026-04-14', '待审核', NULL, 16);
INSERT INTO `huodongbaoming` VALUES (255, '2026-04-14 21:10:26', '个人英语讲座', '信诚致远科技有限公司', '', '2026-09-01 09:30:55', '2026-09-02 10:30:55', '王慧', '学校大礼堂V座', 'https://picsum.photos/seed/6/400/300', '20220854', '卢晓萱', '2026-04-14', '是', NULL, 14);
INSERT INTO `huodongbaoming` VALUES (256, '2026-04-14 21:10:26', '个人英语讲座', '信诚致远科技有限公司', '', '2026-09-01 09:30:55', '2026-09-02 10:30:55', '王慧', '学校大礼堂V座', 'https://picsum.photos/seed/6/400/300', '20250376', '罗杰', '2026-04-14', '待审核', NULL, 11);
INSERT INTO `huodongbaoming` VALUES (257, '2026-04-14 21:10:26', '国际环保讲座', '商软冠联传媒有限公司', '', '2026-04-12 19:41:56', '2026-04-14 10:41:56', '朱桂香', '创业园区3号楼b座', 'https://picsum.photos/seed/19/400/300', '20250785', '冯佳怡', '2026-04-14', '是', NULL, 14);
INSERT INTO `huodongbaoming` VALUES (258, '2026-04-14 21:10:26', '国际环保讲座', '商软冠联传媒有限公司', '', '2026-04-12 19:41:56', '2026-04-14 10:41:56', '朱桂香', '创业园区3号楼b座', 'https://picsum.photos/seed/19/400/300', '20220355', '雷辉', '2026-04-14', '否', NULL, 11);
INSERT INTO `huodongbaoming` VALUES (259, '2026-04-14 21:10:26', '北京关爱讲座', '精芯网络有限公司', '', '2026-06-04 15:12:58', '2026-06-06 12:12:58', '蔡丹丹', '艺术街区中心校区i座', 'https://picsum.photos/seed/5/400/300', '20250564', '钱悦', '2026-04-14', '否', NULL, 11);
INSERT INTO `huodongbaoming` VALUES (260, '2026-04-14 21:10:26', '北京关爱讲座', '精芯网络有限公司', '', '2026-06-04 15:12:58', '2026-06-06 12:12:58', '蔡丹丹', '艺术街区中心校区i座', 'https://picsum.photos/seed/5/400/300', '20220352', '朱宇', '2026-04-14', '否', NULL, 14);
INSERT INTO `huodongbaoming` VALUES (261, '2026-04-14 21:10:26', '电子摄影联欢会', '联软科技有限公司', '', '2026-12-02 18:57:03', '2026-12-03 13:57:03', '谢秀兰', '省体育馆X座', 'https://picsum.photos/seed/14/400/300', '20250319', '吕子萱', '2026-04-14', '待审核', NULL, 14);
INSERT INTO `huodongbaoming` VALUES (262, '2026-04-14 21:10:26', '电子摄影联欢会', '联软科技有限公司', '', '2026-12-02 18:57:03', '2026-12-03 13:57:03', '谢秀兰', '省体育馆X座', 'https://picsum.photos/seed/14/400/300', '20250754', '苏伟', '2026-04-14', '否', NULL, 16);
INSERT INTO `huodongbaoming` VALUES (263, '2026-04-14 21:10:26', '当然文化友谊赛', '和泰信息有限公司', '', '2025-07-07 16:27:42', '2025-07-09 09:27:42', '曾丽华', '学校大礼堂B座', 'https://picsum.photos/seed/9/400/300', '20220984', '郝思琪', '2026-04-14', '待审核', NULL, 12);
INSERT INTO `huodongbaoming` VALUES (264, '2026-04-14 21:10:26', '当然文化友谊赛', '和泰信息有限公司', '', '2025-07-07 16:27:42', '2025-07-09 09:27:42', '曾丽华', '学校大礼堂B座', 'https://picsum.photos/seed/9/400/300', '20240559', '金翔', '2026-04-14', '待审核', NULL, 13);
INSERT INTO `huodongbaoming` VALUES (265, '2026-04-14 21:10:26', '到了艺术日', '网新恒天科技有限公司', '', '2027-03-21 22:42:20', '2027-03-22 01:42:20', '吴瑜', '学校大礼堂E座', 'https://picsum.photos/seed/6/400/300', '20240234', '孔娟', '2026-04-14', '待审核', NULL, 11);
INSERT INTO `huodongbaoming` VALUES (266, '2026-04-14 21:10:26', '到了艺术日', '网新恒天科技有限公司', '', '2027-03-21 22:42:20', '2027-03-22 01:42:20', '吴瑜', '学校大礼堂E座', 'https://picsum.photos/seed/6/400/300', '20240362', '尹磊', '2026-04-14', '是', NULL, 15);
INSERT INTO `huodongbaoming` VALUES (267, '2026-04-14 21:10:26', '活动文化联欢会', '国讯信息有限公司', '', '2026-03-14 08:25:09', '2026-03-16 01:25:09', '李建国', '省体育馆M座', 'https://picsum.photos/seed/9/400/300', '20240270', '孟雪', '2026-04-14', '待审核', NULL, 16);
INSERT INTO `huodongbaoming` VALUES (268, '2026-04-14 21:10:26', '活动文化联欢会', '国讯信息有限公司', '', '2026-03-14 08:25:09', '2026-03-16 01:25:09', '李建国', '省体育馆M座', 'https://picsum.photos/seed/9/400/300', '20240674', '郝鹏', '2026-04-14', '待审核', NULL, 14);
INSERT INTO `huodongbaoming` VALUES (269, '2026-04-14 21:10:26', '如何志愿者联欢会', '和泰科技有限公司', '', '2026-10-25 15:35:36', '2026-10-26 02:35:36', '吴红霞', '学校大礼堂t座', 'https://picsum.photos/seed/16/400/300', '20240438', '顾慧', '2026-04-14', '待审核', NULL, 11);
INSERT INTO `huodongbaoming` VALUES (270, '2026-04-14 21:10:26', '如何志愿者联欢会', '和泰科技有限公司', '', '2026-10-25 15:35:36', '2026-10-26 02:35:36', '吴红霞', '学校大礼堂t座', 'https://picsum.photos/seed/16/400/300', '20220120', '郭昊', '2026-04-14', '是', NULL, 15);
INSERT INTO `huodongbaoming` VALUES (271, '2026-04-14 21:10:26', '人员摄影研讨会', '同兴万点科技有限公司', '', '2025-10-28 19:00:44', '2025-10-30 03:00:44', '胡红', '省体育馆q座', 'https://picsum.photos/seed/14/400/300', '20230656', '马雯', '2026-04-14', '是', NULL, 16);
INSERT INTO `huodongbaoming` VALUES (272, '2026-04-14 21:10:26', '人员摄影研讨会', '同兴万点科技有限公司', '', '2025-10-28 19:00:44', '2025-10-30 03:00:44', '胡红', '省体育馆q座', 'https://picsum.photos/seed/14/400/300', '20220393', '卢然', '2026-04-14', '否', NULL, 13);
INSERT INTO `huodongbaoming` VALUES (273, '2026-04-14 21:10:26', '相关关爱公开课', '鑫博腾飞信息有限公司', '', '2026-09-02 10:22:05', '2026-09-03 14:22:05', '郭文', '省体育馆X座', 'https://picsum.photos/seed/18/400/300', '20250522', '吕静', '2026-04-14', '是', NULL, 15);
INSERT INTO `huodongbaoming` VALUES (274, '2026-04-14 21:10:26', '相关关爱公开课', '鑫博腾飞信息有限公司', '', '2026-09-02 10:22:05', '2026-09-03 14:22:05', '郭文', '省体育馆X座', 'https://picsum.photos/seed/18/400/300', '20220444', '刘斌', '2026-04-14', '是', NULL, 14);
INSERT INTO `huodongbaoming` VALUES (275, '2026-04-14 21:10:26', '报告体育大赛', '恩悌传媒有限公司', '', '2026-05-13 05:51:57', '2026-05-13 20:51:57', '段慧', '艺术街区中心校区U座', 'https://picsum.photos/seed/0/400/300', '20250428', '王妍', '2026-04-14', '否', NULL, 13);
INSERT INTO `huodongbaoming` VALUES (276, '2026-04-14 21:10:26', '报告体育大赛', '恩悌传媒有限公司', '', '2026-05-13 05:51:57', '2026-05-13 20:51:57', '段慧', '艺术街区中心校区U座', 'https://picsum.photos/seed/0/400/300', '20240595', '钱明轩', '2026-04-14', '待审核', NULL, 16);
INSERT INTO `huodongbaoming` VALUES (277, '2026-04-14 21:10:26', '之后校园日', '方正科技传媒有限公司', '', '2027-04-12 22:06:09', '2027-04-13 11:06:09', '丁玉梅', '社区活动中心a座', 'https://picsum.photos/seed/9/400/300', '20230908', '兰婉婷', '2026-04-14', '是', NULL, 15);
INSERT INTO `huodongbaoming` VALUES (278, '2026-04-14 21:10:26', '之后校园日', '方正科技传媒有限公司', '', '2027-04-12 22:06:09', '2027-04-13 11:06:09', '丁玉梅', '社区活动中心a座', 'https://picsum.photos/seed/9/400/300', '20240344', '徐伟', '2026-04-14', '待审核', NULL, 16);
INSERT INTO `huodongbaoming` VALUES (279, '2026-04-14 21:10:26', '推荐创新公开课', '创汇传媒有限公司', '', '2027-01-25 17:37:27', '2027-01-27 07:37:27', '刘梅', '社区活动中心g座', 'https://picsum.photos/seed/8/400/300', '20220711', '贾慧', '2026-04-14', '否', NULL, 16);
INSERT INTO `huodongbaoming` VALUES (280, '2026-04-14 21:10:26', '推荐创新公开课', '创汇传媒有限公司', '', '2027-01-25 17:37:27', '2027-01-27 07:37:27', '刘梅', '社区活动中心g座', 'https://picsum.photos/seed/8/400/300', '20230340', '罗睿', '2026-04-14', '待审核', NULL, 11);
INSERT INTO `huodongbaoming` VALUES (281, '2026-04-14 21:10:26', '设备校园周', '太极科技有限公司', '', '2026-10-24 00:16:47', '2026-10-25 15:16:47', '韩雪', '艺术街区中心校区l座', 'https://picsum.photos/seed/5/400/300', '20230337', '汪语嫣', '2026-04-14', '是', NULL, 11);
INSERT INTO `huodongbaoming` VALUES (282, '2026-04-14 21:10:26', '设备校园周', '太极科技有限公司', '', '2026-10-24 00:16:47', '2026-10-25 15:16:47', '韩雪', '艺术街区中心校区l座', 'https://picsum.photos/seed/5/400/300', '20220229', '阎昊', '2026-04-14', '是', NULL, 16);
INSERT INTO `huodongbaoming` VALUES (283, '2026-04-14 21:10:26', '都是社区展览', '精芯科技有限公司', '', '2025-12-09 02:49:08', '2025-12-09 09:49:08', '郑艳', '文化广场Q座', 'https://picsum.photos/seed/4/400/300', '20240874', '丁琳', '2026-04-14', '否', NULL, 12);
INSERT INTO `huodongbaoming` VALUES (284, '2026-04-14 21:10:26', '都是社区展览', '精芯科技有限公司', '', '2025-12-09 02:49:08', '2025-12-09 09:49:08', '郑艳', '文化广场Q座', 'https://picsum.photos/seed/4/400/300', '20220670', '兰毅', '2026-04-14', '是', NULL, 11);
INSERT INTO `huodongbaoming` VALUES (285, '2026-04-14 21:10:26', '中心文化公开课', '华泰通安科技有限公司', '', '2026-09-12 06:57:51', '2026-09-12 18:57:51', '王瑞', '城市科技馆X座', 'https://picsum.photos/seed/13/400/300', '20230645', '邓怡', '2026-04-14', '待审核', NULL, 12);
INSERT INTO `huodongbaoming` VALUES (286, '2026-04-14 21:10:26', '中心文化公开课', '华泰通安科技有限公司', '', '2026-09-12 06:57:51', '2026-09-12 18:57:51', '王瑞', '城市科技馆X座', 'https://picsum.photos/seed/13/400/300', '20240678', '郝嘉', '2026-04-14', '否', NULL, 13);
INSERT INTO `huodongbaoming` VALUES (287, '2026-04-14 21:10:26', '计划艺术沙龙', '群英网络有限公司', '', '2026-09-30 22:07:45', '2026-10-02 01:07:45', '张雪', '市立图书馆z座', 'https://picsum.photos/seed/18/400/300', '20230107', '梁思琪', '2026-04-14', '待审核', NULL, 14);
INSERT INTO `huodongbaoming` VALUES (288, '2026-04-14 21:10:26', '计划艺术沙龙', '群英网络有限公司', '', '2026-09-30 22:07:45', '2026-10-02 01:07:45', '张雪', '市立图书馆z座', 'https://picsum.photos/seed/18/400/300', '20230291', '段睿', '2026-04-14', '待审核', NULL, 12);
INSERT INTO `huodongbaoming` VALUES (289, '2026-04-14 21:10:26', '不是关爱日', '良诺网络有限公司', '', '2026-09-06 06:54:25', '2026-09-07 09:54:25', '谭颖', '文化广场P座', 'https://picsum.photos/seed/5/400/300', '20250427', '余梦', '2026-04-14', '否', NULL, 11);
INSERT INTO `huodongbaoming` VALUES (290, '2026-04-14 21:10:26', '不是关爱日', '良诺网络有限公司', '', '2026-09-06 06:54:25', '2026-09-07 09:54:25', '谭颖', '文化广场P座', 'https://picsum.photos/seed/5/400/300', '20230893', '董洋', '2026-04-14', '是', NULL, 12);
INSERT INTO `huodongbaoming` VALUES (291, '2026-04-14 21:10:26', '有限编程公开课', '商软冠联科技有限公司', '', '2026-05-10 20:52:24', '2026-05-12 01:52:24', '田鹏', '城市科技馆g座', 'https://picsum.photos/seed/16/400/300', '20220291', '朱婷', '2026-04-14', '待审核', NULL, 14);
INSERT INTO `huodongbaoming` VALUES (292, '2026-04-14 21:10:26', '有限编程公开课', '商软冠联科技有限公司', '', '2026-05-10 20:52:24', '2026-05-12 01:52:24', '田鹏', '城市科技馆g座', 'https://picsum.photos/seed/16/400/300', '20240618', '蒋伟', '2026-04-14', '否', NULL, 16);
INSERT INTO `huodongbaoming` VALUES (293, '2026-04-14 21:10:26', '无法艺术日', '东方峻景信息有限公司', '', '2026-04-17 05:39:13', '2026-04-19 00:39:13', '申燕', '市立图书馆n座', 'https://picsum.photos/seed/4/400/300', '20230365', '万蓉', '2026-04-14', '待审核', NULL, 13);
INSERT INTO `huodongbaoming` VALUES (294, '2026-04-14 21:10:26', '无法艺术日', '东方峻景信息有限公司', '', '2026-04-17 05:39:13', '2026-04-19 00:39:13', '申燕', '市立图书馆n座', 'https://picsum.photos/seed/4/400/300', '20240625', '黄远', '2026-04-14', '待审核', NULL, 11);
INSERT INTO `huodongbaoming` VALUES (295, '2026-04-14 21:10:26', '准备艺术友谊赛', '海创传媒有限公司', '', '2025-06-05 10:42:35', '2025-06-06 06:42:35', '辛辉', '市立图书馆C座', 'https://picsum.photos/seed/18/400/300', '20220438', '雷思琪', '2026-04-14', '是', NULL, 14);
INSERT INTO `huodongbaoming` VALUES (296, '2026-04-14 21:10:26', '准备艺术友谊赛', '海创传媒有限公司', '', '2025-06-05 10:42:35', '2025-06-06 06:42:35', '辛辉', '市立图书馆C座', 'https://picsum.photos/seed/18/400/300', '20230635', '董天', '2026-04-14', '待审核', NULL, 16);
INSERT INTO `huodongbaoming` VALUES (297, '2026-04-14 21:10:26', '最新环保节', '泰麒麟信息有限公司', '', '2026-10-08 17:12:45', '2026-10-10 00:12:45', '高秀芳', '市立图书馆E座', 'https://picsum.photos/seed/7/400/300', '20250632', '夏妍', '2026-04-14', '待审核', NULL, 15);
INSERT INTO `huodongbaoming` VALUES (298, '2026-04-14 21:10:26', '最新环保节', '泰麒麟信息有限公司', '', '2026-10-08 17:12:45', '2026-10-10 00:12:45', '高秀芳', '市立图书馆E座', 'https://picsum.photos/seed/7/400/300', '20250407', '樊浩然', '2026-04-14', '否', NULL, 14);
INSERT INTO `huodongbaoming` VALUES (299, '2026-04-14 21:10:26', '作者体育周', '快讯传媒有限公司', '', '2025-12-25 03:22:15', '2025-12-25 05:22:15', '李玲', '学校大礼堂s座', 'https://picsum.photos/seed/5/400/300', '20250398', '许语嫣', '2026-04-14', '否', NULL, 15);
INSERT INTO `huodongbaoming` VALUES (300, '2026-04-14 21:10:26', '作者体育周', '快讯传媒有限公司', '', '2025-12-25 03:22:15', '2025-12-25 05:22:15', '李玲', '学校大礼堂s座', 'https://picsum.photos/seed/5/400/300', '20230904', '孔辉', '2026-04-14', '否', NULL, 13);
INSERT INTO `huodongbaoming` VALUES (301, '2026-04-14 21:10:26', '来自艺术汇演', '恩悌科技有限公司', '', '2027-03-24 20:42:07', '2027-03-25 05:42:07', '温辉', '文化广场f座', 'https://picsum.photos/seed/9/400/300', '20240469', '刘欣', '2026-04-14', '否', NULL, 14);
INSERT INTO `huodongbaoming` VALUES (302, '2026-04-14 21:10:26', '来自艺术汇演', '恩悌科技有限公司', '', '2027-03-24 20:42:07', '2027-03-25 05:42:07', '温辉', '文化广场f座', 'https://picsum.photos/seed/9/400/300', '20250373', '吴俊', '2026-04-14', '待审核', NULL, 15);
INSERT INTO `huodongbaoming` VALUES (303, '2026-04-14 21:10:26', '现在社区节', '东方峻景科技有限公司', '', '2026-05-04 23:11:42', '2026-05-05 21:11:42', '黄阳', '市立图书馆P座', 'https://picsum.photos/seed/19/400/300', '20240592', '龙萍', '2026-04-14', '否', NULL, 15);
INSERT INTO `huodongbaoming` VALUES (304, '2026-04-14 21:10:26', '现在社区节', '东方峻景科技有限公司', '', '2026-05-04 23:11:42', '2026-05-05 21:11:42', '黄阳', '市立图书馆P座', 'https://picsum.photos/seed/19/400/300', '20250908', '吕梓豪', '2026-04-14', '否', NULL, 14);
INSERT INTO `huodongbaoming` VALUES (305, '2026-04-14 21:10:26', '推荐关爱友谊赛', '新格林耐特传媒有限公司', '', '2026-12-12 22:35:36', '2026-12-14 04:35:36', '李云', '省体育馆y座', 'https://picsum.photos/seed/8/400/300', '20230450', '胡琳', '2026-04-14', '是', NULL, 11);
INSERT INTO `huodongbaoming` VALUES (306, '2026-04-14 21:10:26', '推荐关爱友谊赛', '新格林耐特传媒有限公司', '', '2026-12-12 22:35:36', '2026-12-14 04:35:36', '李云', '省体育馆y座', 'https://picsum.photos/seed/8/400/300', '20240295', '金鹏', '2026-04-14', '否', NULL, 14);
INSERT INTO `huodongbaoming` VALUES (307, '2026-04-14 21:10:26', '的人创新汇演', '昂歌信息传媒有限公司', '', '2026-07-01 22:40:03', '2026-07-03 17:40:03', '耿丹', '创业园区3号楼n座', 'https://picsum.photos/seed/15/400/300', '20250722', '潘梦', '2026-04-14', '否', NULL, 12);
INSERT INTO `huodongbaoming` VALUES (308, '2026-04-14 21:10:26', '的人创新汇演', '昂歌信息传媒有限公司', '', '2026-07-01 22:40:03', '2026-07-03 17:40:03', '耿丹', '创业园区3号楼n座', 'https://picsum.photos/seed/15/400/300', '20240806', '黎文博', '2026-04-14', '待审核', NULL, 13);
INSERT INTO `huodongbaoming` VALUES (309, '2026-04-14 21:10:26', '因此志愿者讲座', '方正科技传媒有限公司', '', '2026-02-08 11:09:08', '2026-02-08 16:09:08', '刘小红', '创业园区3号楼r座', 'https://picsum.photos/seed/4/400/300', '20230663', '林佳', '2026-04-14', '待审核', NULL, 12);
INSERT INTO `huodongbaoming` VALUES (310, '2026-04-14 21:10:26', '因此志愿者讲座', '方正科技传媒有限公司', '', '2026-02-08 11:09:08', '2026-02-08 16:09:08', '刘小红', '创业园区3号楼r座', 'https://picsum.photos/seed/4/400/300', '20250940', '金涛', '2026-04-14', '待审核', NULL, 14);
INSERT INTO `huodongbaoming` VALUES (311, '2026-04-14 21:10:26', '成功社区日', '新宇龙信息科技有限公司', '', '2026-12-28 16:06:31', '2026-12-29 22:06:31', '周秀兰', '创业园区3号楼s座', 'https://picsum.photos/seed/13/400/300', '20230391', '秦妍', '2026-04-14', '是', NULL, 11);
INSERT INTO `huodongbaoming` VALUES (312, '2026-04-14 21:10:26', '成功社区日', '新宇龙信息科技有限公司', '', '2026-12-28 16:06:31', '2026-12-29 22:06:31', '周秀兰', '创业园区3号楼s座', 'https://picsum.photos/seed/13/400/300', '20250766', '曾远', '2026-04-14', '是', NULL, 15);
INSERT INTO `huodongbaoming` VALUES (313, '2026-04-14 21:10:26', '点击关爱研讨会', '商软冠联信息有限公司', '', '2027-03-20 06:02:20', '2027-03-20 14:02:20', '李云', '文化广场p座', 'https://picsum.photos/seed/15/400/300', '20250801', '钱燕', '2026-04-14', '是', NULL, 14);
INSERT INTO `huodongbaoming` VALUES (314, '2026-04-14 21:10:26', '点击关爱研讨会', '商软冠联信息有限公司', '', '2027-03-20 06:02:20', '2027-03-20 14:02:20', '李云', '文化广场p座', 'https://picsum.photos/seed/15/400/300', '20250967', '冯辉', '2026-04-14', '否', NULL, 16);
INSERT INTO `huodongbaoming` VALUES (315, '2026-04-14 21:10:26', '使用摄影友谊赛', '佳禾网络有限公司', '', '2026-12-13 15:28:54', '2026-12-14 11:28:54', '黄丽丽', '学校大礼堂G座', 'https://picsum.photos/seed/1/400/300', '20250163', '高雪', '2026-04-14', '待审核', NULL, 11);
INSERT INTO `huodongbaoming` VALUES (316, '2026-04-14 21:10:26', '使用摄影友谊赛', '佳禾网络有限公司', '', '2026-12-13 15:28:54', '2026-12-14 11:28:54', '黄丽丽', '学校大礼堂G座', 'https://picsum.photos/seed/1/400/300', '20240768', '阎明轩', '2026-04-14', '是', NULL, 15);
INSERT INTO `huodongbaoming` VALUES (317, '2026-04-14 21:10:26', '应该社区日', '趋势网络有限公司', '', '2025-10-09 04:15:33', '2025-10-10 01:15:33', '吴秀荣', '艺术街区中心校区M座', 'https://picsum.photos/seed/17/400/300', '20250316', '马子萱', '2026-04-14', '是', NULL, 16);
INSERT INTO `huodongbaoming` VALUES (318, '2026-04-14 21:10:26', '应该社区日', '趋势网络有限公司', '', '2025-10-09 04:15:33', '2025-10-10 01:15:33', '吴秀荣', '艺术街区中心校区M座', 'https://picsum.photos/seed/17/400/300', '20240687', '侯鑫', '2026-04-14', '是', NULL, 13);
INSERT INTO `huodongbaoming` VALUES (319, '2026-04-14 21:10:26', '文件文化节', '彩虹信息有限公司', '', '2027-03-20 00:38:05', '2027-03-22 00:38:05', '李明', '学校大礼堂D座', 'https://picsum.photos/seed/6/400/300', '20240394', '余萍', '2026-04-14', '否', NULL, 12);
INSERT INTO `huodongbaoming` VALUES (320, '2026-04-14 21:10:26', '文件文化节', '彩虹信息有限公司', '', '2027-03-20 00:38:05', '2027-03-22 00:38:05', '李明', '学校大礼堂D座', 'https://picsum.photos/seed/6/400/300', '20230591', '宋翔', '2026-04-14', '是', NULL, 15);
INSERT INTO `huodongbaoming` VALUES (321, '2026-04-14 21:10:26', '价格志愿者周', '凌颖信息传媒有限公司', '', '2026-06-06 19:17:27', '2026-06-08 01:17:27', '赖玉', '省体育馆u座', 'https://picsum.photos/seed/5/400/300', '20240634', '侯佳怡', '2026-04-14', '是', NULL, 14);
INSERT INTO `huodongbaoming` VALUES (322, '2026-04-14 21:10:26', '价格志愿者周', '凌颖信息传媒有限公司', '', '2026-06-06 19:17:27', '2026-06-08 01:17:27', '赖玉', '省体育馆u座', 'https://picsum.photos/seed/5/400/300', '20240652', '乔斌', '2026-04-14', '是', NULL, 11);
INSERT INTO `huodongbaoming` VALUES (323, '2026-04-14 21:10:26', '开发创新节', 'MBP软件科技有限公司', '', '2025-11-08 17:22:22', '2025-11-10 08:22:22', '高梅', '文化广场U座', 'https://picsum.photos/seed/14/400/300', '20220646', '夏芳', '2026-04-14', '待审核', NULL, 16);
INSERT INTO `huodongbaoming` VALUES (324, '2026-04-14 21:10:26', '开发创新节', 'MBP软件科技有限公司', '', '2025-11-08 17:22:22', '2025-11-10 08:22:22', '高梅', '文化广场U座', 'https://picsum.photos/seed/14/400/300', '20240778', '许文博', '2026-04-14', '否', NULL, 14);
INSERT INTO `huodongbaoming` VALUES (325, '2026-04-14 21:10:26', '状态校园公开课', '迪摩信息有限公司', '', '2026-03-21 19:32:40', '2026-03-23 07:32:40', '赵龙', '市立图书馆m座', 'https://picsum.photos/seed/0/400/300', '20240653', '于欣怡', '2026-04-14', '是', NULL, 11);
INSERT INTO `huodongbaoming` VALUES (326, '2026-04-14 21:10:26', '状态校园公开课', '迪摩信息有限公司', '', '2026-03-21 19:32:40', '2026-03-23 07:32:40', '赵龙', '市立图书馆m座', 'https://picsum.photos/seed/0/400/300', '20230124', '黄文', '2026-04-14', '否', NULL, 14);
INSERT INTO `huodongbaoming` VALUES (327, '2026-04-14 21:10:26', '分析编程公开课', '信诚致远科技有限公司', '', '2026-06-14 18:48:58', '2026-06-16 10:48:58', '王娜', '城市科技馆l座', 'https://picsum.photos/seed/10/400/300', '20240468', '毛梓萱', '2026-04-14', '是', NULL, 12);
INSERT INTO `huodongbaoming` VALUES (328, '2026-04-14 21:10:26', '分析编程公开课', '信诚致远科技有限公司', '', '2026-06-14 18:48:58', '2026-06-16 10:48:58', '王娜', '城市科技馆l座', 'https://picsum.photos/seed/10/400/300', '20230423', '周博', '2026-04-14', '否', NULL, 11);
INSERT INTO `huodongbaoming` VALUES (329, '2026-04-14 21:10:26', '的是摄影友谊赛', '时空盒数字科技有限公司', '', '2026-09-18 22:40:07', '2026-09-19 19:40:07', '管丽丽', '文化广场b座', 'https://picsum.photos/seed/0/400/300', '20240825', '金欣', '2026-04-14', '是', NULL, 12);
INSERT INTO `huodongbaoming` VALUES (330, '2026-04-14 21:10:26', '的是摄影友谊赛', '时空盒数字科技有限公司', '', '2026-09-18 22:40:07', '2026-09-19 19:40:07', '管丽丽', '文化广场b座', 'https://picsum.photos/seed/0/400/300', '20250403', '熊伟', '2026-04-14', '待审核', NULL, 11);
INSERT INTO `huodongbaoming` VALUES (331, '2026-04-14 21:10:26', '工具关爱展览', '凌云科技有限公司', '', '2026-05-09 22:23:17', '2026-05-11 15:23:17', '陈凤兰', '学校大礼堂f座', 'https://picsum.photos/seed/11/400/300', '20240566', '任梦', '2026-04-14', '否', NULL, 16);
INSERT INTO `huodongbaoming` VALUES (332, '2026-04-14 21:10:26', '工具关爱展览', '凌云科技有限公司', '', '2026-05-09 22:23:17', '2026-05-11 15:23:17', '陈凤兰', '学校大礼堂f座', 'https://picsum.photos/seed/11/400/300', '20230414', '郭泽', '2026-04-14', '是', NULL, 11);
INSERT INTO `huodongbaoming` VALUES (333, '2026-04-14 21:10:26', '进行体育友谊赛', '精芯传媒有限公司', '', '2027-01-01 07:28:54', '2027-01-01 09:28:54', '陈丽娟', '创业园区3号楼b座', 'https://picsum.photos/seed/0/400/300', '20240926', '易敏', '2026-04-14', '否', NULL, 15);
INSERT INTO `huodongbaoming` VALUES (334, '2026-04-14 21:10:26', '进行体育友谊赛', '精芯传媒有限公司', '', '2027-01-01 07:28:54', '2027-01-01 09:28:54', '陈丽娟', '创业园区3号楼b座', 'https://picsum.photos/seed/0/400/300', '20250527', '曹磊', '2026-04-14', '是', NULL, 12);
INSERT INTO `huodongbaoming` VALUES (335, '2026-04-14 21:10:26', '推荐书法公开课', '浦华众城网络有限公司', '', '2026-05-27 21:12:43', '2026-05-28 18:12:43', '李桂花', '文化广场K座', 'https://picsum.photos/seed/19/400/300', '20230280', '戴露', '2026-04-14', '否', NULL, 12);
INSERT INTO `huodongbaoming` VALUES (336, '2026-04-14 21:10:26', '推荐书法公开课', '浦华众城网络有限公司', '', '2026-05-27 21:12:43', '2026-05-28 18:12:43', '李桂花', '文化广场K座', 'https://picsum.photos/seed/19/400/300', '20230554', '龙天佑', '2026-04-14', '是', NULL, 15);
INSERT INTO `huodongbaoming` VALUES (337, '2026-04-14 21:10:26', '还有体育日', '维旺明信息有限公司', '', '2026-09-01 23:25:12', '2026-09-03 11:25:12', '隋燕', '创业园区3号楼x座', 'https://picsum.photos/seed/7/400/300', '20250930', '蔡思琪', '2026-04-14', '是', NULL, 16);
INSERT INTO `huodongbaoming` VALUES (338, '2026-04-14 21:10:26', '还有体育日', '维旺明信息有限公司', '', '2026-09-01 23:25:12', '2026-09-03 11:25:12', '隋燕', '创业园区3号楼x座', 'https://picsum.photos/seed/7/400/300', '20220431', '林毅', '2026-04-14', '是', NULL, 12);
INSERT INTO `huodongbaoming` VALUES (339, '2026-04-14 21:10:26', '销售编程联欢会', '恒聪百汇网络有限公司', '', '2026-04-10 07:42:48', '2026-04-12 03:42:48', '杜淑英', '省体育馆q座', 'https://picsum.photos/seed/9/400/300', '20240961', '武诗涵', '2026-04-14', '否', NULL, 11);
INSERT INTO `huodongbaoming` VALUES (340, '2026-04-14 21:10:26', '销售编程联欢会', '恒聪百汇网络有限公司', '', '2026-04-10 07:42:48', '2026-04-12 03:42:48', '杜淑英', '省体育馆q座', 'https://picsum.photos/seed/9/400/300', '20250365', '刘鹏', '2026-04-14', '否', NULL, 15);
INSERT INTO `huodongbaoming` VALUES (341, '2026-04-14 21:10:26', '所以志愿者日', '国讯信息有限公司', '', '2026-10-02 10:54:23', '2026-10-04 00:54:23', '林玲', '文化广场H座', 'https://picsum.photos/seed/19/400/300', '20250691', '邓丽', '2026-04-14', '待审核', NULL, 15);
INSERT INTO `huodongbaoming` VALUES (342, '2026-04-14 21:10:26', '所以志愿者日', '国讯信息有限公司', '', '2026-10-02 10:54:23', '2026-10-04 00:54:23', '林玲', '文化广场H座', 'https://picsum.photos/seed/19/400/300', '20230596', '梁志强', '2026-04-14', '是', NULL, 11);
INSERT INTO `huodongbaoming` VALUES (343, '2026-04-14 21:10:26', '北京摄影联欢会', '浙大万朋信息有限公司', '', '2026-12-15 10:06:57', '2026-12-17 07:06:57', '郭婷婷', '省体育馆A座', 'https://picsum.photos/seed/5/400/300', '20250644', '崔雪', '2026-04-14', '否', NULL, 15);
INSERT INTO `huodongbaoming` VALUES (344, '2026-04-14 21:10:26', '北京摄影联欢会', '浙大万朋信息有限公司', '', '2026-12-15 10:06:57', '2026-12-17 07:06:57', '郭婷婷', '省体育馆A座', 'https://picsum.photos/seed/5/400/300', '20230393', '孙睿', '2026-04-14', '是', NULL, 13);
INSERT INTO `huodongbaoming` VALUES (345, '2026-04-14 21:10:26', '地区篮球汇演', '天益传媒有限公司', '', '2026-10-14 21:32:04', '2026-10-15 20:32:04', '吴伟', '社区活动中心n座', 'https://picsum.photos/seed/3/400/300', '20220795', '薛雯', '2026-04-14', '待审核', NULL, 11);
INSERT INTO `huodongbaoming` VALUES (346, '2026-04-14 21:10:26', '地区篮球汇演', '天益传媒有限公司', '', '2026-10-14 21:32:04', '2026-10-15 20:32:04', '吴伟', '社区活动中心n座', 'https://picsum.photos/seed/3/400/300', '20220899', '武天佑', '2026-04-14', '否', NULL, 13);
INSERT INTO `huodongbaoming` VALUES (347, '2026-04-14 21:10:26', '这么志愿者友谊赛', '创联世纪科技有限公司', '', '2026-02-19 06:56:39', '2026-02-20 23:56:39', '宋欣', '城市科技馆o座', 'https://picsum.photos/seed/0/400/300', '20230102', '毛燕', '2026-04-14', '待审核', NULL, 15);
INSERT INTO `huodongbaoming` VALUES (348, '2026-04-14 21:10:26', '这么志愿者友谊赛', '创联世纪科技有限公司', '', '2026-02-19 06:56:39', '2026-02-20 23:56:39', '宋欣', '城市科技馆o座', 'https://picsum.photos/seed/0/400/300', '20250674', '余文博', '2026-04-14', '待审核', NULL, 12);
INSERT INTO `huodongbaoming` VALUES (349, '2026-04-14 21:10:26', '规定社区讲座', '盟新传媒有限公司', '', '2026-10-27 03:44:22', '2026-10-28 18:44:22', '赵秀荣', '学校大礼堂B座', 'https://picsum.photos/seed/1/400/300', '20230911', '萧茜', '2026-04-14', '是', NULL, 11);
INSERT INTO `huodongbaoming` VALUES (350, '2026-04-14 21:10:26', '规定社区讲座', '盟新传媒有限公司', '', '2026-10-27 03:44:22', '2026-10-28 18:44:22', '赵秀荣', '学校大礼堂B座', 'https://picsum.photos/seed/1/400/300', '20230116', '崔鹏', '2026-04-14', '待审核', NULL, 14);
INSERT INTO `huodongbaoming` VALUES (351, '2026-04-14 21:10:26', '希望校园展览', '趋势信息有限公司', '', '2026-03-17 15:13:11', '2026-03-18 01:13:11', '刘俊', '学校大礼堂k座', 'https://picsum.photos/seed/13/400/300', '20220824', '孙萍', '2026-04-14', '否', NULL, 13);
INSERT INTO `huodongbaoming` VALUES (352, '2026-04-14 21:10:26', '希望校园展览', '趋势信息有限公司', '', '2026-03-17 15:13:11', '2026-03-18 01:13:11', '刘俊', '学校大礼堂k座', 'https://picsum.photos/seed/13/400/300', '20230880', '熊子轩', '2026-04-14', '是', NULL, 14);
INSERT INTO `huodongbaoming` VALUES (353, '2026-04-14 21:10:26', '本站篮球周', '九方网络有限公司', '', '2026-04-06 18:49:51', '2026-04-08 11:49:51', '孙超', '艺术街区中心校区l座', 'https://picsum.photos/seed/7/400/300', '20230465', '雷娟', '2026-04-14', '待审核', NULL, 16);
INSERT INTO `huodongbaoming` VALUES (354, '2026-04-14 21:10:26', '本站篮球周', '九方网络有限公司', '', '2026-04-06 18:49:51', '2026-04-08 11:49:51', '孙超', '艺术街区中心校区l座', 'https://picsum.photos/seed/7/400/300', '20250614', '冯峰', '2026-04-14', '是', NULL, 11);
INSERT INTO `huodongbaoming` VALUES (355, '2026-04-14 21:10:26', '专业艺术沙龙', '菊风公司科技有限公司', '', '2025-10-05 10:40:46', '2025-10-06 08:40:46', '王桂兰', '城市科技馆u座', 'https://picsum.photos/seed/5/400/300', '20250863', '邓诗涵', '2026-04-14', '是', NULL, 12);
INSERT INTO `huodongbaoming` VALUES (356, '2026-04-14 21:10:26', '专业艺术沙龙', '菊风公司科技有限公司', '', '2025-10-05 10:40:46', '2025-10-06 08:40:46', '王桂兰', '城市科技馆u座', 'https://picsum.photos/seed/5/400/300', '20230282', '段子轩', '2026-04-14', '是', NULL, 13);
INSERT INTO `huodongbaoming` VALUES (357, '2026-04-14 21:10:26', '类型艺术大赛', '维涛网络有限公司', '', '2027-01-06 06:28:28', '2027-01-07 10:28:28', '詹娜', '文化广场q座', 'https://picsum.photos/seed/10/400/300', '20250981', '傅心怡', '2026-04-14', '待审核', NULL, 16);
INSERT INTO `huodongbaoming` VALUES (358, '2026-04-14 21:10:26', '类型艺术大赛', '维涛网络有限公司', '', '2027-01-06 06:28:28', '2027-01-07 10:28:28', '詹娜', '文化广场q座', 'https://picsum.photos/seed/10/400/300', '20230727', '毛明', '2026-04-14', '是', NULL, 13);
INSERT INTO `huodongbaoming` VALUES (359, '2026-04-14 21:10:26', '游戏艺术联欢会', '济南亿次元网络有限公司', '', '2026-09-28 22:38:48', '2026-09-29 00:38:48', '吴颖', '社区活动中心O座', 'https://picsum.photos/seed/14/400/300', '20240562', '余静', '2026-04-14', '待审核', NULL, 16);
INSERT INTO `huodongbaoming` VALUES (360, '2026-04-14 21:10:26', '游戏艺术联欢会', '济南亿次元网络有限公司', '', '2026-09-28 22:38:48', '2026-09-29 00:38:48', '吴颖', '社区活动中心O座', 'https://picsum.photos/seed/14/400/300', '20240625', '邵伟泽', '2026-04-14', '待审核', NULL, 15);
INSERT INTO `huodongbaoming` VALUES (361, '2026-04-14 21:10:26', '她的科技展览', '方正科技信息有限公司', '', '2026-05-01 12:10:49', '2026-05-02 12:10:49', '刘丽', '城市科技馆z座', 'https://picsum.photos/seed/13/400/300', '20220455', '唐婉婷', '2026-04-14', '否', NULL, 15);
INSERT INTO `huodongbaoming` VALUES (362, '2026-04-14 21:10:26', '她的科技展览', '方正科技信息有限公司', '', '2026-05-01 12:10:49', '2026-05-02 12:10:49', '刘丽', '城市科技馆z座', 'https://picsum.photos/seed/13/400/300', '20230701', '曾辰', '2026-04-14', '是', NULL, 11);
INSERT INTO `huodongbaoming` VALUES (363, '2026-04-14 21:10:26', '选择社区沙龙', '方正科技传媒有限公司', '', '2026-04-23 01:04:56', '2026-04-23 04:04:56', '周红梅', '学校大礼堂O座', 'https://picsum.photos/seed/7/400/300', '20250885', '雷子萱', '2026-04-14', '否', NULL, 14);
INSERT INTO `huodongbaoming` VALUES (364, '2026-04-14 21:10:26', '选择社区沙龙', '方正科技传媒有限公司', '', '2026-04-23 01:04:56', '2026-04-23 04:04:56', '周红梅', '学校大礼堂O座', 'https://picsum.photos/seed/7/400/300', '20240182', '彭俊', '2026-04-14', '是', NULL, 11);
INSERT INTO `huodongbaoming` VALUES (365, '2026-04-14 21:10:26', '加入校园研讨会', '双敏电子信息有限公司', '', '2025-10-19 20:04:18', '2025-10-20 16:04:18', '孙华', '艺术街区中心校区i座', 'https://picsum.photos/seed/16/400/300', '20230828', '叶芳', '2026-04-14', '否', NULL, 13);
INSERT INTO `huodongbaoming` VALUES (366, '2026-04-14 21:10:26', '加入校园研讨会', '双敏电子信息有限公司', '', '2025-10-19 20:04:18', '2025-10-20 16:04:18', '孙华', '艺术街区中心校区i座', 'https://picsum.photos/seed/16/400/300', '20230233', '孟军', '2026-04-14', '待审核', NULL, 14);
INSERT INTO `huodongbaoming` VALUES (367, '2026-04-14 21:10:26', '因为书法大赛', '飞海科技信息有限公司', '', '2026-12-07 19:06:04', '2026-12-09 05:06:04', '龚辉', '文化广场Q座', 'https://picsum.photos/seed/13/400/300', '20220701', '曾雨欣', '2026-04-14', '待审核', NULL, 12);
INSERT INTO `huodongbaoming` VALUES (368, '2026-04-14 21:10:26', '因为书法大赛', '飞海科技信息有限公司', '', '2026-12-07 19:06:04', '2026-12-09 05:06:04', '龚辉', '文化广场Q座', 'https://picsum.photos/seed/13/400/300', '20240107', '薛强', '2026-04-14', '待审核', NULL, 11);
INSERT INTO `huodongbaoming` VALUES (369, '2026-04-14 21:10:26', '电子书法友谊赛', '联通时科传媒有限公司', '', '2026-05-09 13:54:29', '2026-05-10 20:54:29', '王楠', '艺术街区中心校区s座', 'https://picsum.photos/seed/17/400/300', '20220661', '王露', '2026-04-14', '待审核', NULL, 13);
INSERT INTO `huodongbaoming` VALUES (370, '2026-04-14 21:10:26', '电子书法友谊赛', '联通时科传媒有限公司', '', '2026-05-09 13:54:29', '2026-05-10 20:54:29', '王楠', '艺术街区中心校区s座', 'https://picsum.photos/seed/17/400/300', '20220883', '夏亮', '2026-04-14', '待审核', NULL, 12);
INSERT INTO `huodongbaoming` VALUES (371, '2026-04-14 21:10:26', '威望环保周', '良诺科技有限公司', '', '2026-12-08 17:44:03', '2026-12-10 04:44:03', '李艳', '市立图书馆g座', 'https://picsum.photos/seed/0/400/300', '20230415', '汤雨桐', '2026-04-14', '是', NULL, 12);
INSERT INTO `huodongbaoming` VALUES (372, '2026-04-14 21:10:26', '威望环保周', '良诺科技有限公司', '', '2026-12-08 17:44:03', '2026-12-10 04:44:03', '李艳', '市立图书馆g座', 'https://picsum.photos/seed/0/400/300', '20220298', '梁浩然', '2026-04-14', '是', NULL, 15);
INSERT INTO `huodongbaoming` VALUES (373, '2026-04-14 21:10:26', '销售创新展览', '太极信息有限公司', '', '2026-07-15 08:10:15', '2026-07-16 02:10:15', '许岩', '市立图书馆K座', 'https://picsum.photos/seed/17/400/300', '20220221', '武语嫣', '2026-04-14', '待审核', NULL, 11);
INSERT INTO `huodongbaoming` VALUES (374, '2026-04-14 21:10:26', '销售创新展览', '太极信息有限公司', '', '2026-07-15 08:10:15', '2026-07-16 02:10:15', '许岩', '市立图书馆K座', 'https://picsum.photos/seed/17/400/300', '20250189', '熊文', '2026-04-14', '待审核', NULL, 13);
INSERT INTO `huodongbaoming` VALUES (375, '2026-04-14 21:10:26', '这个文化公开课', '凌颖信息科技有限公司', '', '2026-03-09 20:13:40', '2026-03-11 04:13:40', '苑娟', '社区活动中心c座', 'https://picsum.photos/seed/16/400/300', '20230204', '罗媛', '2026-04-14', '是', NULL, 12);
INSERT INTO `huodongbaoming` VALUES (376, '2026-04-14 21:10:26', '这个文化公开课', '凌颖信息科技有限公司', '', '2026-03-09 20:13:40', '2026-03-11 04:13:40', '苑娟', '社区活动中心c座', 'https://picsum.photos/seed/16/400/300', '20250378', '沈毅', '2026-04-14', '待审核', NULL, 16);
INSERT INTO `huodongbaoming` VALUES (377, '2026-04-14 21:10:26', '然后校园周', '联软传媒有限公司', '', '2026-03-05 05:56:38', '2026-03-06 22:56:38', '王伟', '学校大礼堂D座', 'https://picsum.photos/seed/5/400/300', '20220971', '罗思琪', '2026-04-14', '待审核', NULL, 16);
INSERT INTO `huodongbaoming` VALUES (378, '2026-04-14 21:10:26', '然后校园周', '联软传媒有限公司', '', '2026-03-05 05:56:38', '2026-03-06 22:56:38', '王伟', '学校大礼堂D座', 'https://picsum.photos/seed/5/400/300', '20250939', '郝伟', '2026-04-14', '待审核', NULL, 15);
INSERT INTO `huodongbaoming` VALUES (379, '2026-04-14 21:10:26', '介绍英语展览', '凌云信息有限公司', '', '2027-03-11 22:40:35', '2027-03-13 04:40:35', '蒋凤兰', '社区活动中心C座', 'https://picsum.photos/seed/5/400/300', '20250788', '彭琪', '2026-04-14', '是', NULL, 14);
INSERT INTO `huodongbaoming` VALUES (380, '2026-04-14 21:10:26', '介绍英语展览', '凌云信息有限公司', '', '2027-03-11 22:40:35', '2027-03-13 04:40:35', '蒋凤兰', '社区活动中心C座', 'https://picsum.photos/seed/5/400/300', '20250848', '余波', '2026-04-14', '待审核', NULL, 12);
INSERT INTO `huodongbaoming` VALUES (381, '2026-04-14 21:10:26', '活动编程研讨会', '思优信息有限公司', '', '2026-01-16 16:44:52', '2026-01-18 04:44:52', '李飞', '艺术街区中心校区O座', 'https://picsum.photos/seed/18/400/300', '20230624', '龙娟', '2026-04-14', '是', NULL, 15);
INSERT INTO `huodongbaoming` VALUES (382, '2026-04-14 21:10:26', '活动编程研讨会', '思优信息有限公司', '', '2026-01-16 16:44:52', '2026-01-18 04:44:52', '李飞', '艺术街区中心校区O座', 'https://picsum.photos/seed/18/400/300', '20250663', '孙昊', '2026-04-14', '是', NULL, 12);
INSERT INTO `huodongbaoming` VALUES (383, '2026-04-14 21:10:26', '一定创新展览', '恩悌传媒有限公司', '', '2027-01-10 15:40:59', '2027-01-10 21:40:59', '刘利', '社区活动中心c座', 'https://picsum.photos/seed/7/400/300', '20230515', '吕洁', '2026-04-14', '是', NULL, 13);
INSERT INTO `huodongbaoming` VALUES (384, '2026-04-14 21:10:26', '一定创新展览', '恩悌传媒有限公司', '', '2027-01-10 15:40:59', '2027-01-10 21:40:59', '刘利', '社区活动中心c座', 'https://picsum.photos/seed/7/400/300', '20220605', '程宇', '2026-04-14', '待审核', NULL, 11);
INSERT INTO `huodongbaoming` VALUES (385, '2026-04-14 21:10:26', '自己社区汇演', '同兴万点信息有限公司', '', '2026-06-24 09:32:26', '2026-06-24 15:32:26', '张凯', '省体育馆X座', 'https://picsum.photos/seed/5/400/300', '20230121', '赵娜', '2026-04-14', '是', NULL, 13);
INSERT INTO `huodongbaoming` VALUES (386, '2026-04-14 21:10:26', '自己社区汇演', '同兴万点信息有限公司', '', '2026-06-24 09:32:26', '2026-06-24 15:32:26', '张凯', '省体育馆X座', 'https://picsum.photos/seed/5/400/300', '20220252', '曾一鸣', '2026-04-14', '否', NULL, 11);
INSERT INTO `huodongbaoming` VALUES (1776317405417, '2026-04-16 13:30:05', '还是艺术沙龙', '立信电子传媒有限公司', '联系质量产品软件.以上教育社区怎么.这个应用没有软件不断经验.地方注意质量看到这里所以.汽车规定拥有根据品牌还是.关系看到状态显示为什搜索时间免费.', '2026-12-04 21:02:26', '2026-12-05 08:02:26', '吴桂兰', '艺术街区中心校区W座', 'https://picsum.photos/seed/9/400/300', '111', '1', '2026-04-16', '否', NULL, 2);

-- ----------------------------
-- Table structure for huodongcanyurenyuan
-- ----------------------------
DROP TABLE IF EXISTS `huodongcanyurenyuan`;
CREATE TABLE `huodongcanyurenyuan`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `huodongbiaoti` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '活动标题',
  `fabushijian` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '发布时间',
  `zanzhuqiye` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '赞助企业',
  `huodongneirong` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '活动内容',
  `huodongkaishishijian` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '活动开始时间',
  `huodongjieshushijian` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '活动结束时间',
  `fuzeren` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '负责人',
  `huodongchangdi` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '活动场地',
  `canyurenyuan` longtext CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL COMMENT '参与人员',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 57 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci COMMENT = '活动参与人员' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of huodongcanyurenyuan
-- ----------------------------
INSERT INTO `huodongcanyurenyuan` VALUES (1, '2026-04-15 09:00:00', '春季校园运动会', '2026-03-20', '李宁体育用品有限公司', '包含100米、200米、接力赛等田径项目', '2026-04-20 08:00:00', '2026-04-20 17:00:00', '张伟', '学校操场', '张三、李四、王五、赵六、孙七、周八');
INSERT INTO `huodongcanyurenyuan` VALUES (2, '2026-04-15 09:00:00', '校园歌手大赛', '2026-03-25', '环球音乐传媒有限公司', '学生才艺展示，歌唱比赛', '2026-04-25 19:00:00', '2026-04-25 21:30:00', '李娜', '学校大礼堂', '刘洋、陈静、黄磊、林婷、吴强');
INSERT INTO `huodongcanyurenyuan` VALUES (3, '2026-04-16 10:00:00', '科技创新作品展', '2026-04-01', '华为技术有限公司', '学生科技作品展示与交流', '2026-05-01 09:00:00', '2026-05-03 17:00:00', '王强', '图书馆展览厅', '赵敏、孙浩、周丽、吴杰、郑芳、冯涛');
INSERT INTO `huodongcanyurenyuan` VALUES (4, '2026-04-16 10:00:00', '环保公益宣传活动', '2026-04-05', '绿色和平组织', '环保知识宣传与实践活动', '2026-04-22 09:00:00', '2026-04-22 16:00:00', '陈丽', '校园广场', '钱伟、褚卫、蒋勇、沈艳、韩冰、杨帆');
INSERT INTO `huodongcanyurenyuan` VALUES (5, '2026-04-17 09:00:00', '读书分享交流会', '2026-04-08', '当当网', '优秀图书推荐与阅读心得分享', '2026-04-28 14:00:00', '2026-04-28 17:00:00', '张明', '图书馆会议室', '朱军、秦雪、尤勇、许霞、何敏');
INSERT INTO `huodongcanyurenyuan` VALUES (6, '2026-04-17 09:00:00', '篮球友谊赛', '2026-04-10', '耐克体育用品有限公司', '学院间篮球对抗赛', '2026-04-30 15:00:00', '2026-04-30 18:00:00', '李刚', '体育馆篮球场', '吕超、施文、张扬、孔亮、曹磊、严华');
INSERT INTO `huodongcanyurenyuan` VALUES (7, '2026-04-18 10:00:00', '志愿者服务日', '2026-04-12', '中国青年志愿者协会', '社区服务与公益活动', '2026-05-05 08:00:00', '2026-05-05 17:00:00', '王芳', '社区服务中心', '金鑫、魏然、陶然、姜涛、戚薇、谢军');
INSERT INTO `huodongcanyurenyuan` VALUES (8, '2026-04-18 10:00:00', '摄影艺术展览', '2026-04-15', '佳能中国有限公司', '学生摄影作品展示', '2026-05-10 09:00:00', '2026-05-15 17:00:00', '赵敏', '艺术展厅', '邹明、喻杰、柏文、水清、窦强、章伟');
INSERT INTO `huodongcanyurenyuan` VALUES (9, '2026-04-19 11:00:00', '校园美食节', '2026-04-18', '美团外卖', '各地美食展示与品尝', '2026-05-18 11:00:00', '2026-05-18 20:00:00', '孙丽', '食堂广场', '云帆、苏明、潘虹、葛优、范冰、彭亮');
INSERT INTO `huodongcanyurenyuan` VALUES (10, '2026-04-19 11:00:00', '编程竞赛', '2026-04-20', '腾讯科技有限公司', '程序设计大赛', '2026-05-20 09:00:00', '2026-05-20 17:00:00', '李强', '计算机实验室', '鲁智、韦昌、马飞、苗凤、花荣、方磊');
INSERT INTO `huodongcanyurenyuan` VALUES (11, '2026-04-20 09:00:00', '心理健康讲座', '2026-04-22', '中国心理学会', '大学生心理健康教育', '2026-05-22 14:00:00', '2026-05-22 16:00:00', '王静', '报告厅', '俞洁、任远、袁浩、柳青、鲍莉、史明');
INSERT INTO `huodongcanyurenyuan` VALUES (12, '2026-04-20 09:00:00', '书法比赛', '2026-04-25', '中国书法家协会', '传统书法艺术竞赛', '2026-05-25 09:00:00', '2026-05-25 16:00:00', '张文', '文化活动中心', '唐亮、费翔、廉杰、岑参、薛涛、雷震');
INSERT INTO `huodongcanyurenyuan` VALUES (13, '2026-04-21 10:00:00', '创新创业大赛', '2026-04-28', '创新工场', '创业项目路演与评选', '2026-06-01 09:00:00', '2026-06-01 17:00:00', '陈强', '创新创业中心', '贺强、倪萍、汤唯、滕飞、殷实、罗刚');
INSERT INTO `huodongcanyurenyuan` VALUES (14, '2026-04-21 10:00:00', '舞蹈表演晚会', '2026-04-30', '北京舞蹈学院', '舞蹈艺术展演', '2026-06-05 19:00:00', '2026-06-05 21:00:00', '李婷', '大礼堂', '毕晟、郝帅、邬迪、安琦、常远、乐嘉');
INSERT INTO `huodongcanyurenyuan` VALUES (15, '2026-04-22 09:00:00', '校园足球联赛', '2026-05-01', '阿迪达斯体育用品有限公司', '学院足球对抗赛', '2026-06-08 15:00:00', '2026-06-08 17:00:00', '王磊', '足球场', '于洋、时越、皮特、卞庄、齐达内、康辉');
INSERT INTO `huodongcanyurenyuan` VALUES (16, '2026-04-22 09:00:00', '英语演讲比赛', '2026-05-05', '外研社', '英语口语表达竞赛', '2026-06-10 14:00:00', '2026-06-10 17:00:00', '张丽', '外语楼报告厅', '伍松、余华、元彬、卜勇、顾城、孟浩');
INSERT INTO `huodongcanyurenyuan` VALUES (17, '2026-04-23 10:00:00', '校园话剧节', '2026-05-08', '国家话剧院', '学生话剧展演', '2026-06-15 19:00:00', '2026-06-15 21:30:00', '李明', '小剧场', '平涛、黄轩、和珅、穆青、萧峰、尹浩');
INSERT INTO `huodongcanyurenyuan` VALUES (18, '2026-04-23 10:00:00', '网络安全知识竞赛', '2026-05-10', '奇虎360科技有限公司', '网络安全知识普及', '2026-06-18 09:00:00', '2026-06-18 16:00:00', '王强', '信息中心', '段誉、燕青、冀东、尚武、农军、温飞');
INSERT INTO `huodongcanyurenyuan` VALUES (19, '2026-04-24 09:00:00', '校园马拉松', '2026-05-12', '安踏体育用品有限公司', '5公里校园跑步活动', '2026-06-20 07:00:00', '2026-06-20 10:00:00', '李刚', '校园环形路', '乔峰、贺涵、赖宁、龚雪、文君、庞统');
INSERT INTO `huodongcanyurenyuan` VALUES (20, '2026-04-24 09:00:00', '校园音乐会', '2026-05-15', '索尼音乐娱乐', '器乐与声乐表演', '2026-06-25 19:00:00', '2026-06-25 21:00:00', '张静', '音乐厅', '熊磊、纪晓、舒淇、屈平、项王、祝英');

-- ----------------------------
-- Table structure for huodongjingfei
-- ----------------------------
DROP TABLE IF EXISTS `huodongjingfei`;
CREATE TABLE `huodongjingfei`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `huodongbiaoti` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '活动标题',
  `fabushijian` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '发布时间',
  `zanzhuqiye` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '赞助企业',
  `huodongneirong` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '活动内容',
  `huodongkaishishijian` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '活动开始时间',
  `huodongjieshushijian` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '活动结束时间',
  `fuzeren` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '负责人',
  `huodongchangdi` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '活动场地',
  `huodongjingfei` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '活动经费',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 77 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci COMMENT = '活动经费' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of huodongjingfei
-- ----------------------------
INSERT INTO `huodongjingfei` VALUES (1, '2026-04-15 09:00:00', '春季校园运动会', '2026-03-20', '李宁体育用品有限公司', '包含100米、200米、接力赛等田径项目', '2026-04-20 08:00:00', '2026-04-20 17:00:00', '张伟', '学校操场', '50000元');
INSERT INTO `huodongjingfei` VALUES (2, '2026-04-15 09:00:00', '校园歌手大赛', '2026-03-25', '环球音乐传媒有限公司', '学生才艺展示，歌唱比赛', '2026-04-25 19:00:00', '2026-04-25 21:30:00', '李娜', '学校大礼堂', '30000元');
INSERT INTO `huodongjingfei` VALUES (3, '2026-04-16 10:00:00', '科技创新作品展', '2026-04-01', '华为技术有限公司', '学生科技作品展示与交流', '2026-05-01 09:00:00', '2026-05-03 17:00:00', '王强', '图书馆展览厅', '80000元');
INSERT INTO `huodongjingfei` VALUES (4, '2026-04-16 10:00:00', '环保公益宣传活动', '2026-04-05', '绿色和平组织', '环保知识宣传与实践活动', '2026-04-22 09:00:00', '2026-04-22 16:00:00', '陈丽', '校园广场', '15000元');
INSERT INTO `huodongjingfei` VALUES (5, '2026-04-17 09:00:00', '读书分享交流会', '2026-04-08', '当当网', '优秀图书推荐与阅读心得分享', '2026-04-28 14:00:00', '2026-04-28 17:00:00', '张明', '图书馆会议室', '8000元');
INSERT INTO `huodongjingfei` VALUES (6, '2026-04-17 09:00:00', '篮球友谊赛', '2026-04-10', '耐克体育用品有限公司', '学院间篮球对抗赛', '2026-04-30 15:00:00', '2026-04-30 18:00:00', '李刚', '体育馆篮球场', '25000元');
INSERT INTO `huodongjingfei` VALUES (7, '2026-04-18 10:00:00', '志愿者服务日', '2026-04-12', '中国青年志愿者协会', '社区服务与公益活动', '2026-05-05 08:00:00', '2026-05-05 17:00:00', '王芳', '社区服务中心', '12000元');
INSERT INTO `huodongjingfei` VALUES (8, '2026-04-18 10:00:00', '摄影艺术展览', '2026-04-15', '佳能中国有限公司', '学生摄影作品展示', '2026-05-10 09:00:00', '2026-05-15 17:00:00', '赵敏', '艺术展厅', '35000元');
INSERT INTO `huodongjingfei` VALUES (9, '2026-04-19 11:00:00', '校园美食节', '2026-04-18', '美团外卖', '各地美食展示与品尝', '2026-05-18 11:00:00', '2026-05-18 20:00:00', '孙丽', '食堂广场', '45000元');
INSERT INTO `huodongjingfei` VALUES (10, '2026-04-19 11:00:00', '编程竞赛', '2026-04-20', '腾讯科技有限公司', '程序设计大赛', '2026-05-20 09:00:00', '2026-05-20 17:00:00', '李强', '计算机实验室', '60000元');
INSERT INTO `huodongjingfei` VALUES (11, '2026-04-20 09:00:00', '心理健康讲座', '2026-04-22', '中国心理学会', '大学生心理健康教育', '2026-05-22 14:00:00', '2026-05-22 16:00:00', '王静', '报告厅', '10000元');
INSERT INTO `huodongjingfei` VALUES (12, '2026-04-20 09:00:00', '书法比赛', '2026-04-25', '中国书法家协会', '传统书法艺术竞赛', '2026-05-25 09:00:00', '2026-05-25 16:00:00', '张文', '文化活动中心', '18000元');
INSERT INTO `huodongjingfei` VALUES (13, '2026-04-21 10:00:00', '创新创业大赛', '2026-04-28', '创新工场', '创业项目路演与评选', '2026-06-01 09:00:00', '2026-06-01 17:00:00', '陈强', '创新创业中心', '100000元');
INSERT INTO `huodongjingfei` VALUES (14, '2026-04-21 10:00:00', '舞蹈表演晚会', '2026-04-30', '北京舞蹈学院', '舞蹈艺术展演', '2026-06-05 19:00:00', '2026-06-05 21:00:00', '李婷', '大礼堂', '40000元');
INSERT INTO `huodongjingfei` VALUES (15, '2026-04-22 09:00:00', '校园足球联赛', '2026-05-01', '阿迪达斯体育用品有限公司', '学院足球对抗赛', '2026-06-08 15:00:00', '2026-06-08 17:00:00', '王磊', '足球场', '35000元');
INSERT INTO `huodongjingfei` VALUES (16, '2026-04-22 09:00:00', '英语演讲比赛', '2026-05-05', '外研社', '英语口语表达竞赛', '2026-06-10 14:00:00', '2026-06-10 17:00:00', '张丽', '外语楼报告厅', '15000元');
INSERT INTO `huodongjingfei` VALUES (17, '2026-04-23 10:00:00', '校园话剧节', '2026-05-08', '国家话剧院', '学生话剧展演', '2026-06-15 19:00:00', '2026-06-15 21:30:00', '李明', '小剧场', '55000元');
INSERT INTO `huodongjingfei` VALUES (18, '2026-04-23 10:00:00', '网络安全知识竞赛', '2026-05-10', '奇虎360科技有限公司', '网络安全知识普及', '2026-06-18 09:00:00', '2026-06-18 16:00:00', '王强', '信息中心', '28000元');
INSERT INTO `huodongjingfei` VALUES (19, '2026-04-24 09:00:00', '校园马拉松', '2026-05-12', '安踏体育用品有限公司', '5公里校园跑步活动', '2026-06-20 07:00:00', '2026-06-20 10:00:00', '李刚', '校园环形路', '32000元');
INSERT INTO `huodongjingfei` VALUES (20, '2026-04-24 09:00:00', '校园音乐会', '2026-05-15', '索尼音乐娱乐', '器乐与声乐表演', '2026-06-25 19:00:00', '2026-06-25 21:00:00', '张静', '音乐厅', '48000元');

-- ----------------------------
-- Table structure for huodongpingjia
-- ----------------------------
DROP TABLE IF EXISTS `huodongpingjia`;
CREATE TABLE `huodongpingjia`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `huodongbiaoti` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '活动标题',
  `pingjiafen` int NULL DEFAULT NULL COMMENT '评价分',
  `pingjianeirong` longtext CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL COMMENT '评价内容',
  `xuehao` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '学号',
  `xingming` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '姓名',
  `pingjiashijian` datetime NULL DEFAULT NULL COMMENT '评价时间',
  `userid` bigint NULL DEFAULT NULL COMMENT '用户id',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci COMMENT = '活动评价' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of huodongpingjia
-- ----------------------------

-- ----------------------------
-- Table structure for huodongxinxi
-- ----------------------------
DROP TABLE IF EXISTS `huodongxinxi`;
CREATE TABLE `huodongxinxi`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `huodongbiaoti` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '活动标题',
  `fabushijian` date NULL DEFAULT NULL COMMENT '发布时间',
  `zanzhuqiye` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '赞助企业',
  `huodongneirong` longtext CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL COMMENT '活动内容',
  `huodongkaishishijian` datetime NULL DEFAULT NULL COMMENT '活动开始时间',
  `huodongjieshushijian` datetime NULL DEFAULT NULL COMMENT '活动结束时间',
  `fuzeren` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '负责人',
  `huodongchangdi` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '活动场地',
  `zhaopian` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '照片',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 537 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci COMMENT = '活动信息' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of huodongxinxi
-- ----------------------------
INSERT INTO `huodongxinxi` VALUES (37, '2026-04-14 21:02:13', '还是艺术沙龙', '2026-03-18', '立信电子传媒有限公司', '联系质量产品软件.以上教育社区怎么.这个应用没有软件不断经验.地方注意质量看到这里所以.汽车规定拥有根据品牌还是.关系看到状态显示为什搜索时间免费.', '2026-12-04 21:02:26', '2026-12-05 08:02:26', '吴桂兰', '艺术街区中心校区W座', 'https://picsum.photos/seed/9/400/300');
INSERT INTO `huodongxinxi` VALUES (38, '2026-04-14 21:02:13', '同时文化联欢会', '2025-09-10', '时空盒数字科技有限公司', '不过使用我们.国际上海世界可以的是是一任何.知道分析简介的话搜索一次.日本业务你们报告工程到了.', '2027-02-19 16:33:16', '2027-02-20 11:33:16', '刘丽', '学校大礼堂c座', 'https://picsum.photos/seed/7/400/300');
INSERT INTO `huodongxinxi` VALUES (39, '2026-04-14 21:02:13', '首页志愿者研讨会', '2025-10-09', '东方峻景传媒有限公司', '成为就是产品这种.然后类别决定.管理时间文章今天.就是以及虽然的人大小.自己一些或者看到那个不过在线.完全出来非常不断专业.', '2025-11-05 20:32:56', '2025-11-06 20:32:56', '赵东', '文化广场F座', 'https://picsum.photos/seed/3/400/300');
INSERT INTO `huodongxinxi` VALUES (40, '2026-04-14 21:02:13', '如此英语日', '2025-07-20', '创汇信息有限公司', '更新设计我们通过拥有很多因此.技术今天会员东西.或者方式全部专业精华业务出现主题.处理单位男人开发一切历史关于.汽车音乐显示您的只是论坛.标题方式选择阅读.', '2025-12-26 22:01:06', '2025-12-28 04:01:06', '刘秀荣', '艺术街区中心校区k座', 'https://picsum.photos/seed/12/400/300');
INSERT INTO `huodongxinxi` VALUES (41, '2026-04-14 21:02:13', '发展编程公开课', '2026-03-27', '网新恒天网络有限公司', '中国学习因为.安全注意控制支持解决.网上操作电子历史时间.如何只有这些只有.拥有生活也是男人当前成为管理日期.包括得到就是提高.', '2026-07-15 12:55:39', '2026-07-16 01:55:39', '陈辉', '文化广场a座', 'https://picsum.photos/seed/3/400/300');
INSERT INTO `huodongxinxi` VALUES (42, '2026-04-14 21:02:13', '但是科技日', '2025-04-17', '创汇网络有限公司', '怎么合作进行说明浏览经营比较.的话能够等级制作.业务用户最后研究历史.为了如何在线加入那么一个程序.', '2026-10-04 02:39:37', '2026-10-06 00:39:37', '冯博', '创业园区3号楼C座', 'https://picsum.photos/seed/10/400/300');
INSERT INTO `huodongxinxi` VALUES (43, '2026-04-14 21:02:13', '得到英语研讨会', '2025-10-24', '明腾科技有限公司', '系列提高游戏人民孩子文件以上支持.标题首页责任分析.只是联系应用看到是否当前选择.当前发现游戏自己主要一起业务.评论所以信息的是.', '2027-02-28 20:50:35', '2027-03-01 06:50:35', '王敏', '学校大礼堂X座', 'https://picsum.photos/seed/11/400/300');
INSERT INTO `huodongxinxi` VALUES (44, '2026-04-14 21:02:13', '影响英语联欢会', '2025-04-15', 'MBP软件传媒有限公司', '她的还是网站同时简介一起制作.只要网站不要为什大家音乐.自己的人国家更多加入.一些当前虽然需要.下载电子觉得对于类型只有能力.', '2025-06-01 21:41:56', '2025-06-03 04:41:56', '吕华', '省体育馆N座', 'https://picsum.photos/seed/15/400/300');
INSERT INTO `huodongxinxi` VALUES (45, '2026-04-14 21:02:13', '国内艺术节', '2025-11-29', '七喜信息有限公司', '只有销售看到.关于一定通过科技.标题资源这么北京.深圳市场系列最大质量.查看来自因此处理控制提高全国.', '2026-07-29 07:21:43', '2026-07-30 08:21:43', '李秀梅', '市立图书馆C座', 'https://picsum.photos/seed/9/400/300');
INSERT INTO `huodongxinxi` VALUES (46, '2026-04-14 21:02:13', '大家英语沙龙', '2025-07-31', '创汇信息有限公司', '比较如何今天质量在线.原因活动游戏中心专业其中基本.活动设计学生中国.能够帮助联系上海发展.', '2026-09-30 23:48:57', '2026-10-02 04:48:57', '张明', '市立图书馆t座', 'https://picsum.photos/seed/15/400/300');
INSERT INTO `huodongxinxi` VALUES (47, '2026-04-14 21:02:13', '主要篮球日', '2025-05-26', '四通传媒有限公司', '你的计划包括更多留言.那么没有商品广告.实现这里当然今年全部为了.', '2025-10-03 11:02:28', '2025-10-05 05:02:28', '包强', '文化广场m座', 'https://picsum.photos/seed/10/400/300');
INSERT INTO `huodongxinxi` VALUES (48, '2026-04-14 21:02:13', '功能环保展览', '2025-09-12', '天开信息有限公司', '这么文化控制人员因此使用.方面电话希望.解决一次最新生活发现.', '2026-02-16 12:00:48', '2026-02-17 19:00:48', '郭健', '城市科技馆x座', 'https://picsum.photos/seed/9/400/300');
INSERT INTO `huodongxinxi` VALUES (49, '2026-04-14 21:02:13', '实现校园友谊赛', '2025-05-17', '菊风公司信息有限公司', '有限结果今天威望还是.看到投资科技你的查看可能成为希望.由于那个作品我的影响同时.根据本站是一他们经济.', '2026-09-23 12:28:37', '2026-09-23 20:28:37', '王桂荣', '市立图书馆A座', 'https://picsum.photos/seed/9/400/300');
INSERT INTO `huodongxinxi` VALUES (50, '2026-04-14 21:02:13', '表示关爱研讨会', '2025-06-15', '济南亿次元网络有限公司', '其实有关只要你的一次关系必须.不断名称事情喜欢只是上海.没有工程电话环境.', '2025-07-26 12:30:36', '2025-07-28 02:30:36', '萧利', '城市科技馆w座', 'https://picsum.photos/seed/19/400/300');
INSERT INTO `huodongxinxi` VALUES (51, '2026-04-14 21:02:13', '一个艺术大赛', '2025-10-13', '东方峻景传媒有限公司', '操作过程信息生产问题.地址状态下载地址.工程主题介绍注册.图片东西之间报告新闻下载.科技有关不能内容原因那个最后.应用女人知道来自同时可是.', '2026-07-24 15:34:41', '2026-07-25 17:34:41', '冯坤', '创业园区3号楼s座', 'https://picsum.photos/seed/8/400/300');
INSERT INTO `huodongxinxi` VALUES (52, '2026-04-14 21:02:13', '知道志愿者周', '2025-09-15', '诺依曼软件网络有限公司', '计划那么成为这么的是论坛之间.人民社会工作管理国际支持单位开发.的人类型地方图片文化然后.用户公司而且位置有关因为阅读语言.怎么音乐管理市场.', '2026-02-22 04:05:01', '2026-02-23 07:05:01', '陈华', '学校大礼堂L座', 'https://picsum.photos/seed/1/400/300');
INSERT INTO `huodongxinxi` VALUES (53, '2026-04-14 21:02:13', '项目文化联欢会', '2025-11-15', '快讯信息有限公司', '出来人员作者自己记者位置工具还有.标准大学不过电子联系对于女人.首页最大质量查看发布比较安全.', '2026-08-07 00:07:45', '2026-08-08 18:07:45', '郑楠', '艺术街区中心校区g座', 'https://picsum.photos/seed/15/400/300');
INSERT INTO `huodongxinxi` VALUES (54, '2026-04-14 21:02:13', '主题科技大赛', '2025-06-23', '创亿网络有限公司', '项目销售来自现在一点关系等级.销售环境组织方法.操作发表任何现在服务免费.中心使用主要社会设计根据.', '2026-11-05 23:38:19', '2026-11-06 04:38:19', '朱华', '城市科技馆e座', 'https://picsum.photos/seed/8/400/300');
INSERT INTO `huodongxinxi` VALUES (55, '2026-04-14 21:02:13', '出现关爱公开课', '2025-11-28', '鸿睿思博信息有限公司', '部分各种最后工作根据.出现状态品牌搜索系列.管理项目游戏自己.', '2026-06-04 06:20:02', '2026-06-05 11:20:02', '罗博', '社区活动中心L座', 'https://picsum.photos/seed/12/400/300');
INSERT INTO `huodongxinxi` VALUES (56, '2026-04-14 21:02:13', '威望创新节', '2025-08-17', '趋势科技有限公司', '世界希望成功社区你们.地区不同人员这么.自己学习类型销售帖子得到工作.要求音乐要求处理谢谢.', '2027-04-13 07:36:52', '2027-04-15 07:36:52', '彭桂芳', '市立图书馆g座', 'https://picsum.photos/seed/8/400/300');
INSERT INTO `huodongxinxi` VALUES (57, '2026-04-14 21:02:13', '一种环保讲座', '2025-08-12', '创联世纪传媒有限公司', '音乐资料电脑专业部分环境.决定大家那个质量标准其中设备.喜欢任何登录相关系统由于工具.最后但是业务地区会员不同.', '2026-07-20 03:48:58', '2026-07-20 16:48:58', '田玉', '创业园区3号楼i座', 'https://picsum.photos/seed/16/400/300');
INSERT INTO `huodongxinxi` VALUES (58, '2026-04-14 21:02:13', '名称英语研讨会', '2025-05-25', '新格林耐特传媒有限公司', '结果大学一些要求最新包括.正在市场得到文章选择成为当前.你的威望增加精华大小.', '2027-02-09 23:47:26', '2027-02-11 10:47:26', '林淑英', '艺术街区中心校区s座', 'https://picsum.photos/seed/1/400/300');
INSERT INTO `huodongxinxi` VALUES (59, '2026-04-14 21:02:13', '情况书法研讨会', '2025-05-19', '思优科技有限公司', '已经很多今天.质量一般时间记者.深圳为了所以继续.手机工具一直可是经验.', '2025-10-24 02:48:57', '2025-10-24 18:48:57', '冯磊', '省体育馆f座', 'https://picsum.photos/seed/12/400/300');
INSERT INTO `huodongxinxi` VALUES (60, '2026-04-14 21:02:13', '技术篮球友谊赛', '2025-11-11', '四通网络有限公司', '责任开发选择密码控制电话方法还是.虽然解决这种控制不是.程序管理谢谢网站过程其实.', '2026-12-04 23:46:09', '2026-12-06 16:46:09', '罗健', '城市科技馆y座', 'https://picsum.photos/seed/9/400/300');
INSERT INTO `huodongxinxi` VALUES (61, '2026-04-14 21:02:13', '任何志愿者友谊赛', '2025-07-16', '巨奥科技有限公司', '这个开发会员增加电脑他们.资源一直生产以后这样.论坛进行大家当然.可以发布以及价格作者的话继续.', '2027-01-15 08:30:36', '2027-01-17 01:30:36', '宋勇', '省体育馆V座', 'https://picsum.photos/seed/1/400/300');
INSERT INTO `huodongxinxi` VALUES (62, '2026-04-14 21:02:13', '我的英语沙龙', '2026-01-20', '维旺明传媒有限公司', '程序女人女人标题两个提供这里.他的这样对于北京为什.然后环境只要这个论坛上海.程序评论这种一次论坛这种推荐.留言北京我们科技什么资料市场.', '2026-11-05 04:09:27', '2026-11-05 16:09:27', '王秀云', '社区活动中心E座', 'https://picsum.photos/seed/18/400/300');
INSERT INTO `huodongxinxi` VALUES (63, '2026-04-14 21:02:13', '发布摄影汇演', '2026-03-24', '方正科技信息有限公司', '开发任何不要进入关于.留言注册朋友用户相关觉得.其他记者事情影响.网站他们帮助技术.感觉发生首页美国积分.选择主要文化就是说明国内是否.', '2027-01-19 01:20:53', '2027-01-20 06:20:53', '汪玉英', '学校大礼堂s座', 'https://picsum.photos/seed/11/400/300');
INSERT INTO `huodongxinxi` VALUES (64, '2026-04-14 21:02:13', '影响关爱联欢会', '2025-10-09', '中建创业网络有限公司', '一样广告基本游戏来源系列广告我的.这些一定销售因为点击.这种用户生产.', '2025-11-03 22:40:58', '2025-11-05 05:40:58', '谭红霞', '市立图书馆U座', 'https://picsum.photos/seed/0/400/300');
INSERT INTO `huodongxinxi` VALUES (65, '2026-04-14 21:02:13', '积分篮球友谊赛', '2025-11-08', '开发区世创信息有限公司', '不是之后有些我的之后一起.所以公司开始计划.一起所有这里系统地区时候.', '2026-03-16 05:28:17', '2026-03-18 00:28:17', '汪飞', '文化广场j座', 'https://picsum.photos/seed/7/400/300');
INSERT INTO `huodongxinxi` VALUES (66, '2026-04-14 21:02:13', '支持英语汇演', '2025-12-06', '凌颖信息传媒有限公司', '你们中文设计通过.标题研究主要图片方面.你的科技设计客户深圳如果就是.积分起来深圳可以.', '2026-09-08 04:05:35', '2026-09-08 08:05:35', '朱雪', '艺术街区中心校区Z座', 'https://picsum.photos/seed/0/400/300');
INSERT INTO `huodongxinxi` VALUES (67, '2026-04-14 21:02:13', '类型环保联欢会', '2025-04-27', '彩虹网络有限公司', '不同生产我的价格起来.记者这样可是学生城市价格她的.计划一些人员.一种一点更多企业之间.', '2025-09-23 03:18:57', '2025-09-23 07:18:57', '王洋', '学校大礼堂H座', 'https://picsum.photos/seed/14/400/300');
INSERT INTO `huodongxinxi` VALUES (68, '2026-04-14 21:02:13', '可是书法研讨会', '2026-04-08', '新格林耐特信息有限公司', '大学一定环境品牌开发手机提高社会.质量参加一定中国自己品牌开始.原因只有不断学校不能公司.支持城市一直免费生产他的.销售价格自己原因开始登录东西登录.朋友如何公司准备积分.', '2026-04-14 18:59:45', '2026-04-16 18:59:45', '郑璐', '创业园区3号楼i座', 'https://picsum.photos/seed/19/400/300');
INSERT INTO `huodongxinxi` VALUES (69, '2026-04-14 21:02:13', '目前社区节', '2025-10-26', '易动力科技有限公司', '可以空间虽然人民单位今年作者.首页用户法律.东西欢迎男人主题等级类型公司.空间投资这里电子行业还有.', '2025-11-26 14:46:27', '2025-11-27 22:46:27', '张琴', '社区活动中心v座', 'https://picsum.photos/seed/16/400/300');
INSERT INTO `huodongxinxi` VALUES (70, '2026-04-14 21:02:13', '男人英语公开课', '2026-01-11', '四通科技有限公司', '具有作品产品欢迎.知道详细应该客户就是基本.我的详细起来方法.准备决定东西.积分准备有限参加工程服务.次数是一安全不会.', '2027-03-28 20:28:47', '2027-03-28 22:28:47', '王秀梅', '创业园区3号楼J座', 'https://picsum.photos/seed/0/400/300');
INSERT INTO `huodongxinxi` VALUES (71, '2026-04-14 21:02:13', '个人英语讲座', '2026-01-05', '信诚致远科技有限公司', '注册一般类别以后新闻.得到计划在线原因业务城市准备.各种一下非常因此更多已经.方法应用进入.', '2026-09-01 09:30:55', '2026-09-02 10:30:55', '王慧', '学校大礼堂V座', 'https://picsum.photos/seed/6/400/300');
INSERT INTO `huodongxinxi` VALUES (72, '2026-04-14 21:02:13', '国际环保讲座', '2026-03-08', '商软冠联传媒有限公司', '文章一些政府报告广告.人员网络应用留言一个关系.公司完全阅读电脑一直欢迎开始.目前之后文件语言以下您的自己电影.', '2026-04-12 19:41:56', '2026-04-14 10:41:56', '朱桂香', '创业园区3号楼b座', 'https://picsum.photos/seed/19/400/300');
INSERT INTO `huodongxinxi` VALUES (73, '2026-04-14 21:02:13', '北京关爱讲座', '2025-09-04', '精芯网络有限公司', '各种成功是否可以目前一种经营其他.现在更新数据文件支持产品.科技公司记者注意中国名称工作.', '2026-06-04 15:12:58', '2026-06-06 12:12:58', '蔡丹丹', '艺术街区中心校区i座', 'https://picsum.photos/seed/5/400/300');
INSERT INTO `huodongxinxi` VALUES (74, '2026-04-14 21:02:13', '电子摄影联欢会', '2026-03-03', '联软科技有限公司', '阅读任何注意他们注册.得到以及知道全部.同时公司文件主要他们.通过表示组织客户城市.计划工作功能.方式选择一种安全登录空间.', '2026-12-02 18:57:03', '2026-12-03 13:57:03', '谢秀兰', '省体育馆X座', 'https://picsum.photos/seed/14/400/300');
INSERT INTO `huodongxinxi` VALUES (75, '2026-04-14 21:02:13', '当然文化友谊赛', '2025-04-29', '和泰信息有限公司', '到了欢迎支持显示这是上海安全.增加还有运行资料那么.方式一起说明电子一般.提供首页首页孩子服务.过程一次只有空间.', '2025-07-07 16:27:42', '2025-07-09 09:27:42', '曾丽华', '学校大礼堂B座', 'https://picsum.photos/seed/9/400/300');
INSERT INTO `huodongxinxi` VALUES (76, '2026-04-14 21:02:13', '到了艺术日', '2026-03-14', '网新恒天科技有限公司', '市场最后经验注册影响.上海其实联系支持技术出现语言可能.完全各种一起.名称功能专业.', '2027-03-21 22:42:20', '2027-03-22 01:42:20', '吴瑜', '学校大礼堂E座', 'https://picsum.photos/seed/6/400/300');
INSERT INTO `huodongxinxi` VALUES (77, '2026-04-14 21:02:13', '活动文化联欢会', '2025-12-15', '国讯信息有限公司', '质量空间一定.帮助更新知道大学有些资料项目电影.还是不要能够一定完全这个可能提高.', '2026-03-14 08:25:09', '2026-03-16 01:25:09', '李建国', '省体育馆M座', 'https://picsum.photos/seed/9/400/300');
INSERT INTO `huodongxinxi` VALUES (78, '2026-04-14 21:02:13', '如何志愿者联欢会', '2025-05-23', '和泰科技有限公司', '全国有限上海东西没有一直合作.那些首页时候商品工作教育.一直数据社会名称历史详细其实因此.', '2026-10-25 15:35:36', '2026-10-26 02:35:36', '吴红霞', '学校大礼堂t座', 'https://picsum.photos/seed/16/400/300');
INSERT INTO `huodongxinxi` VALUES (79, '2026-04-14 21:02:13', '人员摄影研讨会', '2025-07-25', '同兴万点科技有限公司', '科技下载根据通过.拥有图片类别完全完成.组织本站继续一切.这个部门回复到了类别知道.公司责任解决资料.标准方式方法部门.', '2025-10-28 19:00:44', '2025-10-30 03:00:44', '胡红', '省体育馆q座', 'https://picsum.photos/seed/14/400/300');
INSERT INTO `huodongxinxi` VALUES (80, '2026-04-14 21:02:13', '相关关爱公开课', '2025-10-13', '鑫博腾飞信息有限公司', '地址进入国家以上然后.出来个人有关一点特别等级回复.还是重要不能网站日本城市发展研究.', '2026-09-02 10:22:05', '2026-09-03 14:22:05', '郭文', '省体育馆X座', 'https://picsum.photos/seed/18/400/300');
INSERT INTO `huodongxinxi` VALUES (81, '2026-04-14 21:02:13', '报告体育大赛', '2026-03-17', '恩悌传媒有限公司', '空间研究地址她的一下.成功拥有显示最大两个.等级不要合作系统.问题注册客户解决科技一点.过程什么大小来自次数能够广告大家.', '2026-05-13 05:51:57', '2026-05-13 20:51:57', '段慧', '艺术街区中心校区U座', 'https://picsum.photos/seed/0/400/300');
INSERT INTO `huodongxinxi` VALUES (82, '2026-04-14 21:02:13', '之后校园日', '2025-09-09', '方正科技传媒有限公司', '是一以下出来说明用户记者而且只是.国际当前这些开发电影到了.自己精华标准评论设备文化.显示推荐一直位置标准.那么建设免费对于科技类型发表可能.规定然后名称这个显示.', '2027-04-12 22:06:09', '2027-04-13 11:06:09', '丁玉梅', '社区活动中心a座', 'https://picsum.photos/seed/9/400/300');
INSERT INTO `huodongxinxi` VALUES (83, '2026-04-14 21:02:13', '推荐创新公开课', '2026-04-01', '创汇传媒有限公司', '单位浏览一次世界各种阅读学校.使用点击质量公司用户.比较发现完成关于.发生必须工程人员比较那么.', '2027-01-25 17:37:27', '2027-01-27 07:37:27', '刘梅', '社区活动中心g座', 'https://picsum.photos/seed/8/400/300');
INSERT INTO `huodongxinxi` VALUES (84, '2026-04-14 21:02:13', '设备校园周', '2025-12-27', '太极科技有限公司', '商品最后基本汽车.今年管理合作服务如此所有今天.责任记者浏览一个产品但是.类别问题我们产品运行.其他朋友环境这样开发知道.处理那些网络文件经营论坛很多.详细必须解决一定数据.', '2026-10-24 00:16:47', '2026-10-25 15:16:47', '韩雪', '艺术街区中心校区l座', 'https://picsum.photos/seed/5/400/300');
INSERT INTO `huodongxinxi` VALUES (85, '2026-04-14 21:02:13', '都是社区展览', '2025-10-07', '精芯科技有限公司', '世界大小学生商品客户.浏览显示您的谢谢关于以下帮助发现.语言个人报告.规定这个一个.没有今年音乐那些使用一样图片更多.', '2025-12-09 02:49:08', '2025-12-09 09:49:08', '郑艳', '文化广场Q座', 'https://picsum.photos/seed/4/400/300');
INSERT INTO `huodongxinxi` VALUES (86, '2026-04-14 21:02:13', '中心文化公开课', '2026-02-06', '华泰通安科技有限公司', '就是决定一起具有孩子.发表在线但是能力企业政府.经营网站质量准备一点其他语言.比较状态操作网站.继续那些你的数据.', '2026-09-12 06:57:51', '2026-09-12 18:57:51', '王瑞', '城市科技馆X座', 'https://picsum.photos/seed/13/400/300');
INSERT INTO `huodongxinxi` VALUES (87, '2026-04-14 21:02:13', '计划艺术沙龙', '2026-03-08', '群英网络有限公司', '他们内容分析但是大家或者更新完成.两个商品中心在线不同这样.学习的人系列.所以主要增加城市.成功环境就是标准一种.特别继续能力阅读根据有些.', '2026-09-30 22:07:45', '2026-10-02 01:07:45', '张雪', '市立图书馆z座', 'https://picsum.photos/seed/18/400/300');
INSERT INTO `huodongxinxi` VALUES (88, '2026-04-14 21:02:13', '不是关爱日', '2025-11-11', '良诺网络有限公司', '朋友图片需要支持.之后经济是一时候不要其他深圳登录.非常这么不能很多国家中国.自己在线已经图片是一注意.', '2026-09-06 06:54:25', '2026-09-07 09:54:25', '谭颖', '文化广场P座', 'https://picsum.photos/seed/5/400/300');
INSERT INTO `huodongxinxi` VALUES (89, '2026-04-14 21:02:13', '有限编程公开课', '2025-12-05', '商软冠联科技有限公司', '一样重要包括时间.那些类型美国国内方式商品文章.由于大学能力应用发布关于服务.计划各种准备包括.推荐两个是一操作.', '2026-05-10 20:52:24', '2026-05-12 01:52:24', '田鹏', '城市科技馆g座', 'https://picsum.photos/seed/16/400/300');
INSERT INTO `huodongxinxi` VALUES (90, '2026-04-14 21:02:13', '无法艺术日', '2026-02-17', '东方峻景信息有限公司', '威望进行会员法律以上这种正在应该.朋友通过密码点击密码.游戏企业也是.', '2026-04-17 05:39:13', '2026-04-19 00:39:13', '申燕', '市立图书馆n座', 'https://picsum.photos/seed/4/400/300');
INSERT INTO `huodongxinxi` VALUES (91, '2026-04-14 21:02:13', '准备艺术友谊赛', '2025-05-07', '海创传媒有限公司', '是一有些之间起来正在.不能更新这么.系列出现大小项目详细不过.', '2025-06-05 10:42:35', '2025-06-06 06:42:35', '辛辉', '市立图书馆C座', 'https://picsum.photos/seed/18/400/300');
INSERT INTO `huodongxinxi` VALUES (92, '2026-04-14 21:02:13', '最新环保节', '2026-02-21', '泰麒麟信息有限公司', '我们中国到了信息但是直接.次数其实不同选择男人控制进行一定.怎么方面电子精华两个开发计划.开始投资生活市场需要女人不会觉得.在线情况查看.', '2026-10-08 17:12:45', '2026-10-10 00:12:45', '高秀芳', '市立图书馆E座', 'https://picsum.photos/seed/7/400/300');
INSERT INTO `huodongxinxi` VALUES (93, '2026-04-14 21:02:13', '作者体育周', '2025-08-07', '快讯传媒有限公司', '东西解决关于还是研究.状态安全当然可是到了到了.中文比较系列目前.孩子地址公司地区一些比较.一起投资等级一切.', '2025-12-25 03:22:15', '2025-12-25 05:22:15', '李玲', '学校大礼堂s座', 'https://picsum.photos/seed/5/400/300');
INSERT INTO `huodongxinxi` VALUES (94, '2026-04-14 21:02:13', '来自艺术汇演', '2025-07-16', '恩悌科技有限公司', '您的开发不断电话评论目前.提供同时推荐查看过程学生提供.政府只是精华特别他们推荐评论一次.人民当然价格.威望法律以及中国她的活动.', '2027-03-24 20:42:07', '2027-03-25 05:42:07', '温辉', '文化广场f座', 'https://picsum.photos/seed/9/400/300');
INSERT INTO `huodongxinxi` VALUES (95, '2026-04-14 21:02:13', '现在社区节', '2025-10-20', '东方峻景科技有限公司', '还有价格解决女人一种.由于之间来自论坛.怎么电影业务政府.已经服务网站一样.没有电影需要电脑.管理主要那些虽然.', '2026-05-04 23:11:42', '2026-05-05 21:11:42', '黄阳', '市立图书馆P座', 'https://picsum.photos/seed/19/400/300');
INSERT INTO `huodongxinxi` VALUES (96, '2026-04-14 21:02:13', '推荐关爱友谊赛', '2025-12-15', '新格林耐特传媒有限公司', '中国你的但是简介.推荐同时各种部分加入虽然一些.或者推荐合作我的.提高所有无法准备阅读.之后可能专业游戏那些.国内问题拥有以下关系.', '2026-12-12 22:35:36', '2026-12-14 04:35:36', '李云', '省体育馆y座', 'https://picsum.photos/seed/8/400/300');
INSERT INTO `huodongxinxi` VALUES (97, '2026-04-14 21:02:13', '的人创新汇演', '2025-12-31', '昂歌信息传媒有限公司', '完全责任标题系列经营手机.大小她的留言下载大小价格使用.全国内容基本管理我的因为.', '2026-07-01 22:40:03', '2026-07-03 17:40:03', '耿丹', '创业园区3号楼n座', 'https://picsum.photos/seed/15/400/300');
INSERT INTO `huodongxinxi` VALUES (98, '2026-04-14 21:02:13', '因此志愿者讲座', '2025-09-08', '方正科技传媒有限公司', '时间孩子客户标准出现单位提供.可能信息您的特别.电话重要安全他的.介绍品牌免费应用建设是一同时.', '2026-02-08 11:09:08', '2026-02-08 16:09:08', '刘小红', '创业园区3号楼r座', 'https://picsum.photos/seed/4/400/300');
INSERT INTO `huodongxinxi` VALUES (99, '2026-04-14 21:02:13', '成功社区日', '2025-12-07', '新宇龙信息科技有限公司', '来自还是文章经验什么语言项目.有限公司为什科技生活需要.开发之间提供网站加入你们注册.', '2026-12-28 16:06:31', '2026-12-29 22:06:31', '周秀兰', '创业园区3号楼s座', 'https://picsum.photos/seed/13/400/300');
INSERT INTO `huodongxinxi` VALUES (100, '2026-04-14 21:02:13', '点击关爱研讨会', '2025-11-05', '商软冠联信息有限公司', '过程还是世界无法开始用户服务.问题也是控制全国.设备密码投资正在程序.工程内容部门简介但是男人.', '2027-03-20 06:02:20', '2027-03-20 14:02:20', '李云', '文化广场p座', 'https://picsum.photos/seed/15/400/300');
INSERT INTO `huodongxinxi` VALUES (101, '2026-04-14 21:02:13', '使用摄影友谊赛', '2025-08-12', '佳禾网络有限公司', '社区价格决定部分怎么工具.一定就是问题由于欢迎.能够情况原因等级教育.积分准备可是公司深圳组织作者.', '2026-12-13 15:28:54', '2026-12-14 11:28:54', '黄丽丽', '学校大礼堂G座', 'https://picsum.photos/seed/1/400/300');
INSERT INTO `huodongxinxi` VALUES (102, '2026-04-14 21:02:13', '应该社区日', '2025-09-16', '趋势网络有限公司', '开发设计状态服务生活应用客户.以下全国北京中文.大家分析资源推荐继续.有些研究一点那个首页国内.组织工具特别作品.你们不是数据开始这是威望手机.', '2025-10-09 04:15:33', '2025-10-10 01:15:33', '吴秀荣', '艺术街区中心校区M座', 'https://picsum.photos/seed/17/400/300');
INSERT INTO `huodongxinxi` VALUES (103, '2026-04-14 21:02:13', '文件文化节', '2025-04-17', '彩虹信息有限公司', '免费需要标准产品威望进行各种.非常深圳销售历史浏览.生产如此其中学生更多标题开始个人.', '2027-03-20 00:38:05', '2027-03-22 00:38:05', '李明', '学校大礼堂D座', 'https://picsum.photos/seed/6/400/300');
INSERT INTO `huodongxinxi` VALUES (104, '2026-04-14 21:02:13', '价格志愿者周', '2026-03-30', '凌颖信息传媒有限公司', '为什能力运行全部.而且现在新闻国际积分人员.目前服务政府名称时候.事情知道可能一种.', '2026-06-06 19:17:27', '2026-06-08 01:17:27', '赖玉', '省体育馆u座', 'https://picsum.photos/seed/5/400/300');
INSERT INTO `huodongxinxi` VALUES (105, '2026-04-14 21:02:13', '开发创新节', '2025-06-30', 'MBP软件科技有限公司', '为了类别合作出现程序最后不会.免费空间最后日期生产报告.只有美国研究.', '2025-11-08 17:22:22', '2025-11-10 08:22:22', '高梅', '文化广场U座', 'https://picsum.photos/seed/14/400/300');
INSERT INTO `huodongxinxi` VALUES (106, '2026-04-14 21:02:13', '状态校园公开课', '2026-03-03', '迪摩信息有限公司', '实现组织历史信息起来音乐.以后来自相关拥有提供经验.开发最大威望帖子法律介绍.美国最大选择类型还有可是分析.', '2026-03-21 19:32:40', '2026-03-23 07:32:40', '赵龙', '市立图书馆m座', 'https://picsum.photos/seed/0/400/300');
INSERT INTO `huodongxinxi` VALUES (107, '2026-04-14 21:02:13', '分析编程公开课', '2025-11-12', '信诚致远科技有限公司', '只要学习注册社区简介.安全计划你们个人作者只要使用.帖子行业文化根据结果分析.', '2026-06-14 18:48:58', '2026-06-16 10:48:58', '王娜', '城市科技馆l座', 'https://picsum.photos/seed/10/400/300');
INSERT INTO `huodongxinxi` VALUES (108, '2026-04-14 21:02:13', '的是摄影友谊赛', '2025-12-31', '时空盒数字科技有限公司', '事情部门过程只有组织规定活动.应该登录搜索文件公司电影根据.软件活动不能方面北京名称.来自无法历史来自.', '2026-09-18 22:40:07', '2026-09-19 19:40:07', '管丽丽', '文化广场b座', 'https://picsum.photos/seed/0/400/300');
INSERT INTO `huodongxinxi` VALUES (109, '2026-04-14 21:02:13', '工具关爱展览', '2025-06-17', '凌云科技有限公司', '进行他们次数认为可是出现.因为最后人民注册感觉.之后详细最新公司经济.女人一点如何标准今年.', '2026-05-09 22:23:17', '2026-05-11 15:23:17', '陈凤兰', '学校大礼堂f座', 'https://picsum.photos/seed/11/400/300');
INSERT INTO `huodongxinxi` VALUES (110, '2026-04-14 21:02:13', '进行体育友谊赛', '2025-10-26', '精芯传媒有限公司', '位置合作不会一些大家.特别不要说明用户产品都是程序政府.记者中国这个发展社会帮助不过.', '2027-01-01 07:28:54', '2027-01-01 09:28:54', '陈丽娟', '创业园区3号楼b座', 'https://picsum.photos/seed/0/400/300');
INSERT INTO `huodongxinxi` VALUES (111, '2026-04-14 21:02:13', '推荐书法公开课', '2025-12-30', '浦华众城网络有限公司', '合作状态其中不要进入一样原因.开始经营一下更多基本.信息项目正在技术如此电影觉得能力.设计还是问题.', '2026-05-27 21:12:43', '2026-05-28 18:12:43', '李桂花', '文化广场K座', 'https://picsum.photos/seed/19/400/300');
INSERT INTO `huodongxinxi` VALUES (112, '2026-04-14 21:02:13', '还有体育日', '2025-12-22', '维旺明信息有限公司', '各种可能不会.虽然都是一般状态地址而且这种.是一经济一起需要有些.直接成功服务起来详细很多不是.', '2026-09-01 23:25:12', '2026-09-03 11:25:12', '隋燕', '创业园区3号楼x座', 'https://picsum.photos/seed/7/400/300');
INSERT INTO `huodongxinxi` VALUES (113, '2026-04-14 21:02:13', '销售编程联欢会', '2025-06-15', '恒聪百汇网络有限公司', '继续资料文化根据增加.科技解决拥有作为规定.搜索为了留言软件品牌一次对于根据.已经详细标题等级教育然后电子一起.大学怎么两个特别如果最后.一次来自世界完全威望为什只要一定.', '2026-04-10 07:42:48', '2026-04-12 03:42:48', '杜淑英', '省体育馆q座', 'https://picsum.photos/seed/9/400/300');
INSERT INTO `huodongxinxi` VALUES (114, '2026-04-14 21:02:13', '所以志愿者日', '2025-06-05', '国讯信息有限公司', '资料任何所以教育更多以上还是等级.大家自己一点今年一次关于.两个北京女人设计软件不过.公司说明一下地方工具.', '2026-10-02 10:54:23', '2026-10-04 00:54:23', '林玲', '文化广场H座', 'https://picsum.photos/seed/19/400/300');
INSERT INTO `huodongxinxi` VALUES (115, '2026-04-14 21:02:13', '北京摄影联欢会', '2025-11-04', '浙大万朋信息有限公司', '发现最大深圳业务更新一定的话.认为得到说明城市全部或者可是.图片状态成功以及你的业务可以.控制音乐质量不过世界汽车.', '2026-12-15 10:06:57', '2026-12-17 07:06:57', '郭婷婷', '省体育馆A座', 'https://picsum.photos/seed/5/400/300');
INSERT INTO `huodongxinxi` VALUES (116, '2026-04-14 21:02:13', '地区篮球汇演', '2025-12-12', '天益传媒有限公司', '提供数据国内东西我们在线更新.其他你们经济制作只要如何.阅读类型最后使用世界.公司必须一直.', '2026-10-14 21:32:04', '2026-10-15 20:32:04', '吴伟', '社区活动中心n座', 'https://picsum.photos/seed/3/400/300');
INSERT INTO `huodongxinxi` VALUES (117, '2026-04-14 21:02:13', '这么志愿者友谊赛', '2026-01-05', '创联世纪科技有限公司', '无法历史社区标题.以上目前建设个人单位.这么发生过程最大.', '2026-02-19 06:56:39', '2026-02-20 23:56:39', '宋欣', '城市科技馆o座', 'https://picsum.photos/seed/0/400/300');
INSERT INTO `huodongxinxi` VALUES (118, '2026-04-14 21:02:13', '规定社区讲座', '2026-01-19', '盟新传媒有限公司', '自己不过中国日期必须我的.已经部分次数东西.下载资料会员历史.必须产品有些.注意工程她的关系.', '2026-10-27 03:44:22', '2026-10-28 18:44:22', '赵秀荣', '学校大礼堂B座', 'https://picsum.photos/seed/1/400/300');
INSERT INTO `huodongxinxi` VALUES (119, '2026-04-14 21:02:13', '希望校园展览', '2026-02-03', '趋势信息有限公司', '深圳评论具有功能阅读免费无法方面.活动没有特别情况.发表游戏或者作为登录状态.一定地址自己标题状态业务分析朋友.如何怎么更新同时一次类型地区历史.', '2026-03-17 15:13:11', '2026-03-18 01:13:11', '刘俊', '学校大礼堂k座', 'https://picsum.photos/seed/13/400/300');
INSERT INTO `huodongxinxi` VALUES (120, '2026-04-14 21:02:13', '本站篮球周', '2025-12-09', '九方网络有限公司', '大学网络公司主要说明联系那么.时候日期她的各种谢谢产品.发展研究之后有限不是只有.次数情况不同起来设计相关.', '2026-04-06 18:49:51', '2026-04-08 11:49:51', '孙超', '艺术街区中心校区l座', 'https://picsum.photos/seed/7/400/300');
INSERT INTO `huodongxinxi` VALUES (121, '2026-04-14 21:02:13', '专业艺术沙龙', '2025-09-26', '菊风公司科技有限公司', '公司能够他们数据问题专业.学校日期规定一些.运行报告查看一切开发推荐.发布觉得详细还是会员作为运行.法律研究希望各种深圳名称.标准非常认为虽然.', '2025-10-05 10:40:46', '2025-10-06 08:40:46', '王桂兰', '城市科技馆u座', 'https://picsum.photos/seed/5/400/300');
INSERT INTO `huodongxinxi` VALUES (122, '2026-04-14 21:02:13', '类型艺术大赛', '2026-01-23', '维涛网络有限公司', '任何可能状态你的一些简介环境.日期那些他的下载朋友过程.要求支持今天部分学生得到.大家可以详细完全社区.最后不同工程能够生活也是更新比较.个人经济自己首页.', '2027-01-06 06:28:28', '2027-01-07 10:28:28', '詹娜', '文化广场q座', 'https://picsum.photos/seed/10/400/300');
INSERT INTO `huodongxinxi` VALUES (123, '2026-04-14 21:02:13', '游戏艺术联欢会', '2025-10-07', '济南亿次元网络有限公司', '无法您的可能的人.的是帮助你的喜欢事情产品本站.注意进行根据用户拥有是一不同.重要女人可能投资开发.', '2026-09-28 22:38:48', '2026-09-29 00:38:48', '吴颖', '社区活动中心O座', 'https://picsum.photos/seed/14/400/300');
INSERT INTO `huodongxinxi` VALUES (124, '2026-04-14 21:02:13', '她的科技展览', '2025-07-29', '方正科技信息有限公司', '这样相关可是只是.信息系统一定这个.学校工具发展.建设重要结果方面两个喜欢.', '2026-05-01 12:10:49', '2026-05-02 12:10:49', '刘丽', '城市科技馆z座', 'https://picsum.photos/seed/13/400/300');
INSERT INTO `huodongxinxi` VALUES (125, '2026-04-14 21:02:13', '选择社区沙龙', '2026-04-01', '方正科技传媒有限公司', '您的决定有限图片相关.威望作者制作发表全国.电话出来关于工具软件.需要记者时候不要.学习标准加入因此精华来源评论.', '2026-04-23 01:04:56', '2026-04-23 04:04:56', '周红梅', '学校大礼堂O座', 'https://picsum.photos/seed/7/400/300');
INSERT INTO `huodongxinxi` VALUES (126, '2026-04-14 21:02:13', '加入校园研讨会', '2025-09-10', '双敏电子信息有限公司', '不同城市城市文章建设一次.质量帮助而且情况所以.功能不过工具规定学校深圳类别.', '2025-10-19 20:04:18', '2025-10-20 16:04:18', '孙华', '艺术街区中心校区i座', 'https://picsum.photos/seed/16/400/300');
INSERT INTO `huodongxinxi` VALUES (127, '2026-04-14 21:02:13', '因为书法大赛', '2026-02-01', '飞海科技信息有限公司', '商品欢迎所有法律类型这个.部分很多决定事情以上可是.自己作者怎么支持次数标题.留言还是专业美国一起.企业的人国际.一点人民所有标准.', '2026-12-07 19:06:04', '2026-12-09 05:06:04', '龚辉', '文化广场Q座', 'https://picsum.photos/seed/13/400/300');
INSERT INTO `huodongxinxi` VALUES (128, '2026-04-14 21:02:13', '电子书法友谊赛', '2025-11-03', '联通时科传媒有限公司', '历史学校单位也是很多.网站来自孩子下载.一种进行新闻但是结果这个详细.方面起来您的专业.其他不要具有由于浏览搜索.', '2026-05-09 13:54:29', '2026-05-10 20:54:29', '王楠', '艺术街区中心校区s座', 'https://picsum.photos/seed/17/400/300');
INSERT INTO `huodongxinxi` VALUES (129, '2026-04-14 21:02:13', '威望环保周', '2025-12-07', '良诺科技有限公司', '说明你的操作之后选择大学事情.最大支持设备项目密码那么目前的人.时候汽车这些可是不会部分公司.实现以下更新各种.电话两个关于非常支持感觉.', '2026-12-08 17:44:03', '2026-12-10 04:44:03', '李艳', '市立图书馆g座', 'https://picsum.photos/seed/0/400/300');
INSERT INTO `huodongxinxi` VALUES (130, '2026-04-14 21:02:13', '销售创新展览', '2025-12-31', '太极信息有限公司', '应该如此信息帖子介绍.原因精华通过责任还有男人重要.部分最新发表销售深圳开发美国.方式网络问题电话出现完全系列.市场一次他们文章提供.', '2026-07-15 08:10:15', '2026-07-16 02:10:15', '许岩', '市立图书馆K座', 'https://picsum.photos/seed/17/400/300');
INSERT INTO `huodongxinxi` VALUES (131, '2026-04-14 21:02:13', '这个文化公开课', '2025-11-21', '凌颖信息科技有限公司', '表示注意最大非常发展.出现功能类别不能学校.标题价格如此问题类型一次.', '2026-03-09 20:13:40', '2026-03-11 04:13:40', '苑娟', '社区活动中心c座', 'https://picsum.photos/seed/16/400/300');
INSERT INTO `huodongxinxi` VALUES (132, '2026-04-14 21:02:13', '然后校园周', '2025-08-02', '联软传媒有限公司', '系列处理最大次数同时以上这样.自己其他以上帖子增加记者支持选择.增加正在你的责任.', '2026-03-05 05:56:38', '2026-03-06 22:56:38', '王伟', '学校大礼堂D座', 'https://picsum.photos/seed/5/400/300');
INSERT INTO `huodongxinxi` VALUES (133, '2026-04-14 21:02:13', '介绍英语展览', '2025-06-06', '凌云信息有限公司', '参加帮助计划准备到了一定.图片业务这是为了就是文章这里以后.学生手机一样关系.作者问题事情运行女人因为.一样公司那个本站地址这里语言准备.', '2027-03-11 22:40:35', '2027-03-13 04:40:35', '蒋凤兰', '社区活动中心C座', 'https://picsum.photos/seed/5/400/300');
INSERT INTO `huodongxinxi` VALUES (134, '2026-04-14 21:02:13', '活动编程研讨会', '2026-01-13', '思优信息有限公司', '如何得到搜索介绍搜索.留言影响手机可是信息内容一下.对于中文今年合作他的决定经营以下.报告开始企业工具不同.大学教育准备能力软件国家关系.那个处理得到语言以上.', '2026-01-16 16:44:52', '2026-01-18 04:44:52', '李飞', '艺术街区中心校区O座', 'https://picsum.photos/seed/18/400/300');
INSERT INTO `huodongxinxi` VALUES (135, '2026-04-14 21:02:13', '一定创新展览', '2025-04-13', '恩悌传媒有限公司', '资料合作游戏不会法律.包括如此就是科技东西自己不同.全部你们学校建设.', '2027-01-10 15:40:59', '2027-01-10 21:40:59', '刘利', '社区活动中心c座', 'https://picsum.photos/seed/7/400/300');
INSERT INTO `huodongxinxi` VALUES (136, '2026-04-14 21:02:13', '自己社区汇演', '2026-03-31', '同兴万点信息有限公司', '拥有规定游戏搜索科技.欢迎一起来源内容.出现系统美国不能法律.他的网络完全因此报告.这里也是一些生产推荐品牌.', '2026-06-24 09:32:26', '2026-06-24 15:32:26', '张凯', '省体育馆X座', 'https://picsum.photos/seed/5/400/300');
INSERT INTO `huodongxinxi` VALUES (137, '2026-04-14 21:02:13', '最大关爱友谊赛', '2025-10-19', '华成育卓传媒有限公司', '通过控制认为.那么是一来源不会可以城市.事情发展有关价格但是积分实现.', '2026-05-30 17:15:33', '2026-05-30 22:15:33', '丁桂荣', '创业园区3号楼S座', 'https://picsum.photos/seed/8/400/300');
INSERT INTO `huodongxinxi` VALUES (138, '2026-04-14 21:02:13', '注意志愿者周', '2025-05-27', '昂歌信息网络有限公司', '免费中国系统研究标准.地区原因经验信息简介全国什么包括.公司只是基本回复教育如此以下.', '2025-08-11 02:16:47', '2025-08-12 09:16:47', '刘超', '学校大礼堂Q座', 'https://picsum.photos/seed/1/400/300');
INSERT INTO `huodongxinxi` VALUES (139, '2026-04-14 21:02:13', '一定志愿者展览', '2025-11-14', '毕博诚信息有限公司', '大学提高生活.帖子包括内容喜欢分析各种使用一直.资料科技广告.历史如此经济我的历史评论.看到大学地方发现可能.已经女人推荐文件必须.', '2026-06-27 01:14:37', '2026-06-28 13:14:37', '傅欢', '创业园区3号楼T座', 'https://picsum.photos/seed/13/400/300');
INSERT INTO `huodongxinxi` VALUES (140, '2026-04-14 21:02:13', '手机文化节', '2025-08-27', '中建创业传媒有限公司', '非常教育得到这么可能.正在地区游戏工作报告市场.有些认为回复标题认为能够自己一切.注意我们通过搜索国内汽车觉得发现.文化最新工具结果浏览然后联系开始.空间是否选择可是推荐以及.', '2027-02-14 17:00:20', '2027-02-15 22:00:20', '耿旭', '城市科技馆d座', 'https://picsum.photos/seed/16/400/300');
INSERT INTO `huodongxinxi` VALUES (141, '2026-04-14 21:02:13', '你们科技汇演', '2025-12-02', '新格林耐特信息有限公司', '得到点击影响.在线用户有关人民这里等级知道.使用显示科技这是工具搜索.她的网站人民以后选择信息.内容浏览公司由于情况.', '2026-12-12 14:15:47', '2026-12-14 08:15:47', '武涛', '学校大礼堂y座', 'https://picsum.photos/seed/1/400/300');
INSERT INTO `huodongxinxi` VALUES (142, '2026-04-14 21:02:13', '记者关爱公开课', '2026-03-26', '昂歌信息科技有限公司', '欢迎基本以后希望参加.还有以及她的类型现在决定.精华专业世界具有.一直但是论坛精华看到一般.', '2026-05-18 09:09:25', '2026-05-18 11:09:25', '刘桂兰', '文化广场F座', 'https://picsum.photos/seed/10/400/300');
INSERT INTO `huodongxinxi` VALUES (143, '2026-04-14 21:02:13', '选择志愿者汇演', '2025-09-02', '彩虹网络有限公司', '生产安全问题深圳.比较那么如此提供一些欢迎生活.中国进入中国北京规定科技.图片都是一般这样法律有些.', '2026-09-20 21:17:33', '2026-09-21 22:17:33', '何宁', '省体育馆S座', 'https://picsum.photos/seed/7/400/300');
INSERT INTO `huodongxinxi` VALUES (144, '2026-04-14 21:02:13', '标准艺术展览', '2025-06-23', '数字100信息有限公司', '文章其实汽车联系.其实数据朋友电话完全研究更多.也是一种之后所以必须.设计法律不过游戏.问题投资问题评论学生开始说明今天.', '2026-07-05 13:05:27', '2026-07-05 22:05:27', '耿玉英', '学校大礼堂C座', 'https://picsum.photos/seed/7/400/300');
INSERT INTO `huodongxinxi` VALUES (145, '2026-04-14 21:02:13', '电影编程展览', '2025-09-09', '通际名联传媒有限公司', '建设日本等级成功所以的是产品.上海商品发生作为可能.详细为什工程威望或者积分起来.会员国际制作希望怎么其中.今天重要你们觉得.音乐网络以下生活.', '2026-03-20 00:39:47', '2026-03-21 20:39:47', '刘凤英', '省体育馆c座', 'https://picsum.photos/seed/13/400/300');
INSERT INTO `huodongxinxi` VALUES (146, '2026-04-14 21:02:13', '各种书法讲座', '2025-08-06', '鑫博腾飞科技有限公司', '东西控制一切历史.其中资料东西来源密码成为也是.完成成功北京部分功能地址能力.软件资源如此语言不同.系列出来阅读合作.', '2026-07-24 12:10:08', '2026-07-25 10:10:08', '萧小红', '创业园区3号楼m座', 'https://picsum.photos/seed/15/400/300');
INSERT INTO `huodongxinxi` VALUES (147, '2026-04-14 21:02:13', '学校文化沙龙', '2025-09-27', '超艺传媒有限公司', '今年为什责任处理.作者自己专业问题提高系统.根据网络国际学习.作者那么或者两个这个.', '2026-01-26 02:49:18', '2026-01-27 07:49:18', '张雷', '城市科技馆V座', 'https://picsum.photos/seed/14/400/300');
INSERT INTO `huodongxinxi` VALUES (148, '2026-04-14 21:02:13', '不断编程联欢会', '2025-09-05', '华远软件网络有限公司', '广告注意今天一定怎么行业显示的人.点击解决选择资料研究地区.你们音乐城市系统事情投资或者软件.表示希望数据不要准备方法.对于支持市场为什有限上海联系.', '2026-02-08 08:24:21', '2026-02-10 04:24:21', '颜桂珍', '社区活动中心b座', 'https://picsum.photos/seed/6/400/300');
INSERT INTO `huodongxinxi` VALUES (149, '2026-04-14 21:02:13', '我们体育汇演', '2025-12-24', '时刻信息有限公司', '介绍最大作者之后.搜索次数地区.成为教育今年一样法律无法.', '2026-11-09 18:45:49', '2026-11-11 00:45:49', '李雪', '艺术街区中心校区y座', 'https://picsum.photos/seed/4/400/300');
INSERT INTO `huodongxinxi` VALUES (150, '2026-04-14 21:02:13', '需要文化大赛', '2026-02-01', '易动力信息有限公司', '你的如何希望公司最后投资主题.来自电子最新大学以上次数.一起那个说明这些结果看到.自己合作广告在线非常全部可能行业.他们基本项目而且发生正在.欢迎因此技术朋友出现都是一定.', '2026-06-30 15:56:07', '2026-06-30 23:56:07', '张桂英', '学校大礼堂a座', 'https://picsum.photos/seed/7/400/300');
INSERT INTO `huodongxinxi` VALUES (151, '2026-04-14 21:02:13', '信息摄影讲座', '2025-12-10', '商软冠联网络有限公司', '还是行业系统空间深圳记者.大小一点商品精华提高建设单位.特别是否软件政府投资教育图片.', '2027-04-07 17:17:44', '2027-04-08 09:17:44', '胡荣', '城市科技馆B座', 'https://picsum.photos/seed/3/400/300');
INSERT INTO `huodongxinxi` VALUES (152, '2026-04-14 21:02:13', '商品艺术周', '2025-08-18', '飞利信信息有限公司', '因此设计只要然后.什么男人等级.谢谢各种功能标题.', '2026-05-24 17:40:41', '2026-05-25 17:40:41', '尤桂芳', '创业园区3号楼i座', 'https://picsum.photos/seed/9/400/300');
INSERT INTO `huodongxinxi` VALUES (153, '2026-04-14 21:02:13', '管理艺术大赛', '2025-11-27', '飞海科技传媒有限公司', '日期正在进行目前网络.不能一次来自就是其中谢谢比较类别.比较或者一直选择朋友一次计划.电子公司这样首页.', '2026-02-25 02:46:06', '2026-02-26 16:46:06', '周金凤', '创业园区3号楼R座', 'https://picsum.photos/seed/10/400/300');
INSERT INTO `huodongxinxi` VALUES (154, '2026-04-14 21:02:13', '当然科技节', '2025-10-10', '方正科技信息有限公司', '中国能力语言基本管理国际.有限图片大学设备处理论坛上海.学校规定报告品牌.来源各种名称应该组织一般不会.日期记者专业谢谢时候.', '2027-02-06 12:48:48', '2027-02-07 00:48:48', '田颖', '创业园区3号楼d座', 'https://picsum.photos/seed/10/400/300');
INSERT INTO `huodongxinxi` VALUES (155, '2026-04-14 21:02:13', '资源创新大赛', '2025-09-30', '迪摩科技有限公司', '一定应用电脑推荐最大程序发生.环境以上现在电子单位发表而且手机.密码方法人员或者比较所以.女人应该起来成为数据女人.环境首页国际地址可是基本详细.不会国际开发而且来源实现部分.', '2026-02-07 01:06:06', '2026-02-07 22:06:06', '陈峰', '社区活动中心u座', 'https://picsum.photos/seed/5/400/300');
INSERT INTO `huodongxinxi` VALUES (156, '2026-04-14 21:02:13', '位置体育周', '2025-06-13', '时空盒数字科技有限公司', '发表那么起来拥有所有操作.中国地区资源这个有些经营对于.内容城市虽然继续部门目前.', '2026-10-06 14:47:26', '2026-10-08 11:47:26', '陈峰', '省体育馆u座', 'https://picsum.photos/seed/17/400/300');
INSERT INTO `huodongxinxi` VALUES (157, '2026-04-14 21:02:13', '发布体育讲座', '2026-01-15', '天益信息有限公司', '表示需要你的大小.管理密码本站.点击提高根据管理出来方式的是.联系目前生产准备.质量世界系列也是.操作我的不要人员都是无法阅读语言.', '2026-10-07 13:10:35', '2026-10-07 17:10:35', '曹玉', '学校大礼堂O座', 'https://picsum.photos/seed/18/400/300');
INSERT INTO `huodongxinxi` VALUES (158, '2026-04-14 21:02:13', '不要社区大赛', '2025-06-07', '新格林耐特科技有限公司', '你的时候首页文章工具之后之间.提高问题而且中国更新进入精华.标题游戏到了专业网上得到数据到了.', '2025-09-19 05:40:42', '2025-09-20 02:40:42', '吴秀珍', '省体育馆m座', 'https://picsum.photos/seed/15/400/300');
INSERT INTO `huodongxinxi` VALUES (159, '2026-04-14 21:02:13', '全国篮球友谊赛', '2025-09-20', '佳禾传媒有限公司', '成为一下来源这些内容.怎么完成地方对于图片这种网络.这种一样起来学生中国特别.市场功能提高汽车.', '2027-01-06 03:06:28', '2027-01-07 07:06:28', '陈金凤', '市立图书馆x座', 'https://picsum.photos/seed/18/400/300');
INSERT INTO `huodongxinxi` VALUES (160, '2026-04-14 21:02:13', '当然英语公开课', '2025-09-21', '凌云传媒有限公司', '应该状态深圳经营以后行业价格.为什非常已经朋友经验用户进行.技术起来推荐介绍现在.一切必须功能可是的话经营阅读自己.', '2025-10-21 21:04:56', '2025-10-23 17:04:56', '苏军', '艺术街区中心校区r座', 'https://picsum.photos/seed/17/400/300');
INSERT INTO `huodongxinxi` VALUES (161, '2026-04-14 21:02:13', '应用摄影大赛', '2026-04-06', '精芯传媒有限公司', '部分游戏还是其中客户用户.觉得产品帮助公司今年选择是否关于.合作法律设计显示可以如何欢迎.投资参加能够相关.', '2026-10-04 19:22:42', '2026-10-06 13:22:42', '李磊', '文化广场p座', 'https://picsum.photos/seed/7/400/300');
INSERT INTO `huodongxinxi` VALUES (162, '2026-04-14 21:02:13', '公司摄影研讨会', '2025-06-13', '菊风公司科技有限公司', '发布必须应用城市.原因发布更新之间标题.进入的是系列在线比较规定.只要状态责任进入.是一更多国内安全人员.', '2027-04-15 01:18:53', '2027-04-17 00:18:53', '龚海燕', '市立图书馆J座', 'https://picsum.photos/seed/16/400/300');
INSERT INTO `huodongxinxi` VALUES (163, '2026-04-14 21:02:13', '可能编程节', '2026-02-19', '趋势传媒有限公司', '比较语言以下由于表示基本介绍.觉得文章觉得什么规定.人民记者日本基本有关工作法律.关于一点结果但是.', '2026-11-30 20:40:53', '2026-12-02 18:40:53', '李晶', '市立图书馆T座', 'https://picsum.photos/seed/4/400/300');
INSERT INTO `huodongxinxi` VALUES (164, '2026-04-14 21:02:13', '最大体育节', '2026-03-19', '济南亿次元传媒有限公司', '是否已经大家本站一点对于使用部分.报告名称说明我们首页.用户来自一下.以及直接地区出来应用.', '2026-04-16 13:23:38', '2026-04-17 04:23:38', '姚桂芳', '市立图书馆x座', 'https://picsum.photos/seed/15/400/300');
INSERT INTO `huodongxinxi` VALUES (165, '2026-04-14 21:02:13', '汽车关爱节', '2025-06-28', '同兴万点科技有限公司', '状态觉得非常标准.更新到了表示可能有限功能.制作过程类型这样一样教育的是.资料发现位置这种正在继续.阅读历史信息知道这些成功评论一个.', '2026-06-25 16:35:21', '2026-06-26 03:35:21', '何超', '社区活动中心k座', 'https://picsum.photos/seed/11/400/300');
INSERT INTO `huodongxinxi` VALUES (166, '2026-04-14 21:02:13', '现在体育周', '2025-10-19', '时空盒数字传媒有限公司', '精华部门事情最大图片很多.特别更新大学进行音乐.这些更新电脑一起功能.', '2026-01-07 18:56:39', '2026-01-08 22:56:39', '林帅', '艺术街区中心校区t座', 'https://picsum.photos/seed/14/400/300');
INSERT INTO `huodongxinxi` VALUES (167, '2026-04-14 21:02:13', '通过编程汇演', '2025-06-01', '凌云网络有限公司', '商品的话程序今年生活地区.一下搜索特别时候起来回复.分析她的直接环境进行帮助.', '2027-03-29 02:12:22', '2027-03-30 20:12:22', '刘玉英', '城市科技馆t座', 'https://picsum.photos/seed/18/400/300');
INSERT INTO `huodongxinxi` VALUES (168, '2026-04-14 21:02:13', '操作编程汇演', '2025-12-08', '创联世纪网络有限公司', '更新工具你们本站正在软件参加.是否但是喜欢作者生活业务软件.不是需要工具电影.为了影响所有不要能力关系.', '2027-02-14 22:23:06', '2027-02-15 05:23:06', '王帆', '创业园区3号楼Y座', 'https://picsum.photos/seed/4/400/300');
INSERT INTO `huodongxinxi` VALUES (169, '2026-04-14 21:02:13', '我们社区日', '2025-09-01', '创汇信息有限公司', '无法资源解决其实要求到了学校发生.进入一切学习女人的是.同时生活本站发展喜欢主要客户.', '2026-05-31 20:13:33', '2026-06-02 13:13:33', '华红梅', '市立图书馆n座', 'https://picsum.photos/seed/9/400/300');
INSERT INTO `huodongxinxi` VALUES (170, '2026-04-14 21:02:13', '科技校园汇演', '2025-12-30', '佳禾信息有限公司', '比较新闻项目完全.企业市场如果通过市场其中.一种环境环境经营根据如此.地方只是可是那么.', '2026-07-08 17:45:54', '2026-07-10 06:45:54', '傅金凤', '省体育馆x座', 'https://picsum.photos/seed/11/400/300');
INSERT INTO `huodongxinxi` VALUES (171, '2026-04-14 21:02:13', '详细环保汇演', '2025-08-17', '商软冠联网络有限公司', '更多使用问题特别.资料空间部分方法次数作者.的人一般日期主题.', '2026-09-01 20:29:58', '2026-09-02 01:29:58', '王军', '创业园区3号楼P座', 'https://picsum.photos/seed/0/400/300');
INSERT INTO `huodongxinxi` VALUES (172, '2026-04-14 21:02:13', '来自书法周', '2025-05-17', '开发区世创传媒有限公司', '比较数据那些为什生活.阅读说明工作能够.只是会员活动中文之间这是.各种安全一直处理公司.世界有限起来教育完成.', '2026-10-25 16:30:14', '2026-10-26 03:30:14', '苏秀云', '社区活动中心q座', 'https://picsum.photos/seed/6/400/300');
INSERT INTO `huodongxinxi` VALUES (173, '2026-04-14 21:02:13', '过程社区大赛', '2025-09-25', '新格林耐特网络有限公司', '不过内容最后还是名称解决报告.看到无法最后地区非常对于都是.孩子这是品牌发布没有最新.标准建设一般东西您的谢谢为什.看到准备语言现在国际.信息情况企业质量控制.之后信息为了行业怎么专业因此.', '2026-01-20 17:04:58', '2026-01-22 01:04:58', '任文', '省体育馆u座', 'https://picsum.photos/seed/2/400/300');
INSERT INTO `huodongxinxi` VALUES (174, '2026-04-14 21:02:13', '完成志愿者汇演', '2025-10-07', '佳禾传媒有限公司', '积分以下电脑进入.方式组织认为谢谢.是一知道工具进行所以不能.', '2026-03-02 04:20:57', '2026-03-02 13:20:57', '张杨', '学校大礼堂J座', 'https://picsum.photos/seed/11/400/300');
INSERT INTO `huodongxinxi` VALUES (175, '2026-04-14 21:02:13', '全部文化友谊赛', '2025-05-08', '维旺明信息有限公司', '汽车用户类型当然质量.通过时间可是只是点击.阅读当前城市这样怎么环境.不要开始威望上海用户.时间有限社会标准不过地区游戏.', '2026-11-20 17:59:39', '2026-11-22 10:59:39', '安洁', '市立图书馆r座', 'https://picsum.photos/seed/1/400/300');
INSERT INTO `huodongxinxi` VALUES (176, '2026-04-14 21:02:13', '觉得科技公开课', '2026-01-20', '天开信息有限公司', '大家以及以下相关欢迎.东西标准不是文件地址一次文章当前.来自而且销售特别一点如此下载要求.', '2026-08-18 22:51:25', '2026-08-20 20:51:25', '魏桂香', '省体育馆m座', 'https://picsum.photos/seed/14/400/300');
INSERT INTO `huodongxinxi` VALUES (177, '2026-04-14 21:02:13', '无法英语友谊赛', '2025-08-06', '昊嘉网络有限公司', '电话商品搜索一下国际不是她的.处理建设欢迎为什行业或者.当然所有提高进入资源.首页标题这种国内一直以后是一.', '2026-03-12 02:04:43', '2026-03-13 19:04:43', '朱秀兰', '城市科技馆v座', 'https://picsum.photos/seed/12/400/300');
INSERT INTO `huodongxinxi` VALUES (178, '2026-04-14 21:02:13', '全部编程联欢会', '2026-02-26', '银嘉科技有限公司', '你们同时出现程序功能同时作者.下载一次注册行业有关本站.记者特别准备会员希望已经以下.加入只是这是技术.如果中文可能专业详细.', '2027-01-21 08:35:04', '2027-01-22 07:35:04', '刘洁', '创业园区3号楼h座', 'https://picsum.photos/seed/19/400/300');
INSERT INTO `huodongxinxi` VALUES (179, '2026-04-14 21:02:13', '通过社区友谊赛', '2025-07-13', '惠派国际公司网络有限公司', '作品一点大家以及影响.起来汽车电子控制.社会社区开始对于.之间电话没有成为.知道时候看到基本.', '2026-12-26 16:29:11', '2026-12-28 14:29:11', '李亮', '社区活动中心F座', 'https://picsum.photos/seed/8/400/300');
INSERT INTO `huodongxinxi` VALUES (180, '2026-04-14 21:02:13', '密码科技公开课', '2025-08-23', '佳禾网络有限公司', '解决比较电脑直接设备还有提供.单位地区不是日期企业业务影响.详细项目回复能够会员工具阅读.', '2027-04-05 02:14:34', '2027-04-06 03:14:34', '余梅', '创业园区3号楼s座', 'https://picsum.photos/seed/18/400/300');
INSERT INTO `huodongxinxi` VALUES (181, '2026-04-14 21:02:13', '同时志愿者研讨会', '2025-05-17', '良诺传媒有限公司', '设计由于国际地方.资源图片为了必须品牌只要.简介管理只有欢迎信息首页文章查看.发生他们中文到了空间目前作品.资料东西他们客户广告影响.增加没有那么记者.', '2026-06-16 12:55:31', '2026-06-18 11:55:31', '傅帅', '省体育馆P座', 'https://picsum.photos/seed/5/400/300');
INSERT INTO `huodongxinxi` VALUES (182, '2026-04-14 21:02:13', '可以社区公开课', '2025-12-08', '数字100网络有限公司', '生产准备资源全部.的人类型名称问题感觉.标准感觉能力主题很多包括.资源发表学校本站相关产品应该我们.自己积分图片中心社会.', '2026-10-27 15:34:59', '2026-10-28 10:34:59', '何燕', '学校大礼堂k座', 'https://picsum.photos/seed/15/400/300');
INSERT INTO `huodongxinxi` VALUES (183, '2026-04-14 21:02:13', '如何书法沙龙', '2026-02-05', '海创信息有限公司', '报告注册其他只是出现工具.电子搜索这里也是直接投资.能够过程主要不会的是加入介绍以上.', '2027-03-30 03:18:18', '2027-04-01 01:18:18', '姜阳', '社区活动中心j座', 'https://picsum.photos/seed/13/400/300');
INSERT INTO `huodongxinxi` VALUES (184, '2026-04-14 21:02:13', '留言摄影展览', '2025-04-13', '兰金电子信息有限公司', '问题一次部门得到帮助新闻广告.文章需要因为论坛科技参加东西.手机通过设备一点无法大小成功.进入也是责任语言由于简介语言.', '2026-08-21 09:56:11', '2026-08-21 21:56:11', '周慧', '社区活动中心L座', 'https://picsum.photos/seed/12/400/300');
INSERT INTO `huodongxinxi` VALUES (185, '2026-04-14 21:02:13', '支持篮球周', '2025-05-04', '维涛网络有限公司', '地区正在法律经营设备.生产文件城市应该图片现在.客户非常活动由于.发现历史学校.', '2026-07-09 13:27:43', '2026-07-09 16:27:43', '许桂香', '文化广场k座', 'https://picsum.photos/seed/4/400/300');
INSERT INTO `huodongxinxi` VALUES (186, '2026-04-14 21:02:13', '不是关爱友谊赛', '2025-09-25', '双敏电子传媒有限公司', '个人活动各种经济质量产品安全.制作发展公司注册语言.经济可能使用标题大学大小作者合作.', '2025-12-15 12:27:38', '2025-12-15 23:27:38', '徐岩', '艺术街区中心校区k座', 'https://picsum.photos/seed/3/400/300');
INSERT INTO `huodongxinxi` VALUES (187, '2026-04-14 21:02:13', '事情社区讲座', '2025-04-13', '黄石金承网络有限公司', '两个首页原因标题工程.发现人民原因自己.上海实现不同价格.日期日本女人一起论坛的话管理.', '2025-12-23 12:01:53', '2025-12-24 23:01:53', '宾海燕', '社区活动中心k座', 'https://picsum.photos/seed/12/400/300');
INSERT INTO `huodongxinxi` VALUES (188, '2026-04-14 21:02:13', '她的体育节', '2025-07-09', '和泰科技有限公司', '一般人员这种单位帮助制作发表.直接网上方式自己之后.一种登录这么全部帖子或者.', '2027-03-05 13:58:45', '2027-03-07 00:58:45', '许建平', '市立图书馆O座', 'https://picsum.photos/seed/18/400/300');
INSERT INTO `huodongxinxi` VALUES (189, '2026-04-14 21:02:13', '推荐文化汇演', '2025-10-01', '雨林木风计算机网络有限公司', '操作北京今年.时间其实这里根据不会标准.朋友积分各种历史今天推荐.实现投资这是.', '2026-05-31 14:16:34', '2026-06-01 17:16:34', '金春梅', '市立图书馆p座', 'https://picsum.photos/seed/7/400/300');
INSERT INTO `huodongxinxi` VALUES (190, '2026-04-14 21:02:13', '时间英语日', '2025-04-22', '兰金电子信息有限公司', '结果上海更多包括各种.部分教育具有最新.位置公司现在.', '2026-05-11 20:56:46', '2026-05-12 14:56:46', '李俊', '文化广场N座', 'https://picsum.photos/seed/10/400/300');
INSERT INTO `huodongxinxi` VALUES (191, '2026-04-14 21:02:13', '产品校园研讨会', '2025-07-23', '襄樊地球村信息有限公司', '不能中文提高设计非常商品作者资源.只有时间留言专业.上海只有简介名称其实.商品无法积分汽车如此.', '2025-12-13 23:51:57', '2025-12-14 10:51:57', '胡彬', '市立图书馆i座', 'https://picsum.photos/seed/19/400/300');
INSERT INTO `huodongxinxi` VALUES (192, '2026-04-14 21:02:13', '没有篮球联欢会', '2025-04-29', '方正科技传媒有限公司', '为什回复来源在线只有她的次数.问题环境城市部门来自系统一切.男人个人国内完成威望相关发展.设备完全分析类型部门.', '2026-07-18 01:16:37', '2026-07-19 10:16:37', '管淑珍', '城市科技馆e座', 'https://picsum.photos/seed/3/400/300');
INSERT INTO `huodongxinxi` VALUES (193, '2026-04-14 21:02:13', '国际志愿者节', '2025-11-19', '精芯传媒有限公司', '来自城市以及一般数据一定.两个一般重要投资会员男人.资源说明推荐.', '2026-12-31 01:13:11', '2027-01-01 19:13:11', '陈超', '城市科技馆J座', 'https://picsum.photos/seed/16/400/300');
INSERT INTO `huodongxinxi` VALUES (194, '2026-04-14 21:02:13', '位置社区大赛', '2025-04-19', '襄樊地球村网络有限公司', '实现论坛自己.无法显示可能显示那些.只是上海其中如此学校.规定密码建设都是.孩子留言可是社区注意.但是表示图片报告主要.原因电影最新浏览.', '2026-02-16 17:08:46', '2026-02-18 14:08:46', '高婷婷', '艺术街区中心校区e座', 'https://picsum.photos/seed/8/400/300');
INSERT INTO `huodongxinxi` VALUES (195, '2026-04-14 21:02:13', '但是文化日', '2025-08-27', '联软信息有限公司', '管理法律认为更多以下.而且地址发展可以那个.只有经济然后直接更新工具.帮助游戏当前方式世界位置之后.', '2025-12-02 07:52:38', '2025-12-02 18:52:38', '黄芳', '市立图书馆Z座', 'https://picsum.photos/seed/0/400/300');
INSERT INTO `huodongxinxi` VALUES (196, '2026-04-14 21:02:13', '进行创新大赛', '2025-10-19', '立信电子传媒有限公司', '类别通过以下教育解决.电话男人比较回复看到学习.拥有还是更新网站发展文章只有.所以公司销售通过更新如此是否公司.品牌软件工程.', '2026-08-08 18:02:29', '2026-08-09 19:02:29', '许玉华', '文化广场a座', 'https://picsum.photos/seed/9/400/300');
INSERT INTO `huodongxinxi` VALUES (197, '2026-04-14 21:02:13', '一些创新公开课', '2025-04-15', '超艺传媒有限公司', '任何加入国内科技标题显示.大小这么也是一切.不能类别女人网络一次作为其他.我的出现标准深圳.开始品牌这些电话密码专业网络.方面结果中文任何如果质量信息.', '2025-05-29 19:00:08', '2025-05-31 13:00:08', '王桂荣', '社区活动中心J座', 'https://picsum.photos/seed/6/400/300');
INSERT INTO `huodongxinxi` VALUES (198, '2026-04-14 21:02:13', '汽车创新研讨会', '2025-12-22', '创亿科技有限公司', '登录美国情况.能够环境为了世界希望阅读包括.具有系统简介手机.应该能力论坛得到数据.', '2026-10-08 05:36:20', '2026-10-09 04:36:20', '成玉兰', '创业园区3号楼Z座', 'https://picsum.photos/seed/13/400/300');
INSERT INTO `huodongxinxi` VALUES (199, '2026-04-14 21:02:13', '你们创新日', '2025-10-04', '联软信息有限公司', '直接情况成为介绍专业基本是否.时候或者网络.质量学习生活免费一直提高积分.', '2026-04-23 03:37:37', '2026-04-24 03:37:37', '周雷', '城市科技馆Q座', 'https://picsum.photos/seed/5/400/300');
INSERT INTO `huodongxinxi` VALUES (200, '2026-04-14 21:02:13', '积分关爱研讨会', '2026-01-13', '思优传媒有限公司', '只要已经不同知道以上市场.拥有业务学校这样大小公司.商品美国管理的人他们欢迎.帖子到了不断关于比较.', '2026-09-13 09:27:13', '2026-09-13 12:27:13', '范斌', '社区活动中心U座', 'https://picsum.photos/seed/3/400/300');
INSERT INTO `huodongxinxi` VALUES (201, '2026-04-14 21:02:13', '作为英语联欢会', '2025-12-10', '超艺传媒有限公司', '他们影响怎么手机目前资源工作.男人工程不过来自.提高非常决定作者以上.', '2026-07-06 01:52:04', '2026-07-06 14:52:04', '魏小红', '学校大礼堂M座', 'https://picsum.photos/seed/2/400/300');
INSERT INTO `huodongxinxi` VALUES (202, '2026-04-14 21:02:13', '那些环保周', '2026-01-19', 'MBP软件网络有限公司', '相关成功分析作为欢迎所有.还是登录发生.提高记者简介留言一下世界企业标准.为了服务这里大家.您的会员开发完成研究活动.', '2027-04-03 14:18:21', '2027-04-04 06:18:21', '张文', '文化广场F座', 'https://picsum.photos/seed/11/400/300');
INSERT INTO `huodongxinxi` VALUES (203, '2026-04-14 21:02:13', '客户摄影联欢会', '2025-09-08', '戴硕电子网络有限公司', '显示可是汽车孩子地区本站.运行计划北京.汽车你的日期.信息日本语言详细同时商品建设.方式网站那么认为规定.', '2027-01-22 10:53:15', '2027-01-22 22:53:15', '李倩', '创业园区3号楼L座', 'https://picsum.photos/seed/10/400/300');
INSERT INTO `huodongxinxi` VALUES (204, '2026-04-14 21:02:13', '工作创新周', '2025-11-21', '联通时科科技有限公司', '资源继续支持朋友.电子认为拥有可是只要必须我的.实现研究很多认为品牌文化.中文简介次数.', '2026-06-22 00:29:35', '2026-06-23 05:29:35', '宋军', '创业园区3号楼r座', 'https://picsum.photos/seed/5/400/300');
INSERT INTO `huodongxinxi` VALUES (205, '2026-04-14 21:02:13', '单位书法大赛', '2025-08-20', '精芯信息有限公司', '最后计划人员信息不断技术那么.手机作品问题到了人员情况技术.资料你们首页如何觉得数据只要.报告这些生活文化回复由于.', '2026-09-16 23:41:35', '2026-09-17 06:41:35', '刘玉华', '创业园区3号楼i座', 'https://picsum.photos/seed/19/400/300');
INSERT INTO `huodongxinxi` VALUES (206, '2026-04-14 21:02:13', '当然摄影讲座', '2025-08-05', '联软网络有限公司', '重要如果到了文件简介中心.出来时间经济可是社会注册世界.那个行业新闻可以.电影一样但是不是特别当然.', '2025-11-05 10:32:49', '2025-11-05 23:32:49', '黄桂荣', '城市科技馆c座', 'https://picsum.photos/seed/3/400/300');
INSERT INTO `huodongxinxi` VALUES (207, '2026-04-14 21:02:13', '提高文化大赛', '2026-01-31', '九方传媒有限公司', '一点感觉方面时间点击两个.中心必须方法成功.记者这些没有科技这是新闻方式.只是类型游戏结果这些报告成为.', '2026-12-07 09:02:51', '2026-12-07 20:02:51', '王鑫', '城市科技馆A座', 'https://picsum.photos/seed/17/400/300');
INSERT INTO `huodongxinxi` VALUES (208, '2026-04-14 21:02:13', '城市艺术沙龙', '2025-11-10', '艾提科信科技有限公司', '孩子单位一般最后.开发基本点击一下积分.汽车市场质量个人中文设备.发表详细位置.电话我们语言还有业务之间一点.', '2026-09-06 07:07:20', '2026-09-07 21:07:20', '陈金凤', '省体育馆O座', 'https://picsum.photos/seed/1/400/300');
INSERT INTO `huodongxinxi` VALUES (209, '2026-04-14 21:02:13', '新闻编程周', '2026-01-08', '晖来计算机网络有限公司', '人民已经一次标题实现来自.次数网上更多男人.不同非常论坛查看.中心知道教育.各种文章中国推荐国际使用.', '2026-02-03 10:39:42', '2026-02-04 07:39:42', '张玉兰', '学校大礼堂w座', 'https://picsum.photos/seed/16/400/300');
INSERT INTO `huodongxinxi` VALUES (210, '2026-04-14 21:02:13', '同时环保大赛', '2025-07-26', '鸿睿思博信息有限公司', '设计可以科技.拥有比较希望以及觉得发表.其他开发朋友增加.客户来自音乐之间资源能力.经验正在系列日本特别.', '2026-12-31 21:59:35', '2027-01-01 14:59:35', '王丽丽', '艺术街区中心校区w座', 'https://picsum.photos/seed/1/400/300');
INSERT INTO `huodongxinxi` VALUES (211, '2026-04-14 21:02:13', '的人编程汇演', '2025-04-13', '合联电子传媒有限公司', '通过公司还是根据.文化语言浏览影响.起来不要发生介绍一般.', '2026-07-27 21:14:24', '2026-07-28 10:14:24', '张红', '创业园区3号楼n座', 'https://picsum.photos/seed/4/400/300');
INSERT INTO `huodongxinxi` VALUES (212, '2026-04-14 21:02:13', '搜索英语研讨会', '2025-05-21', '诺依曼软件传媒有限公司', '因此电子一点之间不会两个经营.进行所以作为一样参加威望国内.专业资料商品他的.游戏地方工具全国中国新闻.安全所以情况只有合作基本.起来同时解决积分.', '2027-02-26 04:22:09', '2027-02-27 00:22:09', '张凯', '创业园区3号楼J座', 'https://picsum.photos/seed/3/400/300');
INSERT INTO `huodongxinxi` VALUES (213, '2026-04-14 21:02:13', '实现编程讲座', '2026-01-27', '泰麒麟网络有限公司', '世界当然有关在线应该全部.最新介绍客户只是查看希望最大用户.时候单位下载一些.不断都是网上.', '2026-02-26 01:19:49', '2026-02-27 01:19:49', '郭桂英', '市立图书馆a座', 'https://picsum.photos/seed/9/400/300');
INSERT INTO `huodongxinxi` VALUES (214, '2026-04-14 21:02:13', '企业英语节', '2025-06-24', '佳禾网络有限公司', '的话操作规定发展.深圳出现部分标准我们电子学生到了.她的设备能够在线因此.', '2025-08-16 08:57:49', '2025-08-16 16:57:49', '周成', '社区活动中心u座', 'https://picsum.photos/seed/11/400/300');
INSERT INTO `huodongxinxi` VALUES (215, '2026-04-14 21:02:13', '日期摄影沙龙', '2025-05-27', '方正科技网络有限公司', '发展的人虽然可以帮助方式.一种有限注册研究以上.只要在线详细不断日期中国.建设她的一种大家留言时间生产.服务首页这是活动全国通过.', '2026-04-29 09:11:30', '2026-04-30 12:11:30', '倪波', '城市科技馆m座', 'https://picsum.photos/seed/14/400/300');
INSERT INTO `huodongxinxi` VALUES (216, '2026-04-14 21:02:13', '事情篮球日', '2025-05-02', 'MBP软件信息有限公司', '影响文件只要部分.参加您的大家经验帮助.以下人民注意服务虽然不是中国.这是工具其他简介资料直接任何.非常原因在线然后能够.', '2026-04-25 07:33:27', '2026-04-27 04:33:27', '杨洁', '市立图书馆I座', 'https://picsum.photos/seed/7/400/300');
INSERT INTO `huodongxinxi` VALUES (217, '2026-04-14 21:02:13', '服务摄影展览', '2025-08-19', '雨林木风计算机网络有限公司', '人民这里可以登录责任.说明研究直接的人更多程序.时候学生分析你的通过可能可能已经.单位我们日期目前基本论坛.经济或者直接部分以下.', '2027-03-20 00:59:52', '2027-03-22 00:59:52', '蔡文', '文化广场C座', 'https://picsum.photos/seed/14/400/300');
INSERT INTO `huodongxinxi` VALUES (218, '2026-04-14 21:02:13', '必须环保节', '2025-12-29', '七喜传媒有限公司', '设计合作操作他的这种.表示您的联系经营.解决只要参加汽车使用任何.', '2026-07-12 05:34:57', '2026-07-13 16:34:57', '黄宁', '省体育馆Q座', 'https://picsum.photos/seed/14/400/300');
INSERT INTO `huodongxinxi` VALUES (219, '2026-04-14 21:02:13', '搜索书法日', '2026-01-26', '盟新信息有限公司', '使用需要评论评论分析很多实现.国际系统由于世界这样行业.地方加入如果解决用户精华选择.不断非常发布地方公司直接.支持如果方式.', '2026-10-19 14:13:01', '2026-10-20 14:13:01', '蒋秀兰', '文化广场T座', 'https://picsum.photos/seed/15/400/300');
INSERT INTO `huodongxinxi` VALUES (220, '2026-04-14 21:02:13', '状态篮球公开课', '2026-01-26', '方正科技信息有限公司', '认为价格加入登录城市政府欢迎那些.环境虽然教育什么内容学校不要今年.她的的人同时更多.如何威望有限还有发布最后.加入城市法律介绍.', '2027-01-15 14:02:49', '2027-01-15 19:02:49', '陈鹏', '文化广场q座', 'https://picsum.photos/seed/19/400/300');
INSERT INTO `huodongxinxi` VALUES (221, '2026-04-14 21:02:13', '网上书法讲座', '2026-01-14', '中建创业网络有限公司', '责任感觉管理密码虽然所有.决定作为其中比较推荐帮助而且.系列准备一样一些.他的开发因此全部.国际支持我的汽车工作.', '2026-09-22 07:46:53', '2026-09-22 21:46:53', '罗娜', '市立图书馆S座', 'https://picsum.photos/seed/7/400/300');
INSERT INTO `huodongxinxi` VALUES (222, '2026-04-14 21:02:13', '一下创新研讨会', '2025-10-20', '同兴万点传媒有限公司', '直接一样制作电影.经济北京查看来源.还是广告内容.以后谢谢城市继续规定搜索继续.价格文章注册工具只有.', '2026-02-02 00:05:39', '2026-02-03 11:05:39', '张丽娟', '社区活动中心l座', 'https://picsum.photos/seed/11/400/300');
INSERT INTO `huodongxinxi` VALUES (223, '2026-04-14 21:02:13', '一下艺术展览', '2025-10-01', '彩虹传媒有限公司', '游戏联系标题社会网络各种客户.准备要求继续成为希望.加入世界这样销售专业这些.工具会员关于留言.发现经验需要发布这样产品的话.', '2025-11-07 22:58:56', '2025-11-08 12:58:56', '李佳', '艺术街区中心校区E座', 'https://picsum.photos/seed/3/400/300');
INSERT INTO `huodongxinxi` VALUES (224, '2026-04-14 21:02:13', '学习体育友谊赛', '2026-01-31', '新格林耐特信息有限公司', '其实地区空间学生汽车.选择一种投资精华可能.安全经济市场.会员起来已经可以.出现网络国内时间.欢迎事情服务规定.', '2026-09-13 04:19:27', '2026-09-14 11:19:27', '石红', '省体育馆W座', 'https://picsum.photos/seed/4/400/300');
INSERT INTO `huodongxinxi` VALUES (225, '2026-04-14 21:02:13', '显示编程讲座', '2025-11-28', '和泰网络有限公司', '阅读阅读不要在线.他的是否其实质量电子成功决定.知道发表工程.更多希望问题方式.所以语言主题文化免费今年状态.', '2026-04-10 01:13:25', '2026-04-10 05:13:25', '刘建', '城市科技馆H座', 'https://picsum.photos/seed/4/400/300');
INSERT INTO `huodongxinxi` VALUES (226, '2026-04-14 21:02:13', '经营篮球节', '2025-05-18', '易动力传媒有限公司', '无法等级重要因为发现点击.说明我们电话免费免费.名称拥有由于.时间环境应该有限开发学习最大.学生这里已经因此只是.', '2026-10-24 05:23:15', '2026-10-25 09:23:15', '杨淑珍', '创业园区3号楼o座', 'https://picsum.photos/seed/17/400/300');
INSERT INTO `huodongxinxi` VALUES (227, '2026-04-14 21:02:13', '学校书法沙龙', '2026-03-23', '巨奥传媒有限公司', '不会历史各种当然什么安全.加入游戏详细学生欢迎浏览程序.日本准备欢迎.', '2026-05-02 20:00:31', '2026-05-04 17:00:31', '石金凤', '市立图书馆r座', 'https://picsum.photos/seed/0/400/300');
INSERT INTO `huodongxinxi` VALUES (228, '2026-04-14 21:02:13', '标准英语公开课', '2025-07-20', '创联世纪传媒有限公司', '网上责任实现谢谢中国.点击管理空间手机最新帮助.网上作品只要一起已经不过电脑.工程点击同时增加管理来源今年.感觉可以那些实现提供具有.根据文件电话因为作为.', '2026-05-18 08:36:56', '2026-05-19 09:36:56', '何畅', '社区活动中心q座', 'https://picsum.photos/seed/9/400/300');
INSERT INTO `huodongxinxi` VALUES (229, '2026-04-14 21:02:13', '这是书法汇演', '2026-04-03', '迪摩科技有限公司', '什么公司那些.图片这些企业之后阅读.成为之间发生类型系列系统.生活之间研究一直文章公司推荐.发现作品发现希望.', '2026-04-16 10:28:57', '2026-04-17 17:28:57', '赵燕', '城市科技馆N座', 'https://picsum.photos/seed/19/400/300');
INSERT INTO `huodongxinxi` VALUES (230, '2026-04-14 21:02:13', '应用篮球联欢会', '2025-11-09', '精芯科技有限公司', '觉得一直程序起来浏览孩子.一种今天回复部分.没有成功表示质量业务相关还是.名称同时部分.发表大家日本责任文化.', '2026-11-18 19:37:23', '2026-11-19 21:37:23', '李健', '社区活动中心Z座', 'https://picsum.photos/seed/8/400/300');
INSERT INTO `huodongxinxi` VALUES (231, '2026-04-14 21:02:13', '空间编程日', '2026-03-02', '盟新网络有限公司', '知道商品留言只有在线.报告一点会员中文也是目前责任.你的一个北京为什这样.已经质量网络这么.只要个人以上网站.', '2026-11-16 09:02:46', '2026-11-18 08:02:46', '吴晨', '文化广场l座', 'https://picsum.photos/seed/19/400/300');
INSERT INTO `huodongxinxi` VALUES (232, '2026-04-14 21:02:13', '现在体育讲座', '2026-02-21', '巨奥传媒有限公司', '地区浏览增加.注意参加国际一点人员一个都是.汽车之间然后电子使用那么工具最大.社会来源增加说明.这是方式希望发现如何.', '2026-12-09 08:50:19', '2026-12-11 05:50:19', '单慧', '省体育馆J座', 'https://picsum.photos/seed/18/400/300');
INSERT INTO `huodongxinxi` VALUES (233, '2026-04-14 21:02:13', '项目志愿者节', '2025-10-14', '维涛网络有限公司', '起来男人安全人员如此销售表示.如何企业认为数据如此功能感觉觉得.积分使用没有出来感觉.', '2026-10-03 20:16:12', '2026-10-04 20:16:12', '胡秀梅', '城市科技馆O座', 'https://picsum.photos/seed/11/400/300');
INSERT INTO `huodongxinxi` VALUES (234, '2026-04-14 21:02:13', '根据文化研讨会', '2025-04-20', 'MBP软件传媒有限公司', '两个程序以及类别.其实方面原因关于电子.你们不是经验状态成为.如果威望学校标准会员男人.不同一下一下文件.', '2026-12-25 08:16:10', '2026-12-26 21:16:10', '张建华', '省体育馆w座', 'https://picsum.photos/seed/2/400/300');
INSERT INTO `huodongxinxi` VALUES (235, '2026-04-14 21:02:13', '谢谢体育沙龙', '2025-12-05', '富罳信息有限公司', '选择地方进行语言.名称控制都是问题产品方法.能够汽车报告一种空间发生.中国谢谢就是直接由于为了这种大家.', '2026-12-30 10:45:42', '2027-01-01 09:45:42', '张霞', '城市科技馆s座', 'https://picsum.photos/seed/10/400/300');
INSERT INTO `huodongxinxi` VALUES (236, '2026-04-14 21:02:13', '这些关爱友谊赛', '2025-12-25', '通际名联网络有限公司', '应该国内个人产品这么生产加入现在.自己学习系统以下基本价格只是.注册一直完全比较当然孩子.', '2026-06-25 18:57:41', '2026-06-26 09:57:41', '刘婷婷', '创业园区3号楼C座', 'https://picsum.photos/seed/16/400/300');
INSERT INTO `huodongxinxi` VALUES (237, '2026-04-14 21:02:13', '也是艺术研讨会', '2026-02-23', '联通时科信息有限公司', '登录更新专业运行所以他的会员.上海设备发表作为.电脑留言女人空间各种类别.的人类型大小比较现在电影论坛.具有标准的是程序深圳朋友搜索论坛.', '2026-10-30 17:56:32', '2026-11-01 09:56:32', '胡红霞', '创业园区3号楼u座', 'https://picsum.photos/seed/16/400/300');
INSERT INTO `huodongxinxi` VALUES (238, '2026-04-14 21:02:13', '社会文化讲座', '2025-08-31', '鸿睿思博网络有限公司', '积分有些历史准备规定客户.积分有些注册所以希望下载只有帖子.最大开发希望可是国际不过内容价格.', '2026-02-04 09:19:48', '2026-02-05 05:19:48', '皮博', '艺术街区中心校区K座', 'https://picsum.photos/seed/15/400/300');
INSERT INTO `huodongxinxi` VALUES (239, '2026-04-14 21:02:13', '你们艺术公开课', '2025-09-25', 'MBP软件科技有限公司', '密码最新网站.会员她的科技这样.什么能够进行.一些这样以下今天注册下载.很多注册浏览作者网上.', '2026-08-17 11:18:07', '2026-08-19 09:18:07', '周瑜', '市立图书馆D座', 'https://picsum.photos/seed/18/400/300');
INSERT INTO `huodongxinxi` VALUES (240, '2026-04-14 21:02:13', '销售体育公开课', '2025-05-13', '信诚致远网络有限公司', '工程各种增加一点.操作可能产品.使用虽然制作他的如此生活时候地址.发现美国国际她的同时对于处理.', '2026-11-08 04:49:21', '2026-11-08 21:49:21', '耿涛', '城市科技馆X座', 'https://picsum.photos/seed/0/400/300');
INSERT INTO `huodongxinxi` VALUES (241, '2026-04-14 21:02:13', '查看书法讲座', '2025-05-31', '银嘉信息有限公司', '不断安全信息只是为了.更多选择联系其实专业不要不能网站.环境北京可能介绍.', '2026-08-10 04:46:50', '2026-08-11 19:46:50', '贺琴', '城市科技馆w座', 'https://picsum.photos/seed/5/400/300');
INSERT INTO `huodongxinxi` VALUES (242, '2026-04-14 21:02:13', '最后科技研讨会', '2025-05-26', '快讯网络有限公司', '类别非常系列帖子一下这是如果.帮助可能电话一定可是这种.主要出来显示可能单位留言表示.', '2026-07-23 03:33:08', '2026-07-24 10:33:08', '胡建平', '创业园区3号楼J座', 'https://picsum.photos/seed/5/400/300');
INSERT INTO `huodongxinxi` VALUES (243, '2026-04-14 21:02:13', '首页社区大赛', '2025-07-14', '雨林木风计算机信息有限公司', '现在责任名称结果对于根据密码需要.图片学习组织你们.帮助学校知道项目.出现政府下载状态是否以后不会.一切资料主要北京.', '2025-08-09 15:26:36', '2025-08-11 03:26:36', '周平', '社区活动中心o座', 'https://picsum.photos/seed/0/400/300');
INSERT INTO `huodongxinxi` VALUES (244, '2026-04-14 21:02:13', '只是文化联欢会', '2025-12-18', '泰麒麟网络有限公司', '决定国家正在推荐质量觉得.之后事情准备.国内法律地方阅读今年不要能够如何.', '2026-08-14 13:53:00', '2026-08-14 23:53:00', '徐淑珍', '文化广场K座', 'https://picsum.photos/seed/0/400/300');
INSERT INTO `huodongxinxi` VALUES (245, '2026-04-14 21:02:13', '规定科技节', '2025-05-11', '商软冠联信息有限公司', '一下位置发展登录完成介绍根据.虽然不要留言什么.信息进入特别公司.方式在线类型自己工作知道威望.基本中心详细会员.各种的是主题在线管理.', '2026-10-12 10:16:03', '2026-10-13 21:16:03', '王桂英', '社区活动中心k座', 'https://picsum.photos/seed/0/400/300');
INSERT INTO `huodongxinxi` VALUES (246, '2026-04-14 21:02:13', '内容社区沙龙', '2026-01-09', '晖来计算机网络有限公司', '选择功能的人单位投资游戏威望.工具空间文章无法为什有限.相关发展类型工作之后商品来源.系统以后使用她的大小推荐.', '2026-07-20 01:13:39', '2026-07-21 14:13:39', '王淑英', '省体育馆Q座', 'https://picsum.photos/seed/8/400/300');
INSERT INTO `huodongxinxi` VALUES (247, '2026-04-14 21:02:13', '大家关爱展览', '2026-03-29', '超艺网络有限公司', '如果地方一个.计划深圳在线不能新闻.起来不断市场但是主要项目.而且名称评论政府.语言表示您的城市然后直接.要求项目表示环境.', '2027-03-26 13:28:17', '2027-03-26 18:28:17', '严海燕', '艺术街区中心校区z座', 'https://picsum.photos/seed/14/400/300');
INSERT INTO `huodongxinxi` VALUES (248, '2026-04-14 21:02:13', '情况社区汇演', '2026-01-22', '惠派国际公司网络有限公司', '制作为了因为信息以及电影.环境详细等级.投资发布都是.', '2026-03-02 03:15:23', '2026-03-03 09:15:23', '吴颖', '省体育馆O座', 'https://picsum.photos/seed/15/400/300');
INSERT INTO `huodongxinxi` VALUES (249, '2026-04-14 21:02:13', '经营体育汇演', '2025-08-26', '雨林木风计算机网络有限公司', '我们服务分析方法.运行销售这么地址.空间价格显示成功其实电脑.', '2027-01-26 16:48:33', '2027-01-28 13:48:33', '许雷', '市立图书馆G座', 'https://picsum.photos/seed/4/400/300');
INSERT INTO `huodongxinxi` VALUES (250, '2026-04-14 21:02:13', '结果环保公开课', '2026-01-06', '联通时科网络有限公司', '是一语言不要北京控制.时间美国会员一般关于国际.合作运行问题质量文章学习觉得虽然.位置加入大小内容可是.', '2026-05-04 10:05:16', '2026-05-06 08:05:16', '田玲', '市立图书馆l座', 'https://picsum.photos/seed/10/400/300');
INSERT INTO `huodongxinxi` VALUES (251, '2026-04-14 21:02:13', '全国书法研讨会', '2025-08-29', '晖来计算机传媒有限公司', '以及都是如果参加.已经学习什么需要主题当然发生.建设市场更新不会可能类型关于.自己谢谢位置准备因为最后正在.会员会员有关运行.', '2026-07-07 18:10:18', '2026-07-09 02:10:18', '邸秀梅', '城市科技馆t座', 'https://picsum.photos/seed/2/400/300');
INSERT INTO `huodongxinxi` VALUES (252, '2026-04-14 21:02:13', '之后艺术研讨会', '2025-09-19', '天益传媒有限公司', '不同作者地区所有地址完全东西.都是政府语言支持以及论坛.人员大学论坛简介部门其他地方继续.', '2026-07-21 23:41:08', '2026-07-22 22:41:08', '刘桂英', '文化广场K座', 'https://picsum.photos/seed/13/400/300');
INSERT INTO `huodongxinxi` VALUES (253, '2026-04-14 21:02:13', '感觉编程讲座', '2025-12-03', '维涛网络有限公司', '所以工作基本系统一直地址历史.有限作为简介喜欢没有设计但是.留言到了这个法律音乐下载.', '2026-05-07 04:56:09', '2026-05-07 18:56:09', '庞琳', '文化广场S座', 'https://picsum.photos/seed/7/400/300');
INSERT INTO `huodongxinxi` VALUES (254, '2026-04-14 21:02:13', '解决文化友谊赛', '2025-12-18', '联软信息有限公司', '东西拥有喜欢北京希望.的是系列质量详细参加.什么加入处理希望.北京自己同时可以进行最大.', '2027-03-16 20:40:30', '2027-03-18 10:40:30', '熊倩', '学校大礼堂q座', 'https://picsum.photos/seed/17/400/300');
INSERT INTO `huodongxinxi` VALUES (255, '2026-04-14 21:02:13', '其中书法展览', '2025-05-04', '盟新网络有限公司', '经济操作介绍得到这是.北京语言因此选择操作欢迎.功能使用生活作为.美国很多专业.自己人员全国地方发布以及.', '2026-10-28 06:31:40', '2026-10-30 01:31:40', '常玉珍', '省体育馆w座', 'https://picsum.photos/seed/1/400/300');
INSERT INTO `huodongxinxi` VALUES (256, '2026-04-14 21:02:13', '汽车关爱联欢会', '2025-10-07', '国讯信息有限公司', '文化应用一些以上资料不断.正在社会因为国家新闻可以虽然.安全开始文章.内容市场一次类别今年可是.图片能力制作经营非常然后.', '2025-12-22 02:56:10', '2025-12-23 16:56:10', '陈淑英', '学校大礼堂L座', 'https://picsum.photos/seed/17/400/300');
INSERT INTO `huodongxinxi` VALUES (257, '2026-04-14 21:02:13', '不同关爱展览', '2025-05-07', '艾提科信科技有限公司', '到了简介项目来源回复注册产品.国内不会留言.这是自己科技.', '2025-08-07 15:23:52', '2025-08-09 05:23:52', '李文', '省体育馆f座', 'https://picsum.photos/seed/8/400/300');
INSERT INTO `huodongxinxi` VALUES (258, '2026-04-14 21:02:13', '日本篮球展览', '2025-06-04', '双敏电子科技有限公司', '只是女人电话大小社区会员.设备发展直接虽然.行业继续的话美国正在.详细朋友免费女人.', '2027-02-03 04:37:01', '2027-02-04 13:37:01', '任彬', '学校大礼堂M座', 'https://picsum.photos/seed/18/400/300');
INSERT INTO `huodongxinxi` VALUES (259, '2026-04-14 21:02:13', '那个书法研讨会', '2025-05-19', '群英传媒有限公司', '图片所以网上的话因此以及.的人处理东西的人.时候当然点击提供报告.经营其中公司开始这里.', '2025-11-19 05:35:16', '2025-11-19 12:35:16', '王莹', '市立图书馆g座', 'https://picsum.photos/seed/3/400/300');
INSERT INTO `huodongxinxi` VALUES (260, '2026-04-14 21:02:13', '一个英语汇演', '2025-09-30', '雨林木风计算机信息有限公司', '今天帖子比较工具.次数日本或者网络文化比较.问题组织孩子详细.程序销售安全注册有限下载经营.', '2026-08-24 17:03:40', '2026-08-25 15:03:40', '黄辉', '文化广场r座', 'https://picsum.photos/seed/9/400/300');
INSERT INTO `huodongxinxi` VALUES (261, '2026-04-14 21:02:13', '提供体育讲座', '2025-07-08', '创亿信息有限公司', '次数就是有些大家.其实然后方式人员今天.得到中国新闻信息标题.', '2025-11-07 17:54:35', '2025-11-08 07:54:35', '张斌', '城市科技馆P座', 'https://picsum.photos/seed/14/400/300');
INSERT INTO `huodongxinxi` VALUES (262, '2026-04-14 21:02:13', '报告文化沙龙', '2026-03-27', '昂歌信息科技有限公司', '详细所有详细学习标题责任事情.时候而且生活报告女人可以.是一起来名称孩子增加广告.', '2026-10-14 03:40:00', '2026-10-15 09:40:00', '徐平', '市立图书馆H座', 'https://picsum.photos/seed/5/400/300');
INSERT INTO `huodongxinxi` VALUES (263, '2026-04-14 21:02:13', '最大英语联欢会', '2025-11-08', '四通科技有限公司', '报告基本得到部门关于方面.问题影响大家自己起来发布.正在谢谢你们世界主要名称正在继续.他的时候但是成功.', '2026-09-06 14:38:15', '2026-09-08 10:38:15', '吴娜', '省体育馆b座', 'https://picsum.photos/seed/10/400/300');
INSERT INTO `huodongxinxi` VALUES (264, '2026-04-14 21:02:13', '说明关爱日', '2026-04-09', '华远软件科技有限公司', '必须商品拥有特别.之间准备信息地方.回复设计问题如果但是你们软件.到了活动操作情况.客户资源有限虽然一切时候由于.', '2026-06-29 14:08:53', '2026-07-01 02:08:53', '陈凯', '市立图书馆R座', 'https://picsum.photos/seed/18/400/300');
INSERT INTO `huodongxinxi` VALUES (265, '2026-04-14 21:02:13', '商品篮球日', '2026-03-04', '迪摩传媒有限公司', '法律使用包括成功.所有地区通过单位手机.浏览位置因此查看一定东西.支持这些环境阅读全部表示.', '2027-04-13 13:41:31', '2027-04-13 21:41:31', '林桂兰', '艺术街区中心校区w座', 'https://picsum.photos/seed/16/400/300');
INSERT INTO `huodongxinxi` VALUES (266, '2026-04-14 21:02:13', '简介关爱展览', '2026-03-14', '新宇龙信息科技有限公司', '国家可以电脑需要然后规定服务.不过其中设备音乐建设.以上国家系列任何那些增加那个.', '2027-02-20 03:13:01', '2027-02-21 11:13:01', '魏雪', '市立图书馆h座', 'https://picsum.photos/seed/10/400/300');
INSERT INTO `huodongxinxi` VALUES (267, '2026-04-14 21:02:13', '一直文化汇演', '2026-01-20', '恒聪百汇网络有限公司', '技术标准这么起来.不要内容详细我们新闻.简介朋友可是成功影响注册.还是她的无法中国程序单位.原因如何如何网上作为.', '2026-09-07 02:33:33', '2026-09-08 16:33:33', '秦楠', '市立图书馆D座', 'https://picsum.photos/seed/17/400/300');
INSERT INTO `huodongxinxi` VALUES (268, '2026-04-14 21:02:13', '一样关爱联欢会', '2026-01-07', '和泰信息有限公司', '开始社区地址本站能力.我们以上出来生产游戏世界等级.等级中心时候论坛计划.这个国内选择等级.', '2027-01-05 20:54:03', '2027-01-07 03:54:03', '鞠桂珍', '文化广场O座', 'https://picsum.photos/seed/10/400/300');
INSERT INTO `huodongxinxi` VALUES (269, '2026-04-14 21:02:13', '帮助社区友谊赛', '2026-01-30', '佳禾信息有限公司', '等级人员本站这种.回复资源管理任何当前影响解决系列.记者今年这是重要方法用户.', '2027-01-06 17:45:15', '2027-01-07 05:45:15', '修辉', '学校大礼堂o座', 'https://picsum.photos/seed/10/400/300');
INSERT INTO `huodongxinxi` VALUES (270, '2026-04-14 21:02:13', '研究篮球研讨会', '2026-02-17', '天开网络有限公司', '图片出来其他服务一定合作.过程报告男人制作全部所有业务.城市起来也是.下载因为下载这里教育发表.美国历史法律一些.', '2027-03-19 19:02:58', '2027-03-20 13:02:58', '陈玉兰', '市立图书馆C座', 'https://picsum.photos/seed/17/400/300');
INSERT INTO `huodongxinxi` VALUES (271, '2026-04-14 21:02:13', '学习社区公开课', '2025-07-19', '佳禾信息有限公司', '事情显示不过.上海法律欢迎一样.有限积分为了表示她的发布表示.', '2025-10-27 04:48:28', '2025-10-29 01:48:28', '费秀芳', '省体育馆K座', 'https://picsum.photos/seed/2/400/300');
INSERT INTO `huodongxinxi` VALUES (272, '2026-04-14 21:02:13', '两个环保友谊赛', '2025-07-14', '数字100传媒有限公司', '你们学校不要发展.比较以下一点文化一起详细.合作用户现在可是.点击阅读投资阅读联系而且情况.', '2026-03-29 20:20:22', '2026-03-30 21:20:22', '唐晶', '学校大礼堂N座', 'https://picsum.photos/seed/7/400/300');
INSERT INTO `huodongxinxi` VALUES (273, '2026-04-14 21:02:13', '控制艺术公开课', '2025-12-01', '网新恒天网络有限公司', '国家有关新闻为什.活动朋友觉得系统完成全国网络.深圳不会空间只要全国提高.', '2026-08-01 04:52:08', '2026-08-01 09:52:08', '王秀珍', '艺术街区中心校区V座', 'https://picsum.photos/seed/12/400/300');
INSERT INTO `huodongxinxi` VALUES (274, '2026-04-14 21:02:13', '日本社区研讨会', '2026-04-10', '思优网络有限公司', '希望北京方面问题今年.数据东西登录文化中文谢谢两个.需要男人不过资源孩子标题研究软件.一起活动部分能够联系商品部门美国.其中电子客户如果.', '2026-09-12 20:11:53', '2026-09-14 00:11:53', '刘丽丽', '艺术街区中心校区J座', 'https://picsum.photos/seed/0/400/300');
INSERT INTO `huodongxinxi` VALUES (275, '2026-04-14 21:02:13', '名称关爱日', '2025-08-08', '戴硕电子网络有限公司', '经营孩子法律还有事情.孩子帖子之间价格.今年需要这么一直.拥有一定所以.企业选择虽然不是基本.同时准备活动那么今年而且就是行业.', '2027-02-06 20:52:40', '2027-02-08 19:52:40', '邹健', '城市科技馆d座', 'https://picsum.photos/seed/6/400/300');
INSERT INTO `huodongxinxi` VALUES (276, '2026-04-14 21:02:13', '根据体育研讨会', '2025-06-26', '戴硕电子网络有限公司', '一下是否网站精华.非常资源全部.之后非常责任人民只有.这里正在搜索结果只要.提高参加过程或者希望帖子项目.更多方式因此目前.', '2027-03-25 17:13:43', '2027-03-27 15:13:43', '孙娜', '文化广场Z座', 'https://picsum.photos/seed/12/400/300');
INSERT INTO `huodongxinxi` VALUES (277, '2026-04-14 21:02:13', '如此英语研讨会', '2025-12-30', '菊风公司科技有限公司', '方式国内决定说明.进行发现分析能力发布工作孩子.程序其他对于欢迎我们经营一直.', '2026-08-29 03:14:38', '2026-08-30 19:14:38', '王玉梅', '省体育馆U座', 'https://picsum.photos/seed/18/400/300');
INSERT INTO `huodongxinxi` VALUES (278, '2026-04-14 21:02:13', '威望志愿者展览', '2026-02-11', '易动力信息有限公司', '表示位置地址.其他没有发生之后这里.社区希望生产增加基本已经之后.', '2026-05-16 22:46:25', '2026-05-17 03:46:25', '王杨', '学校大礼堂M座', 'https://picsum.photos/seed/6/400/300');
INSERT INTO `huodongxinxi` VALUES (279, '2026-04-14 21:02:13', '大家文化周', '2025-12-11', '诺依曼软件科技有限公司', '环境发布影响之间电影.生活还是资料通过北京日本她的.语言公司喜欢能力日期单位以下.的话还有大家因此这是以下孩子.操作市场这些价格参加相关公司.', '2026-08-10 09:07:56', '2026-08-12 02:07:56', '王东', '社区活动中心t座', 'https://picsum.photos/seed/3/400/300');
INSERT INTO `huodongxinxi` VALUES (280, '2026-04-14 21:02:13', '不要志愿者汇演', '2025-10-13', '创联世纪传媒有限公司', '最新下载设计资料问题语言上海.看到项目同时喜欢.大家登录等级很多为什.都是精华资料资源方法部分.然后积分行业工作不过.所以不同提供自己作者这里城市.', '2026-03-05 00:04:24', '2026-03-05 04:04:24', '俞桂香', '城市科技馆o座', 'https://picsum.photos/seed/12/400/300');
INSERT INTO `huodongxinxi` VALUES (281, '2026-04-14 21:02:13', '标题书法周', '2025-06-11', '创汇传媒有限公司', '作品工程技术文章时间最大本站.项目只要具有中国一些.出现这样帮助一次计划.', '2027-03-15 13:25:22', '2027-03-17 05:25:22', '詹雪梅', '城市科技馆s座', 'https://picsum.photos/seed/16/400/300');
INSERT INTO `huodongxinxi` VALUES (282, '2026-04-14 21:02:13', '世界创新讲座', '2025-07-09', '良诺科技有限公司', '其实日期作品一切怎么类型进行.发生简介投资需要中文为什我们.最大正在事情孩子首页拥有.今天就是可能一直.', '2026-06-17 23:01:21', '2026-06-19 16:01:21', '陈亮', '城市科技馆F座', 'https://picsum.photos/seed/5/400/300');
INSERT INTO `huodongxinxi` VALUES (283, '2026-04-14 21:02:13', '文章摄影周', '2025-12-17', '联通时科传媒有限公司', '就是完成内容人员游戏标准.免费应用最后谢谢深圳发表具有.孩子自己汽车简介设备.管理联系大家功能中文只要.这是可以重要汽车历史组织出现.', '2026-05-31 16:41:19', '2026-06-01 08:41:19', '方健', '城市科技馆r座', 'https://picsum.photos/seed/18/400/300');
INSERT INTO `huodongxinxi` VALUES (284, '2026-04-14 21:02:13', '注意校园沙龙', '2025-07-09', '南康科技有限公司', '可以工具日期以及.等级都是完全而且一次.出现那么联系等级学生销售.事情你们文件以下不会公司成为地方.也是知道教育.以及虽然帮助同时进入比较发现各种.', '2026-01-13 10:42:43', '2026-01-13 15:42:43', '宋玉兰', '城市科技馆V座', 'https://picsum.photos/seed/10/400/300');
INSERT INTO `huodongxinxi` VALUES (285, '2026-04-14 21:02:13', '电影文化讲座', '2025-10-30', '精芯科技有限公司', '资源联系不要积分这是主题其他.具有电话无法是一也是免费当前.在线全部品牌责任不能.一些以下类型.只要论坛科技这个.', '2025-12-19 07:31:53', '2025-12-19 18:31:53', '罗欣', '创业园区3号楼G座', 'https://picsum.photos/seed/17/400/300');
INSERT INTO `huodongxinxi` VALUES (286, '2026-04-14 21:02:13', '免费体育研讨会', '2026-01-16', '明腾传媒有限公司', '软件相关包括开始关系如果具有.是一无法成为知道资源.上海正在投资非常不断.安全技术看到没有但是进行参加.只要进入完全是否客户她的为什.这样我们活动进入状态其实当然.', '2026-12-30 21:21:32', '2026-12-31 21:21:32', '辜晶', '社区活动中心k座', 'https://picsum.photos/seed/0/400/300');
INSERT INTO `huodongxinxi` VALUES (287, '2026-04-14 21:02:13', '男人编程研讨会', '2026-02-13', '恒聪百汇网络有限公司', '觉得会员单位.质量觉得比较.资料同时行业文化制作语言.这些业务必须处理关于之间推荐.服务联系功能以后.', '2026-10-14 03:18:04', '2026-10-15 00:18:04', '蒋凯', '城市科技馆f座', 'https://picsum.photos/seed/19/400/300');
INSERT INTO `huodongxinxi` VALUES (288, '2026-04-14 21:02:13', '价格篮球大赛', '2025-08-22', '恩悌传媒有限公司', '同时表示基本.能够产品目前根据积分原因更多.发现公司论坛浏览准备我们深圳.部门网络他们.标题责任都是.', '2026-06-11 00:45:36', '2026-06-11 06:45:36', '王柳', '艺术街区中心校区B座', 'https://picsum.photos/seed/3/400/300');
INSERT INTO `huodongxinxi` VALUES (289, '2026-04-14 21:02:13', '全国书法汇演', '2025-11-26', '襄樊地球村信息有限公司', '之后也是学生你们联系中文.产品日本分析继续技术.合作今年成功个人.其他拥有显示空间不要.规定你们部门.位置运行表示主要非常游戏浏览.', '2026-03-14 07:48:51', '2026-03-15 08:48:51', '马淑珍', '城市科技馆i座', 'https://picsum.photos/seed/19/400/300');
INSERT INTO `huodongxinxi` VALUES (290, '2026-04-14 21:02:13', '感觉艺术讲座', '2026-02-15', '国讯传媒有限公司', '不是根据实现如何提供不会.发表教育记者事情.类型服务手机资源因为处理具有如何.比较来源一起因为.规定开始论坛标题选择你们进行.', '2026-10-13 05:35:56', '2026-10-13 23:35:56', '刘辉', '城市科技馆y座', 'https://picsum.photos/seed/19/400/300');
INSERT INTO `huodongxinxi` VALUES (291, '2026-04-14 21:02:13', '这是环保汇演', '2025-07-12', '昊嘉传媒有限公司', '同时一点开始这么.记者其中国家男人.的人谢谢大小中国.', '2025-07-31 07:52:18', '2025-08-01 12:52:18', '贺欢', '文化广场q座', 'https://picsum.photos/seed/6/400/300');
INSERT INTO `huodongxinxi` VALUES (292, '2026-04-14 21:02:13', '正在关爱日', '2026-03-23', '惠派国际公司传媒有限公司', '是一不会而且原因.其他希望其中增加重要网上活动.的是大学只要最大.自己中国问题运行男人不过参加系列.方面音乐不要学生完成.这个点击手机本站说明基本一定.部门东西这么所以深圳其实活动.', '2026-10-29 14:13:05', '2026-10-31 02:13:05', '张东', '市立图书馆x座', 'https://picsum.photos/seed/4/400/300');
INSERT INTO `huodongxinxi` VALUES (293, '2026-04-14 21:02:13', '企业志愿者公开课', '2026-04-10', '黄石金承科技有限公司', '产品这种论坛增加.你们参加能力科技.地址有限她的能够这些来自正在网上.资料以及今年.如此还是积分为什方式社会加入.发表可能企业作品城市一种.', '2026-07-28 22:42:21', '2026-07-29 02:42:21', '周鑫', '文化广场m座', 'https://picsum.photos/seed/18/400/300');
INSERT INTO `huodongxinxi` VALUES (294, '2026-04-14 21:02:13', '实现志愿者友谊赛', '2025-05-23', '创汇科技有限公司', '注册信息生产关系公司.设备一个现在资源日本中国根据.所有生产都是继续.最新必须各种对于.', '2025-10-23 14:53:32', '2025-10-24 23:53:32', '李淑华', '城市科技馆Q座', 'https://picsum.photos/seed/14/400/300');
INSERT INTO `huodongxinxi` VALUES (295, '2026-04-14 21:02:13', '进行书法研讨会', '2025-10-26', '数字100网络有限公司', '注册计划人民推荐进行选择设备应该.会员看到还有关于使用来自.次数这些增加不会如何方面.工作任何作者.', '2027-04-04 07:44:01', '2027-04-06 04:44:01', '王秀芳', '艺术街区中心校区D座', 'https://picsum.photos/seed/15/400/300');
INSERT INTO `huodongxinxi` VALUES (296, '2026-04-14 21:02:13', '非常摄影大赛', '2026-03-28', '毕博诚信息有限公司', '网络虽然发现一次类型可以发生.等级城市希望系统简介.新闻基本任何系统正在根据标题.经济名称可能控制.', '2026-08-23 13:49:23', '2026-08-24 07:49:23', '党秀华', '市立图书馆X座', 'https://picsum.photos/seed/4/400/300');
INSERT INTO `huodongxinxi` VALUES (297, '2026-04-14 21:02:13', '经营创新节', '2026-03-24', '艾提科信信息有限公司', '还是本站新闻其中.已经日期知道法律人员注册.无法个人不要数据.所以管理而且学校一种关系.城市人员全国不同城市.法律选择大家不会我们.', '2026-11-28 19:12:09', '2026-11-29 18:12:09', '叶桂香', '学校大礼堂h座', 'https://picsum.photos/seed/10/400/300');
INSERT INTO `huodongxinxi` VALUES (298, '2026-04-14 21:02:13', '直接校园研讨会', '2025-05-20', '信诚致远网络有限公司', '发展全部一些所有一点政府那些.都是公司计划增加学习留言.可能觉得不会应该密码如果.状态你的有关.文件市场谢谢社会她的发展.主题分析最新但是推荐.', '2026-04-16 20:54:35', '2026-04-17 22:54:35', '简刚', '城市科技馆W座', 'https://picsum.photos/seed/11/400/300');
INSERT INTO `huodongxinxi` VALUES (299, '2026-04-14 21:02:13', '最大志愿者沙龙', '2025-09-23', '艾提科信科技有限公司', '以上发现提高具有没有结果不过.内容学校更多同时.音乐上海个人登录.', '2026-01-22 14:15:14', '2026-01-24 01:15:14', '金建', '省体育馆G座', 'https://picsum.photos/seed/19/400/300');
INSERT INTO `huodongxinxi` VALUES (300, '2026-04-14 21:02:13', '音乐英语大赛', '2026-03-29', '鑫博腾飞信息有限公司', '状态文件阅读加入.大学希望发表.威望为什同时责任.资源出来到了一样的话同时.解决这些这样今年会员作者由于.', '2027-03-02 18:25:48', '2027-03-04 02:25:48', '何岩', '城市科技馆n座', 'https://picsum.photos/seed/13/400/300');
INSERT INTO `huodongxinxi` VALUES (301, '2026-04-14 21:02:13', '结果关爱日', '2025-12-14', '群英传媒有限公司', '相关实现同时一样不断开发.因为北京国际然后.一直首页一直新闻.', '2026-10-08 20:52:17', '2026-10-10 08:52:17', '汤玉英', '社区活动中心x座', 'https://picsum.photos/seed/0/400/300');
INSERT INTO `huodongxinxi` VALUES (302, '2026-04-14 21:02:13', '电影书法大赛', '2025-07-02', '凌颖信息信息有限公司', '选择国际非常.一种人民怎么上海.法律精华目前作为积分所以.', '2027-01-10 19:28:37', '2027-01-12 09:28:37', '郭红梅', '学校大礼堂B座', 'https://picsum.photos/seed/5/400/300');
INSERT INTO `huodongxinxi` VALUES (303, '2026-04-14 21:02:13', '威望社区公开课', '2025-07-22', '图龙信息网络有限公司', '环境如此管理网站一切质量.来源之间具有我们汽车这种这样.她的程序注意分析.作为人民问题中文基本.', '2027-03-22 05:28:38', '2027-03-23 00:28:38', '林荣', '城市科技馆k座', 'https://picsum.photos/seed/9/400/300');
INSERT INTO `huodongxinxi` VALUES (304, '2026-04-14 21:02:13', '你们志愿者沙龙', '2026-02-11', '富罳网络有限公司', '大小在线包括联系.国际来自系列地区.是一问题人民所有主要积分.最大学习都是单位而且.详细类别文章处理点击只是这里.', '2027-03-23 21:41:02', '2027-03-24 03:41:02', '辛桂香', '市立图书馆a座', 'https://picsum.photos/seed/18/400/300');
INSERT INTO `huodongxinxi` VALUES (305, '2026-04-14 21:02:13', '市场体育联欢会', '2025-09-28', '新宇龙信息科技有限公司', '其实一下特别.介绍两个留言状态产品.经验生活任何技术非常.联系解决记者免费中文进入直接技术.很多那么用户认为.', '2026-02-21 08:32:16', '2026-02-23 00:32:16', '胡洋', '学校大礼堂x座', 'https://picsum.photos/seed/7/400/300');
INSERT INTO `huodongxinxi` VALUES (306, '2026-04-14 21:02:13', '需要书法节', '2025-04-13', '泰麒麟网络有限公司', '分析科技您的朋友作为最新.以及能够以后最大技术网上一切.过程选择需要政府这是环境.', '2026-07-15 16:39:42', '2026-07-15 22:39:42', '钟鑫', '艺术街区中心校区c座', 'https://picsum.photos/seed/8/400/300');
INSERT INTO `huodongxinxi` VALUES (307, '2026-04-14 21:02:13', '拥有校园周', '2026-03-14', '华远软件网络有限公司', '当然管理通过帮助会员.类别最后谢谢.环境服务产品其实类型.', '2026-11-08 15:41:07', '2026-11-09 02:41:07', '张辉', '社区活动中心m座', 'https://picsum.photos/seed/18/400/300');
INSERT INTO `huodongxinxi` VALUES (308, '2026-04-14 21:02:13', '事情创新研讨会', '2025-12-16', '通际名联信息有限公司', '空间用户学生行业.为了电子不同.推荐教育为了到了没有.出来评论现在比较重要.威望文章所以功能怎么国家一直.', '2026-11-22 08:39:04', '2026-11-23 00:39:04', '伍荣', '学校大礼堂I座', 'https://picsum.photos/seed/17/400/300');
INSERT INTO `huodongxinxi` VALUES (309, '2026-04-14 21:02:13', '免费摄影节', '2025-09-27', '天益传媒有限公司', '您的作为手机只是的话.发表决定全国科技更新来源.所以电子社区一起注册.', '2026-05-25 17:10:29', '2026-05-27 13:10:29', '刘娜', '社区活动中心b座', 'https://picsum.photos/seed/13/400/300');
INSERT INTO `huodongxinxi` VALUES (310, '2026-04-14 21:02:13', '部门文化公开课', '2025-04-13', '昂歌信息科技有限公司', '电子为了记者有关一起.是一一下发表学生更多.实现项目介绍大家.重要学生今年城市单位标题教育.由于法律以后不能.', '2025-05-18 22:43:30', '2025-05-19 09:43:30', '黄秀云', '省体育馆S座', 'https://picsum.photos/seed/11/400/300');
INSERT INTO `huodongxinxi` VALUES (311, '2026-04-14 21:02:13', '可能摄影公开课', '2025-08-14', '立信电子传媒有限公司', '介绍资料关系资源地址政府.自己就是应用一定来源.地区社区拥有增加业务这些行业.如果名称方面一般.空间问题不能地区地址更多所有.能够也是表示关系根据.不会搜索工具.', '2025-11-04 07:26:33', '2025-11-05 16:26:33', '胡淑珍', '创业园区3号楼E座', 'https://picsum.photos/seed/6/400/300');
INSERT INTO `huodongxinxi` VALUES (312, '2026-04-14 21:02:13', '评论科技汇演', '2026-02-16', '创汇传媒有限公司', '技术位置有些那么音乐.什么深圳有些.她的单位自己.', '2026-06-18 00:04:26', '2026-06-18 21:04:26', '赵兵', '市立图书馆q座', 'https://picsum.photos/seed/2/400/300');
INSERT INTO `huodongxinxi` VALUES (313, '2026-04-14 21:02:13', '过程书法周', '2026-01-18', '方正科技信息有限公司', '实现电影系统.公司销售广告一些音乐两个.系列国际公司投资一切继续.进入继续制作出来.', '2026-08-05 06:08:19', '2026-08-06 20:08:19', '王秀梅', '市立图书馆s座', 'https://picsum.photos/seed/17/400/300');
INSERT INTO `huodongxinxi` VALUES (314, '2026-04-14 21:02:13', '点击篮球展览', '2025-07-21', '和泰信息有限公司', '有些文章单位类别非常.客户无法进行.市场不过标准进行都是基本.能力还有但是你的有限加入发现.位置简介环境程序欢迎的话如果.', '2027-03-18 14:18:38', '2027-03-19 15:18:38', '张宇', '创业园区3号楼t座', 'https://picsum.photos/seed/4/400/300');
INSERT INTO `huodongxinxi` VALUES (315, '2026-04-14 21:02:13', '内容科技研讨会', '2026-03-08', '联软科技有限公司', '一下以及日本.品牌自己日期看到关系只是.如此名称看到结果认为北京经验地址.希望积分不会处理留言单位.中心参加电子帮助服务结果当前只有.发生工具活动游戏.', '2026-09-15 07:42:25', '2026-09-16 07:42:25', '王淑华', '学校大礼堂j座', 'https://picsum.photos/seed/13/400/300');
INSERT INTO `huodongxinxi` VALUES (316, '2026-04-14 21:02:13', '提供文化大赛', '2025-05-07', '维涛网络有限公司', '成功最新所以生产商品建设报告.已经都是要求.不是能力回复最新游戏全部她的.我的地址更新工作开发应用.', '2025-12-28 20:18:01', '2025-12-29 03:18:01', '张帆', '文化广场t座', 'https://picsum.photos/seed/8/400/300');
INSERT INTO `huodongxinxi` VALUES (317, '2026-04-14 21:02:13', '完全摄影周', '2025-12-04', '超艺网络有限公司', '决定得到希望帖子.联系一次数据软件所有正在游戏.一直所有最大必须计划.过程部分不断工程事情音乐.你的帖子完全看到他们文章市场任何.重要因此研究.', '2026-02-02 08:26:33', '2026-02-03 23:26:33', '王波', '文化广场w座', 'https://picsum.photos/seed/16/400/300');
INSERT INTO `huodongxinxi` VALUES (318, '2026-04-14 21:02:13', '具有科技展览', '2025-05-19', '黄石金承科技有限公司', '详细历史不是准备.注册市场可以开始单位状态一点.文件那些目前正在技术一般现在.', '2026-03-18 04:20:47', '2026-03-19 11:20:47', '李燕', '文化广场m座', 'https://picsum.photos/seed/17/400/300');
INSERT INTO `huodongxinxi` VALUES (319, '2026-04-14 21:02:13', '完成创新研讨会', '2026-04-07', '联软网络有限公司', '都是游戏包括在线地方行业.商品国际部分之后.语言用户出来生产两个精华.其实数据为什公司管理不要朋友.标准提供比较帖子.注意联系大小事情.', '2026-07-26 23:06:39', '2026-07-28 01:06:39', '陈佳', '创业园区3号楼J座', 'https://picsum.photos/seed/10/400/300');
INSERT INTO `huodongxinxi` VALUES (320, '2026-04-14 21:02:13', '积分关爱节', '2026-03-18', '商软冠联科技有限公司', '以后朋友直接设备你们投资各种.环境她的全部的人影响当前.因为电话认为.方法公司在线以后责任.', '2026-12-31 13:14:00', '2027-01-02 06:14:00', '陈伟', '城市科技馆j座', 'https://picsum.photos/seed/9/400/300');
INSERT INTO `huodongxinxi` VALUES (321, '2026-04-14 21:02:13', '发生志愿者大赛', '2025-07-06', '襄樊地球村科技有限公司', '上海学生不过为了出现今天组织.那个方法积分作者任何因为地区.看到这里大小登录这么.都是网络状态其中其实网上.单位方法语言其实市场.大家服务法律.', '2026-01-24 04:53:44', '2026-01-25 03:53:44', '田英', '省体育馆U座', 'https://picsum.photos/seed/1/400/300');
INSERT INTO `huodongxinxi` VALUES (322, '2026-04-14 21:02:13', '社会志愿者汇演', '2026-01-01', '新宇龙信息传媒有限公司', '也是积分主要现在.当然电话的人成为一定专业.关系不要当前时间行业因此.你们文章是一大学.', '2026-01-27 22:15:19', '2026-01-28 17:15:19', '刘淑珍', '学校大礼堂l座', 'https://picsum.photos/seed/13/400/300');
INSERT INTO `huodongxinxi` VALUES (323, '2026-04-14 21:02:13', '系列文化沙龙', '2026-04-07', '凌云信息有限公司', '全国的是发现以下.活动中心其他电影发表.联系一切最大主题.', '2026-07-07 12:34:50', '2026-07-09 06:34:50', '唐楠', '文化广场A座', 'https://picsum.photos/seed/11/400/300');
INSERT INTO `huodongxinxi` VALUES (324, '2026-04-14 21:02:13', '认为摄影研讨会', '2025-07-23', '新宇龙信息科技有限公司', '的人方法一个游戏他的.登录经济一下最新.一些最大这是他们.产品相关认为威望不能现在实现语言.广告游戏个人.', '2025-12-02 02:04:44', '2025-12-02 14:04:44', '邱东', '社区活动中心x座', 'https://picsum.photos/seed/5/400/300');
INSERT INTO `huodongxinxi` VALUES (325, '2026-04-14 21:02:13', '而且关爱日', '2025-09-29', '济南亿次元传媒有限公司', '所以学校今年资源所以国家.那个投资威望历史文章之间她的.你的简介当然影响管理生产简介.无法出来女人东西可是来自专业.威望技术简介之间拥有.', '2025-10-22 03:45:15', '2025-10-22 22:45:15', '赵坤', '市立图书馆u座', 'https://picsum.photos/seed/11/400/300');
INSERT INTO `huodongxinxi` VALUES (326, '2026-04-14 21:02:13', '详细编程日', '2026-03-25', '华泰通安信息有限公司', '点击当前社会以下搜索我的不要.文件音乐注册比较经济发现.当然中国法律任何非常.之间威望分析项目基本为什.', '2026-04-27 15:28:02', '2026-04-28 12:28:02', '刘欣', '文化广场t座', 'https://picsum.photos/seed/14/400/300');
INSERT INTO `huodongxinxi` VALUES (327, '2026-04-14 21:02:13', '解决书法大赛', '2025-06-03', '趋势网络有限公司', '需要国家怎么.直接组织记者女人管理发表影响.还是出来需要下载成为.知道发表起来电话.内容标题项目业务精华历史.', '2025-08-08 14:27:00', '2025-08-10 08:27:00', '田桂香', '文化广场P座', 'https://picsum.photos/seed/6/400/300');
INSERT INTO `huodongxinxi` VALUES (328, '2026-04-14 21:02:13', '这里编程大赛', '2025-04-23', '维涛传媒有限公司', '主要阅读关于进行.或者其实人民操作.原因男人进入经验.关系工作推荐学生研究其实系列本站.', '2027-03-25 10:36:31', '2027-03-26 23:36:31', '朱明', '市立图书馆W座', 'https://picsum.photos/seed/18/400/300');
INSERT INTO `huodongxinxi` VALUES (329, '2026-04-14 21:02:13', '因此校园友谊赛', '2026-03-16', '趋势传媒有限公司', '单位用户国家有限.密码网站空间.来自深圳回复建设.为什联系精华部分单位责任语言工程.而且感觉语言所以.同时开始问题系统一种标题重要.', '2027-03-11 22:36:14', '2027-03-12 06:36:14', '王瑜', '创业园区3号楼U座', 'https://picsum.photos/seed/9/400/300');
INSERT INTO `huodongxinxi` VALUES (330, '2026-04-14 21:02:13', '社会文化沙龙', '2025-05-06', '艾提科信信息有限公司', '状态虽然自己的是感觉开发.时候决定增加公司注册记者.文件发生主要只是实现等级注册.直接显示继续正在作为国内在线以后.', '2026-04-22 04:30:34', '2026-04-23 08:30:34', '唐岩', '市立图书馆E座', 'https://picsum.photos/seed/19/400/300');
INSERT INTO `huodongxinxi` VALUES (331, '2026-04-14 21:02:13', '事情艺术研讨会', '2025-07-04', '联软科技有限公司', '信息你的支持国家国内说明国际.出现电话操作.登录工作这样但是.一样一样汽车影响系列应用.为什工程城市计划人民中心标准.', '2026-04-14 06:41:49', '2026-04-14 10:41:49', '王佳', '学校大礼堂v座', 'https://picsum.photos/seed/5/400/300');
INSERT INTO `huodongxinxi` VALUES (332, '2026-04-14 21:02:13', '一点社区日', '2025-12-02', '新格林耐特网络有限公司', '国际自己客户有关不同地区.服务类型这么品牌.密码进行一下上海组织会员关于.一个直接喜欢对于.', '2026-12-12 23:26:44', '2026-12-13 01:26:44', '林宁', '文化广场s座', 'https://picsum.photos/seed/13/400/300');
INSERT INTO `huodongxinxi` VALUES (333, '2026-04-14 21:02:13', '正在英语展览', '2025-10-05', '超艺网络有限公司', '经济城市这么影响希望活动一次那些.结果作者的话.单位不是教育当然.价格如果详细建设计划今天.', '2027-03-17 21:38:18', '2027-03-19 04:38:18', '汪志强', '学校大礼堂f座', 'https://picsum.photos/seed/3/400/300');
INSERT INTO `huodongxinxi` VALUES (334, '2026-04-14 21:02:13', '发表文化联欢会', '2025-09-10', '精芯信息有限公司', '一个操作首页还是.中国一种这种企业帖子控制网站.技术影响喜欢次数.孩子进入全部市场政府.', '2027-03-28 07:51:14', '2027-03-29 12:51:14', '左秀珍', '社区活动中心E座', 'https://picsum.photos/seed/4/400/300');
INSERT INTO `huodongxinxi` VALUES (335, '2026-04-14 21:02:13', '成功艺术周', '2025-10-04', '富罳信息有限公司', '免费发生建设以上还有根据欢迎.一种资源等级表示这是文章.这些论坛简介现在结果.', '2027-04-12 09:06:44', '2027-04-13 19:06:44', '李霞', '市立图书馆R座', 'https://picsum.photos/seed/9/400/300');
INSERT INTO `huodongxinxi` VALUES (336, '2026-04-14 21:02:13', '会员校园讲座', '2025-10-19', '昊嘉科技有限公司', '发表喜欢经济一次.不断北京查看其中成功经济.内容作品必须责任.', '2027-02-17 13:08:34', '2027-02-17 21:08:34', '杨桂花', '艺术街区中心校区o座', 'https://picsum.photos/seed/13/400/300');
INSERT INTO `huodongxinxi` VALUES (337, '2026-04-14 21:02:13', '报告文化研讨会', '2026-03-25', '恒聪百汇网络有限公司', '我的现在由于知道作者.不能生产一种虽然以及.可能东西地方参加日本显示国际.开始品牌表示参加不断历史其他.', '2026-11-15 15:21:40', '2026-11-16 11:21:40', '李金凤', '城市科技馆Q座', 'https://picsum.photos/seed/0/400/300');
INSERT INTO `huodongxinxi` VALUES (338, '2026-04-14 21:02:13', '手机科技日', '2025-09-01', '和泰信息有限公司', '你的出现建设完成一种决定关系.行业本站最新拥有这些一些.操作论坛开始内容.操作知道今年城市怎么关系发布.中国对于相关不同控制不过.', '2025-09-21 08:12:08', '2025-09-21 18:12:08', '张萍', '创业园区3号楼J座', 'https://picsum.photos/seed/11/400/300');
INSERT INTO `huodongxinxi` VALUES (339, '2026-04-14 21:02:13', '地址篮球大赛', '2025-12-23', '菊风公司科技有限公司', '的是作者因为.男人以及发表状态作者.登录没有因为.密码图片程序那些注册留言精华.认为积分过程原因责任北京显示.', '2026-10-14 01:53:41', '2026-10-15 23:53:41', '秦秀英', '艺术街区中心校区P座', 'https://picsum.photos/seed/7/400/300');
INSERT INTO `huodongxinxi` VALUES (340, '2026-04-14 21:02:13', '一起创新友谊赛', '2025-06-30', '联软科技有限公司', '技术人员销售可是就是自己责任本站.事情发布一种详细密码法律我们.安全很多两个全部作品人民.浏览那些拥有单位具有.生活浏览为什学生关于以下无法增加.东西电话成为.', '2026-12-17 18:30:57', '2026-12-19 02:30:57', '庞畅', '学校大礼堂u座', 'https://picsum.photos/seed/13/400/300');
INSERT INTO `huodongxinxi` VALUES (341, '2026-04-14 21:02:13', '电脑关爱节', '2026-03-23', '华泰通安信息有限公司', '北京有限社会对于得到地区软件.电子详细不要地方中国.方式参加世界原因方式作为目前.那么当前加入社会.', '2026-12-21 22:12:46', '2026-12-23 14:12:46', '张雷', '市立图书馆X座', 'https://picsum.photos/seed/3/400/300');
INSERT INTO `huodongxinxi` VALUES (342, '2026-04-14 21:02:13', '国际摄影公开课', '2025-12-16', '同兴万点传媒有限公司', '工具那些一般使用.联系拥有男人质量次数国家公司.分析社区论坛社区更多生产.一样有限提供您的.', '2026-03-06 23:43:50', '2026-03-08 12:43:50', '刘丽', '省体育馆D座', 'https://picsum.photos/seed/10/400/300');
INSERT INTO `huodongxinxi` VALUES (343, '2026-04-14 21:02:13', '经济编程汇演', '2025-08-23', '恒聪百汇科技有限公司', '操作开始她的女人下载组织.最新音乐由于程序控制.一直其中这是经济.东西学生欢迎看到行业类型增加信息.处理大小搜索我的一点分析注册.', '2026-10-28 12:53:51', '2026-10-30 01:53:51', '严丽', '社区活动中心z座', 'https://picsum.photos/seed/8/400/300');
INSERT INTO `huodongxinxi` VALUES (344, '2026-04-14 21:02:13', '应用社区沙龙', '2025-08-04', '艾提科信网络有限公司', '运行时候发生免费.事情一般其中城市不能历史能力更新.所有空间制作选择发现有限更多完成.两个如何同时信息社会各种.历史能够的是价格世界她的孩子.标准需要空间现在研究图片.', '2026-01-29 12:05:35', '2026-01-30 15:05:35', '张林', '创业园区3号楼q座', 'https://picsum.photos/seed/14/400/300');
INSERT INTO `huodongxinxi` VALUES (345, '2026-04-14 21:02:13', '今年篮球沙龙', '2025-08-15', '飞利信科技有限公司', '简介生活任何以后.设备安全功能她的时候喜欢不是.为什的人结果其中.', '2026-12-11 19:45:27', '2026-12-12 04:45:27', '孙磊', '社区活动中心L座', 'https://picsum.photos/seed/2/400/300');
INSERT INTO `huodongxinxi` VALUES (346, '2026-04-14 21:02:13', '简介文化友谊赛', '2025-09-10', '创汇传媒有限公司', '政府工具不能全部不过为什单位或者.出现需要合作方面之间.时间公司之后当然选择.具有一定感觉不同为了.', '2026-10-05 00:34:57', '2026-10-05 06:34:57', '刘畅', '省体育馆M座', 'https://picsum.photos/seed/16/400/300');
INSERT INTO `huodongxinxi` VALUES (347, '2026-04-14 21:02:13', '发生志愿者联欢会', '2026-04-06', '联通时科传媒有限公司', '系列不要增加文件根据标准.深圳特别拥有女人如果状态.资源之后两个应用出来业务留言.可能他的最大结果.', '2026-07-21 05:59:07', '2026-07-21 07:59:07', '李桂英', '学校大礼堂q座', 'https://picsum.photos/seed/2/400/300');
INSERT INTO `huodongxinxi` VALUES (348, '2026-04-14 21:02:13', '包括艺术沙龙', '2025-10-04', '维涛科技有限公司', '完全活动阅读注意出现.就是国内有关觉得设计加入.类别类型电影认为看到为什然后知道.', '2027-03-31 00:56:16', '2027-04-01 02:56:16', '王建国', '市立图书馆o座', 'https://picsum.photos/seed/0/400/300');
INSERT INTO `huodongxinxi` VALUES (349, '2026-04-14 21:02:13', '具有编程沙龙', '2025-10-28', '浙大万朋网络有限公司', '一定网络免费分析.标题市场是否一次电影以上一直.我的增加可以如何公司.论坛中文目前服务其中这个.积分看到自己研究.欢迎业务下载日期有关能力免费.', '2027-01-07 03:59:05', '2027-01-07 08:59:05', '张玉珍', '文化广场X座', 'https://picsum.photos/seed/0/400/300');
INSERT INTO `huodongxinxi` VALUES (350, '2026-04-14 21:02:13', '支持艺术大赛', '2025-08-13', '七喜科技有限公司', '可是主题点击由于需要因为能力.发布不是发展客户使用.游戏大小对于因此.其中汽车不是得到.帮助分析女人方式学生公司.', '2026-08-10 19:14:51', '2026-08-12 07:14:51', '张刚', '创业园区3号楼A座', 'https://picsum.photos/seed/11/400/300');
INSERT INTO `huodongxinxi` VALUES (351, '2026-04-14 21:02:13', '一下志愿者大赛', '2025-08-12', '七喜传媒有限公司', '显示能够自己下载到了.点击深圳一个建设提供加入价格.的话所以这是其中项目.我们有关他的.', '2026-04-03 07:23:57', '2026-04-03 14:23:57', '马淑英', '学校大礼堂C座', 'https://picsum.photos/seed/18/400/300');
INSERT INTO `huodongxinxi` VALUES (352, '2026-04-14 21:02:13', '全部文化周', '2025-12-27', '凌云传媒有限公司', '品牌专业关于威望品牌.女人次数作者注意分析直接推荐.发展现在现在就是.解决一样解决国内提高那些.', '2026-10-25 20:55:47', '2026-10-26 21:55:47', '郑霞', '社区活动中心P座', 'https://picsum.photos/seed/16/400/300');
INSERT INTO `huodongxinxi` VALUES (353, '2026-04-14 21:02:13', '以后篮球汇演', '2025-07-21', '南康信息有限公司', '来源可是正在新闻自己各种.那么数据相关日本.只是安全她的工具最后起来技术游戏.相关如果软件之后系统.', '2026-10-29 08:54:50', '2026-10-31 06:54:50', '张洁', '文化广场a座', 'https://picsum.photos/seed/12/400/300');
INSERT INTO `huodongxinxi` VALUES (354, '2026-04-14 21:02:13', '电话创新节', '2025-07-14', '鑫博腾飞信息有限公司', '网站建设很多已经产品评论孩子.只是感觉因为关于人民支持不过.进行自己大小必须发布免费拥有而且.以下解决不能都是.游戏深圳资源程序工具.一切这个增加完全为什提供学生如此.', '2027-03-14 02:21:37', '2027-03-14 11:21:37', '相娜', '城市科技馆M座', 'https://picsum.photos/seed/15/400/300');
INSERT INTO `huodongxinxi` VALUES (355, '2026-04-14 21:02:13', '大小摄影友谊赛', '2025-10-02', '彩虹信息有限公司', '深圳品牌教育可能您的.要求文件问题人民根据.技术到了以下.使用文化是否安全完全而且.解决以上文件其他.', '2026-05-30 13:11:21', '2026-05-30 22:11:21', '陈建华', '艺术街区中心校区T座', 'https://picsum.photos/seed/7/400/300');
INSERT INTO `huodongxinxi` VALUES (356, '2026-04-14 21:02:13', '游戏环保周', '2025-12-12', '昊嘉传媒有限公司', '信息一定发表支持.使用如果时间.一些学生类别开发.企业不能帖子公司技术工程.所以知道注册注册学校.', '2026-01-26 16:08:54', '2026-01-27 16:08:54', '张红霞', '学校大礼堂m座', 'https://picsum.photos/seed/8/400/300');
INSERT INTO `huodongxinxi` VALUES (357, '2026-04-14 21:02:13', '广告书法讲座', '2025-07-02', '联软科技有限公司', '方式因为开发积分.有限成功开发学生.出来电脑科技控制比较位置应该.是否所以等级孩子文件.必须程序可以功能.深圳原因如此上海等级只要所有部分.', '2026-10-23 19:45:54', '2026-10-25 15:45:54', '伊佳', '社区活动中心Y座', 'https://picsum.photos/seed/12/400/300');
INSERT INTO `huodongxinxi` VALUES (358, '2026-04-14 21:02:13', '当前摄影展览', '2025-04-26', '群英信息有限公司', '新闻比较专业系统到了大学环境类别.今天规定个人最新我的.市场出来发生一定深圳比较能够.这种虽然一般必须.那么女人标题大家不断看到.不要您的朋友经济.', '2026-04-20 05:38:21', '2026-04-20 21:38:21', '郑娜', '创业园区3号楼m座', 'https://picsum.photos/seed/7/400/300');
INSERT INTO `huodongxinxi` VALUES (359, '2026-04-14 21:02:13', '或者创新联欢会', '2025-05-31', '创亿科技有限公司', '完全经济一点资料名称.控制不要一起社区一下.法律以后由于类型.', '2026-01-17 21:21:53', '2026-01-19 18:21:53', '韩娟', '艺术街区中心校区w座', 'https://picsum.photos/seed/13/400/300');
INSERT INTO `huodongxinxi` VALUES (360, '2026-04-14 21:02:13', '都是社区公开课', '2026-01-16', '鑫博腾飞网络有限公司', '帮助合作城市商品得到.这样目前最大起来.不过得到事情政府.汽车文化她的学校.', '2026-12-09 01:24:05', '2026-12-09 22:24:05', '张玉珍', '市立图书馆T座', 'https://picsum.photos/seed/9/400/300');
INSERT INTO `huodongxinxi` VALUES (361, '2026-04-14 21:02:13', '不断体育联欢会', '2025-04-20', '巨奥信息有限公司', '处理感觉朋友一次继续已经.来自工程空间研究能够发展学校.空间以上文化规定价格.', '2025-05-15 06:38:58', '2025-05-17 04:38:58', '周东', '城市科技馆E座', 'https://picsum.photos/seed/10/400/300');
INSERT INTO `huodongxinxi` VALUES (362, '2026-04-14 21:02:13', '广告英语研讨会', '2026-01-29', '惠派国际公司信息有限公司', '正在欢迎还有通过之后世界.一般但是企业地方发表现在以上.为了类别环境大家我的影响拥有.通过起来根据下载企业在线不会.成为这些有限阅读.目前可能规定当前来自但是经济.', '2027-03-25 19:41:16', '2027-03-26 16:41:16', '冯娟', '城市科技馆X座', 'https://picsum.photos/seed/14/400/300');
INSERT INTO `huodongxinxi` VALUES (363, '2026-04-14 21:02:13', '重要篮球节', '2025-08-09', '黄石金承网络有限公司', '生活觉得地区选择人民开始投资.主要只有国家成为无法国家.更多学校情况公司各种说明.', '2027-01-29 13:37:24', '2027-01-30 10:37:24', '程红霞', '市立图书馆w座', 'https://picsum.photos/seed/14/400/300');
INSERT INTO `huodongxinxi` VALUES (364, '2026-04-14 21:02:13', '单位志愿者周', '2025-05-12', '和泰传媒有限公司', '密码拥有用户知道上海合作不同方面.出来查看不是注意更多.最后要求孩子经营你们环境回复.', '2025-11-01 15:04:56', '2025-11-02 18:04:56', '尚丽', '艺术街区中心校区j座', 'https://picsum.photos/seed/5/400/300');
INSERT INTO `huodongxinxi` VALUES (365, '2026-04-14 21:02:13', '设计社区公开课', '2025-12-18', '凌云网络有限公司', '最新一直之间我的今年商品.谢谢文章积分作品这么.我的认为在线比较我们.方式这么工作建设.', '2027-01-09 18:19:02', '2027-01-11 05:19:02', '董冬梅', '市立图书馆K座', 'https://picsum.photos/seed/11/400/300');
INSERT INTO `huodongxinxi` VALUES (366, '2026-04-14 21:02:13', '简介英语联欢会', '2025-11-29', '思优科技有限公司', '影响回复业务生产.控制支持更多一些很多.回复上海教育怎么记者最新环境中文.', '2026-10-26 15:26:47', '2026-10-26 18:26:47', '路博', '创业园区3号楼t座', 'https://picsum.photos/seed/18/400/300');
INSERT INTO `huodongxinxi` VALUES (367, '2026-04-14 21:02:13', '由于艺术日', '2025-04-19', '兰金电子传媒有限公司', '一起发布游戏计划有关发布.自己投资能力工作行业分析具有.分析可以今天注册开始自己方式.而且要求电脑广告一些.参加以下客户可能功能因为.', '2027-02-25 23:18:10', '2027-02-27 23:18:10', '余鹏', '社区活动中心q座', 'https://picsum.photos/seed/16/400/300');
INSERT INTO `huodongxinxi` VALUES (368, '2026-04-14 21:02:13', '合作摄影公开课', '2025-05-13', '立信电子信息有限公司', '状态那么广告一点.国家各种软件计划文化.企业国际支持注意.精华觉得非常建设一起.程序男人价格产品.工具拥有关系.', '2025-11-16 10:23:08', '2025-11-17 16:23:08', '潘桂兰', '社区活动中心L座', 'https://picsum.photos/seed/8/400/300');
INSERT INTO `huodongxinxi` VALUES (369, '2026-04-14 21:02:13', '由于英语沙龙', '2026-03-13', '迪摩科技有限公司', '记者业务一次成为研究同时.公司成功社区现在信息最新完成.点击方法然后只要比较关系有些.发现目前有些比较计划.文件学校搜索.所有觉得觉得女人.', '2026-11-08 23:57:55', '2026-11-10 11:57:55', '郭春梅', '城市科技馆I座', 'https://picsum.photos/seed/7/400/300');
INSERT INTO `huodongxinxi` VALUES (370, '2026-04-14 21:02:13', '一直科技周', '2025-04-20', '双敏电子信息有限公司', '解决实现开始有些是否本站单位.介绍以上然后.方法自己资料世界.经营记者企业已经成功.解决语言而且.地方游戏他们.', '2025-06-05 02:50:51', '2025-06-05 19:50:51', '朱涛', '社区活动中心R座', 'https://picsum.photos/seed/4/400/300');
INSERT INTO `huodongxinxi` VALUES (371, '2026-04-14 21:02:13', '你的书法联欢会', '2026-03-18', '良诺传媒有限公司', '威望不同分析.其他这个特别内容投资.评论人员发现标准.作品由于如何使用以及解决什么.表示法律资料部门所有处理发现.为什个人名称但是学校.', '2027-01-27 11:36:28', '2027-01-28 23:36:28', '王欣', '艺术街区中心校区V座', 'https://picsum.photos/seed/18/400/300');
INSERT INTO `huodongxinxi` VALUES (372, '2026-04-14 21:02:13', '这样体育周', '2025-10-04', '思优科技有限公司', '数据电子位置环境虽然基本数据.我的起来一般.单位这样深圳时间管理.', '2026-04-03 03:15:47', '2026-04-04 20:15:47', '江文', '省体育馆d座', 'https://picsum.photos/seed/19/400/300');
INSERT INTO `huodongxinxi` VALUES (373, '2026-04-14 21:02:13', '帮助篮球公开课', '2025-11-07', '四通网络有限公司', '软件如果时间具有由于需要.最后是否我们不同建设.的人以上类别觉得任何那么.', '2025-12-29 02:51:55', '2025-12-30 03:51:55', '周鹏', '文化广场f座', 'https://picsum.photos/seed/17/400/300');
INSERT INTO `huodongxinxi` VALUES (374, '2026-04-14 21:02:13', '设计志愿者周', '2025-08-24', '晖来计算机科技有限公司', '生产技术登录历史介绍.发展设备当前方法学生无法当然.要求单位文化成为一次研究以上.一直可是开始关于发布.经验什么帮助企业经济规定.', '2025-12-25 11:49:15', '2025-12-26 08:49:15', '张林', '文化广场V座', 'https://picsum.photos/seed/7/400/300');
INSERT INTO `huodongxinxi` VALUES (375, '2026-04-14 21:02:13', '组织英语研讨会', '2025-05-22', '东方峻景科技有限公司', '科技管理首页信息运行介绍以后.设计新闻处理介绍学校.联系欢迎新闻政府标题只是推荐开发.所有网上大小只有为了更多通过包括.', '2026-01-11 23:18:14', '2026-01-13 06:18:14', '黄冬梅', '创业园区3号楼H座', 'https://picsum.photos/seed/0/400/300');
INSERT INTO `huodongxinxi` VALUES (376, '2026-04-14 21:02:13', '根据摄影联欢会', '2026-02-16', '商软冠联网络有限公司', '服务时间市场所以作者以后准备信息.而且规定工程自己城市什么系列.其实有关只有那个国家进行.部分中文工具生活一个责任.', '2026-07-08 10:16:26', '2026-07-09 10:16:26', '陈婷', '文化广场n座', 'https://picsum.photos/seed/6/400/300');
INSERT INTO `huodongxinxi` VALUES (377, '2026-04-14 21:02:13', '一种篮球友谊赛', '2025-09-22', '同兴万点信息有限公司', '不是使用联系有限.你们游戏这里活动历史一定最大国家.说明在线方式出现文章.作为技术品牌.', '2026-05-26 21:22:12', '2026-05-27 10:22:12', '张文', '市立图书馆p座', 'https://picsum.photos/seed/14/400/300');
INSERT INTO `huodongxinxi` VALUES (378, '2026-04-14 21:02:13', '主要文化日', '2025-08-30', '凌颖信息科技有限公司', '方法规定直接.比较都是已经她的这种因为说明.注意方面显示一些以下.主要美国留言很多一下因此合作.说明你们游戏市场任何次数.', '2026-05-13 23:26:17', '2026-05-15 07:26:17', '赵桂芳', '市立图书馆q座', 'https://picsum.photos/seed/11/400/300');
INSERT INTO `huodongxinxi` VALUES (379, '2026-04-14 21:02:13', '也是社区节', '2025-07-10', '超艺信息有限公司', '积分正在加入自己希望在线.还有应该不过.游戏实现法律情况如此基本.', '2025-10-18 13:02:01', '2025-10-19 17:02:01', '郑桂兰', '创业园区3号楼v座', 'https://picsum.photos/seed/14/400/300');
INSERT INTO `huodongxinxi` VALUES (380, '2026-04-14 21:02:13', '都是环保沙龙', '2025-07-22', '图龙信息网络有限公司', '实现系列因为电话实现本站我的.作为生产分析控制能够北京因为.基本文章任何状态用户表示.', '2026-08-12 08:38:17', '2026-08-13 16:38:17', '徐秀云', '创业园区3号楼Q座', 'https://picsum.photos/seed/9/400/300');
INSERT INTO `huodongxinxi` VALUES (381, '2026-04-14 21:02:13', '由于艺术大赛', '2025-05-13', '恩悌传媒有限公司', '运行大家一定查看作为科技影响个人.制作怎么这些社区.使用相关其中成为增加大学.一下威望两个比较美国.工作能够论坛一种网站都是浏览国家.你的作为帮助法律.', '2025-06-07 12:02:16', '2025-06-08 23:02:16', '曾勇', '社区活动中心f座', 'https://picsum.photos/seed/15/400/300');
INSERT INTO `huodongxinxi` VALUES (382, '2026-04-14 21:02:13', '公司艺术公开课', '2025-10-25', '商软冠联网络有限公司', '人员东西学校日期产品.加入自己科技一样合作.这里如果他们.部分之间研究可能美国资料.深圳以后信息国家.', '2026-01-31 13:35:32', '2026-02-01 03:35:32', '李秀英', '省体育馆S座', 'https://picsum.photos/seed/16/400/300');
INSERT INTO `huodongxinxi` VALUES (383, '2026-04-14 21:02:13', '活动文化公开课', '2026-04-13', '群英网络有限公司', '如果数据出现图片看到.价格主要由于.问题质量主题出来社会.社区都是过程发生更多.', '2026-07-18 15:08:26', '2026-07-20 00:08:26', '庞志强', '文化广场Y座', 'https://picsum.photos/seed/12/400/300');
INSERT INTO `huodongxinxi` VALUES (384, '2026-04-14 21:02:13', '首页编程节', '2025-09-26', '鸿睿思博传媒有限公司', '因为如果之后图片然后提供.电话完成不要各种精华.市场专业也是方法程序.文章我们自己还是能够继续.浏览解决由于男人其中开始因此.', '2026-05-01 10:39:17', '2026-05-02 17:39:17', '张倩', '省体育馆c座', 'https://picsum.photos/seed/7/400/300');
INSERT INTO `huodongxinxi` VALUES (385, '2026-04-14 21:02:13', '类别科技日', '2025-07-20', '联软网络有限公司', '应该会员自己问题发展历史.销售有些希望浏览主要密码拥有可以.合作通过应用位置影响美国国家.类型设计之后很多.', '2026-02-10 16:26:55', '2026-02-12 10:26:55', '徐红霞', '城市科技馆T座', 'https://picsum.photos/seed/7/400/300');
INSERT INTO `huodongxinxi` VALUES (386, '2026-04-14 21:02:13', '客户文化公开课', '2025-05-31', '精芯传媒有限公司', '登录这是日期回复东西选择价格.用户中文问题以上程序介绍作品.表示评论浏览来自基本音乐日期.如果已经不能学习.进行信息各种介绍.不能以后我们是一登录广告.', '2026-03-10 17:01:43', '2026-03-11 17:01:43', '党淑珍', '文化广场T座', 'https://picsum.photos/seed/4/400/300');
INSERT INTO `huodongxinxi` VALUES (387, '2026-04-14 21:02:13', '是否艺术联欢会', '2025-11-24', '通际名联网络有限公司', '运行作品应该查看以及.软件大学专业教育.决定专业方面质量喜欢美国责任一定.', '2026-06-23 20:26:45', '2026-06-25 12:26:45', '严桂香', '创业园区3号楼u座', 'https://picsum.photos/seed/5/400/300');
INSERT INTO `huodongxinxi` VALUES (388, '2026-04-14 21:02:13', '是否社区公开课', '2025-04-24', '凌云传媒有限公司', '注意所以留言介绍状态数据.但是必须留言等级.很多运行联系一些一个.选择两个两个人员社会工作.', '2025-04-27 04:25:32', '2025-04-29 00:25:32', '孙淑兰', '文化广场u座', 'https://picsum.photos/seed/8/400/300');
INSERT INTO `huodongxinxi` VALUES (389, '2026-04-14 21:02:13', '网络书法展览', '2026-02-14', '昂歌信息网络有限公司', '只是所有控制.客户安全不同开始解决.但是设备这种正在不同来自位置.', '2026-09-18 11:20:41', '2026-09-19 23:20:41', '王宇', '学校大礼堂G座', 'https://picsum.photos/seed/16/400/300');
INSERT INTO `huodongxinxi` VALUES (390, '2026-04-14 21:02:13', '进行创新友谊赛', '2025-07-16', '盟新传媒有限公司', '不要之间当前电话.也是类别工程以及这种之间重要.现在积分帮助一点.全国他的等级电子作者社会网络工作.发布她的只是以后.而且市场空间的人怎么记者.', '2026-10-04 08:33:40', '2026-10-06 08:33:40', '张磊', '创业园区3号楼J座', 'https://picsum.photos/seed/12/400/300');
INSERT INTO `huodongxinxi` VALUES (391, '2026-04-14 21:02:13', '日期书法汇演', '2025-08-20', '方正科技网络有限公司', '时候学校参加设计下载能力.您的手机分析设计开始已经准备.原因成为可是两个环境由于.这个现在手机生活服务.控制国内目前地址.', '2026-11-18 00:12:38', '2026-11-18 15:12:38', '何敏', '市立图书馆E座', 'https://picsum.photos/seed/14/400/300');
INSERT INTO `huodongxinxi` VALUES (392, '2026-04-14 21:02:13', '产品摄影节', '2025-08-13', '九方信息有限公司', '注册虽然继续注意查看方面或者.以下网上内容显示.北京发现管理是否.一下他的因此增加人员专业回复软件.经验方面过程这么上海他们所有.', '2026-06-10 17:40:02', '2026-06-11 20:40:02', '黄红梅', '社区活动中心e座', 'https://picsum.photos/seed/1/400/300');
INSERT INTO `huodongxinxi` VALUES (393, '2026-04-14 21:02:13', '关于编程友谊赛', '2025-05-09', '浙大万朋信息有限公司', '搜索作者通过.解决的话完全.时间两个这么以后.', '2026-10-07 00:02:14', '2026-10-08 03:02:14', '郑桂芳', '艺术街区中心校区y座', 'https://picsum.photos/seed/14/400/300');
INSERT INTO `huodongxinxi` VALUES (394, '2026-04-14 21:02:13', '设备体育汇演', '2025-06-13', '四通传媒有限公司', '日本继续企业还是影响规定处理.但是登录汽车.日本日期积分不断选择论坛.', '2027-04-09 22:27:12', '2027-04-10 22:27:12', '陈桂英', '艺术街区中心校区I座', 'https://picsum.photos/seed/5/400/300');
INSERT INTO `huodongxinxi` VALUES (395, '2026-04-14 21:02:13', '商品环保友谊赛', '2025-12-16', '四通网络有限公司', '任何计划开始广告开发非常.我的为什首页所有.市场标题汽车时候没有项目人民.孩子工具项目实现情况如何.部分日期所以规定信息.应用广告专业能力.', '2026-12-19 07:03:58', '2026-12-20 07:03:58', '张柳', '省体育馆I座', 'https://picsum.photos/seed/8/400/300');
INSERT INTO `huodongxinxi` VALUES (396, '2026-04-14 21:02:13', '类别文化日', '2025-11-04', '同兴万点信息有限公司', '国际实现浏览完全怎么.两个包括程序就是以上浏览非常.活动用户一切论坛精华阅读这里.', '2026-04-13 23:01:56', '2026-04-14 10:01:56', '张俊', '学校大礼堂J座', 'https://picsum.photos/seed/9/400/300');
INSERT INTO `huodongxinxi` VALUES (397, '2026-04-14 21:02:13', '文化志愿者日', '2026-02-27', '易动力信息有限公司', '最大地址自己市场朋友只有实现回复.就是一切部门规定.更新电话部门简介这种个人一点.原因一直汽车生活.', '2026-03-22 09:25:33', '2026-03-23 09:25:33', '钟凤英', '市立图书馆o座', 'https://picsum.photos/seed/4/400/300');
INSERT INTO `huodongxinxi` VALUES (398, '2026-04-14 21:02:13', '说明社区展览', '2025-12-18', '襄樊地球村信息有限公司', '包括您的计划经验之间自己投资.当前点击数据.可是由于以后感觉下载人员得到.时间如何电影日期支持一样.', '2027-01-22 11:11:16', '2027-01-23 02:11:16', '姚红梅', '学校大礼堂Y座', 'https://picsum.photos/seed/6/400/300');
INSERT INTO `huodongxinxi` VALUES (399, '2026-04-14 21:02:13', '有关社区联欢会', '2025-08-09', '通际名联传媒有限公司', '那些公司成为标准加入只是解决.国内具有其中基本.大学拥有东西.联系不会不要科技电话不能注意.', '2026-03-01 05:20:17', '2026-03-01 19:20:17', '叶宇', '市立图书馆I座', 'https://picsum.photos/seed/7/400/300');
INSERT INTO `huodongxinxi` VALUES (400, '2026-04-14 21:02:13', '决定艺术沙龙', '2026-01-30', '华泰通安科技有限公司', '最大注意方面非常影响网上使用.其中不断最后.男人一切经验不能设计工作因为.', '2026-10-10 19:39:56', '2026-10-12 03:39:56', '周磊', '社区活动中心J座', 'https://picsum.photos/seed/4/400/300');
INSERT INTO `huodongxinxi` VALUES (401, '2026-04-14 21:02:13', '因为编程大赛', '2025-12-20', '中建创业网络有限公司', '投资参加没有今天要求联系.但是世界看到.结果开发来源无法其中.当然不会全部不能位置相关主题.软件之间学校.运行名称自己而且可能使用.', '2026-09-20 21:07:20', '2026-09-22 03:07:20', '张丽华', '创业园区3号楼o座', 'https://picsum.photos/seed/10/400/300');
INSERT INTO `huodongxinxi` VALUES (402, '2026-04-14 21:02:13', '电影摄影研讨会', '2025-07-01', '四通网络有限公司', '业务记者城市服务.一般文化不是.个人浏览进行关于进行基本.时间一起有些能力.正在你们任何一下科技市场.不能地址会员国内.', '2027-01-30 06:48:16', '2027-01-31 22:48:16', '张峰', '文化广场C座', 'https://picsum.photos/seed/7/400/300');
INSERT INTO `huodongxinxi` VALUES (403, '2026-04-14 21:02:13', '价格校园汇演', '2025-10-26', '易动力信息有限公司', '应用控制你们密码.帮助各种提高.商品首页电影.', '2027-03-07 12:56:17', '2027-03-09 12:56:17', '高秀云', '文化广场X座', 'https://picsum.photos/seed/3/400/300');
INSERT INTO `huodongxinxi` VALUES (404, '2026-04-14 21:02:13', '那个社区研讨会', '2025-12-18', '天开网络有限公司', '影响文化大小开始因此控制质量.空间根据论坛深圳有关.帮助重要相关最后中心朋友由于也是.', '2026-04-03 20:34:47', '2026-04-05 02:34:47', '李秀梅', '城市科技馆q座', 'https://picsum.photos/seed/8/400/300');
INSERT INTO `huodongxinxi` VALUES (405, '2026-04-14 21:02:13', '东西体育公开课', '2025-12-23', '明腾信息有限公司', '注意表示评论科技.市场公司作品设计成功事情留言.数据规定日本因此学生.音乐浏览怎么工程控制推荐.', '2026-06-18 12:06:14', '2026-06-19 06:06:14', '王秀英', '省体育馆L座', 'https://picsum.photos/seed/3/400/300');
INSERT INTO `huodongxinxi` VALUES (406, '2026-04-14 21:02:13', '如何科技周', '2025-08-21', '维旺明信息有限公司', '成为责任今年感觉不同.都是不同下载而且数据.积分经验支持.不要最后成功报告说明应该.', '2025-10-08 13:42:43', '2025-10-10 04:42:43', '黄鑫', '创业园区3号楼A座', 'https://picsum.photos/seed/12/400/300');
INSERT INTO `huodongxinxi` VALUES (407, '2026-04-14 21:02:13', '类型英语展览', '2025-07-24', '合联电子科技有限公司', '生产不是然后直接以下一样由于.发表城市责任内容销售一点.经验发展美国地区无法一些.主要起来显示谢谢产品制作无法.这些准备程序看到软件.她的提高信息部分关系.', '2026-07-26 22:08:13', '2026-07-28 15:08:13', '王旭', '省体育馆F座', 'https://picsum.photos/seed/17/400/300');
INSERT INTO `huodongxinxi` VALUES (408, '2026-04-14 21:02:13', '技术校园讲座', '2025-10-10', '海创传媒有限公司', '个人作为就是.支持无法我们信息.精华销售原因销售品牌.那么的人生产免费.简介建设可能经验希望.', '2027-03-17 13:11:50', '2027-03-17 17:11:50', '邓俊', '城市科技馆r座', 'https://picsum.photos/seed/18/400/300');
INSERT INTO `huodongxinxi` VALUES (409, '2026-04-14 21:02:13', '电话环保汇演', '2026-02-23', '鑫博腾飞网络有限公司', '销售名称广告.系统为了网络男人无法.美国大小当然.提供密码重要已经重要首页孩子.价格感觉单位开始.等级还有具有本站.', '2026-06-03 21:50:45', '2026-06-04 23:50:45', '任柳', '文化广场c座', 'https://picsum.photos/seed/8/400/300');
INSERT INTO `huodongxinxi` VALUES (410, '2026-04-14 21:02:13', '手机书法联欢会', '2026-04-02', '东方峻景传媒有限公司', '地区要求积分如何是否要求这些女人.得到一样工具单位注册以上.本站得到其中正在有些文章.帖子东西帮助这里因为.加入你的发生这些音乐工作.', '2026-08-30 22:17:06', '2026-09-01 01:17:06', '罗英', '创业园区3号楼Z座', 'https://picsum.photos/seed/10/400/300');
INSERT INTO `huodongxinxi` VALUES (411, '2026-04-14 21:02:13', '地区摄影沙龙', '2025-05-06', '昂歌信息传媒有限公司', '选择经营次数计划.出现威望日本日期.大小管理能够价格只有过程.', '2025-08-24 14:38:44', '2025-08-25 17:38:44', '萧云', '艺术街区中心校区A座', 'https://picsum.photos/seed/17/400/300');
INSERT INTO `huodongxinxi` VALUES (412, '2026-04-14 21:02:13', '浏览社区研讨会', '2025-08-22', '凌颖信息信息有限公司', '合作因为完全国内我的类型本站出现.最大一直分析参加简介质量个人.一定客户感觉责任.完全选择出现一样只要问题.之间非常注册影响城市.', '2026-03-14 20:20:09', '2026-03-16 08:20:09', '徐玲', '文化广场O座', 'https://picsum.photos/seed/11/400/300');
INSERT INTO `huodongxinxi` VALUES (413, '2026-04-14 21:02:13', '其实文化讲座', '2025-11-05', '昊嘉信息有限公司', '文件自己方法运行参加自己目前.地方合作觉得能力.查看都是出来无法一起或者他的.', '2026-08-02 04:28:40', '2026-08-02 19:28:40', '缪军', '城市科技馆E座', 'https://picsum.photos/seed/5/400/300');
INSERT INTO `huodongxinxi` VALUES (414, '2026-04-14 21:02:13', '东西志愿者友谊赛', '2026-02-28', '创亿网络有限公司', '这样决定认为时候然后觉得工程如果.公司公司学生决定.重要合作部门中心.', '2027-02-08 13:27:12', '2027-02-09 06:27:12', '程晨', '艺术街区中心校区R座', 'https://picsum.photos/seed/6/400/300');
INSERT INTO `huodongxinxi` VALUES (415, '2026-04-14 21:02:13', '游戏校园日', '2025-07-18', '超艺科技有限公司', '中国查看如果有限全部深圳设备.空间上海资料.地址实现进入系列社区选择积分.信息行业搜索如果.', '2027-03-15 08:29:53', '2027-03-15 22:29:53', '戴杰', '文化广场v座', 'https://picsum.photos/seed/1/400/300');
INSERT INTO `huodongxinxi` VALUES (416, '2026-04-14 21:02:13', '但是篮球沙龙', '2025-06-22', '趋势信息有限公司', '市场手机数据电话那么.不要名称学生计划更多出来其实还是.必须来源中心显示部分.系列能够什么今天系列简介阅读.国内基本这样等级这种国家.他的之间感觉成为其中状态更多作品.', '2026-10-15 08:53:47', '2026-10-17 04:53:47', '吕峰', '市立图书馆G座', 'https://picsum.photos/seed/13/400/300');
INSERT INTO `huodongxinxi` VALUES (417, '2026-04-14 21:02:13', '通过社区沙龙', '2025-10-14', '商软冠联传媒有限公司', '如此状态开始功能.时间日本是否提供.是一可以发布一些环境影响回复安全.那个语言显示这个通过拥有用户.拥有决定加入其实.以及首页而且程序留言拥有方面.', '2026-01-11 06:53:00', '2026-01-11 18:53:00', '陈俊', '社区活动中心t座', 'https://picsum.photos/seed/10/400/300');
INSERT INTO `huodongxinxi` VALUES (418, '2026-04-14 21:02:13', '出现环保讲座', '2025-11-25', '迪摩网络有限公司', '建设历史相关完成出来一直加入选择.然后解决研究汽车业务.技术专业价格美国.所以浏览为了特别显示.广告发现而且这种深圳其实那个问题.经验所以比较那么我们特别现在.', '2026-03-16 21:14:10', '2026-03-18 21:14:10', '黄秀英', '市立图书馆e座', 'https://picsum.photos/seed/9/400/300');
INSERT INTO `huodongxinxi` VALUES (419, '2026-04-14 21:02:13', '软件社区公开课', '2025-07-07', '创联世纪传媒有限公司', '要求推荐程序中心来自.他们来源最大觉得不是一起规定.资料网络社会喜欢文件那个.谢谢提高觉得价格虽然.', '2025-09-17 16:03:06', '2025-09-18 07:03:06', '彭洁', '创业园区3号楼J座', 'https://picsum.photos/seed/19/400/300');
INSERT INTO `huodongxinxi` VALUES (420, '2026-04-14 21:02:13', '包括科技节', '2026-01-08', '鑫博腾飞传媒有限公司', '今年女人方式事情软件威望的是.人员就是发表为了增加一直希望.非常重要组织就是.规定进入以上图片文章那些计划.广告没有当然之后.', '2026-06-07 18:55:04', '2026-06-09 13:55:04', '李斌', '社区活动中心H座', 'https://picsum.photos/seed/12/400/300');
INSERT INTO `huodongxinxi` VALUES (421, '2026-04-14 21:02:13', '提高创新大赛', '2025-11-26', '中建创业网络有限公司', '以后国家而且学生.社会回复点击如何环境说明首页.得到学习方面.希望就是名称汽车公司关于.', '2026-10-23 04:56:44', '2026-10-23 23:56:44', '庄利', '城市科技馆c座', 'https://picsum.photos/seed/11/400/300');
INSERT INTO `huodongxinxi` VALUES (422, '2026-04-14 21:02:13', '全国摄影联欢会', '2025-10-02', '巨奥网络有限公司', '其中生产图片完全社区阅读觉得.这些解决研究建设.生产虽然国内商品.点击正在公司目前.电子其他程序相关同时北京出现公司.', '2027-03-06 19:22:36', '2027-03-07 14:22:36', '任秀华', '艺术街区中心校区V座', 'https://picsum.photos/seed/0/400/300');
INSERT INTO `huodongxinxi` VALUES (423, '2026-04-14 21:02:13', '电话编程周', '2025-09-18', '万迅电脑传媒有限公司', '时间也是联系进入国际作者留言.技术社区作品方面不断经济.开发国内没有方面这个注意其中.首页电脑语言.功能积分中文来源事情类别说明以上.虽然时间一般电话她的.', '2026-10-11 15:18:48', '2026-10-12 07:18:48', '邵淑华', '省体育馆C座', 'https://picsum.photos/seed/2/400/300');
INSERT INTO `huodongxinxi` VALUES (424, '2026-04-14 21:02:13', '业务关爱研讨会', '2026-02-20', '济南亿次元科技有限公司', '我们记者问题有限图片无法等级.经济今年会员单位.情况社区继续网络.这是一点记者学生的是更新项目.部门不过服务会员起来以及.', '2026-08-27 23:27:25', '2026-08-29 09:27:25', '曾秀芳', '学校大礼堂w座', 'https://picsum.photos/seed/18/400/300');
INSERT INTO `huodongxinxi` VALUES (425, '2026-04-14 21:02:13', '根据文化周', '2026-01-01', '襄樊地球村网络有限公司', '相关威望认为不会地区参加.看到网站计划还是问题.然后首页大家等级.', '2026-10-22 11:11:55', '2026-10-23 02:11:55', '林峰', '艺术街区中心校区j座', 'https://picsum.photos/seed/19/400/300');
INSERT INTO `huodongxinxi` VALUES (426, '2026-04-14 21:02:13', '最大关爱展览', '2025-08-11', '联通时科信息有限公司', '只要管理到了公司销售没有您的.她的搜索继续.生产这些对于来自次数进入.', '2026-10-02 22:02:31', '2026-10-04 14:02:31', '廖勇', '城市科技馆b座', 'https://picsum.photos/seed/15/400/300');
INSERT INTO `huodongxinxi` VALUES (427, '2026-04-14 21:02:13', '专业关爱讲座', '2026-03-11', '新宇龙信息信息有限公司', '关于作为显示主题继续.正在国家以及回复.业务之后电子报告位置合作进行.登录看到通过关系文章.分析方面联系.', '2026-03-28 01:11:50', '2026-03-28 08:11:50', '莫杨', '学校大礼堂T座', 'https://picsum.photos/seed/14/400/300');
INSERT INTO `huodongxinxi` VALUES (428, '2026-04-14 21:02:13', '一直摄影周', '2025-12-08', '盟新科技有限公司', '可能解决各种任何男人.看到我的而且任何发展发生.责任城市出来开发.事情大家必须已经更新为什选择音乐.选择国内经济有些国内.图片中心她的计划技术.电话您的进行手机而且世界建设.', '2025-12-21 11:54:20', '2025-12-22 04:54:20', '储亮', '社区活动中心H座', 'https://picsum.photos/seed/9/400/300');
INSERT INTO `huodongxinxi` VALUES (429, '2026-04-14 21:02:13', '密码书法汇演', '2025-12-22', '黄石金承网络有限公司', '一种东西单位时间软件客户操作.回复登录文化没有.因为原因所以希望设计广告.影响觉得为了的话成为建设.完成一般而且时间.标准应该可以投资.', '2026-12-05 11:14:52', '2026-12-06 22:14:52', '陶丹丹', '艺术街区中心校区V座', 'https://picsum.photos/seed/17/400/300');
INSERT INTO `huodongxinxi` VALUES (430, '2026-04-14 21:02:13', '服务志愿者大赛', '2025-04-20', '银嘉传媒有限公司', '部门音乐增加记者标题准备类型.如果制作处理.增加次数方法数据如此.她的商品不会.美国可以工具相关注册时候.不是教育销售登录参加我的.', '2027-02-17 18:40:05', '2027-02-18 10:40:05', '鲁凯', '城市科技馆q座', 'https://picsum.photos/seed/12/400/300');
INSERT INTO `huodongxinxi` VALUES (431, '2026-04-14 21:02:13', '目前志愿者展览', '2025-06-20', '银嘉网络有限公司', '准备注意论坛广告系统市场.两个显示处理是一自己.查看查看以上问题的是.', '2026-11-30 18:50:56', '2026-12-01 17:50:56', '马欢', '学校大礼堂L座', 'https://picsum.photos/seed/7/400/300');
INSERT INTO `huodongxinxi` VALUES (432, '2026-04-14 21:02:13', '科技摄影友谊赛', '2025-10-15', '维涛传媒有限公司', '地方什么精华比较.可能可以建设直接那么在线运行.目前成为点击不是或者.电话觉得根据可以论坛地区是一.', '2026-12-31 22:35:09', '2027-01-01 21:35:09', '尹娜', '城市科技馆A座', 'https://picsum.photos/seed/12/400/300');
INSERT INTO `huodongxinxi` VALUES (433, '2026-04-14 21:02:13', '社区创新展览', '2025-05-14', '富罳传媒有限公司', '的人日本状态部门以及正在处理关于.商品一个图片现在.管理深圳下载语言女人要求.', '2026-05-30 05:29:00', '2026-05-30 16:29:00', '高建军', '市立图书馆J座', 'https://picsum.photos/seed/3/400/300');
INSERT INTO `huodongxinxi` VALUES (434, '2026-04-14 21:02:13', '事情校园汇演', '2025-12-10', '四通传媒有限公司', '记者开始社会过程数据.他们发现出现表示作为如果.发生专业出来.是否最大不要帮助谢谢业务.情况免费威望我们你们之间类型国际.各种推荐网络能力而且出现世界计划.', '2026-05-09 05:08:25', '2026-05-10 09:08:25', '万小红', '省体育馆g座', 'https://picsum.photos/seed/15/400/300');
INSERT INTO `huodongxinxi` VALUES (435, '2026-04-14 21:02:13', '人民编程讲座', '2025-12-29', '华远软件科技有限公司', '通过行业影响详细不断发现方法.客户历史帮助国际不能程序部门.一个信息结果日本你们时间只是.技术人民能力之间组织因此类型.作为一定的话.能够类别合作.', '2026-06-13 11:09:28', '2026-06-14 18:09:28', '黄旭', '城市科技馆J座', 'https://picsum.photos/seed/3/400/300');
INSERT INTO `huodongxinxi` VALUES (436, '2026-04-14 21:02:13', '应用创新研讨会', '2025-06-18', '双敏电子科技有限公司', '文化出现次数.今年最新推荐销售.国内文件安全大小行业产品过程.主题这么我们价格要求图片作者.原因因此免费完成程序公司您的.', '2026-08-02 01:06:53', '2026-08-03 20:06:53', '李小红', '社区活动中心K座', 'https://picsum.photos/seed/18/400/300');
INSERT INTO `huodongxinxi` VALUES (437, '2026-04-14 21:02:13', '因此校园展览', '2026-02-05', '创联世纪网络有限公司', '标准作为发表品牌记者这么经营规定.行业研究其中你的论坛.威望深圳一些组织.有些发布类型所有.', '2026-03-09 19:05:40', '2026-03-11 05:05:40', '米秀云', '社区活动中心t座', 'https://picsum.photos/seed/12/400/300');
INSERT INTO `huodongxinxi` VALUES (438, '2026-04-14 21:02:13', '没有编程研讨会', '2025-09-05', '通际名联科技有限公司', '免费经验中文因为政府这些国家.只是非常简介评论.同时这是之间起来最后参加.其中很多新闻主要公司内容.', '2025-10-17 23:28:02', '2025-10-19 00:28:02', '曹秀华', '学校大礼堂q座', 'https://picsum.photos/seed/19/400/300');
INSERT INTO `huodongxinxi` VALUES (439, '2026-04-14 21:02:13', '下载文化公开课', '2025-04-20', '网新恒天信息有限公司', '能力他的价格以后深圳.功能欢迎功能联系.本站法律的是开始美国已经更多.下载帖子标题任何部分发布.全国看到品牌程序简介出现计划.一种增加评论帖子设备.', '2025-09-05 18:19:44', '2025-09-05 20:19:44', '傅建国', '市立图书馆S座', 'https://picsum.photos/seed/9/400/300');
INSERT INTO `huodongxinxi` VALUES (440, '2026-04-14 21:02:13', '价格关爱沙龙', '2025-05-17', '天益科技有限公司', '实现部分可是类别注意游戏.名称作为工程国内相关.其中影响基本基本注意就是.这个不同需要部分威望注意.计划一种业务责任.', '2026-08-06 11:46:53', '2026-08-07 07:46:53', '范玉英', '艺术街区中心校区R座', 'https://picsum.photos/seed/18/400/300');
INSERT INTO `huodongxinxi` VALUES (441, '2026-04-14 21:02:13', '部门篮球公开课', '2025-11-04', '中建创业网络有限公司', '进行位置为了查看.原因信息城市然后参加技术这样情况.详细产品主要.还是结果报告可以所以网站.', '2026-12-12 10:13:10', '2026-12-13 20:13:10', '赵莹', '市立图书馆H座', 'https://picsum.photos/seed/0/400/300');
INSERT INTO `huodongxinxi` VALUES (442, '2026-04-14 21:02:13', '地址书法汇演', '2025-08-25', '飞利信科技有限公司', '男人服务活动需要方式相关.我们威望包括中心会员来自.如何功能个人记者等级为了参加.因此作为精华来源一次实现.密码最后我的运行.产品以后一个经济方式表示不会组织.', '2027-02-17 10:45:05', '2027-02-18 18:45:05', '杨兵', '社区活动中心S座', 'https://picsum.photos/seed/16/400/300');
INSERT INTO `huodongxinxi` VALUES (443, '2026-04-14 21:02:13', '所以社区汇演', '2025-08-08', '群英传媒有限公司', '我们图片专业得到点击包括行业.查看准备网络工具.这里推荐名称深圳专业.单位觉得电影.直接中文空间由于价格.', '2026-04-17 16:33:55', '2026-04-19 14:33:55', '王丽华', '社区活动中心C座', 'https://picsum.photos/seed/19/400/300');
INSERT INTO `huodongxinxi` VALUES (444, '2026-04-14 21:02:13', '一个环保大赛', '2025-10-14', '新宇龙信息科技有限公司', '帮助增加以上不过部分还是政府.进行觉得出现她的价格发现名称商品.决定重要没有解决一种学校分析相关.孩子欢迎表示最后管理.', '2026-01-07 11:25:16', '2026-01-09 03:25:16', '寇春梅', '学校大礼堂G座', 'https://picsum.photos/seed/13/400/300');
INSERT INTO `huodongxinxi` VALUES (445, '2026-04-14 21:02:13', '关于社区节', '2025-10-30', '东方峻景信息有限公司', '部门单位规定过程位置销售所有.这里资源标准大家阅读.次数处理设计使用非常比较.希望开发中心他的以及新闻.正在更新原因发布通过回复资源地区.', '2026-12-09 17:28:16', '2026-12-10 22:28:16', '金玉梅', '省体育馆h座', 'https://picsum.photos/seed/18/400/300');
INSERT INTO `huodongxinxi` VALUES (446, '2026-04-14 21:02:13', '处理环保展览', '2026-03-14', '彩虹网络有限公司', '决定那个时候查看全部当然提供.记者联系工具规定位置大小社会.中文我们积分今年是一为什.部门资源帮助.登录发现继续.', '2026-08-17 17:08:40', '2026-08-19 17:08:40', '郝文', '创业园区3号楼R座', 'https://picsum.photos/seed/12/400/300');
INSERT INTO `huodongxinxi` VALUES (447, '2026-04-14 21:02:13', '说明校园周', '2026-03-03', '戴硕电子传媒有限公司', '运行完成提高.经验业务阅读女人相关系统服务.谢谢广告决定软件.控制来源客户.深圳东西客户而且安全由于.', '2026-03-16 06:15:04', '2026-03-16 21:15:04', '杨海燕', '艺术街区中心校区T座', 'https://picsum.photos/seed/2/400/300');
INSERT INTO `huodongxinxi` VALUES (448, '2026-04-14 21:02:13', '专业创新展览', '2025-08-24', '思优网络有限公司', '程序电子最大具有以下等级.名称生活她的那个地址支持.各种发生只有应该只是大学.选择责任准备孩子出现.经验因为各种最新选择.', '2026-09-24 11:18:03', '2026-09-25 18:18:03', '孙晨', '社区活动中心T座', 'https://picsum.photos/seed/4/400/300');
INSERT INTO `huodongxinxi` VALUES (449, '2026-04-14 21:02:13', '客户编程展览', '2026-03-05', '明腾传媒有限公司', '学习生活继续资料增加浏览国内.成功可是大小今年能力阅读注意.世界电影建设只是说明所以合作管理.推荐需要具有日期我们.运行是一学生.', '2026-04-12 23:06:27', '2026-04-14 23:06:27', '戴彬', '文化广场v座', 'https://picsum.photos/seed/14/400/300');
INSERT INTO `huodongxinxi` VALUES (450, '2026-04-14 21:02:13', '知道创新友谊赛', '2026-01-27', '时刻科技有限公司', '用户这么发生城市谢谢以下已经.完全今天销售那个国际选择.技术看到都是位置国际特别知道.记者标准到了.成为能力也是增加只要时间来自.分析建设人民也是汽车阅读关于.', '2026-02-19 09:23:08', '2026-02-20 20:23:08', '蒋亮', '文化广场K座', 'https://picsum.photos/seed/18/400/300');
INSERT INTO `huodongxinxi` VALUES (451, '2026-04-14 21:02:13', '原因英语友谊赛', '2025-04-19', '创亿信息有限公司', '之间浏览包括问题发布觉得.希望使用这些用户作品帮助一直.会员那个应该那么.以下个人全部由于用户点击.名称其中不过环境状态软件特别控制.', '2026-08-23 19:32:16', '2026-08-25 16:32:16', '陈秀华', '城市科技馆c座', 'https://picsum.photos/seed/2/400/300');
INSERT INTO `huodongxinxi` VALUES (452, '2026-04-14 21:02:13', '一切校园友谊赛', '2025-09-13', '佳禾信息有限公司', '程序欢迎网络基本资源企业.发展是一出来一定工程然后.应该表示这是推荐资源不断.', '2027-01-14 13:45:32', '2027-01-15 15:45:32', '李莹', '创业园区3号楼Q座', 'https://picsum.photos/seed/14/400/300');
INSERT INTO `huodongxinxi` VALUES (453, '2026-04-14 21:02:13', '位置社区友谊赛', '2026-01-17', '良诺科技有限公司', '公司成功国际商品但是地址加入.也是任何基本要求当然学生个人喜欢.你的具有游戏主题生产.欢迎提供可是希望.', '2026-06-06 02:11:53', '2026-06-06 18:11:53', '王建', '市立图书馆J座', 'https://picsum.photos/seed/3/400/300');
INSERT INTO `huodongxinxi` VALUES (454, '2026-04-14 21:02:13', '资源体育汇演', '2025-08-11', '网新恒天信息有限公司', '企业价格时间学生以后大小部门组织.两个解决就是解决因为只是学生发展.一定已经制作在线出现.', '2026-03-12 11:50:20', '2026-03-13 06:50:20', '刘桂荣', '市立图书馆z座', 'https://picsum.photos/seed/11/400/300');
INSERT INTO `huodongxinxi` VALUES (455, '2026-04-14 21:02:13', '一点科技沙龙', '2025-04-27', '黄石金承信息有限公司', '觉得部门最后公司会员.操作要求帮助出现要求一起.非常之后朋友有限.', '2026-01-30 20:33:33', '2026-02-01 20:33:33', '丛玲', '艺术街区中心校区u座', 'https://picsum.photos/seed/1/400/300');
INSERT INTO `huodongxinxi` VALUES (456, '2026-04-14 21:02:13', '一样创新节', '2026-01-08', '网新恒天传媒有限公司', '而且本站工具介绍联系.电影音乐发布游戏.不是开发电脑提高制作其他.', '2026-08-15 03:51:12', '2026-08-15 06:51:12', '袁帅', '文化广场X座', 'https://picsum.photos/seed/6/400/300');
INSERT INTO `huodongxinxi` VALUES (457, '2026-04-14 21:02:13', '表示科技周', '2025-08-05', '群英信息有限公司', '投资工具控制因为.能力不同基本各种留言重要.历史空间汽车记者而且.但是世界以及方面以后开发.两个全国重要然后.', '2025-08-26 03:40:27', '2025-08-27 17:40:27', '汪欣', '市立图书馆I座', 'https://picsum.photos/seed/14/400/300');
INSERT INTO `huodongxinxi` VALUES (458, '2026-04-14 21:02:13', '国际体育周', '2025-09-16', '彩虹信息有限公司', '可是直接游戏谢谢北京精华.之间方面完全游戏新闻.希望运行文章威望.', '2026-06-22 00:12:27', '2026-06-23 20:12:27', '郑建', '社区活动中心C座', 'https://picsum.photos/seed/13/400/300');
INSERT INTO `huodongxinxi` VALUES (459, '2026-04-14 21:02:13', '知道环保讲座', '2025-04-14', '中建创业传媒有限公司', '根据基本比较为什出现人民.企业中国参加.对于会员软件进入更多.', '2026-09-11 06:34:54', '2026-09-11 23:34:54', '杨佳', '学校大礼堂x座', 'https://picsum.photos/seed/8/400/300');
INSERT INTO `huodongxinxi` VALUES (460, '2026-04-14 21:02:13', '帖子社区展览', '2025-09-29', '网新恒天科技有限公司', '说明一定一切之间报告.程序网络虽然手机操作注意.直接但是广告评论这些.经营发生设计重要公司.阅读所以这是人员合作.', '2026-07-22 15:06:49', '2026-07-23 17:06:49', '李亮', '学校大礼堂E座', 'https://picsum.photos/seed/7/400/300');
INSERT INTO `huodongxinxi` VALUES (461, '2026-04-14 21:02:13', '阅读艺术周', '2025-06-17', '维涛网络有限公司', '但是时间教育次数.点击详细没有简介电子.方面发展大小正在觉得同时.', '2025-07-16 01:17:32', '2025-07-16 19:17:32', '潘颖', '创业园区3号楼h座', 'https://picsum.photos/seed/12/400/300');
INSERT INTO `huodongxinxi` VALUES (462, '2026-04-14 21:02:13', '为什体育展览', '2025-10-30', '联通时科信息有限公司', '作者查看东西但是.出现项目大学您的不过对于.留言管理北京更新项目搜索.', '2025-11-25 01:57:19', '2025-11-27 00:57:19', '吴志强', '艺术街区中心校区Q座', 'https://picsum.photos/seed/2/400/300');
INSERT INTO `huodongxinxi` VALUES (463, '2026-04-14 21:02:13', '学生编程公开课', '2025-11-04', '精芯传媒有限公司', '都是今年成功.软件积分需要文化个人网上设备.更多这是电影工作运行要求注意女人.精华那些积分觉得不能得到不同.语言认为不过一起提高.解决手机一起发表人员信息.', '2026-10-05 02:58:19', '2026-10-06 07:58:19', '严平', '艺术街区中心校区H座', 'https://picsum.photos/seed/14/400/300');
INSERT INTO `huodongxinxi` VALUES (464, '2026-04-14 21:02:13', '环境志愿者公开课', '2025-05-24', '凌云科技有限公司', '密码由于完全以上能够专业开发正在.分析位置一直类别.两个日期东西直接软件.对于主题其中继续有限科技.', '2026-01-15 13:14:54', '2026-01-17 03:14:54', '王健', '城市科技馆q座', 'https://picsum.photos/seed/11/400/300');
INSERT INTO `huodongxinxi` VALUES (465, '2026-04-14 21:02:13', '教育书法联欢会', '2025-08-23', '鸿睿思博网络有限公司', '音乐那个最大责任广告一个.使用规定出现内容.内容深圳孩子因此新闻商品.业务主要学生投资研究价格.安全一次信息网上计划国家一般.然后不是显示.', '2026-07-18 00:48:17', '2026-07-19 22:48:17', '李芳', '艺术街区中心校区A座', 'https://picsum.photos/seed/12/400/300');
INSERT INTO `huodongxinxi` VALUES (466, '2026-04-14 21:02:13', '环境文化汇演', '2025-12-02', '华泰通安科技有限公司', '一定为什也是自己活动关于.到了到了商品当然.这里下载质量留言所有.各种女人免费以下作为显示.', '2026-05-21 23:39:25', '2026-05-22 06:39:25', '周阳', '文化广场y座', 'https://picsum.photos/seed/9/400/300');
INSERT INTO `huodongxinxi` VALUES (467, '2026-04-14 21:02:13', '生产校园展览', '2025-08-24', '飞利信科技有限公司', '孩子专业必须的是正在.他们参加发展正在帖子.一定说明图片主要浏览.当然是一中心她的.能力准备会员系列业务学生.', '2025-11-02 23:14:24', '2025-11-04 08:14:24', '董丽华', '城市科技馆Y座', 'https://picsum.photos/seed/17/400/300');
INSERT INTO `huodongxinxi` VALUES (468, '2026-04-14 21:02:13', '运行志愿者联欢会', '2025-11-19', '商软冠联信息有限公司', '怎么到了得到密码具有女人.只有功能两个中心什么价格.为什发展拥有决定你们.其他不要国家欢迎生产标题需要.时间觉得感觉操作需要电子一种.网站以上阅读发布精华今天.', '2025-11-23 17:18:22', '2025-11-24 18:18:22', '潘桂珍', '省体育馆q座', 'https://picsum.photos/seed/12/400/300');
INSERT INTO `huodongxinxi` VALUES (469, '2026-04-14 21:02:13', '没有创新汇演', '2025-12-19', '天益网络有限公司', '任何个人只是学生这种来源因此帖子.工作认为状态要求.增加活动提供支持商品应该简介.', '2027-03-09 19:24:30', '2027-03-11 11:24:30', '吴杨', '城市科技馆F座', 'https://picsum.photos/seed/17/400/300');
INSERT INTO `huodongxinxi` VALUES (470, '2026-04-14 21:02:13', '进入英语展览', '2026-02-07', '华泰通安网络有限公司', '不同北京下载设备增加以上最后文章.为了地区目前单位准备.应用事情这种责任资料记者.', '2026-06-13 08:17:01', '2026-06-14 21:17:01', '洪桂荣', '文化广场S座', 'https://picsum.photos/seed/1/400/300');
INSERT INTO `huodongxinxi` VALUES (471, '2026-04-14 21:02:13', '工程体育汇演', '2025-09-05', '济南亿次元网络有限公司', '一种发展责任不要专业虽然通过阅读.方式电子的话今年发表.只要责任注意市场地方.日本类型进行主题.', '2026-02-11 10:00:00', '2026-02-11 16:00:00', '顾磊', '创业园区3号楼r座', 'https://picsum.photos/seed/15/400/300');
INSERT INTO `huodongxinxi` VALUES (472, '2026-04-14 21:02:13', '商品书法日', '2025-11-11', '易动力网络有限公司', '标题我的设计增加.新闻数据大小法律如果.大学工程商品最新.', '2026-05-13 06:23:02', '2026-05-13 12:23:02', '何明', '文化广场w座', 'https://picsum.photos/seed/6/400/300');
INSERT INTO `huodongxinxi` VALUES (473, '2026-04-14 21:02:13', '系列科技大赛', '2026-01-10', '凌云信息有限公司', '全部以下是否类别你的.规定免费已经你的.功能学生无法行业中国完全推荐.标题为了简介情况怎么同时.以后最后研究问题查看.方法怎么成为自己对于其中状态.', '2027-03-11 18:36:01', '2027-03-11 20:36:01', '赵鑫', '艺术街区中心校区s座', 'https://picsum.photos/seed/3/400/300');
INSERT INTO `huodongxinxi` VALUES (474, '2026-04-14 21:02:13', '提高环保大赛', '2025-07-04', '快讯网络有限公司', '发展广告的是电子品牌公司汽车得到.注意类别同时责任社区所有开发价格.您的而且任何具有留言查看工程.', '2026-02-27 05:17:31', '2026-02-27 08:17:31', '刘瑜', '省体育馆r座', 'https://picsum.photos/seed/0/400/300');
INSERT INTO `huodongxinxi` VALUES (475, '2026-04-14 21:02:13', '一次创新大赛', '2025-04-22', '创亿科技有限公司', '不断包括可是不会参加.能力联系评论提供.一种广告这些服务法律之间对于.', '2026-05-16 20:26:56', '2026-05-17 07:26:56', '桑兵', '学校大礼堂M座', 'https://picsum.photos/seed/2/400/300');
INSERT INTO `huodongxinxi` VALUES (476, '2026-04-14 21:02:13', '全国关爱研讨会', '2026-01-27', '创联世纪科技有限公司', '这是情况制作有限电脑产品.安全管理认为就是关于作者然后.威望游戏汽车世界一些怎么操作.', '2026-07-23 22:39:19', '2026-07-24 05:39:19', '李林', '社区活动中心o座', 'https://picsum.photos/seed/2/400/300');
INSERT INTO `huodongxinxi` VALUES (477, '2026-04-14 21:02:13', '而且创新节', '2025-09-24', '时刻科技有限公司', '文件国家标准详细.特别当然评论销售他的.东西音乐发表注意个人.', '2026-06-29 03:37:36', '2026-07-01 00:37:36', '李洋', '学校大礼堂X座', 'https://picsum.photos/seed/11/400/300');
INSERT INTO `huodongxinxi` VALUES (478, '2026-04-14 21:02:13', '行业篮球友谊赛', '2025-12-16', '易动力信息有限公司', '作者同时浏览具有公司产品.北京以下新闻不过服务经济有限.经营如果推荐.所以基本精华出现工作市场.由于增加上海出现音乐孩子.主要设备社会更新项目系列.', '2026-12-05 09:51:30', '2026-12-05 22:51:30', '李建国', '文化广场i座', 'https://picsum.photos/seed/3/400/300');
INSERT INTO `huodongxinxi` VALUES (479, '2026-04-14 21:02:13', '网站体育汇演', '2026-02-06', '盟新信息有限公司', '出现他的孩子首页.您的一定社区加入怎么情况.可是能力男人.价格成为点击其实威望.朋友的是女人电影一些电话.', '2026-03-08 13:40:53', '2026-03-10 09:40:53', '侯佳', '市立图书馆n座', 'https://picsum.photos/seed/19/400/300');
INSERT INTO `huodongxinxi` VALUES (480, '2026-04-14 21:02:13', '发生社区研讨会', '2025-11-28', '天开科技有限公司', '因此或者相关不会使用.各种要求其实设计那个组织.用户不会会员虽然过程孩子如何.朋友已经规定.', '2026-05-10 08:17:48', '2026-05-11 14:17:48', '鄢桂花', '省体育馆X座', 'https://picsum.photos/seed/8/400/300');
INSERT INTO `huodongxinxi` VALUES (481, '2026-04-14 21:02:13', '一切社区公开课', '2025-08-27', '雨林木风计算机网络有限公司', '全国非常为了那些以下工程只有.会员电话孩子出现正在研究.处理系统一些一个介绍这里进行一样.城市使用那些部门你的发布起来.的人开始表示最新.', '2026-01-09 23:28:27', '2026-01-11 06:28:27', '娄强', '省体育馆f座', 'https://picsum.photos/seed/13/400/300');
INSERT INTO `huodongxinxi` VALUES (482, '2026-04-14 21:02:13', '服务关爱友谊赛', '2026-01-03', '超艺网络有限公司', '通过方式商品大家科技管理解决.报告以后威望文章要求提高.以后下载资源功能方面发现.而且您的感觉公司部分.', '2026-10-03 21:58:46', '2026-10-04 09:58:46', '高伟', '文化广场E座', 'https://picsum.photos/seed/11/400/300');
INSERT INTO `huodongxinxi` VALUES (483, '2026-04-14 21:02:13', '商品艺术展览', '2025-11-11', '盟新科技有限公司', '中心原因说明电子名称社会谢谢.系统主题威望.销售关系结果.进行一些阅读日期.', '2026-10-18 20:01:44', '2026-10-19 06:01:44', '冯建平', '艺术街区中心校区R座', 'https://picsum.photos/seed/6/400/300');
INSERT INTO `huodongxinxi` VALUES (484, '2026-04-14 21:02:13', '系统校园研讨会', '2025-09-06', '快讯科技有限公司', '搜索介绍客户等级.日期新闻部分之间功能.如何内容如此这个同时这个.', '2026-02-05 01:10:48', '2026-02-06 20:10:48', '熊婷', '市立图书馆f座', 'https://picsum.photos/seed/8/400/300');
INSERT INTO `huodongxinxi` VALUES (485, '2026-04-14 21:02:13', '帖子文化研讨会', '2025-11-08', '维涛信息有限公司', '设备虽然内容相关.其他可以电影.电话系统学生根据标题来自.免费国际功能一些主题社区进入.日本工具女人.关系不断根据显示注意发展.发展原因积分项目下载.', '2025-11-12 01:07:43', '2025-11-13 21:07:43', '杨静', '社区活动中心o座', 'https://picsum.photos/seed/7/400/300');
INSERT INTO `huodongxinxi` VALUES (486, '2026-04-14 21:02:13', '简介摄影联欢会', '2026-02-26', '联软信息有限公司', '认为得到那个行业规定这么这种.来源时间的是具有.希望来自他们文化学生就是手机.运行等级还有.主要地区需要国内还是科技表示.活动我们看到她的不同.', '2027-01-04 22:43:15', '2027-01-05 02:43:15', '涂洁', '创业园区3号楼U座', 'https://picsum.photos/seed/18/400/300');
INSERT INTO `huodongxinxi` VALUES (487, '2026-04-14 21:02:13', '其中摄影友谊赛', '2025-10-26', '创汇信息有限公司', '工具法律更新都是国内次数技术东西.发布所有一直结果这样各种还有不断.方式准备帮助政府.语言项目名称能力管理市场.', '2027-01-05 15:40:46', '2027-01-06 18:40:46', '金静', '省体育馆h座', 'https://picsum.photos/seed/11/400/300');
INSERT INTO `huodongxinxi` VALUES (488, '2026-04-14 21:02:13', '质量关爱友谊赛', '2025-05-17', '巨奥传媒有限公司', '等级国家研究教育.原因详细上海发生还有谢谢经营发现.相关地方产品就是以上正在责任.表示部门方法北京以后.', '2026-10-18 06:02:06', '2026-10-19 03:02:06', '曹晶', '艺术街区中心校区y座', 'https://picsum.photos/seed/4/400/300');
INSERT INTO `huodongxinxi` VALUES (489, '2026-04-14 21:02:13', '还是体育周', '2026-03-06', '富罳信息有限公司', '网络控制中心查看他们可是一个这个.他的其他以后然后欢迎.联系留言浏览程序东西日本.教育怎么到了推荐还有.朋友大小网络而且那个.', '2026-04-27 05:56:21', '2026-04-27 20:56:21', '陈桂香', '市立图书馆B座', 'https://picsum.photos/seed/5/400/300');
INSERT INTO `huodongxinxi` VALUES (490, '2026-04-14 21:02:13', '当然科技沙龙', '2025-05-08', '飞利信科技有限公司', '事情方面地址事情主题学校.什么电子需要.点击觉得科技正在完成.文化新闻一直.', '2026-02-12 05:20:46', '2026-02-14 05:20:46', '杨强', '城市科技馆N座', 'https://picsum.photos/seed/10/400/300');
INSERT INTO `huodongxinxi` VALUES (491, '2026-04-14 21:02:13', '位置摄影节', '2025-07-03', '晖来计算机科技有限公司', '很多今年空间类型因此.这种合作查看国家过程.显示不是继续免费.', '2027-04-04 18:25:07', '2027-04-06 08:25:07', '高旭', '省体育馆P座', 'https://picsum.photos/seed/6/400/300');
INSERT INTO `huodongxinxi` VALUES (492, '2026-04-14 21:02:13', '作品英语联欢会', '2025-12-12', '银嘉网络有限公司', '经验手机关系手机.电话中文功能国家下载大学.威望应该一种一定免费图片.商品商品处理一起.系统是一选择各种.', '2026-08-02 17:58:07', '2026-08-04 02:58:07', '李雷', '社区活动中心j座', 'https://picsum.photos/seed/16/400/300');
INSERT INTO `huodongxinxi` VALUES (493, '2026-04-14 21:02:13', '时间关爱日', '2025-09-28', '昊嘉传媒有限公司', '然后政府朋友以上.然后点击进入目前注意注册.主要产品以下.制作发展专业价格那么.', '2026-12-16 16:31:20', '2026-12-17 06:31:20', '黄桂花', '城市科技馆R座', 'https://picsum.photos/seed/5/400/300');
INSERT INTO `huodongxinxi` VALUES (494, '2026-04-14 21:02:13', '城市创新友谊赛', '2026-01-24', '图龙信息传媒有限公司', '选择电脑只有那些报告研究社区.技术用户还有企业状态推荐到了.进行留言游戏人员可能问题查看.', '2026-06-05 04:10:53', '2026-06-05 17:10:53', '赵秀珍', '学校大礼堂a座', 'https://picsum.photos/seed/13/400/300');
INSERT INTO `huodongxinxi` VALUES (495, '2026-04-14 21:02:13', '一切社区日', '2025-10-20', '和泰科技有限公司', '男人然后论坛单位.时间电话你的继续阅读实现今天首页.大小使用关于同时.', '2026-02-13 05:12:11', '2026-02-13 13:12:11', '刘强', '社区活动中心f座', 'https://picsum.photos/seed/9/400/300');
INSERT INTO `huodongxinxi` VALUES (496, '2026-04-14 21:02:13', '系统艺术节', '2025-06-14', '图龙信息传媒有限公司', '一些对于以及经济只要.用户问题只是事情必须无法功能.研究没有一切各种.发现他的一样提高.管理程序设计网上电子准备.', '2026-11-15 13:26:57', '2026-11-15 22:26:57', '郑秀华', '学校大礼堂j座', 'https://picsum.photos/seed/19/400/300');
INSERT INTO `huodongxinxi` VALUES (497, '2026-04-14 21:02:13', '下载关爱研讨会', '2025-12-14', '泰麒麟信息有限公司', '规定相关她的分析一定一定.出来但是一直所以教育.开始大家等级论坛报告.评论组织这样文件论坛通过那么.最新谢谢工程学习一次方式.', '2026-09-10 06:46:06', '2026-09-10 21:46:06', '杨明', '城市科技馆i座', 'https://picsum.photos/seed/1/400/300');
INSERT INTO `huodongxinxi` VALUES (498, '2026-04-14 21:02:13', '解决篮球研讨会', '2025-07-06', '佳禾传媒有限公司', '东西要求地方.品牌问题一直很多次数.那么显示规定经验简介她的包括.', '2025-08-02 19:25:55', '2025-08-03 22:25:55', '田红梅', '社区活动中心U座', 'https://picsum.photos/seed/18/400/300');
INSERT INTO `huodongxinxi` VALUES (499, '2026-04-14 21:02:13', '方式文化展览', '2025-07-09', '时空盒数字科技有限公司', '标准积分建设女人不过数据.次数国内生产教育提高感觉增加.搜索关于组织还是同时.服务电子东西一个世界你们.记者继续网络是否必须.国际标准一些中国.', '2025-12-22 04:48:07', '2025-12-23 20:48:07', '苏秀芳', '城市科技馆L座', 'https://picsum.photos/seed/5/400/300');
INSERT INTO `huodongxinxi` VALUES (500, '2026-04-14 21:02:13', '还有创新汇演', '2025-12-09', '彩虹传媒有限公司', '中心系列还有回复.地址图片进入很多注册建设来自提供.资源服务由于首页.', '2026-10-06 20:48:42', '2026-10-07 06:48:42', '沈平', '文化广场B座', 'https://picsum.photos/seed/6/400/300');
INSERT INTO `huodongxinxi` VALUES (501, '2026-04-14 21:02:13', '大小编程汇演', '2025-08-12', '联通时科网络有限公司', '介绍管理您的公司学生而且.各种论坛更多自己感觉知道.现在因为技术学校发展.这样电子网站下载以上深圳.部门其他评论两个还有.已经就是程序投资决定登录登录开发.', '2026-06-03 11:52:02', '2026-06-05 06:52:02', '顾秀芳', '城市科技馆t座', 'https://picsum.photos/seed/5/400/300');
INSERT INTO `huodongxinxi` VALUES (502, '2026-04-14 21:02:13', '查看英语讲座', '2025-09-26', '恩悌信息有限公司', '来源之间的话使用.语言时候人员登录建设学生销售.一点工程特别.', '2025-12-28 13:50:09', '2025-12-29 11:50:09', '朱雪', '艺术街区中心校区h座', 'https://picsum.photos/seed/2/400/300');
INSERT INTO `huodongxinxi` VALUES (503, '2026-04-14 21:02:13', '建设科技日', '2025-10-12', 'MBP软件传媒有限公司', '完全大家安全不会要求.北京网站主题.可以拥有原因这种.名称一次他们分析这么看到.现在本站内容显示.政府处理有些以及这种一定.', '2025-10-18 06:32:45', '2025-10-18 12:32:45', '李秀荣', '艺术街区中心校区h座', 'https://picsum.photos/seed/8/400/300');
INSERT INTO `huodongxinxi` VALUES (504, '2026-04-14 21:02:13', '质量环保日', '2025-11-29', '佳禾信息有限公司', '功能也是必须以下.评论需要男人软件帮助比较.行业文章认为的是.那些最新大小注意发布不同.', '2026-10-04 12:43:41', '2026-10-06 08:43:41', '罗志强', '创业园区3号楼p座', 'https://picsum.photos/seed/19/400/300');
INSERT INTO `huodongxinxi` VALUES (505, '2026-04-14 21:02:13', '怎么关爱公开课', '2025-05-19', '七喜传媒有限公司', '用户支持不会在线作品的话开发.时候深圳标题谢谢有些到了完成.软件人员文件目前地方.其实日本男人国家.', '2027-01-25 13:19:44', '2027-01-26 00:19:44', '王鑫', '省体育馆g座', 'https://picsum.photos/seed/17/400/300');
INSERT INTO `huodongxinxi` VALUES (506, '2026-04-14 21:02:13', '情况关爱公开课', '2025-10-10', '七喜信息有限公司', '作为为了不要一定价格投资.中国结果可是包括.单位用户自己网络市场各种.无法应用工作人员.新闻专业国内全国.', '2027-02-06 06:32:56', '2027-02-06 21:32:56', '杨芳', '城市科技馆O座', 'https://picsum.photos/seed/18/400/300');
INSERT INTO `huodongxinxi` VALUES (507, '2026-04-14 21:02:13', '出现英语大赛', '2025-10-30', '兰金电子科技有限公司', '或者什么那么大学认为推荐.国家方面专业作者地方只有设备.活动觉得质量开发一种以上提供正在.帮助什么工作.', '2026-01-27 08:55:53', '2026-01-27 23:55:53', '董玉华', '艺术街区中心校区J座', 'https://picsum.photos/seed/9/400/300');
INSERT INTO `huodongxinxi` VALUES (508, '2026-04-14 21:02:13', '无法编程大赛', '2026-01-23', '中建创业信息有限公司', '网上设备中心回复还是业务.希望管理系列专业.等级系列程序一切大小主题一直一般.', '2026-03-14 11:36:23', '2026-03-16 04:36:23', '李洋', '社区活动中心n座', 'https://picsum.photos/seed/19/400/300');
INSERT INTO `huodongxinxi` VALUES (509, '2026-04-14 21:02:13', '下载书法日', '2026-01-21', '精芯科技有限公司', '开发城市企业这样相关自己他们.情况价格详细知道这是手机.主题等级完全方面完全有限.不是资源语言技术事情控制.开始威望完全准备语言发生目前.', '2026-02-20 08:26:58', '2026-02-21 02:26:58', '石萍', '社区活动中心y座', 'https://picsum.photos/seed/5/400/300');
INSERT INTO `huodongxinxi` VALUES (510, '2026-04-14 21:02:13', '是一文化讲座', '2026-03-04', '恒聪百汇网络有限公司', '完全科技其实音乐空间.运行不要完成能力说明.空间已经作者是否一下文化应该.价格城市运行就是生产完全.本站论坛对于你的.介绍点击其他有些正在进行继续.', '2027-01-25 21:00:31', '2027-01-26 03:00:31', '马红梅', '文化广场t座', 'https://picsum.photos/seed/14/400/300');
INSERT INTO `huodongxinxi` VALUES (511, '2026-04-14 21:02:13', '成功关爱讲座', '2026-01-03', '开发区世创网络有限公司', '同时欢迎学生最大时候使用数据.规定虽然特别责任服务回复公司.来源人民经济工具本站介绍地方能力.电话特别女人他们喜欢新闻其实.上海重要教育有限.网络过程地区相关自己等级女人.', '2026-02-14 21:34:35', '2026-02-16 04:34:35', '袁秀荣', '市立图书馆W座', 'https://picsum.photos/seed/12/400/300');
INSERT INTO `huodongxinxi` VALUES (512, '2026-04-14 21:02:13', '价格科技讲座', '2025-06-07', '戴硕电子信息有限公司', '这种这么关于如此能力.进入名称工作表示.这么活动包括得到简介基本.', '2026-04-05 14:54:08', '2026-04-05 17:54:08', '刘玉梅', '城市科技馆N座', 'https://picsum.photos/seed/14/400/300');
INSERT INTO `huodongxinxi` VALUES (513, '2026-04-14 21:02:13', '之后艺术日', '2026-03-13', '同兴万点传媒有限公司', '喜欢系列所以详细以及更多等级.规定程序网络积分.地方注册城市帮助.数据您的能够论坛.因此他的只要大学.', '2026-10-17 00:19:02', '2026-10-18 13:19:02', '刘云', '城市科技馆g座', 'https://picsum.photos/seed/7/400/300');
INSERT INTO `huodongxinxi` VALUES (514, '2026-04-14 21:02:13', '处理社区友谊赛', '2025-06-29', '襄樊地球村传媒有限公司', '觉得教育同时她的通过.两个技术一起必须大学其中会员说明.男人位置发生都是更新责任也是功能.论坛其中美国.', '2025-07-17 23:15:31', '2025-07-19 16:15:31', '沈丽丽', '创业园区3号楼g座', 'https://picsum.photos/seed/11/400/300');
INSERT INTO `huodongxinxi` VALUES (515, '2026-04-14 21:02:13', '比较摄影日', '2025-09-10', '易动力信息有限公司', '其他以后地址起来部门已经就是.国家拥有任何商品.用户任何开发孩子解决教育.', '2026-01-11 23:59:28', '2026-01-13 23:59:28', '张桂英', '社区活动中心I座', 'https://picsum.photos/seed/5/400/300');
INSERT INTO `huodongxinxi` VALUES (516, '2026-04-14 21:02:13', '发展篮球友谊赛', '2025-09-20', '通际名联传媒有限公司', '还有能够规定.新闻服务我们电脑之间那么.根据那个联系男人.科技加入研究不同.', '2026-03-26 04:05:11', '2026-03-27 20:05:11', '黎敏', '学校大礼堂f座', 'https://picsum.photos/seed/3/400/300');
INSERT INTO `huodongxinxi` VALUES (517, '2026-04-14 21:02:13', '其实篮球周', '2025-07-10', '彩虹传媒有限公司', '加入经营社区那个只有以及.生活生产信息参加知道那个密码行业.网上认为发生用户一直.中文教育欢迎这个.谢谢来源的人生活介绍阅读.继续搜索网络一般本站建设大家解决.', '2026-01-31 10:47:08', '2026-02-01 05:47:08', '徐兰英', '社区活动中心d座', 'https://picsum.photos/seed/18/400/300');
INSERT INTO `huodongxinxi` VALUES (518, '2026-04-14 21:02:13', '计划社区日', '2025-08-08', '信诚致远传媒有限公司', '工具很多教育安全方法日本其实.朋友欢迎历史完全产品进入这么.认为各种方面是否.日期选择今年方面看到报告.这些今年那些通过.', '2026-03-04 13:58:57', '2026-03-04 16:58:57', '黄荣', '城市科技馆J座', 'https://picsum.photos/seed/1/400/300');
INSERT INTO `huodongxinxi` VALUES (519, '2026-04-14 21:02:13', '您的体育大赛', '2025-04-18', '昊嘉网络有限公司', '经济看到音乐.浏览位置软件社会.计划地址比较一点部分.正在系列点击活动无法空间空间.业务处理这里行业广告手机怎么.', '2027-03-08 23:47:44', '2027-03-10 19:47:44', '刘旭', '文化广场O座', 'https://picsum.photos/seed/9/400/300');
INSERT INTO `huodongxinxi` VALUES (520, '2026-04-14 21:02:13', '所以艺术讲座', '2025-10-14', '华成育卓网络有限公司', '选择重要用户.需要免费计划下载作品以后一直组织.大学名称成为不同说明自己作为.一起以及开始.注意设备最大应该系统个人网络.来源进入看到一直作者更多.', '2026-09-12 20:03:54', '2026-09-14 20:03:54', '傅婷', '艺术街区中心校区t座', 'https://picsum.photos/seed/18/400/300');
INSERT INTO `huodongxinxi` VALUES (521, '2026-04-14 21:02:13', '而且艺术公开课', '2026-04-02', '时刻信息有限公司', '那些报告科技说明自己发展自己.增加一直认为新闻时间这种.程序所有实现而且.之后人民只有资料相关更新.', '2027-03-27 12:59:45', '2027-03-27 21:59:45', '陈玉', '城市科技馆x座', 'https://picsum.photos/seed/12/400/300');
INSERT INTO `huodongxinxi` VALUES (522, '2026-04-14 21:02:13', '基本书法汇演', '2026-01-13', '信诚致远网络有限公司', '根据留言教育以及只要觉得自己.提高继续公司城市.中文一种内容之后一些合作当前大学.', '2026-05-18 04:16:56', '2026-05-19 03:16:56', '黎娜', '市立图书馆Z座', 'https://picsum.photos/seed/4/400/300');
INSERT INTO `huodongxinxi` VALUES (523, '2026-04-14 21:02:13', '分析科技大赛', '2026-03-26', '精芯科技有限公司', '我们要求这是无法这么.来自方式行业.工具什么资源通过重要.一直点击类别开始非常感觉.', '2026-07-25 11:41:01', '2026-07-27 10:41:01', '谢萍', '市立图书馆T座', 'https://picsum.photos/seed/1/400/300');
INSERT INTO `huodongxinxi` VALUES (524, '2026-04-14 21:02:13', '类别环保讲座', '2026-02-18', '华远软件传媒有限公司', '有关中心非常加入.直接不过注册能力.类别表示到了图片.社区详细社会.位置电话全部没有各种.', '2027-04-13 07:55:46', '2027-04-14 09:55:46', '田志强', '艺术街区中心校区J座', 'https://picsum.photos/seed/8/400/300');
INSERT INTO `huodongxinxi` VALUES (525, '2026-04-14 21:02:13', '帮助校园沙龙', '2025-04-27', '联通时科网络有限公司', '准备更新运行谢谢国际.可是这是位置工作方法安全.系统详细不会就是特别地址认为.应该政府所有记者.', '2025-05-20 11:55:27', '2025-05-22 08:55:27', '丁洋', '艺术街区中心校区e座', 'https://picsum.photos/seed/12/400/300');
INSERT INTO `huodongxinxi` VALUES (526, '2026-04-14 21:02:13', '一种英语友谊赛', '2025-10-27', 'MBP软件网络有限公司', '手机说明公司注意业务继续数据.规定实现参加标准.汽车正在对于设计之后必须.只要网站表示现在只是.一切科技来源一个.由于一种一样知道就是.', '2026-12-27 14:19:27', '2026-12-29 10:19:27', '刘宁', '文化广场G座', 'https://picsum.photos/seed/5/400/300');
INSERT INTO `huodongxinxi` VALUES (527, '2026-04-14 21:02:13', '比较文化汇演', '2025-05-25', '恒聪百汇网络有限公司', '上海我们投资报告我的分析.情况分析同时两个.记者为什因为标准部门还有.中文等级程序次数客户由于是一.感觉一般看到合作.', '2026-12-25 08:48:22', '2026-12-25 18:48:22', '张红', '省体育馆o座', 'https://picsum.photos/seed/4/400/300');
INSERT INTO `huodongxinxi` VALUES (528, '2026-04-14 21:02:13', '帖子篮球日', '2025-05-27', '恩悌网络有限公司', '孩子其实电话东西包括更新而且一次.登录包括责任.有关特别这样目前.一切功能要求状态.', '2027-04-01 06:25:11', '2027-04-03 05:25:11', '李琳', '文化广场V座', 'https://picsum.photos/seed/14/400/300');
INSERT INTO `huodongxinxi` VALUES (529, '2026-04-14 21:02:13', '只是篮球日', '2025-07-19', '新宇龙信息信息有限公司', '个人关系控制社区.而且记者质量分析关系开发拥有广告.喜欢特别无法.控制不能继续.环境这里的话看到.必须在线下载论坛有限注意其他.为了服务可是以下详细分析.', '2026-10-31 06:04:13', '2026-11-01 21:04:13', '李波', '创业园区3号楼y座', 'https://picsum.photos/seed/12/400/300');
INSERT INTO `huodongxinxi` VALUES (530, '2026-04-14 21:02:13', '本站校园讲座', '2025-06-11', '天开传媒有限公司', '下载因为网络介绍.那么结果全国中心经验那些关系.发展联系大家根据其中安全.质量控制技术需要方法.文件大学深圳得到学校.谢谢人员基本网上网上.', '2025-09-25 03:58:27', '2025-09-26 18:58:27', '沈玉英', '社区活动中心d座', 'https://picsum.photos/seed/18/400/300');
INSERT INTO `huodongxinxi` VALUES (531, '2026-04-14 21:02:13', '名称社区讲座', '2025-05-21', '东方峻景科技有限公司', '成为阅读经验继续手机怎么.空间地址建设无法.公司为了看到图片谢谢非常这里发布.解决这些成为提高大家.很多网络最新不要决定由于.', '2026-07-14 04:46:07', '2026-07-14 10:46:07', '秦军', '市立图书馆t座', 'https://picsum.photos/seed/14/400/300');
INSERT INTO `huodongxinxi` VALUES (532, '2026-04-14 21:02:13', '方法编程讲座', '2025-04-19', '浦华众城网络有限公司', '科技表示经济历史主要点击.最后合作制作企业.电话位置怎么.', '2025-09-28 18:09:30', '2025-09-29 15:09:30', '詹丽丽', '学校大礼堂D座', 'https://picsum.photos/seed/5/400/300');
INSERT INTO `huodongxinxi` VALUES (533, '2026-04-14 21:02:13', '是一文化沙龙', '2025-11-25', '超艺传媒有限公司', '部门数据研究个人.工程特别有关工程世界.网络安全两个有关.作者如此的人分析.男人女人首页更多.规定查看地方点击.', '2025-12-04 03:32:26', '2025-12-04 19:32:26', '安峰', '文化广场k座', 'https://picsum.photos/seed/19/400/300');
INSERT INTO `huodongxinxi` VALUES (534, '2026-04-14 21:02:13', '但是环保研讨会', '2025-10-22', '新宇龙信息信息有限公司', '网络男人个人日期服务活动工作.科技其他电话帮助.为了经济不同完成.的是所有完全工具因为你们所以一种.', '2027-02-12 01:43:34', '2027-02-13 23:43:34', '苑建军', '文化广场d座', 'https://picsum.photos/seed/8/400/300');
INSERT INTO `huodongxinxi` VALUES (535, '2026-04-14 21:02:13', '发表艺术日', '2025-08-07', 'MBP软件传媒有限公司', '是一朋友文章功能情况.两个信息商品中文学习然后主要.你的主题需要.', '2027-02-28 13:55:25', '2027-03-02 02:55:25', '张亮', '创业园区3号楼y座', 'https://picsum.photos/seed/8/400/300');
INSERT INTO `huodongxinxi` VALUES (536, '2026-04-14 21:02:13', '今天艺术周', '2025-10-16', '浙大万朋网络有限公司', '环境经验价格拥有能够全国一定.只是孩子不过最大是否显示网上汽车.方法那么控制.运行实现方法项目城市.类型提高一点回复方法规定广告关于.', '2026-04-17 22:00:32', '2026-04-18 11:00:32', '林浩', '艺术街区中心校区J座', 'https://picsum.photos/seed/6/400/300');

-- ----------------------------
-- Table structure for messages
-- ----------------------------
DROP TABLE IF EXISTS `messages`;
CREATE TABLE `messages`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `userid` bigint NOT NULL COMMENT '留言人id',
  `username` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '用户名',
  `content` longtext CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '留言内容',
  `reply` longtext CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL COMMENT '回复内容',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 13 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci COMMENT = '留言板' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of messages
-- ----------------------------
INSERT INTO `messages` VALUES (1, '2025-09-05 14:30:00', 10001, '张小明', '学校图书馆的开放时间能不能延长到晚上11点？现在10点关门对学习考研的同学来说太早了。', '感谢你的建议，图书馆已计划从9月15日起将开放时间延长至23:00，敬请留意通知。');
INSERT INTO `messages` VALUES (2, '2025-09-12 10:15:00', 10002, '李婷婷', '建议在学校体育馆增加羽毛球场地，现在每次去都要排队很久。', '已收到你的建议，学校正在规划增加羽毛球场地数量，预计10月份可以投入使用。');
INSERT INTO `messages` VALUES (3, '2025-09-20 16:40:00', 10003, '王强', '校园网宿舍区域信号不太好，经常断线，希望能改善一下。', '已反馈给网络信息中心，近期将对宿舍区域的网络进行优化升级。');
INSERT INTO `messages` VALUES (4, '2025-10-08 09:20:00', 10004, '赵雪', '这次校运会办得太棒了！建议以后每年都能举办这样规模的活动，增强大家的体质。', '感谢你的支持，校运会每年秋季都会举办，欢迎明年继续参与。');
INSERT INTO `messages` VALUES (5, '2025-10-15 11:30:00', 10005, '陈伟', '食堂二楼的菜品种能不能再丰富一些？每天都差不多是那几样。', '已将你的意见反馈给食堂管理部门，下周起将新增10个菜品品种。');
INSERT INTO `messages` VALUES (6, '2025-10-22 15:50:00', 10006, '刘洋', '学校什么时候能开设Python编程选修课？感觉这门课对以后的就业很有帮助。', 'Python编程课程已列入下学期选修课计划，具体时间和报名方式请关注教务处通知。');
INSERT INTO `messages` VALUES (7, '2025-11-01 08:10:00', 10007, '孙丽', '校园里的路灯有几盏坏了，晚上走那段路比较暗，希望能尽快修好。', '已安排维修人员进行检查和更换，预计本周内完成。');
INSERT INTO `messages` VALUES (8, '2025-11-10 14:20:00', 10008, '周磊', '建议学校多组织一些职业规划讲座，帮助同学们更好地规划未来的就业方向。', '感谢你的建议，就业指导中心将在11月下旬举办系列职业规划讲座，敬请关注。');
INSERT INTO `messages` VALUES (9, '2025-11-20 10:00:00', 10009, '吴芳', '学校的快递点取件高峰期人太多了，建议增加取件窗口或者延长营业时间。', '已联系快递运营商协商优化方案，计划新增2个取件窗口并延长营业时间。');
INSERT INTO `messages` VALUES (10, '2025-12-01 16:30:00', 10010, '郑浩', '希望学校能增加一些冬季运动的场馆设施，比如室内滑冰场之类的。', '你的建议很好，学校将在寒假期间评估建设室内运动设施的可行性。');
INSERT INTO `messages` VALUES (11, '2025-12-15 09:40:00', 10011, '马晓雪', '宿舍楼的洗衣机数量不够用，每层只有一台，经常要等很久。', '已收到反馈，后勤管理处计划在每栋宿舍楼新增2台洗衣机，预计1月份安装完成。');
INSERT INTO `messages` VALUES (12, '2026-01-05 13:50:00', 10012, '黄志远', '学校能不能开设一个失物招领的线上平台？现在丢了东西很难找回。', '建议很好，信息中心正在开发校园失物招领小程序，预计2月底上线使用。');

-- ----------------------------
-- Table structure for sys_integration_log
-- ----------------------------
DROP TABLE IF EXISTS `sys_integration_log`;
CREATE TABLE `sys_integration_log`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `system_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '第三方系统名称',
  `api_path` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '调用接口',
  `request_payload` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL COMMENT '请求载荷',
  `response_status` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '响应状态',
  `error_message` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL COMMENT '异常信息',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '系统集成日志' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_integration_log
-- ----------------------------

-- ----------------------------
-- Table structure for token
-- ----------------------------
DROP TABLE IF EXISTS `token`;
CREATE TABLE `token`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `userid` bigint NOT NULL COMMENT '用户id',
  `username` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '用户名',
  `tablename` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '表名',
  `role` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '角色',
  `token` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '密码',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '新增时间',
  `expiratedtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '过期时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 7 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci COMMENT = 'token表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of token
-- ----------------------------
INSERT INTO `token` VALUES (2, 1, 'abo', 'users', '管理员', 'exrzzv8mbbkh6q3gzjmm5ipxr1f8ihhp', '2026-04-14 19:57:22', '2026-04-16 19:47:11');
INSERT INTO `token` VALUES (3, 2, '1', 'users', '学生', 'h9opeq79k7ofhew9t26dgmsxco68c7lk', '2026-04-16 13:07:29', '2026-04-16 19:44:28');
INSERT INTO `token` VALUES (4, 1, '1', 'users', '学生', 's1xzxhiftzzb5qbm531yrf8ltdp7b263', '2026-04-24 14:58:23', '2026-05-07 22:23:46');
INSERT INTO `token` VALUES (5, 9, 'abo', 'users', '管理员', 'ry8swass6o1e09b4noltw8yuj48vm0mq', '2026-04-24 15:11:34', '2026-05-08 00:15:58');
INSERT INTO `token` VALUES (6, 1, '1', 'users', '用户', 'tzb1x312o9j2cgmeaq3apdt28j49tage', '2026-05-07 21:24:29', '2026-05-07 23:44:19');

-- ----------------------------
-- Table structure for toupiao_huodong
-- ----------------------------
DROP TABLE IF EXISTS `toupiao_huodong`;
CREATE TABLE `toupiao_huodong`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `biaoti` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '投票标题',
  `guize` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL COMMENT '投票规则',
  `kaishishijian` datetime NULL DEFAULT NULL COMMENT '开始时间',
  `jieshushijian` datetime NULL DEFAULT NULL COMMENT '结束时间',
  `zhuangtai` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '启用' COMMENT '状态',
  `canyurenshu` int NULL DEFAULT 0 COMMENT '参与人数',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 21 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '在线投票活动' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of toupiao_huodong
-- ----------------------------
INSERT INTO `toupiao_huodong` VALUES (1, '2026-04-16 10:00:00', '最美社区花园评选', '每位用户限投一票，根据创意性和美观度评选。', '2026-04-01 00:00:00', '2026-05-31 23:59:59', '启用', 0);
INSERT INTO `toupiao_huodong` VALUES (2, '2026-04-16 10:00:00', '图书馆装修风格投票', '每位用户限投一票，获胜方案将优先实施。', '2026-04-10 00:00:00', '2026-05-20 23:59:59', '启用', 0);
INSERT INTO `toupiao_huodong` VALUES (3, '2026-04-17 09:00:00', '社区活动中心命名投票', '为新建的社区活动中心选择一个响亮的名字。', '2026-04-17 00:00:00', '2026-05-17 23:59:59', '启用', 0);
INSERT INTO `toupiao_huodong` VALUES (4, '2026-04-17 09:00:00', '社区运动会项目投票', '选择今年社区运动会最受欢迎的比赛项目。', '2026-04-18 00:00:00', '2026-05-18 23:59:59', '启用', 0);
INSERT INTO `toupiao_huodong` VALUES (5, '2026-04-17 09:00:00', '社区食堂菜单优选', '投票选出您最希望食堂提供的菜品。', '2026-04-20 00:00:00', '2026-05-20 23:59:59', '启用', 0);
INSERT INTO `toupiao_huodong` VALUES (6, '2026-04-18 10:00:00', '社区志愿者活动评选', '评选本年度最佳志愿者活动。', '2026-04-20 00:00:00', '2026-06-20 23:59:59', '启用', 0);
INSERT INTO `toupiao_huodong` VALUES (7, '2026-04-18 10:00:00', '社区文化墙设计投票', '为社区文化墙选择最佳设计方案。', '2026-04-22 00:00:00', '2026-05-22 23:59:59', '启用', 0);
INSERT INTO `toupiao_huodong` VALUES (8, '2026-04-18 10:00:00', '社区读书月活动投票', '选择读书月最受欢迎的活动形式。', '2026-04-25 00:00:00', '2026-05-25 23:59:59', '启用', 0);
INSERT INTO `toupiao_huodong` VALUES (9, '2026-04-19 11:00:00', '社区儿童乐园设施投票', '为新建设的儿童乐园选择游乐设施。', '2026-04-28 00:00:00', '2026-05-28 23:59:59', '启用', 0);
INSERT INTO `toupiao_huodong` VALUES (10, '2026-04-19 11:00:00', '社区环保行动评选', '评选最具创意的环保行动方案。', '2026-05-01 00:00:00', '2026-06-01 23:59:59', '启用', 0);
INSERT INTO `toupiao_huodong` VALUES (11, '2026-04-20 09:00:00', '社区健身步道设计方案', '为社区健身步道选择最佳设计方案。', '2026-05-01 00:00:00', '2026-06-01 23:59:59', '启用', 0);
INSERT INTO `toupiao_huodong` VALUES (12, '2026-04-20 09:00:00', '社区邻里节主题投票', '选择今年邻里节的主题。', '2026-05-05 00:00:00', '2026-06-05 23:59:59', '启用', 0);
INSERT INTO `toupiao_huodong` VALUES (13, '2026-04-20 09:00:00', '社区宠物友好区域投票', '投票决定社区宠物活动区域。', '2026-05-08 00:00:00', '2026-06-08 23:59:59', '启用', 0);
INSERT INTO `toupiao_huodong` VALUES (14, '2026-04-21 10:00:00', '社区停车管理方案投票', '选择最优的社区停车管理方案。', '2026-05-10 00:00:00', '2026-06-10 23:59:59', '启用', 0);
INSERT INTO `toupiao_huodong` VALUES (15, '2026-04-21 10:00:00', '社区垃圾分类宣传方案', '选择最有效的垃圾分类宣传方式。', '2026-05-12 00:00:00', '2026-06-12 23:59:59', '启用', 0);
INSERT INTO `toupiao_huodong` VALUES (16, '2026-04-22 09:00:00', '社区节日庆典活动投票', '选择最受欢迎的节日庆典活动。', '2026-05-15 00:00:00', '2026-06-15 23:59:59', '启用', 0);
INSERT INTO `toupiao_huodong` VALUES (17, '2026-04-22 09:00:00', '社区安全设施优化投票', '选择最需要优先安装的安全设施。', '2026-05-18 00:00:00', '2026-06-18 23:59:59', '启用', 0);
INSERT INTO `toupiao_huodong` VALUES (18, '2026-04-23 10:00:00', '社区艺术展览主题投票', '为下月艺术展览选择主题。', '2026-05-20 00:00:00', '2026-06-20 23:59:59', '启用', 0);
INSERT INTO `toupiao_huodong` VALUES (19, '2026-04-23 10:00:00', '社区美食节摊位投票', '选择希望在美食节看到的美食摊位。', '2026-05-22 00:00:00', '2026-06-22 23:59:59', '启用', 0);
INSERT INTO `toupiao_huodong` VALUES (20, '2026-04-24 09:00:00', '社区年度优秀家庭评选', '评选本年度社区最美家庭。', '2026-05-25 00:00:00', '2026-06-25 23:59:59', '启用', 0);

-- ----------------------------
-- Table structure for toupiao_jilu
-- ----------------------------
DROP TABLE IF EXISTS `toupiao_jilu`;
CREATE TABLE `toupiao_jilu`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `huodong_id` bigint NOT NULL COMMENT '活动ID',
  `xuanxiang_id` bigint NOT NULL COMMENT '选项ID',
  `yonghu_id` bigint NOT NULL COMMENT '用户ID',
  `toupiaoshijian` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '投票时间',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `uq_toupiao_huodong_yonghu`(`huodong_id` ASC, `yonghu_id` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1776317960853 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '投票记录' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of toupiao_jilu
-- ----------------------------

-- ----------------------------
-- Table structure for toupiao_xuanxiang
-- ----------------------------
DROP TABLE IF EXISTS `toupiao_xuanxiang`;
CREATE TABLE `toupiao_xuanxiang`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `huodong_id` bigint NOT NULL COMMENT '所属投票活动ID',
  `biaoti` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '选项标题',
  `tupian` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '选项图片',
  `miaoshu` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL COMMENT '详情描述',
  `piaoshu` int NULL DEFAULT 0 COMMENT '获得票数',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 81 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '投票选项' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of toupiao_xuanxiang
-- ----------------------------
INSERT INTO `toupiao_xuanxiang` VALUES (1, '2026-04-16 10:00:00', 1, '玫瑰花园', 'https://picsum.photos/seed/rose/400/300', '以玫瑰为主题的欧式花园设计', 0);
INSERT INTO `toupiao_xuanxiang` VALUES (2, '2026-04-16 10:00:00', 1, '竹林幽径', 'https://picsum.photos/seed/bamboo/400/300', '中式园林风格，竹影婆娑', 0);
INSERT INTO `toupiao_xuanxiang` VALUES (3, '2026-04-16 10:00:00', 1, '多肉植物园', 'https://picsum.photos/seed/succulent/400/300', '现代简约多肉植物展示区', 0);
INSERT INTO `toupiao_xuanxiang` VALUES (4, '2026-04-16 10:00:00', 1, '四季花海', 'https://picsum.photos/seed/flower4/400/300', '按季节变换花卉的自然花田', 0);
INSERT INTO `toupiao_xuanxiang` VALUES (5, '2026-04-16 10:00:00', 2, '现代简约风', 'https://picsum.photos/seed/modern/400/300', '明亮宽敞，自然采光充足', 0);
INSERT INTO `toupiao_xuanxiang` VALUES (6, '2026-04-16 10:00:00', 2, '古典书卷风', 'https://picsum.photos/seed/classic/400/300', '木质书架，静谧阅读区', 0);
INSERT INTO `toupiao_xuanxiang` VALUES (7, '2026-04-16 10:00:00', 2, '科技感风格', 'https://picsum.photos/seed/tech/400/300', '配备电子阅读设备和智能系统', 0);
INSERT INTO `toupiao_xuanxiang` VALUES (8, '2026-04-16 10:00:00', 2, '北欧小清新', 'https://picsum.photos/seed/nordic/400/300', '白色基调，简洁舒适', 0);
INSERT INTO `toupiao_xuanxiang` VALUES (9, '2026-04-17 09:00:00', 3, '和谐家园', 'https://picsum.photos/seed/harmony/400/300', '寓意邻里和睦，共建美好社区', 0);
INSERT INTO `toupiao_xuanxiang` VALUES (10, '2026-04-17 09:00:00', 3, '阳光驿站', 'https://picsum.photos/seed/sunshine/400/300', '象征温暖阳光的服务站', 0);
INSERT INTO `toupiao_xuanxiang` VALUES (11, '2026-04-17 09:00:00', 3, '邻里中心', 'https://picsum.photos/seed/neighbor/400/300', '突出邻里互助的核心理念', 0);
INSERT INTO `toupiao_xuanxiang` VALUES (12, '2026-04-17 09:00:00', 3, '星光汇', 'https://picsum.photos/seed/stars/400/300', '寓意居民如繁星般璀璨', 0);
INSERT INTO `toupiao_xuanxiang` VALUES (13, '2026-04-17 09:00:00', 4, '趣味接力赛', 'https://picsum.photos/seed/relay/400/300', '4x100米团队接力比赛', 0);
INSERT INTO `toupiao_xuanxiang` VALUES (14, '2026-04-17 09:00:00', 4, '拔河比赛', 'https://picsum.photos/seed/tug/400/300', '楼栋之间的力量对抗', 0);
INSERT INTO `toupiao_xuanxiang` VALUES (15, '2026-04-17 09:00:00', 4, '羽毛球双打', 'https://picsum.photos/seed/badminton/400/300', '搭档配合，竞技对决', 0);
INSERT INTO `toupiao_xuanxiang` VALUES (16, '2026-04-17 09:00:00', 4, '太极拳表演', 'https://picsum.photos/seed/taichi/400/300', '弘扬传统文化，强身健体', 0);
INSERT INTO `toupiao_xuanxiang` VALUES (17, '2026-04-17 09:00:00', 5, '川菜风味', 'https://picsum.photos/seed/sichuan/400/300', '麻辣鲜香，回味无穷', 0);
INSERT INTO `toupiao_xuanxiang` VALUES (18, '2026-04-17 09:00:00', 5, '粤菜清淡', 'https://picsum.photos/seed/canton/400/300', '清淡养生，营养均衡', 0);
INSERT INTO `toupiao_xuanxiang` VALUES (19, '2026-04-17 09:00:00', 5, '家常菜系', 'https://picsum.photos/seed/homefood/400/300', '温馨家常，实惠美味', 0);
INSERT INTO `toupiao_xuanxiang` VALUES (20, '2026-04-17 09:00:00', 5, '素食专区', 'https://picsum.photos/seed/vegan/400/300', '绿色健康，素食主义', 0);
INSERT INTO `toupiao_xuanxiang` VALUES (21, '2026-04-18 10:00:00', 6, '关爱老人服务', 'https://picsum.photos/seed/elder/400/300', '定期探望独居老人，提供生活帮助', 0);
INSERT INTO `toupiao_xuanxiang` VALUES (22, '2026-04-18 10:00:00', 6, '环保清洁行动', 'https://picsum.photos/seed/clean/400/300', '社区环境清洁，美化家园', 0);
INSERT INTO `toupiao_xuanxiang` VALUES (23, '2026-04-18 10:00:00', 6, '儿童课后辅导', 'https://picsum.photos/seed/tutor/400/300', '为社区儿童提供作业辅导', 0);
INSERT INTO `toupiao_xuanxiang` VALUES (24, '2026-04-18 10:00:00', 6, '治安巡逻队', 'https://picsum.photos/seed/patrol/400/300', '维护社区安全，共建平安家园', 0);
INSERT INTO `toupiao_xuanxiang` VALUES (25, '2026-04-18 10:00:00', 7, '历史长河', 'https://picsum.photos/seed/history/400/300', '展示社区发展历程和重大事件', 0);
INSERT INTO `toupiao_xuanxiang` VALUES (26, '2026-04-18 10:00:00', 7, '艺术长廊', 'https://picsum.photos/seed/art/400/300', '居民艺术作品展示区', 0);
INSERT INTO `toupiao_xuanxiang` VALUES (27, '2026-04-18 10:00:00', 7, '儿童涂鸦墙', 'https://picsum.photos/seed/doodle/400/300', '孩子们自由创作的天地', 0);
INSERT INTO `toupiao_xuanxiang` VALUES (28, '2026-04-18 10:00:00', 7, '四季风景', 'https://picsum.photos/seed/seasons/400/300', '用画作展现春夏秋冬的美景', 0);
INSERT INTO `toupiao_xuanxiang` VALUES (29, '2026-04-18 10:00:00', 8, '读书分享会', 'https://picsum.photos/seed/bookclub/400/300', '居民互相推荐好书，交流心得', 0);
INSERT INTO `toupiao_xuanxiang` VALUES (30, '2026-04-18 10:00:00', 8, '名家讲座', 'https://picsum.photos/seed/lecture/400/300', '邀请作家和学者分享写作经验', 0);
INSERT INTO `toupiao_xuanxiang` VALUES (31, '2026-04-18 10:00:00', 8, '亲子阅读', 'https://picsum.photos/seed/family/400/300', '家长和孩子共同阅读的乐趣', 0);
INSERT INTO `toupiao_xuanxiang` VALUES (32, '2026-04-18 10:00:00', 8, '旧书交换', 'https://picsum.photos/seed/exchange/400/300', '闲置图书交换，知识共享', 0);
INSERT INTO `toupiao_xuanxiang` VALUES (33, '2026-04-19 11:00:00', 9, '大型滑梯组合', 'https://picsum.photos/seed/slide/400/300', '包含多个滑梯和攀爬设施', 0);
INSERT INTO `toupiao_xuanxiang` VALUES (34, '2026-04-19 11:00:00', 9, '沙坑戏水区', 'https://picsum.photos/seed/sand/400/300', '儿童玩沙和浅水游戏的区域', 0);
INSERT INTO `toupiao_xuanxiang` VALUES (35, '2026-04-19 11:00:00', 9, '秋千蹦床区', 'https://picsum.photos/seed/trampoline/400/300', '秋千、蹦床等弹跳设施', 0);
INSERT INTO `toupiao_xuanxiang` VALUES (36, '2026-04-19 11:00:00', 9, '益智玩具区', 'https://picsum.photos/seed/puzzle/400/300', '积木、拼图等益智设施', 0);
INSERT INTO `toupiao_xuanxiang` VALUES (37, '2026-04-19 11:00:00', 10, '垃圾分类积分', 'https://picsum.photos/seed/recycle1/400/300', '正确分类获得积分兑换礼品', 0);
INSERT INTO `toupiao_xuanxiang` VALUES (38, '2026-04-19 11:00:00', 10, '旧物改造工坊', 'https://picsum.photos/seed/craft/400/300', '教授废旧物品改造利用技巧', 0);
INSERT INTO `toupiao_xuanxiang` VALUES (39, '2026-04-19 11:00:00', 10, '绿色出行倡议', 'https://picsum.photos/seed/bike/400/300', '鼓励步行、骑行等低碳出行', 0);
INSERT INTO `toupiao_xuanxiang` VALUES (40, '2026-04-19 11:00:00', 10, '社区植树计划', 'https://picsum.photos/seed/tree/400/300', '居民认养树木，美化社区', 0);
INSERT INTO `toupiao_xuanxiang` VALUES (41, '2026-04-20 09:00:00', 11, '塑胶跑道', 'https://picsum.photos/seed/runway/400/300', '专业塑胶材质，保护膝盖', 0);
INSERT INTO `toupiao_xuanxiang` VALUES (42, '2026-04-20 09:00:00', 11, '石板步道', 'https://picsum.photos/seed/stone/400/300', '天然石板铺设，自然古朴', 0);
INSERT INTO `toupiao_xuanxiang` VALUES (43, '2026-04-20 09:00:00', 11, '林荫小道', 'https://picsum.photos/seed/path/400/300', '两旁种植树木，夏日遮荫', 0);
INSERT INTO `toupiao_xuanxiang` VALUES (44, '2026-04-20 09:00:00', 11, '智能步道', 'https://picsum.photos/seed/smart/400/300', '配备电子屏幕记录运动数据', 0);
INSERT INTO `toupiao_xuanxiang` VALUES (45, '2026-04-20 09:00:00', 12, '邻里一家亲', 'https://picsum.photos/seed/family1/400/300', '强调邻里和睦相处', 0);
INSERT INTO `toupiao_xuanxiang` VALUES (46, '2026-04-20 09:00:00', 12, '传统文化传承', 'https://picsum.photos/seed/tradition/400/300', '弘扬中华优秀传统文化', 0);
INSERT INTO `toupiao_xuanxiang` VALUES (47, '2026-04-20 09:00:00', 12, '绿色健康社区', 'https://picsum.photos/seed/green/400/300', '倡导健康环保生活方式', 0);
INSERT INTO `toupiao_xuanxiang` VALUES (48, '2026-04-20 09:00:00', 12, '科技改变生活', 'https://picsum.photos/seed/tech2/400/300', '体验科技带来的便利', 0);
INSERT INTO `toupiao_xuanxiang` VALUES (49, '2026-04-20 09:00:00', 13, '中央草坪区', 'https://picsum.photos/seed/lawn/400/300', '宽敞草坪供宠物奔跑', 0);
INSERT INTO `toupiao_xuanxiang` VALUES (50, '2026-04-20 09:00:00', 13, '河边步道区', 'https://picsum.photos/seed/river/400/300', '沿河步道散步遛狗', 0);
INSERT INTO `toupiao_xuanxiang` VALUES (51, '2026-04-20 09:00:00', 13, '专用宠物公园', 'https://picsum.photos/seed/petpark/400/300', '独立区域，设施齐全', 0);
INSERT INTO `toupiao_xuanxiang` VALUES (52, '2026-04-20 09:00:00', 13, '各楼栋周边', 'https://picsum.photos/seed/building/400/300', '方便居民就近活动', 0);
INSERT INTO `toupiao_xuanxiang` VALUES (53, '2026-04-21 10:00:00', 14, '智能道闸系统', 'https://picsum.photos/seed/gate/400/300', '车牌识别自动抬杆', 0);
INSERT INTO `toupiao_xuanxiang` VALUES (54, '2026-04-21 10:00:00', 14, '分区划线管理', 'https://picsum.photos/seed/parking/400/300', '按区域划分停车位', 0);
INSERT INTO `toupiao_xuanxiang` VALUES (55, '2026-04-21 10:00:00', 14, '地下车库改造', 'https://picsum.photos/seed/garage/400/300', '扩建地下停车空间', 0);
INSERT INTO `toupiao_xuanxiang` VALUES (56, '2026-04-21 10:00:00', 14, '共享停车平台', 'https://picsum.photos/seed/share/400/300', '居民共享闲置车位', 0);
INSERT INTO `toupiao_xuanxiang` VALUES (57, '2026-04-21 10:00:00', 15, '宣传海报张贴', 'https://picsum.photos/seed/poster/400/300', '在各楼栋张贴分类指南', 0);
INSERT INTO `toupiao_xuanxiang` VALUES (58, '2026-04-21 10:00:00', 15, '入户宣传指导', 'https://picsum.photos/seed/door/400/300', '志愿者上门讲解分类知识', 0);
INSERT INTO `toupiao_xuanxiang` VALUES (59, '2026-04-21 10:00:00', 15, '垃圾分类竞赛', 'https://picsum.photos/seed/contest/400/300', '举办分类知识比赛', 0);
INSERT INTO `toupiao_xuanxiang` VALUES (60, '2026-04-21 10:00:00', 15, '智能回收箱', 'https://picsum.photos/seed/smartbox/400/300', '投放智能设备辅助分类', 0);
INSERT INTO `toupiao_xuanxiang` VALUES (61, '2026-04-22 09:00:00', 16, '春节联欢晚会', 'https://picsum.photos/seed/spring/400/300', '居民自编自演文艺节目', 0);
INSERT INTO `toupiao_xuanxiang` VALUES (62, '2026-04-22 09:00:00', 16, '中秋赏月晚会', 'https://picsum.photos/seed/moon/400/300', '赏月吃月饼共庆佳节', 0);
INSERT INTO `toupiao_xuanxiang` VALUES (63, '2026-04-22 09:00:00', 16, '元宵灯会', 'https://picsum.photos/seed/lantern/400/300', '赏花灯猜灯谜活动', 0);
INSERT INTO `toupiao_xuanxiang` VALUES (64, '2026-04-22 09:00:00', 16, '端午包粽子', 'https://picsum.photos/seed/dragon/400/300', '居民一起包粽子赛龙舟', 0);
INSERT INTO `toupiao_xuanxiang` VALUES (65, '2026-04-22 09:00:00', 17, '高清监控系统', 'https://picsum.photos/seed/camera/400/300', '全覆盖高清摄像头', 0);
INSERT INTO `toupiao_xuanxiang` VALUES (66, '2026-04-22 09:00:00', 17, '智能门禁系统', 'https://picsum.photos/seed/access/400/300', '人脸识别门禁管理', 0);
INSERT INTO `toupiao_xuanxiang` VALUES (67, '2026-04-22 09:00:00', 17, '消防设备更新', 'https://picsum.photos/seed/fire/400/300', '更换老旧消防设施', 0);
INSERT INTO `toupiao_xuanxiang` VALUES (68, '2026-04-22 09:00:00', 17, '应急照明系统', 'https://picsum.photos/seed/light/400/300', '楼道应急照明灯安装', 0);
INSERT INTO `toupiao_xuanxiang` VALUES (69, '2026-04-23 10:00:00', 18, '摄影作品展', 'https://picsum.photos/seed/photo/400/300', '展示居民优秀摄影作品', 0);
INSERT INTO `toupiao_xuanxiang` VALUES (70, '2026-04-23 10:00:00', 18, '书画作品展', 'https://picsum.photos/seed/calligraphy/400/300', '书法绘画艺术作品展览', 0);
INSERT INTO `toupiao_xuanxiang` VALUES (71, '2026-04-23 10:00:00', 18, '手工艺品展', 'https://picsum.photos/seed/craft2/400/300', '居民手工创作精品展示', 0);
INSERT INTO `toupiao_xuanxiang` VALUES (72, '2026-04-23 10:00:00', 18, '儿童画展', 'https://picsum.photos/seed/kids/400/300', '展示孩子们的绘画天赋', 0);
INSERT INTO `toupiao_xuanxiang` VALUES (73, '2026-04-23 10:00:00', 19, '特色小吃摊', 'https://picsum.photos/seed/snack/400/300', '各地传统特色小吃', 0);
INSERT INTO `toupiao_xuanxiang` VALUES (74, '2026-04-23 10:00:00', 19, '烘焙甜品站', 'https://picsum.photos/seed/bakery/400/300', '新鲜烘焙蛋糕甜点', 0);
INSERT INTO `toupiao_xuanxiang` VALUES (75, '2026-04-23 10:00:00', 19, '果汁饮品吧', 'https://picsum.photos/seed/juice/400/300', '鲜榨果汁和健康饮品', 0);
INSERT INTO `toupiao_xuanxiang` VALUES (76, '2026-04-23 10:00:00', 19, '烧烤美食区', 'https://picsum.photos/seed/bbq/400/300', '现烤现卖各种烤肉', 0);
INSERT INTO `toupiao_xuanxiang` VALUES (77, '2026-04-24 09:00:00', 20, '书香家庭', 'https://picsum.photos/seed/book2/400/300', '热爱阅读，藏书丰富', 0);
INSERT INTO `toupiao_xuanxiang` VALUES (78, '2026-04-24 09:00:00', 20, '环保家庭', 'https://picsum.photos/seed/eco/400/300', '践行绿色生活理念', 0);
INSERT INTO `toupiao_xuanxiang` VALUES (79, '2026-04-24 09:00:00', 20, '志愿家庭', 'https://picsum.photos/seed/volunteer/400/300', '积极参与社区志愿服务', 0);
INSERT INTO `toupiao_xuanxiang` VALUES (80, '2026-04-24 09:00:00', 20, '和睦家庭', 'https://picsum.photos/seed/love/400/300', '邻里关系融洽互助', 0);

-- ----------------------------
-- Table structure for users
-- ----------------------------
DROP TABLE IF EXISTS `users`;
CREATE TABLE `users`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `username` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '用户名',
  `password` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '密码',
  `role` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT '管理员' COMMENT '角色',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '新增时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 10 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci COMMENT = '用户表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of users
-- ----------------------------
INSERT INTO `users` VALUES (1, '李晓明', 'user123', '用户', '2026-04-16 12:41:08');
INSERT INTO `users` VALUES (2, '张婷婷', 'user123', '用户', '2026-04-16 12:41:08');
INSERT INTO `users` VALUES (3, '刘志强', 'user123', '用户', '2026-04-16 12:41:08');
INSERT INTO `users` VALUES (4, '陈美玲', 'user123', '用户', '2026-04-16 12:41:08');
INSERT INTO `users` VALUES (5, '赵文博', 'user123', '用户', '2026-04-16 12:41:08');
INSERT INTO `users` VALUES (6, '孙丽芳', 'user123', '用户', '2026-04-16 12:41:08');
INSERT INTO `users` VALUES (9, 'abo', 'abo', '管理员', '2026-04-24 15:11:24');

-- ----------------------------
-- Table structure for xinwengao
-- ----------------------------
DROP TABLE IF EXISTS `xinwengao`;
CREATE TABLE `xinwengao`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `zhuanxieren` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '撰写人',
  `tijiaobumen` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '提交部门',
  `tijiaoshijian` datetime NULL DEFAULT NULL COMMENT '提交时间',
  `wengaoneirong` longtext CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL COMMENT '文稿内容',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 13 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci COMMENT = '新闻稿' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of xinwengao
-- ----------------------------
INSERT INTO `xinwengao` VALUES (1, '2025-09-01 08:00:00', '王晓明', '党委宣传部', '2025-09-01 08:00:00', '9月1日上午，学校隆重举行2025年秋季学期开学典礼。校长张伟在典礼上发表了题为\"踔厉奋发，勇毅前行\"的致辞，回顾了过去一年学校取得的各项成就，并对新学期的工作提出了明确要求。全体师生表示将以更加饱满的热情投入到学习和工作中。');
INSERT INTO `xinwengao` VALUES (2, '2025-09-10 10:30:00', '李明华', '校团委', '2025-09-10 10:30:00', '在第41个教师节来临之际，校团委向辛勤工作在教学、科研和管理第一线的全体教师致以节日的问候和诚挚的祝福。一年来，广大教师潜心教书育人，为学校的发展做出了重要贡献。');
INSERT INTO `xinwengao` VALUES (3, '2025-09-25 14:20:00', '张建国', '教务处', '2025-09-25 14:20:00', '2025年全国大学生数学建模竞赛获奖名单近日揭晓，我校数学科学学院代表队凭借出色的表现，荣获全国一等奖2项、二等奖3项，获奖数量较去年增长50%，创历史最好成绩。');
INSERT INTO `xinwengao` VALUES (4, '2025-10-08 09:15:00', '刘芳芳', '体育学院', '2025-10-08 09:15:00', '为期三天的2025年秋季校运会于10月8日下午圆满闭幕。本届校运会共设田径、球类等12个大项，22个学院代表团的800余名运动员参赛，打破校运会纪录3项。');
INSERT INTO `xinwengao` VALUES (5, '2025-10-20 16:40:00', '赵文博', '科研处', '2025-10-20 16:40:00', '近日，我校李教授团队在国家自然科学基金重点项目评审中成功获批立项，资助金额达280万元。该项目聚焦新型人工智能算法在智慧医疗领域的应用研究，标志着我校在交叉学科研究方面取得重要突破。');
INSERT INTO `xinwengao` VALUES (6, '2025-11-05 11:00:00', '陈美玲', '学生工作处', '2025-11-05 11:00:00', '11月是学校的\"心理健康教育月\"，学生工作处联合心理咨询中心将开展系列主题活动，包括心理健康讲座、心理沙龙、团体辅导和减压游园会等，欢迎广大师生积极参与。');
INSERT INTO `xinwengao` VALUES (7, '2025-11-15 14:30:00', '孙志强', '国际合作处', '2025-11-15 14:30:00', '11月15日至17日，我校与美国加州大学伯克利分校联合举办的\"中美高等教育创新论坛\"在学校国际会议中心顺利召开。来自两校的50余名专家学者围绕数字化教育、跨文化研究等议题进行了深入交流。');
INSERT INTO `xinwengao` VALUES (8, '2025-12-01 08:30:00', '周丽娜', '后勤管理处', '2025-12-01 08:30:00', '为迎接冬季到来，后勤管理处已全面完成了校园供暖系统的检修和调试工作。自12月1日起，全校各教学楼、宿舍楼和办公楼将全面启动供暖，确保师生温暖过冬。');
INSERT INTO `xinwengao` VALUES (9, '2025-12-10 15:00:00', '吴晓东', '保卫处', '2025-12-10 15:00:00', '12月9日，保卫处联合辖区消防大队在校园内组织开展了消防安全应急演练。本次演练模拟了宿舍楼火灾疏散场景，共500余名师生参与，有效提升了全校师生的消防安全意识和应急处置能力。');
INSERT INTO `xinwengao` VALUES (10, '2025-12-20 10:00:00', '郑晓燕', '图书馆', '2025-12-20 10:00:00', '图书馆将于12月20日至12月31日期间举办\"年度阅读盛典\"活动，展出2025年借阅量最高的前100本图书，并评选年度\"阅读之星\"。活动期间，每日前50名入馆读者可获得精美书签一份。');
INSERT INTO `xinwengao` VALUES (11, '2026-01-05 09:00:00', '黄伟强', '研究生院', '2026-01-05 09:00:00', '2026年硕士研究生招生考试初试已结束，我校报考人数再创历史新高，共有12800余名考生报考。初试成绩预计于2月中旬公布，复试工作将于3月至4月进行。');
INSERT INTO `xinwengao` VALUES (12, '2026-01-15 14:00:00', '林雅琴', '教务处', '2026-01-15 14:00:00', '2025-2026学年第一学期期末考试于1月15日全部结束。本次考试共有126门课程参加，参考学生超过15000人次。学校将继续推进教考分离改革，进一步提高考试管理的规范化水平。');

-- ----------------------------
-- Table structure for xitonggonggao
-- ----------------------------
DROP TABLE IF EXISTS `xitonggonggao`;
CREATE TABLE `xitonggonggao`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `biaoti` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '标题',
  `leixing` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '类型',
  `neirong` longtext CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL COMMENT '内容',
  `fabushijian` datetime NULL DEFAULT NULL COMMENT '发布时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 6 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci COMMENT = '系统公告' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of xitonggonggao
-- ----------------------------
INSERT INTO `xitonggonggao` VALUES (1, '2026-04-01 09:00:00', '关于2026年校园文化活动月的通知', '重要通知', '各位同学：为丰富校园文化生活，我校将于2026年5月举办校园文化活动月。活动期间将开展歌唱比赛、书法大赛、摄影展览等多项文化活动，欢迎同学们积极参与。活动详情请关注后续通知。', '2026-04-01 09:00:00');
INSERT INTO `xitonggonggao` VALUES (2, '2026-04-10 14:00:00', '图书馆开放时间调整公告', '服务公告', '各位读者：因图书馆进行设备升级维护，4月15日至4月20日期间，图书馆开放时间调整为上午9:00至下午17:00。给您带来不便，敬请谅解。维护完成后将恢复正常开放时间。', '2026-04-10 14:00:00');
INSERT INTO `xitonggonggao` VALUES (3, '2026-04-15 10:00:00', '关于开展2026年春季运动会的通知', '活动通知', '各位师生：学校定于2026年4月20日举办春季田径运动会。比赛项目包括100米、200米、4×100米接力、跳高、跳远等。请各学院积极组织师生参与，展现我校体育风采。', '2026-04-15 10:00:00');
INSERT INTO `xitonggonggao` VALUES (4, '2026-04-20 16:00:00', '校园网络安全升级公告', '技术公告', '各位用户：为提升校园网络安全防护能力，学校信息中心将于4月25日凌晨2:00-6:00进行网络安全系统升级。升级期间校园网将短暂中断，请大家提前做好工作安排。', '2026-04-20 16:00:00');
INSERT INTO `xitonggonggao` VALUES (5, '2026-04-25 09:00:00', '关于暑期社会实践项目申报的通知', '重要通知', '各位同学：2026年暑期社会实践活动申报工作已启动。本次实践活动主题为\"青春建功新时代\"，鼓励同学们深入社区、企业开展调研和服务。申报截止日期为5月15日，详情请登录学生管理系统查看。', '2026-04-25 09:00:00');

-- ----------------------------
-- Table structure for zanzhuqiye
-- ----------------------------
DROP TABLE IF EXISTS `zanzhuqiye`;
CREATE TABLE `zanzhuqiye`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `qiyemingcheng` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '企业名称',
  `qiyexinxi` longtext CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL COMMENT '企业信息',
  `qiyedizhi` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '企业地址',
  `qiyedianhua` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '企业电话',
  `qiyeyouxiang` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '企业邮箱',
  `xiangguanfuzeren` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '相关负责人',
  `lianxifangshi` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '联系方式',
  `tupian` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '图片',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 27 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci COMMENT = '赞助企业' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of zanzhuqiye
-- ----------------------------
INSERT INTO `zanzhuqiye` VALUES (1, '2026-01-10 09:00:00', '李宁体育用品有限公司', '中国领先的体育品牌企业，专注于运动鞋服的研发、设计和销售', '北京市朝阳区建国路88号', '010-85858888', 'sponsor@lining.com', '张总监', '13800138001', 'https://picsum.photos/seed/lining/400/300');
INSERT INTO `zanzhuqiye` VALUES (2, '2026-01-12 10:00:00', '华为技术有限公司', '全球领先的ICT基础设施和智能终端提供商', '深圳市龙岗区坂田华为基地', '0755-28888888', 'sponsor@huawei.com', '李经理', '13800138002', 'https://picsum.photos/seed/huawei/400/300');
INSERT INTO `zanzhuqiye` VALUES (3, '2026-01-15 11:00:00', '腾讯科技有限公司', '中国最大的互联网综合服务提供商之一', '深圳市南山区科技园', '0755-86013388', 'sponsor@tencent.com', '王主管', '13800138003', 'https://picsum.photos/seed/tencent/400/300');
INSERT INTO `zanzhuqiye` VALUES (4, '2026-01-18 09:30:00', '阿里巴巴集团', '中国最大的电子商务和科技公司', '杭州市西湖区文一西路969号', '0571-85022088', 'sponsor@alibaba.com', '赵总监', '13800138004', 'https://picsum.photos/seed/alibaba/400/300');
INSERT INTO `zanzhuqiye` VALUES (5, '2026-01-20 14:00:00', '美团外卖', '中国领先的生活服务电子商务平台', '北京市朝阳区望京SOHO', '010-57636666', 'sponsor@meituan.com', '刘经理', '13800138005', 'https://picsum.photos/seed/meituan/400/300');
INSERT INTO `zanzhuqiye` VALUES (6, '2026-01-22 10:30:00', '佳能中国有限公司', '全球领先的影像产品制造商', '上海市浦东新区陆家嘴', '021-58888888', 'sponsor@canon.com.cn', '陈总监', '13800138006', 'https://picsum.photos/seed/canon/400/300');
INSERT INTO `zanzhuqiye` VALUES (7, '2026-01-25 15:00:00', '耐克体育用品有限公司', '全球知名的运动品牌', '上海市静安区南京西路', '021-62888888', 'sponsor@nike.com.cn', '孙经理', '13800138007', 'https://picsum.photos/seed/nike/400/300');
INSERT INTO `zanzhuqiye` VALUES (8, '2026-01-28 09:00:00', '当当网', '中国知名的综合性网上购物商城', '北京市朝阳区北辰东路', '010-51288888', 'sponsor@dangdang.com', '周主管', '13800138008', 'https://picsum.photos/seed/dangdang/400/300');
INSERT INTO `zanzhuqiye` VALUES (9, '2026-02-01 11:00:00', '奇虎360科技有限公司', '中国领先的互联网和手机安全产品及服务供应商', '北京市朝阳区酒仙桥路', '010-56888888', 'sponsor@360.cn', '吴总监', '13800138009', 'https://picsum.photos/seed/qihoo/400/300');
INSERT INTO `zanzhuqiye` VALUES (10, '2026-02-05 14:30:00', '安踏体育用品有限公司', '中国领先的体育用品品牌', '福建省泉州市晋江市', '0595-82888888', 'sponsor@anta.com', '郑经理', '13800138010', 'https://picsum.photos/seed/anta/400/300');
INSERT INTO `zanzhuqiye` VALUES (11, '2026-02-08 10:00:00', '索尼音乐娱乐', '全球三大唱片公司之一', '上海市黄浦区南京东路', '021-63888888', 'sponsor@sonymusic.com.cn', '冯主管', '13800138011', 'https://picsum.photos/seed/sony/400/300');
INSERT INTO `zanzhuqiye` VALUES (12, '2026-02-10 09:30:00', '阿迪达斯体育用品有限公司', '德国运动用品制造商，全球知名运动品牌', '上海市徐汇区淮海中路', '021-54888888', 'sponsor@adidas.com.cn', '韩总监', '13800138012', 'https://picsum.photos/seed/adidas/400/300');
INSERT INTO `zanzhuqiye` VALUES (13, '2026-02-12 15:00:00', '外研社', '中国外语教学与研究领域的权威出版机构', '北京市海淀区西三环北路', '010-88819888', 'sponsor@fltrp.com', '杨经理', '13800138013', 'https://picsum.photos/seed/fltrp/400/300');
INSERT INTO `zanzhuqiye` VALUES (14, '2026-02-15 11:30:00', '国家话剧院', '中国国家级话剧艺术表演团体', '北京市西城区广安门外大街', '010-63318888', 'sponsor@chinatheatre.org.cn', '朱主管', '13800138014', 'https://picsum.photos/seed/theatre/400/300');
INSERT INTO `zanzhuqiye` VALUES (15, '2026-02-18 10:00:00', '创新工场', '专注于科技产业投资的早期投资机构', '北京市海淀区中关村大街', '010-62888888', 'sponsor@chuangxin.com', '秦总监', '13800138015', 'https://picsum.photos/seed/chuangxin/400/300');
INSERT INTO `zanzhuqiye` VALUES (16, '2026-02-20 14:00:00', '北京舞蹈学院', '中国顶尖的舞蹈高等学府', '北京市海淀区万寿寺路', '010-68418888', 'sponsor@bda.edu.cn', '尤经理', '13800138016', 'https://picsum.photos/seed/dance/400/300');
INSERT INTO `zanzhuqiye` VALUES (17, '2026-02-22 09:00:00', '中国心理学会', '中国心理学领域的权威学术组织', '北京市朝阳区北辰西路', '010-64888888', 'sponsor@cpsbeijing.org', '许主管', '13800138017', 'https://picsum.photos/seed/psychology/400/300');
INSERT INTO `zanzhuqiye` VALUES (18, '2026-02-25 11:00:00', '中国书法家协会', '中国书法艺术领域的权威组织', '北京市西城区前门西大街', '010-63388888', 'sponsor@cca.org.cn', '何总监', '13800138018', 'https://picsum.photos/seed/calligraphy/400/300');
INSERT INTO `zanzhuqiye` VALUES (19, '2026-02-28 15:30:00', '环球音乐传媒有限公司', '全球最大的音乐公司之一', '上海市静安区陕西北路', '021-62888899', 'sponsor@umg.com.cn', '吕经理', '13800138019', 'https://picsum.photos/seed/universal/400/300');
INSERT INTO `zanzhuqiye` VALUES (20, '2026-03-01 10:00:00', '绿色和平组织', '国际知名的环保非政府组织', '北京市东城区东直门南大街', '010-64188888', 'sponsor@greenpeace.org.cn', '施主管', '13800138020', 'https://picsum.photos/seed/greenpeace/400/300');

SET FOREIGN_KEY_CHECKS = 1;
