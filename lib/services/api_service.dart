import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/product.dart';

class ApiService {
  static const String baseUrl = 'https://dummyjson.com';
  static List<Product>? _cache; // cache daftar produk (limit 100)
  static Map<int, Product> _byId = {}; // akses cepat per id
  // _lastFetch reserved for future TTL logic (keeping to show extensibility)

  Future<List<Product>> fetchProducts({
    int limit = 100,
    bool forceRefresh = false,
  }) async {
    if (!forceRefresh && _cache != null) return _cache!;
    final uri = Uri.parse('$baseUrl/products?limit=$limit');
    final res = await http.get(uri);
    if (res.statusCode == 200) {
      final data = jsonDecode(res.body) as Map<String, dynamic>;
      final List raw = data['products'] ?? [];
      final products = raw
          .map((e) => Product.fromJson(e as Map<String, dynamic>))
          .toList();
      _cache = products;
      _byId = {for (final p in products) p.id: p};
      // Timestamp ignored for now; add TTL logic later if needed.
      return products;
    } else {
      throw Exception('Failed to load products: ${res.statusCode}');
    }
  }

  Future<Product?> fetchProductById(int id) async {
    // jika sudah ada di cache
    if (_byId.containsKey(id)) return _byId[id];
    final uri = Uri.parse('$baseUrl/products/$id');
    final res = await http.get(uri);
    if (res.statusCode == 200) {
      final product = Product.fromJson(
        jsonDecode(res.body) as Map<String, dynamic>,
      );
      _byId[id] = product;
      // jika cache ada, tambahkan agar konsisten
      if (_cache != null && !_cache!.any((p) => p.id == id)) {
        _cache = [..._cache!, product];
      }
      return product;
    }
    return null;
  }

  Future<List<String>> fetchCategories() async {
    final uri = Uri.parse('$baseUrl/products/category-list');
    final res = await http.get(uri);
    if (res.statusCode == 200) {
      final data = jsonDecode(res.body);
      if (data is List) {
        return data.map((e) => e.toString()).toList();
      }
      return [];
    } else {
      throw Exception('Failed to load categories: ${res.statusCode}');
    }
  }

  Future<List<Product>> search(String query) async {
    final q = query.trim().toLowerCase();
    if (_cache == null) {
      await fetchProducts();
    }
    if (q.isEmpty) return _cache!;
    return _cache!.where((p) {
      return p.title.toLowerCase().contains(q) ||
          p.brand.toLowerCase().contains(q) ||
          p.description.toLowerCase().contains(q) ||
          p.category.toLowerCase().contains(q);
    }).toList();
  }

  Future<List<Product>> byCategory(String category) async {
    if (_cache == null) {
      await fetchProducts();
    }
    return _cache!.where((p) => p.category == category).toList();
  }
}
