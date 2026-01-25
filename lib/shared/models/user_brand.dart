import 'package:innov/shared/models/brand.model.dart';
import 'package:innov/shared/models/user.model.dart';

class UserBrand {
  final UserModel user;
  final BrandModel brandModel;

  UserBrand(this.user, this.brandModel);
}