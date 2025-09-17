package databridge_core.metadata

import std.collection.{List, ArrayList, Map, HashMap}
import databridge_core.builder.TableBase

public class DBTable <: TableBase {
    private var columnMap: ?Map<String, DBColumn> = None
    private var indexList: ?List<DBIndex> = None

    public DBTable(private let metaDataLoader: IMetaDataLoader) {
    }

    public func getColumnMap(): Map<String, DBColumn> {
        if (this.columnMap.isNone()) {
            // TODO: None?
            this.columnMap = this.metaDataLoader.getColumnMap(this.schema ?? "", this.name ?? "")
        }

        this.columnMap ?? HashMap()
    }

    public func getIndexList(): List<DBIndex> {
        if (this.indexList.isNone()) {
            // TODO: None?
            this.indexList = this.metaDataLoader.getIndexList(this.schema ?? "", this.name ?? "")
        }
        this.indexList ?? ArrayList()
    }

    public func contains(column: ?String): Bool {
        if (let Some(cn) <- column) {
            this.getColumnMap().contains(cn)
        } else {
            false
        }
    }

    public func getColumn(column: ?String): ?DBColumn {
        if (let Some(cn) <- column) {
            this.getColumnMap().get(cn)
        } else {
            return None
        }
    }

    public func resetColumns() {
        this.columnMap = None
    }

    public func resetIndexes() {
        this.indexList = None
    }
}
