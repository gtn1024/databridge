package databridge_core.metadata

import std.convert.*
import std.regex.Regex

public class DBColumn {
    public DBColumn(
        private var name: String,
        private var columnType: String
    ) {
    }

    private var description: ?String = None
    private var defaultValue: ?String = None
    private var nullable: Bool = true
    private var primaryKey: Bool = false
    private var sequence: Bool = false
    private var length: ?Int = None

    public func getName(): String {
        this.name
    }

    public func setName(name: String) {
        this.name = name
    }

    public func getDescription(): ?String {
        this.description
    }

    public func setDescription(description: ?String) {
        this.description = description
    }

    public func getColumnType(): String {
        this.columnType
    }

    public func setColumnType(columnType: String) {
        this.columnType = columnType
    }

    public func getDefaultValue(): ?String {
        this.defaultValue
    }

    public func setDefaultValue(defaultValue: ?String) {
        this.defaultValue = defaultValue
    }

    public func isNullable(): Bool {
        this.nullable
    }

    public func setNullable() {
        this.nullable = true
    }

    public func setNullable(nullable: Bool) {
        this.nullable = nullable
    }

    public func isPrimaryKey(): Bool {
        this.primaryKey
    }

    public func setPrimaryKey() {
        this.primaryKey = true
    }

    public func setPrimaryKey(primaryKey: Bool) {
        this.primaryKey = primaryKey
    }

    public func isSequence(): Bool {
        this.sequence
    }

    public func setSequence() {
        this.sequence = true
    }

    public func setSequence(sequence: Bool) {
        this.sequence = sequence
    }

    public func getLength(): ?Int {
        this.length
    }

    public func setLength(length: ?Int) {
        this.length = length
    }

    public func getLabel() {
        if (let Some(desc) <- this.description) {
            desc
        } else {
            this.name
        }
    }

    private static let pattern = Regex("'([^']*)'")

    public func extractDefaultContent(input: ?String): ?Any {
        if (let Some(iv) <- input) {
            if (this.columnType.toAsciiLower() == "bool") {
                return Bool.parse(iv)
            } else if (this.columnType.startsWith("int")) {
                return Int.parse(iv)
            }

            if (let Some(matcher) <- pattern.find(iv, group: true)) {
                return matcher.matchString(1)
            }

            iv
        } else {
            None
        }
    }
}
