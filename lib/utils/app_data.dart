// all the data for the cafe screens, kept in one place.
// a list of maps: one map = one cafe.
// TODO: check the hours, rating, price range, specialty and description of each cafe
class AppData {
  static const List<Map<String, dynamic>> cafes = [
    {
      'name': 'Blacky Coffee',
      'image': 'assets/images/blacky.jpg',
      'area': 'Serdang',
      'hours': '9 AM - 10 PM', // TODO
      'rating': '4.5', // TODO
      'price_range': 'RM 10-20', // TODO
      'specialty': 'Iced Latte', // TODO
      'cafe_no': 'C101',
      'description':
      'A coffee spot in Serdang. Replace this with a short description of the cafe.', // TODO
    },
    {
      'name': 'Nouki Cafe',
      'image': 'assets/images/nouki.jpg',
      'area': 'Kuantan',
      'hours': '10 AM - 10 PM', // TODO
      'rating': '4.5', // TODO
      'price_range': 'RM 10-25', // TODO
      'specialty': 'Matcha Latte', // TODO
      'cafe_no': 'C102',
      'description':
      'A cafe in Kuantan. Replace this with a short description of the cafe.', // TODO
    },
    {
      'name': 'Hakamis Gourmet',
      'image': 'assets/images/hakamis.jpg',
      'area': 'Kuantan',
      'hours': '11 AM - 11 PM', // TODO
      'rating': '4.5', // TODO
      'price_range': 'RM 15-30', // TODO
      'specialty': 'Signature Dish', // TODO
      'cafe_no': 'C103',
      'description':
      'A gourmet cafe in Kuantan. Replace this with a short description of the cafe.', // TODO
    },
    {
      'name': 'Mee Kicap Ipoh',
      'image': 'assets/images/meekicapipoh.jpg',
      'area': 'Seri Kembangan',
      'hours': '8 AM - 9 PM', // TODO
      'rating': '4.5', // TODO
      'price_range': 'RM 8-15', // TODO
      'specialty': 'Mee Kicap', // TODO
      'cafe_no': 'C104',
      'description':
      'A local favourite in Seri Kembangan. Replace this with a short description of the cafe.', // TODO
    },
  ];
}