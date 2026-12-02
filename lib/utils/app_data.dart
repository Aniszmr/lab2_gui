// all the data for the menu screens, kept in one place.
// it's a list of maps: one map = one drink (like the ticket list in the video)
class AppData {
  static const List<Map<String, dynamic>> drinks = [
    {
      'name': 'Iced Latte',
      'image': 'assets/images/coffee1.jpg',
      'size': 'Large',
      'price': 12,
      'order_no': '1021',
      'pickup': '5 min',
      'milk': 'Oat milk',
      'sweetness': '50%',
      'description':
      'Smooth espresso poured over cold milk and ice. Refreshing and easy to drink at any time of the day.',
    },
    {
      'name': 'Matcha Latte',
      'image': 'assets/images/coffee2.jpg',
      'size': 'Medium',
      'price': 14,
      'order_no': '1022',
      'pickup': '8 min',
      'milk': 'Fresh milk',
      'sweetness': '30%',
      'description':
      'Creamy matcha whisked with milk. A little sweet, a little earthy, and very smooth.',
    },
    {
      'name': 'Caramel Macchiato',
      'image': 'assets/images/coffee1.jpg',
      'size': 'Large',
      'price': 15,
      'order_no': '1023',
      'pickup': '6 min',
      'milk': 'Fresh milk',
      'sweetness': '70%',
      'description':
      'Espresso with steamed milk and a drizzle of caramel on top. Sweet and comforting.',
    },
    {
      'name': 'Americano',
      'image': 'assets/images/coffee2.jpg',
      'size': 'Medium',
      'price': 9,
      'order_no': '1024',
      'pickup': '3 min',
      'milk': 'No milk',
      'sweetness': '0%',
      'description':
      'Espresso topped with hot water. Simple, strong and perfect for a quick wake up.',
    },
    {
      'name': 'Mocha',
      'image': 'assets/images/coffee1.jpg',
      'size': 'Small',
      'price': 13,
      'order_no': '1025',
      'pickup': '7 min',
      'milk': 'Oat milk',
      'sweetness': '60%',
      'description':
      'Espresso, chocolate and steamed milk in one cup. Great when you want something rich.',
    },
  ];
}