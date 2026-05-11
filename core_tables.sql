-- 核心表结构

-- 1. 产品信息表
CREATE TABLE `base_product`  (
  `productId` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '主键id',
  `productCode` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '产品编码',
  `productName` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '产品名称',
  `unit` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '单位',
  `productBrand` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '品牌',
  `productSpec` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '型号/规格',
  `price` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '单价',
  `qualityTime` decimal(14, 0) NULL DEFAULT NULL COMMENT '保质期天数',
  `minInstoryStorge` decimal(14, 2) NULL DEFAULT NULL COMMENT '最低安全库存',
  `maxInstoryStorge` decimal(14, 2) NULL DEFAULT NULL COMMENT '最高安全库存',
  `warningDay` decimal(14, 0) NULL DEFAULT NULL COMMENT '有效预警天数',
  `keepTime` decimal(14, 2) NULL DEFAULT NULL COMMENT '保养周期',
  `useFlag` varchar(5) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '可用标志',
  `length` decimal(14, 2) NULL DEFAULT NULL COMMENT '长',
  `width` decimal(14, 2) NULL DEFAULT NULL COMMENT '宽',
  `height` decimal(14, 2) NULL DEFAULT NULL COMMENT '高',
  `upperLimit` decimal(14, 2) NULL DEFAULT NULL COMMENT '库存上限',
  `lowerLimit` decimal(14, 2) NULL DEFAULT NULL COMMENT '库存下限',
  `weight` decimal(14, 2) NULL DEFAULT NULL COMMENT '重量',
  `netWeight` decimal(14, 2) NULL DEFAULT NULL COMMENT '净重',
  `tareWeight` decimal(14, 2) NULL DEFAULT NULL COMMENT '皮重',
  `volume` decimal(14, 2) NULL DEFAULT NULL COMMENT '体积',
  `deptId` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '组织id',
  `ownerId` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '所属货主id',
  `customerId` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '客户id',
  `validityTerm` decimal(14, 0) NULL DEFAULT NULL COMMENT '有效期',
  `validityType` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '有效期类型',
  `isCheck` varchar(5) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '是否需要质检1：是2：否',
  `isProductMixed` varchar(5) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '是否允许产品混放1：是2：否',
  `isBatchMixed` varchar(5) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '是否允许批次混放1：是2：否',
  `warehouseId` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '仓库编码',
  `version` int(11) NULL DEFAULT 0 COMMENT '乐观锁',
  PRIMARY KEY (`productId`) USING BTREE,
  UNIQUE INDEX `idversion`(`productId`, `version`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '产品信息表' ROW_FORMAT = Dynamic;

-- 2. 仓库信息表
CREATE TABLE `base_warehouse`  (
  `warehouseId` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '主键Id',
  `warehouseCode` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '仓库编码',
  `warehouseName` varchar(512) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '仓库名称',
  `warehouseType` varchar(5) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '仓库类型',
  `isCurrent` varchar(5) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '是否启用1：启用；2：不启用',
  `deptId` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '组织ID',
  `warehouseUser` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '仓库管理员',
  `contacts` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '联系人',
  `tel` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '电话',
  `version` int(11) NULL DEFAULT 0 COMMENT '乐观锁',
  PRIMARY KEY (`warehouseId`) USING BTREE,
  UNIQUE INDEX `idversion`(`warehouseId`, `version`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '仓库信息表' ROW_FORMAT = Dynamic;

-- 3. 货位信息表
CREATE TABLE `base_location`  (
  `locationId` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '主键ID',
  `locationCode` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '货位编码',
  `locationName` varchar(512) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '货位名称',
  `warehouseId` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '所属仓库',
  `whareaId` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '所属库区',
  `alleyId` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '所属巷道',
  `type` varchar(5) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '货位类型1：立体库货位2：地面平仓3：重力式货架4：货架5：窄巷道货架 6：初始化货位',
  `storageType` varchar(5) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '存储类型1：托2：箱3：件：4箱/件5：其他',
  `status` varchar(5) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '货位状态1：无货2：有货3：入库分配4：出库分配5：入库需盘点6：出库需盘点',
  `deptId` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '组织id',
  `version` int(11) NULL DEFAULT 0 COMMENT '乐观锁',
  PRIMARY KEY (`locationId`) USING BTREE,
  UNIQUE INDEX `idversion`(`locationId`, `version`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '货位信息表' ROW_FORMAT = Dynamic;

-- 4. 入库单表详细
CREATE TABLE `inbound_detail`  (
  `inboundDetailId` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '入库单详细ID',
  `inboundDetailCode` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '入库单详细编码',
  `productId` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '产品ID',
  `productSpecs` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '规格/型号',
  `productBatch` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '批次',
  `num` decimal(14, 2) NULL DEFAULT NULL COMMENT '实际入库数量',
  `unit` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '单位',
  `productDate` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '生产日期',
  `expDate` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '有效期',
  `warehouseId` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '仓库ID',
  `deptId` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '组织ID',
  `needNum` decimal(14, 2) NULL DEFAULT NULL COMMENT '需入库数量',
  `inboundId` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '入库单ID',
  `price` decimal(14, 2) NULL DEFAULT NULL COMMENT '单价',
  `sumPrice` decimal(14, 2) NULL DEFAULT NULL COMMENT '总价',
  `cargoSpaceId` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '货位id',
  `version` int(11) NULL DEFAULT 0 COMMENT '乐观锁',
  PRIMARY KEY (`inboundDetailId`) USING BTREE,
  UNIQUE INDEX `idversion`(`inboundDetailId`, `version`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '入库单表详细' ROW_FORMAT = Dynamic;

-- 5. 出库订单明细中间表
CREATE TABLE `center_erp_out_order_detail`  (
  `outDetailId` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '主键ID',
  `outErpDetailNo` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT 'ERP单据行号',
  `outId` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT 'ERP单据头主键ID',
  `outErpNo` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT 'ERP单据号',
  `outWmsNo` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT 'WMS出库单号',
  `outWmsDetailNo` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT 'WMS出库单行号',
  `productCode` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '产品编码',
  `productSpecs` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '规格/型号',
  `productBatch` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '批次',
  `unit` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '单位',
  `num` decimal(14, 2) NULL DEFAULT NULL COMMENT '开单数量',
  `realNum` decimal(14, 2) NULL DEFAULT NULL COMMENT '实际数量',
  `price` decimal(14, 2) NULL DEFAULT NULL COMMENT '单价',
  `sumPrice` decimal(14, 2) NULL DEFAULT NULL COMMENT '总价',
  `version` int(11) NULL DEFAULT 0 COMMENT '乐观锁',
  PRIMARY KEY (`outDetailId`) USING BTREE,
  UNIQUE INDEX `idversion`(`outDetailId`, `version`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '出库订单明细中间表' ROW_FORMAT = Dynamic;

-- 6. 库存表
CREATE TABLE `inventory_storage`  (
  `inventoryId` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '库存表ID',
  `inventoryCode` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '库存表编码',
  `productId` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '产品ID',
  `productSpecs` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '规格/型号',
  `productBatch` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '批次',
  `unit` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '单位',
  `warehouseId` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '仓库ID',
  `deptId` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '组织ID',
  `status` varchar(5) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '状态',
  `pnum` decimal(14, 2) NULL DEFAULT NULL COMMENT '库存数量',
  `whareaId` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '库区ID',
  `locationId` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '货位ID',
  `version` int(11) NULL DEFAULT 0 COMMENT '乐观锁',
  PRIMARY KEY (`inventoryId`) USING BTREE,
  UNIQUE INDEX `idversion`(`inventoryId`, `version`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '库存表' ROW_FORMAT = Dynamic;

-- 7. 客户信息表
CREATE TABLE `base_customer`  (
  `customerId` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '主键ID',
  `customerCode` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '客户编码',
  `customerName` varchar(512) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '客户名称',
  `customerType` varchar(5) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '客户类型',
  `address` varchar(512) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '地址',
  `contacts1` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '联系人1',
  `phone1` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '电话1',
  `mobile1` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '手机1',
  `deptId` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '组织ID',
  `version` int(11) NULL DEFAULT 0 COMMENT '乐观锁',
  PRIMARY KEY (`customerId`) USING BTREE,
  UNIQUE INDEX `idversion`(`customerId`, `version`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '客户信息表' ROW_FORMAT = Dynamic;

-- 8. 调度任务表
CREATE TABLE `schedule_task`  (
  `taskId` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '调度任务ID',
  `taskCode` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '调度任务编码',
  `taskType` varchar(5) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '调度类型1：入库2：出库3：回流4：盘点入库5：盘点出库',
  `status` varchar(5) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '状态1：未执行2：待执行3：正执行4：完成5：作废6：同步完成7：同步作废',
  `warehouseId` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '仓库ID',
  `whareaId` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '库区ID',
  `alleyId` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '巷道ID',
  `locationId` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '货位ID',
  `deptId` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '组织ID',
  `version` int(11) NULL DEFAULT 0 COMMENT '乐观锁',
  PRIMARY KEY (`taskId`) USING BTREE,
  UNIQUE INDEX `idversion`(`taskId`, `version`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '调度任务表' ROW_FORMAT = Dynamic;