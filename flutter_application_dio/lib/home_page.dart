import 'package:flutter/material.dart';
import 'package:flutter_application_dio/api_service.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});
  @override
  State<StatefulWidget> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final ApiService _api = ApiService();
  //List<dynamic> posts = [];

  //getUsers()
  List<dynamic> users = [];
  bool loading = true;

  @override
  void initState() {
    super.initState();
    //Carga de datos
    loadData();
  }

  Future<void> loadData() async {
    //final result = await _api.getPosts();

    //getUsers()
    final result2 = await _api.getUsers();

    setState(() {
      //posts = result;

      //getUsers()
      users = result2;
      loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Demo con DIO")),
      body: loading
    ? const Center(child: CircularProgressIndicator())
    : ListView.builder(
        itemCount: users.length,
        itemBuilder: (context, index) {
          final user = users[index];
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            child: ListTile(
              leading: const Icon(Icons.person, color: Colors.blueAccent),
              title: Text(user['name'] ?? ''),
              subtitle: Text(user['email'] ?? ''),
            ),
          );
        },
      ),

    );
  }
}



/*
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Demo con DIO")),
      body: loading
          ? Center(child: CircularProgressIndicator())
          : ListView.builder(
              itemCount: posts.length,
              itemBuilder: (context, index) {
                final item = posts[index];
                return ListTile(
                  title: Text(item['title']),
                  subtitle: Text(item['body']),
                );
              },
            ),
            
    );
  }
  
}
*/