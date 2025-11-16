import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fake_online_store/repoistory/api_respository.dart';
import 'package:fake_online_store/models/item_model.dart';
import 'package:fake_online_store/viewmodel/item_bloc/item_event.dart';
import 'package:fake_online_store/viewmodel/item_bloc/item_state.dart';

class ItemBloc extends Bloc<ItemEvent, ItemState> {
  final ApiRepository api;

  ItemBloc(this.api) : super(ItemInitial()) {
    on<LoadProducts>((event, emit) async {
      emit(ItemLoading());

      final productsJson = await api.getItems();

      if (productsJson != null) {
        final products = productsJson.map((item) => ItemModel.fromJson(item)).toList();
        emit(ItemLoaded(products));
      } 
      else {
        emit(ItemError("Failed to load products"));
      }
    }
    );
  }
}
