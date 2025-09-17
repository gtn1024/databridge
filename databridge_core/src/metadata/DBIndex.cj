package databridge_core.metadata

import std.collection.{List, ArrayList}

public class DBIndex {
    private var name: ?String = None
    private var unique: Bool = false
    private var columns: List<String> = ArrayList.of()

    public func getName(): ?String {
        this.name
    }

    public func setName(name: String): DBIndex {
        this.name = name
        this
    }

    public func isUnique(): Bool {
        this.unique
    }

    public func setUnique(unique: Bool): DBIndex {
        this.unique = unique
        this
    }

    public func getColumns(): List<String> {
        this.columns
    }

    public func addColumn(column: String): DBIndex {
        this.columns.add(column)
        this
    }

    public func isMulti(): Bool {
        this.columns.size > 1
    }
}
