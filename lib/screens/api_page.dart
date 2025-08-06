import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import '../widgets/user_model.dart';

class ApiPage extends StatefulWidget {
  const ApiPage({Key? key}) : super(key: key);

  @override
  _ApiPageState createState() => _ApiPageState();
}

class _ApiPageState extends State<ApiPage> {
  List<User> users = [];
  bool isLoading = false;
  String error = '';

  @override
  void initState() {
    super.initState();
    fetchUsers();
  }

  Future<void> fetchUsers() async {
    setState(() {
      isLoading = true;
      error = '';
    });
    try {
      final response = await http.get(Uri.parse('https://reqres.in/api/users?page=1'));
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final List<dynamic> userList = data['data'];
        users = userList.map((e) => User.fromJson(e)).toList();
      } else {
        error = 'Error al obtener usuarios';
      }
    } catch (e) {
      error = 'Error de red: $e';
    } finally {
      setState(() {
        isLoading = false;
      });
    }
  }

  Future<void> createUser() async {
    final response = await http.post(
      Uri.parse('https://reqres.in/api/users'),
      body: {'name': 'Danny', 'job': 'Developer'},
    );
    if (response.statusCode == 201) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Usuario creado correctamente')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Consumo de API')),
      body: isLoading
          ? Center(child: CircularProgressIndicator())
          : error.isNotEmpty
              ? Center(child: Text(error))
              : ListView.builder(
                  itemCount: users.length,
                  itemBuilder: (context, index) {
                    final user = users[index];
                    return ListTile(
                      leading: CircleAvatar(backgroundImage: NetworkImage(user.avatar)),
                      title: Text(user.name),
                      subtitle: Text(user.email),
                    );
                  },
                ),
      floatingActionButton: FloatingActionButton(
        onPressed: createUser,
        child: Icon(Icons.send),
        tooltip: 'Crear usuario (POST)',
      ),
    );
  }
}
