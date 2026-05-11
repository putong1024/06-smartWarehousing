# 智能仓储管理系统核心表ER关联图

## 表结构关系

```mermaid
erDiagram
    BASE_PRODUCT ||--o{ INBOUND_DETAIL : "包含"
    BASE_PRODUCT ||--o{ INVENTORY_STORAGE : "存储"
    BASE_WAREHOUSE ||--o{ BASE_LOCATION : "包含"
    BASE_WAREHOUSE ||--o{ INVENTORY_STORAGE : "管理"
    BASE_WAREHOUSE ||--o{ INBOUND_DETAIL : "接收"
    BASE_WAREHOUSE ||--o{ SCHEDULE_TASK : "执行"
    BASE_LOCATION ||--o{ INVENTORY_STORAGE : "存放"
    BASE_LOCATION ||--o{ SCHEDULE_TASK : "操作"
    BASE_LOCATION ||--o{ INBOUND_DETAIL : "上架"
    BASE_CUSTOMER ||--o{ BASE_PRODUCT : "关联"
    CENTER_ERP_OUT_ORDER_DETAIL }o--|| BASE_PRODUCT : "出库"
    INVENTORY_STORAGE }o--|| BASE_PRODUCT : "包含"
    INVENTORY_STORAGE }o--|| BASE_WAREHOUSE : "位于"
    INVENTORY_STORAGE }o--|| BASE_LOCATION : "位于"
    INBOUND_DETAIL }o--|| BASE_PRODUCT : "入库"
    INBOUND_DETAIL }o--|| BASE_WAREHOUSE : "位于"
    SCHEDULE_TASK }o--|| BASE_WAREHOUSE : "位于"
    SCHEDULE_TASK }o--|| BASE_LOCATION : "操作"

    BASE_PRODUCT {
        varchar(32) productId PK
        varchar(32) productCode
        varchar(50) productName
        varchar(32) unit
        varchar(32) customerId FK
        varchar(32) warehouseId FK
        int(11) version
    }

    BASE_WAREHOUSE {
        varchar(32) warehouseId PK
        varchar(32) warehouseCode
        varchar(512) warehouseName
        varchar(5) warehouseType
        varchar(5) isCurrent
        varchar(32) deptId
        int(11) version
    }

    BASE_LOCATION {
        varchar(32) locationId PK
        varchar(32) locationCode
        varchar(512) locationName
        varchar(32) warehouseId FK
        varchar(5) status
        int(11) version
    }

    INBOUND_DETAIL {
        varchar(32) inboundDetailId PK
        varchar(32) productId FK
        decimal(14,2) num
        varchar(32) unit
        varchar(32) warehouseId FK
        varchar(32) cargoSpaceId FK
        int(11) version
    }

    CENTER_ERP_OUT_ORDER_DETAIL {
        varchar(32) outDetailId PK
        varchar(32) productCode
        decimal(14,2) num
        decimal(14,2) realNum
        int(11) version
    }

    INVENTORY_STORAGE {
        varchar(32) inventoryId PK
        varchar(32) productId FK
        decimal(14,2) pnum
        varchar(32) warehouseId FK
        varchar(32) locationId FK
        int(11) version
    }

    BASE_CUSTOMER {
        varchar(32) customerId PK
        varchar(32) customerCode
        varchar(512) customerName
        varchar(5) customerType
        varchar(32) deptId
        int(11) version
    }

    SCHEDULE_TASK {
        varchar(32) taskId PK
        varchar(5) taskType
        varchar(5) status
        varchar(32) warehouseId FK
        varchar(32) locationId FK
        int(11) version
    }
```

## 关联说明

1. **产品与入库/出库/库存的关联**
   - 产品是入库、出库和库存的核心实体，所有操作都围绕产品展开
   - 入库单明细记录产品的入库信息，出库订单明细记录产品的出库信息，库存表记录产品的当前库存状态

2. **仓库与货位的关联**
   - 仓库包含多个货位，货位是仓库的具体存储单元
   - 库存记录存储在具体的货位上，调度任务针对具体货位进行操作

3. **入库与上架的关联**
   - 入库单明细记录产品的入库信息，包括上架到哪个货位
   - 入库完成后，库存表会更新对应货位的库存数量

4. **调度任务与仓库/货位的关联**
   - 调度任务是系统执行具体操作的指令，包括入库、出库、回流等
   - 调度任务关联到具体的仓库和货位，指导系统进行准确的操作

5. **客户与产品的关联**
   - 客户可以关联到具体的产品，便于跟踪产品的归属和流向

## 业务流程闭环

1. **入库流程**：
   - 创建入库单 → 系统生成入库任务 → 执行入库操作 → 更新库存 → 完成入库

2. **出库流程**：
   - 创建出库单 → 系统生成出库任务 → 执行出库操作 → 更新库存 → 完成出库

3. **库存管理**：
   - 实时监控库存状态 → 库存预警 → 库存调拨 → 库存盘点 → 库存调整

4. **任务调度**：
   - 任务生成 → 任务分配 → 任务执行 → 任务完成 → 任务状态更新

通过这些关联关系，系统形成了完整的业务流程闭环，确保了仓储管理的高效性和准确性。