import 'package:flutter/material.dart';
import 'package:session8_program/Model/Menu_dataModel.dart';
import 'package:session8_program/screens/DetailMenue_screen.dart';

class ProductsList extends StatelessWidget {
  final List<menuDataModel> list;

  const ProductsList({super.key, required this.list});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 220,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: list.length,
        itemBuilder: (context, index) {
          final item = list[index];

          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: SizedBox(
              width: 130,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  GestureDetector(
                    onTap: () {
                      showModalBottomSheet(
                        context: context,
                        isScrollControlled: true,
                        builder: (_) => DetailmenueScreen(item),
                      );
                    },
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: Image.asset(
                        item.image!,
                        height: 150,
                        width: 130,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  SizedBox(height: 5),
                  Text(
                    item.title!,
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  Text(item.price!, style: TextStyle(color: Color(0xff54408C), fontWeight: FontWeight.bold)),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
