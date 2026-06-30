import 'package:get/get.dart' hide Worker;
import '../../data/models/category.dart';
import '../../data/models/worker.dart';
import '../../data/repositories/services_repository.dart';

class HomeController extends GetxController {
  var categories = <Category>[].obs;
  var topWorkers = <Worker>[].obs;
  var recommendedWorkers = <Worker>[].obs;
  var isLoading = true.obs;

  final ServicesRepository _servicesRepository = ServicesRepository();

  @override
  void onInit() {
    super.onInit();
    fetchCategoriesAndWorkers();
  }

  Future<void> fetchCategoriesAndWorkers() async {
    isLoading.value = true;
    try {
      final results = await Future.wait([
        _servicesRepository.getCategories(),
        _servicesRepository.getWorkers(),
      ]);

      categories.value = results[0] as List<Category>;
      final allWorkers = results[1] as List<Worker>;

      // Sort by rating for top rated
      final sortedWorkers = List<Worker>.from(allWorkers)
        ..sort((a, b) => double.parse(b.rating).compareTo(double.parse(a.rating)));
      topWorkers.value = sortedWorkers.take(5).toList();

      // Take first 3 for recommended
      recommendedWorkers.value = allWorkers.take(3).toList();
    } catch (e) {
      Get.snackbar('Error', 'Failed to load data');
    } finally {
      isLoading.value = false;
    }
  }

  void navigateToServices({int? categoryId}) {
    if (categoryId != null) {
      Get.toNamed('/services', arguments: {'category': categoryId});
    } else {
      Get.toNamed('/services');
    }
  }

  void navigateToWorkerDetail(int workerId) {
    Get.toNamed('/worker/$workerId');
  }
}
