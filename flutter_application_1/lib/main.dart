import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Ứng Dụng Tin Tức',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const NewsScreen(),
    );
  }
}

class NewsScreen extends StatefulWidget {
  const NewsScreen({super.key});

  @override
  State<NewsScreen> createState() => _NewsScreenState();
}

class _NewsScreenState extends State<NewsScreen> {
  List news = [];
  bool isLoading = true;
  String errorMessage = ''; 

  // Hàm gọi API lấy danh sách tin tức
  Future<void> fetchNews() async {
    try {
      // Đã đổi sang link API khác (dummyjson) an toàn hơn, không bị chặn 403
      final response = await http.get(Uri.parse('https://dummyjson.com/posts'));
      
      if (response.statusCode == 200) {
        setState(() {
          // Lấy mảng 'posts' từ dữ liệu trả về
          news = json.decode(response.body)['posts'];
          isLoading = false;
        });
      } else {
        setState(() {
          errorMessage = 'Lỗi máy chủ API: ${response.statusCode}';
          isLoading = false;
        });
      }
    } catch (e) {
      setState(() {
        errorMessage = 'Không thể kết nối mạng. Lỗi chi tiết: $e';
        isLoading = false;
      });
    }
  }

  @override
  void initState() {
    super.initState();
    fetchNews(); 
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Tin Tức Mới Nhất"),
        centerTitle: true,
      ),  
      body: isLoading
          ? const Center(child: CircularProgressIndicator()) 
          : errorMessage.isNotEmpty
              ? Center(
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Text(
                      errorMessage,
                      textAlign: TextAlign.center,
                      style: const TextStyle(color: Colors.red, fontSize: 16, fontWeight: FontWeight.bold),
                    ),
                  ),
                )
              : ListView.builder(
                  itemCount: news.length,
                  itemBuilder: (context, index) {
                    return Card(
                      margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                      elevation: 2,
                      child: ListTile(
                        contentPadding: const EdgeInsets.all(10),
                        title: Text(
                          news[index]['title'].toString().toUpperCase(),
                          style: const TextStyle(fontWeight: FontWeight.bold),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                        subtitle: Padding(
                          padding: const EdgeInsets.only(top: 8.0),
                          child: Text(
                            news[index]['body'].toString(),
                            maxLines: 3,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        leading: const Icon(Icons.article, color: Colors.blue, size: 40),
                      ),
                    );
                  },
                ),
    );
  } 
}