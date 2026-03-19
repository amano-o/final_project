import 'package:flutter/material.dart';

class Category extends StatefulWidget {
  const Category({super.key});

  @override
  State<Category> createState() => _CategoryState();
}

class _CategoryState extends State<Category> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          SizedBox(
            height: 90,
            child: ListView.builder(
              scrollDirection: .horizontal,

              itemCount: cat.length,
              itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 5),
                  child: Chip(
                    side: BorderSide.none,
                    label: Text(
                      cat[index],
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: index == 0 ? .bold : .normal,
                        color: index == 0 ? Colors.black : Colors.grey[500],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),

          Expanded(
            child: GridView(
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
              ),
              children: [
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(5),
                    child: Column(
                      crossAxisAlignment: .center,
                      children: [
                        Image.asset('assets/image/Rectangle.png', height: 130),
                        Align(
                          alignment: .bottomLeft,
                          child: Text(
                            'Carrie Fisher',
                            style: TextStyle(fontWeight: .bold, fontSize: 15),
                          ),
                        ),
                        Align(
                          alignment: .bottomLeft,
                          child: Text(
                            '\$19.99',
                            style: TextStyle(color: Color(0xff54408C)),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(5),
                    child: Column(
                      crossAxisAlignment: .center,
                      children: [
                        Image.asset('assets/image/poordad.png', height: 130),
                        Align(
                          alignment: .bottomLeft,
                          child: Text(
                            'Rich dad poor dad',
                            style: TextStyle(fontWeight: .bold, fontSize: 15),
                          ),
                        ),
                        Align(
                          alignment: .bottomLeft,
                          child: Text(
                            '\$27.12',
                            style: TextStyle(color: Color(0xff54408C)),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(5),
                    child: Column(
                      crossAxisAlignment: .center,
                      children: [
                        Image.asset('assets/image/Mask Group.png', height: 130),
                        Align(
                          alignment: .bottomLeft,
                          child: Text(
                            'The kite runner',
                            style: TextStyle(fontWeight: .bold, fontSize: 15),
                          ),
                        ),
                        Align(
                          alignment: .bottomLeft,
                          child: Text(
                            '\$15.36',
                            style: TextStyle(color: Color(0xff54408C)),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(5),
                    child: Column(
                      crossAxisAlignment: .center,
                      children: [
                        Image.asset('assets/image/waiting.png', height: 130),
                        Align(
                          alignment: .bottomLeft,
                          child: Text(
                            'The Waiting',
                            style: TextStyle(fontWeight: .bold, fontSize: 15),
                          ),
                        ),
                        Align(
                          alignment: .bottomLeft,
                          child: Text(
                            '\$30.09',
                            style: TextStyle(color: Color(0xff54408C)),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(5),
                    child: Column(
                      crossAxisAlignment: .center,
                      children: [
                        Image.asset('assets/image/elon.png', height: 130),
                        Align(
                          alignment: .bottomLeft,
                          child: Text(
                            'Elon Musk',
                            style: TextStyle(fontWeight: .bold, fontSize: 15),
                          ),
                        ),
                        Align(
                          alignment: .bottomLeft,
                          child: Text(
                            '\$150.72',
                            style: TextStyle(color: Color(0xff54408C)),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(5),
                    child: Column(
                      crossAxisAlignment: .center,
                      children: [
                        Image.asset('assets/image/Frame7.png', height: 130),
                        Align(
                          alignment: .bottomLeft,
                          child: Text(
                            'The Good Sister',
                            style: TextStyle(fontWeight: .bold, fontSize: 15),
                          ),
                        ),
                        Align(
                          alignment: .bottomLeft,
                          child: Text(
                            '\$60.32',
                            style: TextStyle(color: Color(0xff54408C)),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(5),
                    child: Column(
                      crossAxisAlignment: .center,
                      children: [
                        Image.asset('assets/image/code.png', height: 130),
                        Align(
                          alignment: .bottomLeft,
                          child: Text(
                            'the davinci code',
                            style: TextStyle(fontWeight: .bold, fontSize: 15),
                          ),
                        ),
                        Align(
                          alignment: .bottomLeft,
                          child: Text(
                            '\$19.99',
                            style: TextStyle(color: Color(0xff54408C)),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(5),
                    child: Column(
                      crossAxisAlignment: .center,
                      children: [
                        Image.asset('assets/image/yourname.png', height: 130),
                        Align(
                          alignment: .bottomLeft,
                          child: Text(
                            'Where are you',
                            style: TextStyle(fontWeight: .bold, fontSize: 15),
                          ),
                        ),
                        Align(
                          alignment: .bottomLeft,
                          child: Text(
                            '\$19.99',
                            style: TextStyle(color: Color(0xff54408C)),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

List<String> cat = [
  'All',
  'Novels',
  'self love',
  'science',
  'romantic',
  'horror',
  'adventure',
];
