import 'dart:async';
import 'package:dots_indicator/dots_indicator.dart';
import 'package:final_project/screens/bottomnavbar/cart.dart';
import 'package:final_project/screens/bottomnavbar/homemodel.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final PageController _pageController = PageController();
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 3), (timer) {
      if (_pageController.hasClients) {
        final nextPage = (_pageController.page?.toInt() ?? 0) + 1;
        _pageController.animateToPage(
          nextPage % offers.length,
          duration: const Duration(milliseconds: 500),
          curve: Curves.easeInOut,
        );
      }
    });
  }

  int index = 0;
  int number = 1;

  @override
  void dispose() {
    _timer?.cancel();
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Center(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.all(10),
                child: SizedBox(
                  height: 180,
                  child: PageView.builder(
                    controller: _pageController,
                    itemCount: offers.length,
                    itemBuilder: (context, index) {
                      final offer = offers[index];
                      return Container(
                        margin: const EdgeInsets.symmetric(horizontal: 10),
                        decoration: BoxDecoration(
                          color: Color(0xffA4A1AC),
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Stack(
                          children: [
                            Positioned(
                              top: 0,
                              right: 0,
                              bottom: 0,
                              child: Image.asset(
                                offer.imageUrl,
                                height: 100,
                                fit: BoxFit.cover,
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.all(20),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Special Offer',
                                    style: TextStyle(
                                      fontSize: 28,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.black,
                                    ),
                                  ),
                                  Text(
                                    offer.discount,
                                    style: const TextStyle(
                                      fontSize: 22,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),

                                  const SizedBox(height: 10),
                                  ElevatedButton(
                                    onPressed: () {},
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: Color(0xff54408C),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(30),
                                      ),
                                    ),
                                    child: const Text(
                                      'Order Now',
                                      style: TextStyle(
                                        fontSize: 16,
                                        color: Colors.white,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
              ),
              Align(
                alignment: .bottomCenter,
                child: DotsIndicator(
                  dotsCount: offers.length,
                  position: index.toDouble(),
                  animationDuration: Duration(milliseconds: 500),
                  decorator: DotsDecorator(
                    size: const Size.square(9.0),
                    activeSize: const Size(18.0, 9.0),
                    activeShape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(5.0),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 20),

              _buildSectionTitle('Top of Week', 'See all'),
              SizedBox(
                height: 240,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 15),
                  itemCount: topBooks.length,
                  itemBuilder: (context, index) {
                    final book = topBooks[index];
                    return GestureDetector(
                      onTap: () {
                        showModalBottomSheet(
                          isDismissible: false,
                          context: context,
                          builder: (context) {
                            return Expanded(
                              child: ListView(
                                children: [
                                  Container(
                                    width: .infinity,
                                    height: 800,
                                    color: Colors.white,
                                    child: Padding(
                                      padding: const EdgeInsets.all(20),
                                      child: Column(
                                        spacing: 10,
                                        mainAxisAlignment: .start,
                                        crossAxisAlignment: .center,
                                        children: [
                                          Container(
                                            height: 5,
                                            width: 50,
                                            decoration: BoxDecoration(
                                              color: Colors.grey[500],
                                              borderRadius:
                                                  BorderRadius.circular(5),
                                            ),
                                          ),

                                          Image.asset(
                                            topBooks[index].imageUrl,
                                            height: 180,
                                            width: 200,
                                            fit: BoxFit.fitHeight,
                                          ),
                                          Column(
                                            crossAxisAlignment: .start,
                                            spacing: 5,
                                            children: [
                                              Row(
                                                children: [
                                                  Text(
                                                    topBooks[index].title,
                                                    style: TextStyle(
                                                      fontWeight: .bold,
                                                      fontSize: 20,
                                                    ),
                                                  ),
                                                  Spacer(),
                                                  Icon(
                                                    Icons.favorite,
                                                    color: Color(0xff54408C),
                                                  ),
                                                ],
                                              ),
                                              SizedBox(height: 10),
                                              Image.asset(
                                                vendors[index].logoUrl,
                                                width: 100,
                                                height: 100,
                                              ),
                                              Text(
                                                "Lorem ipsum dolor sit amet, consectetur adipiscing elit. Viverra dignissim ac ac ac. Nibh et sed ac, eget malesuada.",
                                              ),
                                              Text(
                                                'Review',
                                                style: TextStyle(
                                                  fontWeight: .bold,
                                                  fontSize: 20,
                                                ),
                                              ),
                                              Image.asset(
                                                'assets/image/Auto Layout Horizontal.png',
                                              ),

                                              Row(
                                                children: [
                                                  IconButton(
                                                    onPressed: () {},
                                                    icon: const Icon(
                                                      Icons.remove,
                                                    ),
                                                  ),

                                                  Text(number.toString()),

                                                  IconButton(
                                                    onPressed: () {},
                                                    icon: const Icon(Icons.add),
                                                  ),
                                                  Text(
                                                    topBooks[index].price,
                                                    style: TextStyle(
                                                      color: Color(0xff54408C),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ],
                                          ),
                                          Row(
                                            children: [
                                              MaterialButton(
                                                onPressed: () {
                                                  Navigator.pop(context);
                                                },
                                                minWidth: 60,
                                                height: 60,
                                                shape: RoundedRectangleBorder(
                                                  borderRadius:
                                                      BorderRadius.circular(48),
                                                ),

                                                color: Color(0xff54408C),
                                                child: Text(
                                                  'Continue Shopping',
                                                  style: TextStyle(
                                                    color: Colors.white,
                                                    fontWeight: .bold,
                                                    fontSize: 20,
                                                  ),
                                                ),
                                              ),
                                              Spacer(),
                                              MaterialButton(
                                                onPressed: () {
                                                  Navigator.pushReplacement(
                                                    context,
                                                    MaterialPageRoute(
                                                      builder: (context) =>
                                                          Cart(),
                                                    ),
                                                  );
                                                },
                                                minWidth: 60,
                                                height: 60,
                                                shape: RoundedRectangleBorder(
                                                  borderRadius:
                                                      BorderRadius.circular(48),
                                                ),

                                                color: Colors.white,
                                                child: Text(
                                                  'View Cart',
                                                  style: TextStyle(
                                                    color: Color(0xff54408C),
                                                    fontWeight: .bold,
                                                    fontSize: 20,
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            );
                          },
                        );
                      },
                      child: Container(
                        width: 150,
                        margin: const EdgeInsets.only(right: 15),
                        child: Column(
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(12),
                              child: Image.asset(
                                book.imageUrl,
                                height: 180,
                                width: 150,
                                fit: BoxFit.cover,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              book.title,
                              textAlign: TextAlign.center,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              book.price,
                              style: const TextStyle(color: Colors.green),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),

              const SizedBox(height: 20),

              _buildSectionTitle('Best Vendors', 'See all'),
              SizedBox(
                height: 160,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 5),
                  itemCount: authors.length,
                  itemBuilder: (context, index) {
                    final vendor = vendors[index];
                    return Container(
                      width: 120,
                      margin: const EdgeInsets.only(right: 15),
                      child: Column(
                        children: [
                          Container(
                            height: 100,
                            width: 100,
                            color: Colors.white,
                            child: Image.asset(vendor.logoUrl),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),

              const SizedBox(height: 10),

              _buildSectionTitle('Authors', 'See all'),
              SizedBox(
                height: 160,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 15),
                  itemCount: authors.length,
                  itemBuilder: (context, index) {
                    final author = authors[index];
                    return Container(
                      width: 120,
                      margin: const EdgeInsets.only(right: 15),
                      child: Column(
                        children: [
                          CircleAvatar(
                            radius: 50,
                            backgroundImage: AssetImage(author.imageUrl),
                          ),
                          const SizedBox(height: 10),
                          Text(
                            author.name,
                            textAlign: TextAlign.center,
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                          Text(
                            author.role,
                            style: TextStyle(
                              color: Colors.grey[600],
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),

              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title, String seeAll) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 15),
      child: Row(
        mainAxisAlignment: .spaceBetween,
        children: [
          Text(
            title,
            style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
          Text(
            seeAll,
            style: const TextStyle(
              color: Color(0xff54408C),
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}

final List<OfferModel> offers = [
  OfferModel(discount: 'Discount 25%', imageUrl: 'assets/image/poordad.png'),
  OfferModel(discount: 'Discount 30%', imageUrl: 'assets/image/poordad.png'),
  OfferModel(discount: 'Discount 20%', imageUrl: 'assets/image/poordad.png'),
];

final List<BookModel> topBooks = [
  BookModel(
    title: 'The Kite Runner',
    price: '\$14.99',
    imageUrl: 'assets/image/Mask Group.png',
  ),
  BookModel(
    title: 'Rich dad poor dad',
    price: '\$20.99',
    imageUrl: 'assets/image/poordad.png',
  ),
  BookModel(
    title: 'Elon Musk',
    price: '\$12.99',
    imageUrl: 'assets/image/elon.png',
  ),
];

final List<VendorModel> vendors = [
  VendorModel(logoUrl: 'assets/image/kuromi.jpg'),
  VendorModel(logoUrl: 'assets/image/gooday-logo-png_seeklogo-514351.png'),
  VendorModel(logoUrl: 'assets/image/Crane-co-logo.png'),
  VendorModel(logoUrl: 'assets/image/Group.png'),
];

final List<AuthorModel> authors = [
  AuthorModel(
    name: 'John Freeman',
    role: 'Writer',
    imageUrl: 'assets/image/image333.png',
  ),
  AuthorModel(
    name: 'Richard Perston',
    role: 'Writer',
    imageUrl: 'assets/image/Frame.png',
  ),
  AuthorModel(
    name: 'Abraham',
    role: 'Novelist',
    imageUrl: 'assets/image/Abrahmm.png',
  ),
];
