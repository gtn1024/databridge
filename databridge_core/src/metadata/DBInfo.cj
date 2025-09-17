package databridge_core.metadata

import std.collection.{Set, HashSet}
import std.deriving.Derive

@Derive[Equatable]
public enum DBType {
    | POSTGRESQL
    | MYSQL
}

public class DBInfo {
    private var name: ?String = None
    private let schemas = HashSet<DBSchema>()

    public DBInfo(let typeName: String) {
    }

    public func getName(): ?String {
        this.name
    }

    public func setName(name: String): DBInfo {
        this.name = name
        this
    }

    public func getSchemas(): Set<DBSchema> {
        this.schemas
    }

    public func addSchema(schema: DBSchema): DBInfo {
        this.schemas.add(schema)
        this
    }

    public func getDefaultSchemaName(): ?String {
        if (this.getDBType() == DBType.POSTGRESQL) {
            "public"
        } else {
            this.name
        }
    }

    public func getTypeName(): String {
        this.typeName
    }

    public func getDBType(): DBType {
        let dbName = this.typeName.toAsciiUpper()
        if (dbName == "POSTGRESQL") {
            return DBType.POSTGRESQL
        }
        if (dbName == "MYSQL") {
            return DBType.MYSQL
        }
        throw Exception("Unknown DB type: " + this.typeName);
    }
}
