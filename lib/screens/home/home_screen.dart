import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert'; // for json decoding

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool loading = false;
  List posts = []; // to store API data

  String link = "https://jsonplaceholder.typicode.com/posts";

  void getData() async {
    setState(() {
      loading = true;
    });

    try {
      // Add headers here
      final response = await http.get(
        Uri.parse(link),
        headers: {
          "Content-Type": "application/json",
          "Accept": "application/json",
          "User-Agent": "PostmanRuntime/7.28.4" // Helps bypass some 403 blocks
        },
      );

      if (response.statusCode == 200) {
        setState(() {
          posts = json.decode(response.body);
        });
        print('Data loaded: ${posts.length} items');
      } else {
        print('Failed to load data. Status: ${response.statusCode}');
      }
    } catch (e) {
      print('Error: $e');
    } finally {
      setState(() {
        loading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('API Integration'),
        backgroundColor: Colors.blue,
      ),
      body: loading
          ? const Center(child: CircularProgressIndicator())
          : posts.isEmpty
          ? Center(
        child: ElevatedButton(
          onPressed: getData,
          child: const Text('Fetch Posts'),
        ),
      )
          : ListView.builder(
        itemCount: posts.length,
        itemBuilder: (context, index) {
          final post = posts[index];
          return ListTile(
            title: Text(post['title']),
            subtitle: Text(post['body']),
          );
        },
      ),
    );
  }
}
