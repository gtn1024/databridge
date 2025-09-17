package databridge_core.metadata

import std.collection.{Map, HashMap}
import std.deriving.Derive

public class DBSchema {
    private var tables: Map<String, DBTable> = HashMap()

    public DBSchema(public var name: String) {
    }

    public func addTable(table: DBTable): DBSchema {
        // TODO: handle table name is None
        this.tables.add(table.getName() ?? "", table)
        this
    }

    public func setTables(tables: Map<String, DBTable>): DBSchema {
        this.tables = tables
        this
    }

    public func getTable(name: String): ?DBTable {
        this.tables.get(name)
    }

    public func getTables(): Map<String, DBTable> {
        this.tables
    }

    public func containsTable(name: String): Bool {
        this.tables.contains(name)
    }

    public operator func ==(other: DBSchema): Bool {
        this.name == other.name
    }

    public operator func !=(other: DBSchema): Bool {
       !(this == other)
    }

    public func hashCode(): Int64 {
        this.name.hashCode()
    }
}
