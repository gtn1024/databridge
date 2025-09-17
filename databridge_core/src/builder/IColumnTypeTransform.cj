package databridge_core.builder

public interface IColumnTypeTransform {
    func transform(columnType: ColumnType): String
}
