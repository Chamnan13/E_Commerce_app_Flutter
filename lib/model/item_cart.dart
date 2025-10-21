class Phone {
  String id;
  final String name;
  final String image;
  final double price;
  final String rate;
  final String category;

  Phone({
    required this.image,
    required this.name,
    required this.price,
    required this.rate,
    required this.id,
    required this.category,
  });

  get quantity => null;
  get product => null;
}

List<Phone> favoritePhone = [];
List<Phone> item = [];

List<Phone> phoneList = [
  Phone(
    image:
        "assets/images/apple-iphone-14-pro-max-128gb-deep-purple-mobile-phone-500x500.webp",
    name: "iPhone 16 Pro Max",
    price: 1899,
    rate: "6.5",
    id: '',
    category: '',
  ),
  Phone(
    image: "assets/images/310637_0_xe21yl.webp",
    name: "iPhone 15 Pro Max",
    price: 1600,
    rate: "8.5",
    id: '',
    category: '',
  ),
  Phone(
    image: "assets/images/s-l400.png",
    name: "iPhone 16 Pro Max",
    price: 1800,
    rate: "5.5",
    id: '',
    category: '',
  ),
  Phone(
    image: "assets/images/res_e016597ed76974d38ac9e82ac69887ca.png",
    name: "iPhone 15 Pro Max",
    price: 1600,
    rate: "9.5",
    id: '',
    category: '',
  ),
  Phone(
    image: "assets/images/8073621.png",
    name: "iPhone 14 Pro Max",
    price: 1300,
    rate: "4.5",
    id: '',
    category: '',
  ),
  Phone(
    image: "assets/images/White_i_Phone_16_Pro_4526d838ab.webp",
    name: "iPhone 14 Pro Max",
    price: 1400,
    rate: "6.5",
    id: '',
    category: '',
  ),
];
