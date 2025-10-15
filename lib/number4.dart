import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Destinations Explorer',
      home: DestinationsPage(),
    );
  }
}

class DestinationsPage extends StatelessWidget {
  final List<Map<String, String>> places = [
    {'name': 'Paris', 'location': 'France'},
    {'name': 'Tokyo', 'location': 'Japan'},
    {'name': 'New York', 'location': 'USA'},
    {'name': 'Sydney', 'location': 'Australia'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Destinations Explorer'),
      ),
      body: ListView.builder(
        itemCount: places.length,
        itemBuilder: (context, index) {
          final place = places[index];
          final name = place['name']!;
          final location = place['location']!;

          return Card(
            child: ListTile(
              leading: const Icon(Icons.location_on),
              title: Text(name),
              subtitle: Text(location),
              trailing: ElevatedButton(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Showing details for $name, $location.')),
                  );
                },
                child: const Text('See More'),
              ),
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('You chose $name, $location!')),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
