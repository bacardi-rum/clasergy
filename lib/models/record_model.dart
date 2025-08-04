import 'package:clasergy/models/database.dart';
import 'package:clasergy/models/model.dart';

typedef Record =
    ({
      int? id,
      String imgUrl,
      String title,
      String gym_name,
      String gym_brand,
      String coach_name,
      int date,
      String begin_time,
      String end_time,
    });

class RecordModel extends Model<Record> {
  final String _tableName = 'record';

  @override
  Future<void> create() {
    return DataBase.getInstance().then((database) {
      database.execute('''
      CREATE TABLE IF NOT EXISTS $_tableName (
          id INTEGER PRIMARY KEY AUTOINCREMENT,
          imgUrl TEXT NOT NULL,
          title TEXT NOT NULL,
          date INTEGER NOT NULL,
          begin_time TEXT NOT NULL,
          end_time TEXT NOT NULL,
          is_deleted INTEGER NOT NULL DEFAULT 0,
          gym_name TEXT NOT NULL,
          gym_brand TEXT NOT NULL,
          coach_name TEXT NOT NULL
        );
      ''');
    });
  }

  @override
  Future<bool> insert(Record data) {
    final (
      :id,
      :imgUrl,
      :title,
      :gym_name,
      :gym_brand,
      :coach_name,
      :date,
      :begin_time,
      :end_time,
    ) = data;
    return DataBase.getInstance()
        .then(
          (database) => database.insert(_tableName, {
            'id': id,
            'imgUrl': imgUrl,
            'title': title,
            'gym_name': gym_name,
            'coach_name': coach_name,
            'gym_brand': gym_brand,
            'date': date,
            'begin_time': begin_time,
            'end_time': end_time,
          }),
        )
        .then((id) => id > -1)
        .catchError((err) => false);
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
  Future<List<Record>> query({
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
            return (
              id: row['id'] as int?,
              imgUrl: row['imgUrl'] as String,
              title: row['title'] as String,
              gym_name: row['gym_name'] as String,
              gym_brand: row['gym_brand'] as String,
              coach_name: row['coach_name'] as String,
              date: row['date'] as int,
              begin_time: row['begin_time'] as String,
              end_time: row['end_time'] as String,
            );
          }).toList();
        });
  }
}
