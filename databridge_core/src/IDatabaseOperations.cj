package databridge_core

import std.collection.{Map, List}
import databridge_core.metadata.{IMetaDataLoader, DBInfo, DBTable}

public interface IDatabaseOperations {
    func getMetaDataLoader(): IMetaDataLoader

    func getDBInfo(): DBInfo {
        this.getMetaDataLoader().getDBInfo()
    }

    func transformDataForDB(db: DBTable, data: Map<String, Any>): Map<String, Any> {
        data
    }

    func buildInsertSql(schema: String, tableName: String, params: Map<String, Any>): String {
        throw Exception("Not implemented")
    }

    func buildUpdateSql(schema: String, tableName: String, params: Map<String, Any>, pk: String): String {
        throw Exception("Not implemented")
    }

    func insertItem(schema: String, tableName: String, params: Map<String, Any>): String {
        throw Exception("Not implemented")
    }

    func updateItem(schema: String, tableName: String, params: Map<String, Any>): Int {
        throw Exception("Not implemented")
    }

    func deleteItem(schema: String, tableName: String, id: String): Int {
        throw Exception("Not implemented")
    }

    func getItem(schema: String, tableName: String, id: String): Map<String, Any> {
        throw Exception("Not implemented")
    }

    func insert(sql: String, params: Map<String, Any>): Int

    func row(sql: String, params: List<Any>): Map<String, Any>

    func row(sql: String, params: Map<String, Any>): Map<String, Any>

    func query(sql: String, params: Map<String, Any>): List<Map<String, Any>>

    func query(sql: String, params: List<Any>): List<Map<String, Any>>

    func update(sql: String, params: Map<String, Any>): Int

    func update(sql: String, params: List<Any>): Int

    func execute(sql: String): Int

    func execute(sql: String, params: List<Any>): Int

    func execute(sql: String, params: Map<String, Any>): Int

    func createArray(list: List<Any>, `type`: String): Array<Any>
}
