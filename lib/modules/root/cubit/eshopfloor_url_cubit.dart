import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:your_api_call.dart';

import 'eshopfloor_state.dart';

class EShopFloorCubit extends Cubit<EShopFloorState> {
  EShopFloorCubit() : super(EShopFloorState());

  Future<void> fetchEShopFloorUrl(String email) async {
    emit(state.copyWith(loading: true));

    try {
      final response = await YourApiCall.getEShopFloorUrl(email);
      if (response.statusCode == 200) {
        final url = response.data['url']; // Adjust this based on your response structure
        emit(state.copyWith(url: url, loading: false));
      } else {
        emit(state.copyWith(loading: false));
        // Handle error condition
      }
    } catch (e) {
      emit(state.copyWith(loading: false));
      // Handle error condition
    }
  }
}
