part of 'mokhatab_bloc.dart';

@immutable
sealed class MokhatabState {}

final class MokhatabInitial extends MokhatabState {}

final class MokhatabLoding extends MokhatabState {}

final class MokhatabSoccess extends MokhatabState {
  final List<ContactModel> items;
  MokhatabSoccess(this.items);
}

final class MokhatabEmpity extends MokhatabState {
  final String Emtymassage;
  MokhatabEmpity(this.Emtymassage);
}

final class MokhatabError extends MokhatabState {
  final String ErrorMassage;
  MokhatabError(this.ErrorMassage);
}
