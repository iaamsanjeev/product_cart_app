class Product {
  final int id;
  final String name;
  final String image;
  final double price;

  Product(
      {required this.id,
      required this.name,
      required this.image,
      required this.price});
}

List<Product> products = [
  Product(
      id: 1,
      name: "Laptop",
      image:
          "https://images.unsplash.com/photo-1511385348-a52b4a160dc2?q=80&w=907&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
      price: 80000),
  Product(
      id: 2,
      name: "Phone",
      image:
          "https://images.pexels.com/photos/1092644/pexels-photo-1092644.jpeg",
      price: 50000),
  Product(
      id: 3,
      name: "Headphones",
      image:
          "https://plus.unsplash.com/premium_photo-1678099940967-73fe30680949?w=500&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8NXx8aGVhZHBob25lc3xlbnwwfHwwfHx8MA%3D%3D",
      price: 2000),
];
