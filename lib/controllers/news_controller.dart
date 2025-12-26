import 'package:get/get.dart';
import '../data/models/article_model.dart';
import '../data/services/api_service.dart';

class NewsController extends GetxController {
  final ApiService _apiService = ApiService();

  var isLoading = true.obs;
  var articles = <Article>[].obs;
  var currentCategory = ''.obs;

  @override
  void onInit() {
    super.onInit();
    fetchNews();
  }

  void fetchNews({String query = 'Bangladesh', String category = ''}) async {
    try {
      isLoading(true);
      currentCategory(category);
      var fetchedArticles = await _apiService.fetchNews(
        query: query,
        category: category,
      );
      articles.assignAll(fetchedArticles);
    } catch (e) {
      Get.snackbar('Error', e.toString());
    } finally {
      isLoading(false);
    }
  }

  void updateCategory(String category) {
    if (category == 'All') {
      fetchNews(category: '');
    } else {
      fetchNews(category: category.toLowerCase());
    }
  }

  void searchNews(String query) {
    if (query.isNotEmpty) {
      fetchNews(query: query);
    } else {
      // Reset to default
      fetchNews();
    }
  }
}
