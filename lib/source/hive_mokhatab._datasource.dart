

import 'package:hive_flutter/adapters.dart';
import 'package:mokhatabs/modal/contact_model.dart';
import 'package:mokhatabs/source/source.dart';

class HiveMokhatabDatasource implements Datasource<ContactModel>{
  final Box<ContactModel> box;

  HiveMokhatabDatasource(this.box);

  @override
  Future<ContactModel> create(ContactModel data) async {
    box.add(data);
    return data;
  }

  @override
  Future<void> delete(ContactModel data) {
    return data.delete();
  }

  @override
  Future<List<ContactModel>> getAll() async{
    return box.values.toList();
  }

  @override
  Future<ContactModel> getById(int id) async{
    return box.values.firstWhere((mokhatab) => mokhatab.id == id);
  }

  @override
  Future<ContactModel> updata(ContactModel data) async {
    data.save();
    return data;
  }

}
