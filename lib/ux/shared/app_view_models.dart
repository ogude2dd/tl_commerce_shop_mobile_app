import 'package:hello_world/ux/feature/cart/cart_view_model.dart';

// Newly added
AppViewModels appViewModels = AppViewModels();

class AppViewModels {
  AppViewModels(){
    initializeViewModels();
  }

  late CartViewModel cartViewModel;

  void initializeViewModels(){
    cartViewModel = CartViewModel();
  }
}
