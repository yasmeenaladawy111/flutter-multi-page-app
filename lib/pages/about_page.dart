import 'package:flutter/material.dart';
import '../widgets/custom_drawer.dart';
import 'contact_page.dart';

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('About'),
        backgroundColor: Colors.green,
      ),
      drawer: const CustomDrawer(),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                'This is the About Page',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.green,
                ),
              ),
              const SizedBox(height: 30),
              const Icon(
                Icons.info,
                size: 60,
                color: Colors.green,
              ),
              const SizedBox(height: 30),
              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const ContactPage()),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                ),
                child: const Text(
                  'Go to Contact Page',
                  style: TextStyle(fontSize: 16),
                ),
              ),
              const SizedBox(height: 20),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  children: [
                    ListTile(
                      leading: Icon(Icons.navigation, color: Colors.green),
                      title: Text('Multi-page Navigation'),
                      subtitle: Text('Seamless page transitions'),
                    ),
                    ListTile(
                      leading: Icon(Icons.draw, color: Colors.green),
                      title: Text('Drawer Menu'),
                      subtitle: Text('Easy access to all pages'),
                    ),
                    ListTile(
                      leading: Icon(Icons.phone_android, color: Colors.green),
                      title: Text('Responsive Design'),
                      subtitle: Text('Works on all screen sizes'),
                    ),
                  ],
                ),
              ),
            ], // This closes the main Column children
          ),
        ),
      ),
    );
  }
}