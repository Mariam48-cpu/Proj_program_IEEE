import 'package:flutter/material.dart';
import 'package:session8_program/Model/Menu_dataModel.dart';
class CategortWidget extends StatelessWidget {
   CategortWidget({super.key, required this.index});
  final int index;
List<menuDataModel> listCtegory = [
    menuDataModel(
      image: "assets/notificationImag/Image1.png",
      title: "The Divider Code",
      price: "\$19.99",
    ),
    menuDataModel(
      image: "assets/notificationImag/Image2.png",
      title: "Carrie Fisher",
      price: "\$19.99",
    ),
    menuDataModel(
      image: "assets/cate3.png",
      title: "The Good Sister",
      price: "\$19.99",
    ),
    menuDataModel(
      image: "assets/cate4.png",
      title: "The Waiting",
      price: "\$19.99",
    ),
    menuDataModel(
      image: "assets/cate5.png",
      title: "The Waiting",
      price: "\$19.99",
    ),
    menuDataModel(
      image: "assets/notificationImag/Image1.png",
      title: "The Waiting",
      price: "\$19.99",
    ),
  ];
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Expanded(
          child: Padding(
            padding: EdgeInsets.all(16.0),
            child: GridView.builder(
              itemCount: listCtegory.length,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 8,
                childAspectRatio: 0.8,
              ),
              itemBuilder: (context, i) {
                final item = listCtegory[i];
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Center(
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: Container(
                          width: 158,
                          height: 158,
                          child: Image.asset(item.image!, fit: BoxFit.fill),
                        ),
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      item.title!,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      item.price!,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Color(0xff54408C),
                        fontSize: 14,
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
        ),
      ],
    );
  }
}

