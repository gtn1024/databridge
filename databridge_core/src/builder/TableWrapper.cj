package databridge_core.builder

import std.collection.{List, ArrayList}

public class TableWrapper <: TableBase {
    private var comment: ?String = None
    private var inherits: List<TableBase> = ArrayList()
    private let columns: List<Column> = ArrayList()
    private let indexes: List<Index> = ArrayList()

    private var primaryKey: ?Column = None

    public TableWrapper(name: String) {
        this.name = name
    }

    public static func withName(name: String): TableWrapper {
        TableWrapper(name)
    }

    public func setComment(comment: String): TableWrapper {
        this.comment = comment
        this
    }

    public func setInherits(inherits: List<TableBase>): TableWrapper {
        this.inherits = inherits
        this
    }

    public func setInherit(inherit: TableBase): TableWrapper {
        this.inherits = ArrayList.of(inherit)
        this
    }

    public func setPrimaryKey(name: String): TableWrapper {
        this.primaryKey = Column.of(name)
            .setPrimaryKey(true)
            .setColumnType(ColumnType.VARCHAR)
            .setNullable(false)
        this
    }

    public func setPrimaryKey(column: Column): TableWrapper {
        this.primaryKey = column
        this
    }

    public func addIndex(columnName: String): TableWrapper {
        this.addIndex(columnName, false)
        this
    }

    public func addIndex(columnName: String, unique: Bool): TableWrapper {
        let notFound = this.getColumns()
            .iterator()
            .filter { column => column.getName() == columnName }
            .isEmpty()
        if (notFound) {
            throw IllegalArgumentException("No such column: ${columnName}")
        }
        this.indexes.add(Index(columnName, unique))
        this
    }

    public func addIndex(columns: List<String>): TableWrapper {
        for (column in columns) {
            let notFound = this.getColumns()
                .iterator()
                .filter { col => col.getName() == column }
                .isEmpty()
            if (notFound) {
                throw IllegalArgumentException("No such column: ${column}")
            }
        }
        this.addIndex(columns, false)
        this
    }

    public func addIndex(columns: List<String>, unique: Bool): TableWrapper {
        this.indexes.add(Index(columns, unique))
        this
    }

    public func addColumn(columnName: String): TableWrapper {
        this.columns.add(Column.of(columnName))
        this
    }

    public func addColumn(columnName: String, comment: ?String): TableWrapper {
        this.columns.add(Column.of(columnName).setComment(comment))
        this
    }

    public func addColumn(columnName: String, comment: ?String, defaultValue: ?Any): TableWrapper {
        this.columns.add(Column.of(columnName).setComment(comment).setDefaultValue(defaultValue))
        this
    }

    public func addColumn(columnName: String, comment: ?String, defaultValue: ?Any, nullable: Bool): TableWrapper {
        this.columns.add(Column.of(columnName).setComment(comment).setDefaultValue(defaultValue).setNullable(nullable))
        this
    }

    public func addColumn(column: Column): TableWrapper {
        if (this.primaryKey.isSome() && let Some(pk) <- this.primaryKey && column.getName() == pk.getName()) {
            throw IllegalArgumentException("Primary key already exists")
        }

        this.columns.add(column)

        if (column.isUnique()) {
            this.addIndex(column.getName(), true)
        } else if (column.isIndexed()) {
            this.addIndex(column.getName())
        }

        this
    }

    public func getComment(): ?String {
        this.comment
    }

    public func getInherits(): List<TableBase> {
        this.inherits
    }

    public func getColumns(): List<Column> {
        this.columns
    }

    public func getIndexes(): List<Index> {
        this.indexes
    }

    public func getPrimaryKey(): ?Column {
        this.primaryKey
    }
}
