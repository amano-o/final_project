import 'package:final_project/screens/bottomnavbar/notificationmodel.dart';
import 'package:flutter/material.dart';

class Notifications extends StatelessWidget {
  const Notifications({super.key});

  Color getStatusColor(String status) {
    if (status == 'On the way') return Colors.blue;
    if (status == 'Delivered') return Colors.green;
    if (status == 'Cancelled') return Colors.red;
    return Colors.black;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Notification',
          style: TextStyle(
            color: Colors.black,
            fontWeight: .bold,
            fontSize: 25,
          ),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(15),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: .start,
            children: [
              Text(
                'Current',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 25),
              ),
              buildCard(current),

              SizedBox(height: 20),
              Text(
                'October 2021',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 25),
              ),
              buildCard(past1),
              buildCard(past2),
              buildCard(past3),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildCard(NotifModel model) {
    return Card(
      color: Colors.grey[50],
      margin: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            Image.asset(
              model.imageUrl,
              width: 70,
              height: 90,
              fit: BoxFit.cover,
            ),
            const SizedBox(width: 15),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    model.title,
                    style: const TextStyle(fontSize: 18, fontWeight: .bold),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '${model.status} • ${model.itemCount}',
                    style: TextStyle(
                      color: getStatusColor(model.status),
                      fontSize: 16,
                      fontWeight: .w600,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class NotifModel {
  final String imageUrl;
  final String title;
  final String status;
  final String itemCount;

  NotifModel({
    required this.imageUrl,
    required this.title,
    required this.status,
    required this.itemCount,
  });
}
