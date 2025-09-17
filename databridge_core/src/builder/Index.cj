package databridge_core.builder

import std.collection.{List, ArrayList}

public class Index {
    public Index(let columns: List<String>, let unique: Bool) {
    }

    public init(columnName: String, unique: Bool) {
        this(ArrayList.of(columnName), unique)
    }

    public func isUnique(): Bool {
        this.unique
    }

    public func getColumn(): List<String> {
        this.columns
    }
}
