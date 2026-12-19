import 'package:flutter/material.dart';

void main() => runApp(const AssignmentApp());

class AssignmentApp extends StatelessWidget {
  const AssignmentApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'Explore Rwanda',
    debugShowCheckedModeBanner: false,
    theme: ThemeData(colorScheme: ColorScheme.fromSeed(seedColor: Colors.green), useMaterial3: true),
    home: const HomePage(),
  );
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Explore Rwanda'), backgroundColor: Colors.green, foregroundColor: Colors.white),
    body: ListView(padding: const EdgeInsets.all(16), children: [
      ClipRRect(borderRadius: BorderRadius.circular(14), child: Image.asset('assets/images/home.jpg', height: 220, width: double.infinity, fit: BoxFit.cover)),
      const SizedBox(height: 18),
      const Text('Discover Beautiful Places', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
      const SizedBox(height: 8),
      const Text('Explore amazing destinations, connect with people, and share your favourite experiences. This application demonstrates Flutter layout widgets and page navigation.', style: TextStyle(fontSize: 16, height: 1.5)),
      const SizedBox(height: 18),
      const ButtonSection(),
    ]),
  );
}

class ButtonSection extends StatelessWidget {
  const ButtonSection({super.key});
  @override
  Widget build(BuildContext context) => Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly, children: [
    NavigationButton(icon: Icons.call, label: 'CALL', onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const CallPage()))),
    NavigationButton(icon: Icons.route, label: 'ROUTE', onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const RoutePage()))),
    NavigationButton(icon: Icons.share, label: 'SHARE', onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const SharePage()))),
  ]);
}

class NavigationButton extends StatelessWidget {
  final IconData icon; final String label; final VoidCallback onTap;
  const NavigationButton({super.key, required this.icon, required this.label, required this.onTap});
  @override
  Widget build(BuildContext context) => TextButton(onPressed: onTap, child: Column(mainAxisSize: MainAxisSize.min, children: [
    Icon(icon, size: 30, color: Colors.green), const SizedBox(height: 5),
    Text(label, style: const TextStyle(color: Colors.green, fontWeight: FontWeight.bold)),
  ]));
}

class CallPage extends StatelessWidget {
  const CallPage({super.key});
  static const contacts = [
    ('John Smith', '+250 788 123 456'), ('Michael Brown', '+250 788 234 567'),
    ('David Wilson', '+250 788 345 678'), ('James Anderson', '+250 788 456 789'),
    ('Robert Thomas', '+250 788 567 890'), ('Daniel Martin', '+250 788 678 901'),
    ('William Taylor', '+250 788 789 012'), ('Joseph White', '+250 788 890 123'),
  ];
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Call Contacts'), backgroundColor: Colors.green, foregroundColor: Colors.white),
    body: ListView.builder(padding: const EdgeInsets.all(12), itemCount: contacts.length, itemBuilder: (context,index) {
      final contact=contacts[index];
      return Card(child: ListTile(
        leading: const CircleAvatar(backgroundColor: Colors.green, child: Icon(Icons.person,color: Colors.white)),
        title: Text(contact.$1, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(contact.$2), trailing: const Icon(Icons.call,color: Colors.green),
      ));
    }),
  );
}

class RoutePage extends StatelessWidget {
  const RoutePage({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Route Page'), backgroundColor: Colors.green, foregroundColor: Colors.white),
    body: ListView(padding: const EdgeInsets.all(16), children: [
      ClipRRect(borderRadius: BorderRadius.circular(12), child: Image.asset('assets/images/route.jpg', height: 260, width: double.infinity, fit: BoxFit.cover)),
      const SizedBox(height: 18),
      const Text('Explore Your Route', style: TextStyle(fontSize: 23, fontWeight: FontWeight.bold)),
      const SizedBox(height: 8),
      const Text('This page represents the route section of the application. It includes a local image and information about exploring a destination.', style: TextStyle(fontSize: 16, height: 1.5)),
      const ListTile(leading: Icon(Icons.location_on,color: Colors.green), title: Text('Destination'), subtitle: Text('Choose a place to explore in Rwanda.')),
    ]),
  );
}

class SharePage extends StatelessWidget {
  const SharePage({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Share Page'), backgroundColor: Colors.green, foregroundColor: Colors.white),
    body: ListView(padding: const EdgeInsets.all(16), children: [
      ClipRRect(borderRadius: BorderRadius.circular(12), child: Image.asset('assets/images/share.jpg', height: 260, width: double.infinity, fit: BoxFit.cover)),
      const SizedBox(height: 18),
      const Text('Share Your Experience', style: TextStyle(fontSize: 23, fontWeight: FontWeight.bold)),
      const SizedBox(height: 8),
      const Text('Share your favourite places and experiences with friends. This page demonstrates a separate page with a local image.', style: TextStyle(fontSize: 16, height: 1.5)),
      const SizedBox(height: 16),
      FilledButton.icon(onPressed: () => ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Thanks for sharing!'))), icon: const Icon(Icons.share), label: const Text('Share')),
    ]),
  );
}
