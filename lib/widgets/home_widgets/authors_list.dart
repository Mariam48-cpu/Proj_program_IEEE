import 'package:flutter/material.dart';
import 'package:session8_program/Model/Menu_dataModel.dart';

class AuthorsList extends StatelessWidget {
  final List<menuDataModel> list;

  const AuthorsList({super.key, required this.list});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 180,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: list.length,
        itemBuilder: (context, index) {
          final item = list[index];

          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start, 
              mainAxisSize: MainAxisSize.min,
             
              children: [
                ClipOval(
                  child: Image.asset(
                    item.image!,
                    width: 100,
                    height: 100,
                    fit: BoxFit.cover,
                  ),
                ),
                const SizedBox(height: 5),
                Text(item.title!),
                Text(
                  item.price!,
                  style: const TextStyle(color: Colors.grey),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
