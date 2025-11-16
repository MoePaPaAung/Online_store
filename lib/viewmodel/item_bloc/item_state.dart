import 'package:fake_online_store/models/item_model.dart';
import 'package:equatable/equatable.dart';

abstract class ItemState extends Equatable {
  @override
  List<Object?> get props => [];
}

class ItemInitial extends ItemState {}

class ItemLoading extends ItemState {}

class ItemLoaded extends ItemState {
  final List<ItemModel> item;

  ItemLoaded(this.item);

  @override
  List<Object?> get props => [item];
}

class ItemError extends ItemState {
  final String message;

  ItemError(this.message);

  @override
  List<Object?> get props => [message];
}
