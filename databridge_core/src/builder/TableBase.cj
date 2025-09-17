package databridge_core.builder

public open class TableBase {
    public TableBase(
        protected var schema: ?String,
        protected var name: ?String
    ) {
    }

    public init() {
        this(None, None)
    }

    public func setSchema(schema: ?String): TableBase {
        this.schema = schema
        this
    }

    public func setName(name: ?String): TableBase {
        this.name = name
        return this
    }

    public func getSchema(): ?String {
        this.schema
    }

    public func getName(): ?String {
        this.name
    }

    public func getSchemaDotTable(): String {
        (schema ?? "") + "." + (name ?? "")
    }
}
