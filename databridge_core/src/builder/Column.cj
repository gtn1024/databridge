package databridge_core.builder

public class Column {
    private var comment: ?String = None
    private var defaultValue: ?Any = None
    private var columnType: ?ColumnType = None
    private var length: ?Int = None
    private var precision: ?Int = None
    private var scale: ?Int = None
    private var nullable: Bool = true
    private var unique: Bool = false
    private var primaryKey: Bool = false
    private var sequence: Bool = false
    private var indexed: Bool = false

    public Column(let name: String) {
        this.columnType = this.buildTypeWithColumnName(name)
    }

    public static func of(name: String): Column {
        Column(name)
    }

    public func setComment(comment: ?String): Column {
        this.comment = comment
        this
    }

    public func setDefaultValue(defaultValue: Any): Column {
        this.defaultValue = defaultValue
        this
    }

    public func setColumnType(columnType: ColumnType): Column {
        this.columnType = columnType
        this
    }

    public func setLength(length: Int): Column {
        this.length = length
        this
    }

    public func setPrecision(precision: Int): Column {
        this.precision = precision
        this
    }

    public func setScale(scale: Int): Column {
        this.scale = scale
        this
    }

    public func setNullable(nullable: Bool): Column {
        this.nullable = nullable
        this
    }

    public func setUnique(unique: Bool): Column {
        this.unique = unique
        this
    }

    public func setPrimaryKey(primaryKey: Bool): Column {
        this.primaryKey = primaryKey
        this
    }

    public func setSequence(sequence: Bool): Column {
        this.sequence = sequence
        this
    }

    public func setIndexed(indexed: Bool): Column {
        this.indexed = indexed
        this
    }

    public func getName(): String {
        this.name
    }

    public func getComment(): ?String {
        this.comment
    }

    public func getDefaultValue(): ?Any {
        this.defaultValue
    }

    public func getColumnType(): ?ColumnType {
        this.columnType
    }

    public func getLength(): ?Int {
        this.length
    }

    public func getPrecision(): ?Int {
        this.precision
    }

    public func getScale(): ?Int {
        this.scale
    }

    public func isNullable(): Bool {
        this.nullable
    }

    public func isUnique(): Bool {
        this.unique
    }

    public func isPrimaryKey(): Bool {
        this.primaryKey
    }

    public func isSequence(): Bool {
        this.sequence
    }

    public func isIndexed(): Bool {
        this.indexed
    }

    private func buildTypeWithColumnName(name: String): ColumnType {
        if (name == "id") {
            return ColumnType.VARCHAR
        }
        if (name == "pid") {
            return ColumnType.VARCHAR
        }
        if (name.startsWith("v_")) {
            return ColumnType.VARCHAR;
        }
        if (name.startsWith("i_")) {
            return ColumnType.INT;
        }
        if (name.startsWith("b_")) {
            return ColumnType.BOOLEAN;
        }
        if (name.startsWith("t_")) {
            return ColumnType.TIMESTAMP;
        }
        if (name.startsWith("d_")) {
            return ColumnType.DATE;
        }
        if (name.startsWith("n_")) {
            return ColumnType.NUMERIC;
        }
        if (name.startsWith("id_")) {
            return ColumnType.VARCHAR;
        }
        if (name.startsWith("j_")) {
            return ColumnType.JSON;
        }
        if (name.startsWith("dict_")) {
            return ColumnType.VARCHAR;
        }
        if (name.startsWith("file_")) {
            return ColumnType.VARCHAR;
        }
        if (name.startsWith("files_")) {
            return ColumnType.VARCHAR_ARRAY;
        }
        if (name.startsWith("ids_")) {
            return ColumnType.VARCHAR_ARRAY;
        }
        if (name.startsWith("dicts_")) {
            return ColumnType.VARCHAR_ARRAY;
        }

        throw Exception("Unknown column name pattern: " + name);
    }
}
