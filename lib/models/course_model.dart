import 'package:clasergy/models/database.dart';
import 'package:clasergy/models/model.dart';

typedef Course = ({int? id, String name});

class CourseModel extends Model<Course> {
  final String _tableName = 'course';

  @override
  Future<void> create() {
    return DataBase.getInstance().then((database) {
      database.execute('''
      CREATE TABLE IF NOT EXISTS $_tableName (
          id INTEGER PRIMARY KEY AUTOINCREMENT,
          name TEXT NOT NULL,
          is_deleted INTEGER NOT NULL DEFAULT 0
        );
      ''');
    });
  }

  @override
  Future<bool> insert(data) {
    return DataBase.getInstance()
        .then(
          (database) =>
              database.insert(_tableName, {'id': data.id, 'name': data.name}),
        )
        .then((id) => id > -1);
  }

  @override
  Future<bool> delete(id) {
    return DataBase.getInstance()
        .then(
          (database) => database.update(
            _tableName,
            {'is_deleted': 1},
            where: 'id = ?',
            whereArgs: [id],
          ),
        )
        .then((count) => count > 0);
  }

  @override
  Future<List<Course>> query({
    String? where,
    List<Object?>? whereArgs,
    String? orderBy,
    int? limit,
  }) {
    return DataBase.getInstance()
        .then((database) {
          return database.query(
            _tableName,
            where: where,
            whereArgs: whereArgs,
            orderBy: orderBy,
            limit: limit,
          );
        })
        .then((rows) {
          return rows.map((row) {
            return (id: row['id'] as int?, name: row['name'] as String);
          }).toList();
        });
  }
}
