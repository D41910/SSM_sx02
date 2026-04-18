-- 创建数据库
CREATE DATABASE IF NOT EXISTS ssm_sx02 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;

USE ssm_sx02;

-- 创建用户表
# DROP TABLE IF EXISTS tb_user,tb_card;
CREATE TABLE tb_user (
    id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE COMMENT '用户名',
    password VARCHAR(100) NOT NULL COMMENT '密码',
    email VARCHAR(100) COMMENT '邮箱',
    create_time DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    update_time DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    login_fail_count INT DEFAULT 0 COMMENT '登录失败次数',
    lock_time DATETIME COMMENT '锁定时间'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='用户表';

drop database ch4;
-- 创建名片表
# DROP TABLE IF EXISTS tb_card,tb_user;
CREATE TABLE tb_card (
    id INT AUTO_INCREMENT PRIMARY KEY COMMENT '名片ID',
    name VARCHAR(50) NOT NULL COMMENT '姓名',
    gender VARCHAR(10) COMMENT '性别',
    company VARCHAR(100) COMMENT '单位',
    position VARCHAR(50) COMMENT '职位',
    email VARCHAR(100) COMMENT '邮箱',
    phone VARCHAR(20) COMMENT '电话',
    address VARCHAR(200) COMMENT '地址',
    remark VARCHAR(500) COMMENT '备注',
    user_id INT NOT NULL COMMENT '用户ID',
    create_time DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    update_time DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    FOREIGN KEY (user_id) REFERENCES tb_user(id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='名片表';

-- 插入测试用户 (密码是123456的MD5值: e10adc3949ba59abbe56e057f20f883e)
INSERT INTO tb_user (username, password, email, login_fail_count) VALUES
('dsj', 'e10adc3949ba59abbe56e057f20f883e', 'dsj@example.com', 0),
('admin', 'e10adc3949ba59abbe56e057f20f883e', 'admin@example.com', 0),
('test', 'e10adc3949ba59abbe56e057f20f883e', 'test@example.com', 0);

-- 插入测试名片数据 (用户dsj, id=1)
INSERT INTO tb_card (name, gender, company, position, email, phone, address, remark, user_id) VALUES
('张三', '男', '阿里巴巴', '高级工程师', 'zhangsan@alibaba.com', '13800138001', '杭州市西湖区', '技术大牛，擅长Java', 1),
('李四', '女', '腾讯', '产品经理', 'lisi@tencent.com', '13800138002', '深圳市南山区', '优秀产品经理', 1),
('王五', '男', '字节跳动', '架构师', 'wangwu@bytedance.com', '13800138003', '北京市海淀区', '技术专家', 1),
('赵六', '女', '美团', '设计师', 'zhaoliu@meituan.com', '13800138004', '北京市朝阳区', '设计达人', 1),
('钱七', '男', '京东', '运营总监', 'qianqi@jd.com', '13800138005', '北京市亦庄', '运营高手', 1),
('孙八', '女', '百度', '算法工程师', 'sunba@baidu.com', '13800138006', '北京市海淀区', 'AI专家', 1),
('周九', '男', '华为', '技术总监', 'zhoujiu@huawei.com', '13800138007', '深圳市龙岗区', '通信专家', 1),
('吴十', '女', '小米', '产品运营', 'wushi@xiaomi.com', '13800138008', '北京市海淀区', '运营专家', 1),
('郑一', '男', '网易', '游戏开发', 'zhengyi@163.com', '13800138009', '杭州市滨江区', '游戏达人', 1),
('王二', '女', '快手', '数据分析师', 'wanger@kuaishou.com', '13800138010', '北京市海淀区', '数据专家', 1),
('冯三', '男', '拼多多', '前端工程师', 'fengsan@pinduoduo.com', '13800138011', '上海市长宁区', '前端大牛', 1),
('陈四', '女', '滴滴', '项目经理', 'chensi@didichuxing.com', '13800138012', '北京市海淀区', '项目管理专家', 1),
('褚五', '男', '蚂蚁集团', '安全工程师', 'chuwu@antgroup.com', '13800138013', '杭州市西湖区', '安全专家', 1),
('卫六', '女', '抖音', '内容运营', 'weiliu@tiktok.com', '13800138014', '北京市海淀区', '内容运营专家', 1),
('蒋七', '男', '哔哩哔哩', '视频工程师', 'jiangqi@bilibili.com', '13800138015', '上海市杨浦区', '视频技术专家', 1);

-- 插入名片数据 (用户admin, id=2)
INSERT INTO tb_card (name, gender, company, position, email, phone, address, remark, user_id) VALUES
('刘一', '男', '腾讯云', '云计算工程师', 'liuyi@tencent.com', '13900139001', '深圳市南山区', '云专家', 2),
('黄二', '女', '阿里云', '架构师', 'huanger@aliyun.com', '13900139002', '杭州市西湖区', '架构专家', 2),
('杨三', '男', 'AWS', '解决方案架构师', 'yangsan@aws.com', '13900139003', '北京市朝阳区', '国际大厂经验', 2);

-- 插入名片数据 (用户test, id=3)
INSERT INTO tb_card (name, gender, company, position, email, phone, address, remark, user_id) VALUES
('赵一', '男', '创业公司', 'CEO', 'zhaoyi@startup.com', '13700137001', '北京市海淀区', '创业者', 3),
('钱二', '女', '投资机构', '投资经理', 'qianer@vc.com', '13700137002', '北京市朝阳区', '投资人', 3);
