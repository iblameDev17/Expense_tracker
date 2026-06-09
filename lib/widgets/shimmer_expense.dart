import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class ShimmerExpense extends StatelessWidget {
  const ShimmerExpense({super.key});

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: Colors.grey[300]!,
      highlightColor: Colors.grey[100]!,
      child: Card(
        margin: const EdgeInsets.only(bottom: 12),
        elevation: 2,
        child: ListTile(
          leading: CircleAvatar(
            backgroundColor: Colors.grey[300],
          ),
          title: Container(
            height: 16,
            width: 100,
            color: Colors.white,
          ),
          subtitle: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: 12,
                width: 80,
                color: Colors.white,
              ),
              const SizedBox(height: 4),
              Container(
                height: 10,
                width: 60,
                color: Colors.white,
              ),
            ],
          ),
          trailing: Container(
            height: 40,
            width: 60,
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}
