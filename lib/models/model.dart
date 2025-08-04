abstract class Model<T> {
  Future<void> create();

  Future<bool> insert(T data);

  Future<bool> delete(int id);

  Future<List<T>> query({
    String? where,
    List<Object?>? whereArgs,
    String? orderBy,
    int? limit,
  });
}
