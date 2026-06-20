


-- 创建数据库
CREATE DATABASE IF NOT EXISTS wardrobe DEFAULT CHARACTER SET utf8mb4;
USE wardrobe;

-- 用户表
DROP TABLE IF EXISTS t_user;
CREATE TABLE t_user (
    id INT PRIMARY KEY AUTO_INCREMENT,
    user_name VARCHAR(50) NOT NULL,
    password VARCHAR(100) NOT NULL,
    phone VARCHAR(20),
    address VARCHAR(200),
    role INT DEFAULT 2 COMMENT '角色：1-管理员，2-普通用户'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- 服装类别表
DROP TABLE IF EXISTS t_type;
CREATE TABLE t_type (
    id INT PRIMARY KEY AUTO_INCREMENT,
    type_name VARCHAR(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- 服装表
DROP TABLE IF EXISTS t_clothes;
CREATE TABLE t_clothes (
    id INT PRIMARY KEY AUTO_INCREMENT,
    cloth_name VARCHAR(100) NOT NULL,
    image VARCHAR(200),
    type_id INT,
    style VARCHAR(50),
    price DOUBLE,
    FOREIGN KEY (type_id) REFERENCES t_type(id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- 服装尺码表
DROP TABLE IF EXISTS t_size;
CREATE TABLE t_size (
    id INT PRIMARY KEY AUTO_INCREMENT,
    size_name VARCHAR(20) NOT NULL,
    type_id INT,
    FOREIGN KEY (type_id) REFERENCES t_type(id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- 购物车表
DROP TABL
     E IF EXISTS t_cart;
CREATE TABLE t_cart (
    id INT PRIMARY KEY AUTO_INCREMENT,
    cloth_id INT,
    cloth_size VARCHAR(20),
    amount INT DEFAULT 1,
    user_id INT,
    date VARCHAR(50),
    FOREIGN KEY (cloth_id) REFERENCES t_clothes(id),
    FOREIGN KEY (user_id) REFERENCES t_user(id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- 订单表
DROP TABLE IF EXISTS t_order;
CREATE TABLE t_order (
    id INT PRIMARY KEY AUTO_INCREMENT,
    clothes_details VARCHAR(500),
    price DOUBLE,
    status INT DEFAULT 0 COMMENT '订单状态：0-未付款，1-已付款，2-已发货',
    user_id INT,
    address VARCHAR(200),
    time VARCHAR(50),
    FOREIGN KEY (user_id) REFERENCES t_user(id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- 插入默认管理员账号 (密码: admin123)
INSERT INTO t_user (user_name, password, phone, address, role)
VALUES ('admin', 'admin123', '13800000000', '管理员地址', 1);

-- 插入服装类别数据
INSERT INTO t_type (type_name) VALUES ('上衣'), ('裤子'), ('裙子'), ('鞋子'), ('帽子');

-- 插入尺码数据
INSERT INTO t_size (size_name, type_id) VALUES
('S', 1), ('M', 1), ('L', 1), ('XL', 1), ('XXL', 1),
('S', 2), ('M', 2), ('L', 2), ('XL', 2), ('XXL', 2),
('S', 3), ('M', 3), ('L', 3), ('XL', 3),
('36', 4), ('37', 4), ('38', 4), ('39', 4), ('40', 4), ('41', 4), ('42', 4),
('均码', 5);

-- 插入示例服装数据
INSERT INTO t_clothes (cloth_name, image, type_id, style, price) VALUES
('白色T恤', 'images/tx.png', 1, '简约', 99.00),
('牛仔裤', 'images/lyq.jpg', 2, '休闲', 199.00),
('碎花裙', 'images/mj.png', 3, '甜美', 299.00),
('运动鞋', 'images/zym.png', 4, '运动', 399.00),
('棒球帽', 'images/bqm.png', 5, '休闲', 59.00),
('条纹衬衫', 'images/cs.png', 1, '商务', 159.00);
