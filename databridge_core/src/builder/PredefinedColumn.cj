package databridge_core.builder

public class PredefinedColumn {
    public static let ID = PredefinedColumnId()
    public static let SYSTEM = PredefinedColumnSystem()
}

public class PredefinedColumnId {
    public static let POSTGRES = Column("id")
        .setPrimaryKey(true)
        .setColumnType(ColumnType.VARCHAR)
        .setDefaultValue("gen_random_uuid()")

    public static let MYSQL = Column("id")
        .setPrimaryKey(true)
        .setColumnType(ColumnType.BIGINT)
        .setSequence(true)
        .setDefaultValue("AUTO_INCREMENT")
}

public class PredefinedColumnSystem {
    public static let DELETE_FLAG = Column("b_delete")
        .setColumnType(ColumnType.BOOLEAN)
        .setDefaultValue(false)

    public static let TREE_PID = Column("pid")
        .setColumnType(ColumnType.VARCHAR)
        .setIndexed(true)

    public static let ORDER = Column("n_order")
        .setSequence(true)
        .setIndexed(true)

    public static let CODE = Column("v_code")
        .setColumnType(ColumnType.VARCHAR)
        .setIndexed(true)

    public static let CREATE = Column("t_create")
        .setIndexed(true)
}
