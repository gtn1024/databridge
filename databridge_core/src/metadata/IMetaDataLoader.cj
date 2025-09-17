package databridge_core.metadata

import std.collection.{List, Map}

public interface IMetaDataLoader {
    func getDBInfo(): DBInfo

    func getIndexList(schema: String, table: String): List<DBIndex>

    func getColumnMap(schema: String, table: String): Map<String, DBColumn>
}
