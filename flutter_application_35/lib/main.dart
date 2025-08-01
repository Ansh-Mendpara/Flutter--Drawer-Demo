import 'package:flutter/material.dart';
import 'home.dart';
import 'about.dart';
import 'contact.dart';

void main() {
  runApp(MaterialApp(title: "Navigation Drawer", home: MyApp()));
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Navigation Drawer")),
      body: const Center(child: Text("Welcome to Main Page")),
      drawer: Drawer(
        child: ListView(
          children: [
            const UserAccountsDrawerHeader(
              currentAccountPicture: CircleAvatar(
                backgroundImage: NetworkImage(
                  'https://t3.ftcdn.net/jpg/14/02/35/66/240_F_1402356679_Cc8rBCW6JI7tNxRlTaNX4kr7cwIIjwp1.jpg',
                ),
              ),
              accountEmail: Text('ansh@gmail.com'),
              accountName: Text(
                'Ansh Mendpara',
                style: TextStyle(fontSize: 24.0),
              ),
              arrowColor: Colors.white,
              decoration: BoxDecoration(color: Color.fromARGB(221, 54, 40, 40)),
            ),

            ListTile(
              leading: const Icon(Icons.home),
              title: const Text("Home"),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const HomePage()),
                );
              },
            ),

            ListTile(
              leading: const Icon(Icons.account_box),
              title: const Text("About"),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const AboutPage()),
                );
              },
            ),

            ListTile(
              leading: const Icon(Icons.contact_mail),
              title: const Text("Contact"),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const ContactPage()),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
