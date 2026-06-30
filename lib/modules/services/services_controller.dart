import 'package:get/get.dart' hide Worker;
import '../../data/models/category.dart';
import '../../data/models/worker.dart';
import '../../data/repositories/services_repository.dart';

class ServicesController extends GetxController {
  var categories = <Category>[].obs;
  var workers = <Worker>[].obs;
  var isLoading = true.obs;
  var viewMode = 'list'.obs; // list or grid
  var activeFilter = 'All'.obs;
  var searchQuery = ''.obs;
  var selectedCategory = Rxn<int>();

  final ServicesRepository _servicesRepository = ServicesRepository();
  final filters = ['All', 'Top Rated', 'Nearest', 'Lowest Price'];

  @override
  void onInit() {
    super.onInit();
    final args = Get.arguments as Map<String, dynamic>?;
    if (args != null && args['category'] != null) {
      selectedCategory.value = args['category'] as int;
    }
    fetchCategoriesAndWorkers();
  }

  Future<void> fetchCategoriesAndWorkers() async {
    isLoading.value = true;
    try {
      final results = await Future.wait([
        _servicesRepository.getCategories(),
        _servicesRepository.getWorkers(
          categoryId: selectedCategory.value,
          query: searchQuery.value.isEmpty ? null : searchQuery.value,
        ),
      ]);

      categories.value = results[0] as List<Category>;
      workers.value = results[1] as List<Worker>;
    } catch (e) {
      Get.snackbar('Error', 'Failed to load data');
    } finally {
      isLoading.value = false;
    }
  }

  List<Worker> get processedWorkers {
    var processed = List<Worker>.from(workers);

    // Apply search filter
    if (searchQuery.value.isNotEmpty) {
      final query = searchQuery.value.toLowerCase();
      processed.sort((a, b) {
        final aStarts = a.name.toLowerCase().startsWith(query);
        final bStarts = b.name.toLowerCase().startsWith(query);
        if (aStarts && !bStarts) return -1;
        if (!aStarts && bStarts) return 1;
        return 0;
      });
    }

    // Apply active filter
    switch (activeFilter.value) {
      case 'Top Rated':
        processed.sort((a, b) => double.parse(b.rating).compareTo(double.parse(a.rating)));
        break;
      case 'Lowest Price':
        processed.sort((a, b) => double.parse(a.hourlyRate).compareTo(double.parse(b.hourlyRate)));
        break;
      default:
        // Default: sort by rating + trust score
        processed.sort((a, b) => 
          (double.parse(b.rating) + b.trustScore / 100)
              .compareTo(double.parse(a.rating) + a.trustScore / 100)
        );
    }

    return processed;
  }

  void toggleViewMode() {
    viewMode.value = viewMode.value == 'list' ? 'grid' : 'list';
  }

  void setFilter(String filter) {
    activeFilter.value = filter;
  }

  void onSearchChanged(String query) {
    searchQuery.value = query;
    // Debounce search
    Future.delayed(const Duration(milliseconds: 500), () {
      if (searchQuery.value == query) {
        fetchCategoriesAndWorkers();
      }
    });
  }

  void selectCategory(int? categoryId) {
    selectedCategory.value = categoryId;
    fetchCategoriesAndWorkers();
  }

  void navigateToWorkerDetail(int workerId) {
    Get.toNamed('/worker/$workerId');
  }

  void goBack() {
    Get.back();
  }
}
