import 'package:mokhatabs/modal/contact_model.dart';

abstract class Datasource<T> {
  Future<List<ContactModel>> getAll();

  Future<T> getById(int id);

  Future<T> create(T data);
  Future<T> updata(T data);
  Future<void> delete(T data);
}
