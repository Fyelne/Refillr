import 'package:stall_inventory/features/list/presentation/controllers/controller_base.dart';

abstract class EditControllerBase<T> extends ControllerBase<T> {
  EditControllerBase(super.repository);

  Future<void> quickEdit(T item, {int delta = 1});
}
