import 'package:flutter/cupertino.dart';
import 'package:mokhatabs/modal/contact_model.dart';
import 'package:mokhatabs/source/source.dart';

class Repository<T> extends ChangeNotifier implements Datasource<T> {
  final Datasource<T> datasource;

  Repository(this.datasource);

  @override
  Future<T> create(T data) async {
    await datasource.create(data);
    notifyListeners();
    return data;
  }

  @override
  Future<void> delete(T data) async {
    await datasource.delete(data);
    notifyListeners();
  }

  @override
  Future<List<ContactModel>> getAll() async {
    return datasource.getAll();
  }

  @override
  Future<T> getById(int id) async {
    return datasource.getById(id);
  }

  @override
  Future<T> updata(T data) async {
    await datasource.updata(data);
    return data;
  }
}
