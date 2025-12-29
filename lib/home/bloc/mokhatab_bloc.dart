import 'package:bloc/bloc.dart';

import 'package:meta/meta.dart';
import 'package:mokhatabs/modal/contact_model.dart';
import 'package:mokhatabs/repo/repository.dart';

part 'mokhatab_event.dart';
part 'mokhatab_state.dart';

class MokhatabBloc extends Bloc<MokhatabEvent, MokhatabState> {
  final Repository repository;
  MokhatabBloc(this.repository) : super(MokhatabInitial()) {
    on<MokhatabEvent>((event, emit) async {
      if (event is MokhatabStart) {
        emit(MokhatabLoding());
        try {
          final items = await repository.getAll();
          if (items.isEmpty) {
            emit(MokhatabEmpity('هیچ مخاطبی وجود ندارد'));
          } else {
            emit(MokhatabSoccess(items));
          }
        } catch (e) {
          emit(MokhatabError('مشکل ناشناخته '));
        }
      }
    });
  }
}
