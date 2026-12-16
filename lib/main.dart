import 'package:flutter/material.dart';
import 'screens/all_tickets_screen.dart';
import 'screens/drink_detail_screen.dart';
import 'screens/drinks_grid_screen.dart';
import 'screens/menu_screen.dart';
import 'screens/search_screen.dart';
import 'screens/ticket_detail_screen.dart';
import 'utils/app_routes.dart';
import 'screens/profile_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false, // remove the debug ribbon
      title: 'Cafe Finder',
      theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.brown),
      home: const MainShell(),
      // named routes: Navigator.pushNamed(context, name) opens these
      routes: {
        AppRoutes.allTickets: (context) => const AllTicketsScreen(),
        AppRoutes.ticketDetail: (context) => const TicketDetailScreen(),
        AppRoutes.allDrinks: (context) => const DrinksGridScreen(),
        AppRoutes.drinkDetail: (context) => const DrinkDetailScreen(),
      },
    );
  }
}

// holds the bottom bar and switches between the tabs
class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  // which tab is selected (0 = Home)
  int _selectedIndex = 0;

  // one page per tab, same order as the bar items below
  final List<Widget> _pages = const [
    GalleryPage(),
    MenuScreen(),
    SearchScreen(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // IndexedStack keeps every page alive, so the gallery doesn't reset
      body: IndexedStack(index: _selectedIndex, children: _pages),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.brown,
        unselectedItemColor: Colors.black45,
        // when a tab is tapped, remember it and redraw
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.local_cafe), label: 'Cafes'),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Search'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}

// temporary page for the tab I haven't built yet
class PlaceholderPage extends StatelessWidget {
  final String title;

  const PlaceholderPage({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F0E8),
      appBar: AppBar(
        title: Text(title),
        backgroundColor: const Color(0xFFEADBC8),
      ),
      body: Center(
        child: Text(
          '$title page coming soon',
          style: const TextStyle(fontSize: 18),
        ),
      ),
    );
  }
}

// ---------- Lab 2 part: the coffee gallery (Home tab) ----------

// one coffee photo + its caption
class CoffeeItem {
  final String image;
  final String title;

  const CoffeeItem(this.image, this.title);
}

// stateful because the dots change when I swipe
class GalleryPage extends StatefulWidget {
  const GalleryPage({super.key});

  @override
  State<GalleryPage> createState() => _GalleryPageState();
}

class _GalleryPageState extends State<GalleryPage> {
  // to add a photo: put it in assets/images then add a line here
  static const List<CoffeeItem> items = [
    CoffeeItem('assets/images/coffee1.jpg', 'Rise & Brew'),
    CoffeeItem('assets/images/coffee2.jpg', 'Latte Time'),
    CoffeeItem('assets/images/coffee3.jpg', 'Coffee Break'),
  ];

  static const String quote = 'Good days start with good coffee.';

  // 0.8 so you can see a bit of the next card
  final PageController _controller = PageController(viewportFraction: 0.8);

  // which photo I'm on right now
  int _current = 0;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F0E8),
      appBar: AppBar(
        title: const Text('Lab 2: Flutter GUI'),
        backgroundColor: const Color(0xFFEADBC8),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // heading
          const Padding(
            padding: EdgeInsets.fromLTRB(20, 20, 20, 12),
            child: Text(
              'Coffee Gallery',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Color(0xFF4E342E),
              ),
            ),
          ),

          // quote box
          Container(
            width: double.infinity,
            margin: const EdgeInsets.fromLTRB(20, 0, 20, 16),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFFEADBC8),
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(Icons.format_quote, color: Colors.brown),
                    SizedBox(width: 8),
                    Text(
                      'Quote of the day',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF4E342E),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 8),
                Text(
                  quote,
                  style: TextStyle(
                    fontSize: 16,
                    fontStyle: FontStyle.italic,
                    color: Color(0xFF4E342E),
                  ),
                ),
              ],
            ),
          ),

          // swipe left/right to change photo
          Expanded(
            child: PageView.builder(
              controller: _controller,
              itemCount: items.length,
              // update _current so the dots follow
              onPageChanged: (index) {
                setState(() {
                  _current = index;
                });
              },
              itemBuilder: (context, index) {
                final item = items[index];
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  child: Center(
                    // photos are 3:4 so keep the card the same
                    child: AspectRatio(
                      aspectRatio: 3 / 4,
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(20),
                        // stack = caption sits on top of the photo
                        child: Stack(
                          fit: StackFit.expand,
                          children: [
                            Image.asset(item.image, fit: BoxFit.cover),
                            Positioned(
                              left: 0,
                              right: 0,
                              bottom: 0,
                              child: Container(
                                padding: const EdgeInsets.all(16),
                                color: Colors.black54,
                                child: Text(
                                  item.title,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),

          // dots at the bottom, the long one is the current photo
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                items.length,
                    (i) => AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  width: _current == i ? 20 : 8,
                  height: 8,
                  decoration: BoxDecoration(
                    color: _current == i ? Colors.brown : Colors.brown.shade200,
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}