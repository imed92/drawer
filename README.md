# Projet Drawer + Navigation

Projet Flutter avec une navigation simple via un Drawer.

## Getting Started

Voici une version propre et découpée d'une app Flutter (drawer + pages séparées) avec navigation nommée cohérente et sans duplication de logique.

### Arborescence
```text
lib/
  main.dart
  pages/
    home_page.dart
    second_page.dart
    third_page.dart
  widgets/
    app_drawer.dart
```

### `lib/main.dart`
```dart
import 'package:flutter/material.dart';
import 'pages/home_page.dart';
import 'pages/second_page.dart';
import 'pages/third_page.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Drawer Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorSchemeSeed: Colors.blue,
        useMaterial3: true,
      ),
      initialRoute: '/',
      routes: {
        '/': (_) => const MyHomePage(),
        '/second': (_) => const SecondPage(),
        '/third': (_) => const ThirdPage(),
      },
    );
  }
}
```

### `lib/widgets/app_drawer.dart`
```dart
import 'package:flutter/material.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  void _go(BuildContext context, String route) {
    // Ferme le drawer puis remplace la route courante pour éviter d'empiler
    Navigator.pop(context);
    final current = ModalRoute.of(context)?.settings.name;
    if (current == route) return;
    Navigator.pushReplacementNamed(context, route);
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          const DrawerHeader(
            decoration: BoxDecoration(color: Colors.blue),
            child: Text(
              'Drawer Header',
              style: TextStyle(color: Colors.white, fontSize: 24),
            ),
          ),
          ListTile(
            title: const Text('Home'),
            onTap: () => _go(context, '/'),
          ),
          ListTile(
            title: const Text('Second Page'),
            onTap: () => _go(context, '/second'),
          ),
          ListTile(
            title: const Text('Third Page'),
            onTap: () => _go(context, '/third'),
          ),
        ],
      ),
    );
  }
}
```

### `lib/pages/home_page.dart`
```dart
import 'package:flutter/material.dart';
import '../widgets/app_drawer.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Flutter Drawer Demo')),
      drawer: const AppDrawer(),
      body: const Center(
        child: Text('Welcome to Flutter Drawer Demo'),
      ),
    );
  }
}
```

### `lib/pages/second_page.dart`
```dart
import 'package:flutter/material.dart';
import '../widgets/app_drawer.dart';

class SecondPage extends StatelessWidget {
  const SecondPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Second Page')),
      drawer: const AppDrawer(),
      body: const Center(
        child: Text('This is the second page'),
      ),
    );
  }
}
```

### `lib/pages/third_page.dart`
```dart
import 'package:flutter/material.dart';
import '../widgets/app_drawer.dart';

class ThirdPage extends StatelessWidget {
  const ThirdPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Third Page')),
      drawer: const AppDrawer(),
      body: const Center(
        child: Text('This is the third page'),
      ),
    );
  }
}
```

---

- Drawer réutilisable (`AppDrawer`) pour toutes les pages.  
- Navigation nommée et `pushReplacementNamed` pour éviter d’empiler des copies en changeant d’onglet via le drawer.  
- `const` partout où possible, Material 3 activé, structure claire.
