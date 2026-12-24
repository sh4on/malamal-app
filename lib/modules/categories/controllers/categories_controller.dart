import 'package:get/get.dart';
import '../../../core/constants/app_api.dart';
import '../../../core/services/network_service.dart';
import '../../../data/models/home_model.dart';

/// categories controller — fetches all categories directly from the category API
class CategoriesController extends GetxController {
  // reactive list of all categories from category/categories api
  final RxList<CategoryModel> categories = <CategoryModel>[].obs;
  final Rx<RxStatus> status = Rx<RxStatus>(RxStatus.loading());

  @override
  void onInit() {
    super.onInit();
    // fetch categories directly on controller initialization
    fetchCategories();
  }

  /// fetch all categories from the category/categories API endpoint
  Future<void> fetchCategories() async {
    status.value = RxStatus.loading();

    final result = await NetworkService.instance.get(AppApi.categories);

    if (result.isSuccess && result.data != null) {
      try {
        final Map<String, dynamic> responseMap =
            result.data as Map<String, dynamic>;
        final List<dynamic>? dataList = responseMap['data'] as List<dynamic>?;

        if (dataList == null) {
          status.value = RxStatus.error('Invalid response from server.');
          return;
        }

        final List<CategoryModel> fetchedCategories = dataList
            .map((e) => CategoryModel.fromJson(e as Map<String, dynamic>))
            .toList();

        categories.assignAll(fetchedCategories);
        status.value =
            categories.isEmpty ? RxStatus.empty() : RxStatus.success();
      } catch (e) {
        status.value = RxStatus.error('Failed to parse categories.');
      }
    } else {
      status.value = RxStatus.error(
        result.message ?? 'Failed to load categories.',
      );
    }
  }
}
