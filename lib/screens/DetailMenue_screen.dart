import 'package:flutter/material.dart';
import 'package:session8_program/Model/Menu_dataModel.dart';

class DetailmenueScreen extends StatefulWidget {
  final menuDataModel menuItem;
  DetailmenueScreen(this.menuItem, {super.key});

  @override
  State<DetailmenueScreen> createState() => _DetailmenueScreenState();
}

class _DetailmenueScreenState extends State<DetailmenueScreen> {
  int counter = 1;
  bool plus = false;
  bool minus = false;
  int star = 0;
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: Column(
        // عشان مياخدش لصفحه كلها ياخد علي قد الكونتنت فقط
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(height: 15),
          Container(
            width: 90,
            height: 5,
            decoration: BoxDecoration(
              color: Colors.grey,
              borderRadius: BorderRadius.circular(10),
            ),
          ),
          SizedBox(height: 10),
          SizedBox(height: 20),

          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: Image.asset(
              widget.menuItem.image!,
              height: 313,
              width: 237,
              fit: BoxFit.cover,
            ),
          ),
          SizedBox(height: 20),
          Row(
            crossAxisAlignment: .start,
            mainAxisAlignment: .start,
            children: [
              Expanded(
                child: Text(
                  widget.menuItem.title!,
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),
              ),
              Icon(Icons.favorite_rounded, color: Color(0xff54408C), size: 30),
            ],
          ),
          SizedBox(height: 12),
          Align(
            alignment: .bottomLeft,
            child: SizedBox(
              height: 20,
              child: Image.asset("assets/icons/GooDay.png"),
            ),
          ),
          SizedBox(height: 12),
          Text(
            "Lorem ipsum dolor sit amet, consectetur adipiscing elit. Viverra dignissim ac ac ac. Nibh et sed ac, eget malesuada.",
            style: TextStyle(fontSize: 15, color: Colors.grey),
          ),
          SizedBox(height: 10),
          Align(
            alignment: .bottomLeft,
            child: Text(
              "Review",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
          ),
          Row(
            children: [
              Row(
                children: List.generate(5, (index) {
                  return Icon(
                    Icons.star,
                    color: index < 4 ? Color(0xffF5BE00) : Colors.black,
                    size: 30,
                  );
                }),
              ),
              SizedBox(width: 5),
              Text(
                "(4.0)",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
            ],
          ),
          SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Container(
                alignment: .bottomLeft,
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: minus ? Color(0xff54408C) : Colors.grey,
                ),
                child: IconButton(
                  padding: EdgeInsets.zero,
                  icon: Icon(
                    Icons.remove,
                    color: minus ? Colors.white : Colors.black,
                  ),
                  onPressed: () {
                    setState(() {
                      if (counter > 1) {
                        counter--;
                      }
                      minus = true;
                      plus = false;
                    });
                  },
                ),
              ),
              SizedBox(width: 20),
              Text("$counter", style: TextStyle(fontSize: 18)),
              SizedBox(width: 20),
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: plus ? Color(0xff54408C) : Colors.grey,
                ),
                child: IconButton(
                  padding: EdgeInsets.zero,
                  icon: Icon(
                    Icons.add,
                    color: plus ? Colors.white : Colors.black,
                  ),
                  onPressed: () {
                    setState(() {
                      counter++;
                      plus = true;
                      minus = false;
                    });
                  },
                ),
              ),
              SizedBox(height: 20),
              TextButton(
                onPressed: () {},
                child: Text(
                  "\$${(counter * double.parse(
                        widget.menuItem.price!.replaceAll(RegExp(r'[^0-9.]'), ''), // عشان بس يشيل اي رمز او حاجه ويحول الرقم بس
                      )).toStringAsFixed(2)}",
                  style:  TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 15),
          Row(
            children: [
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xff54408C),
                  minimumSize: Size(200, 48),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadiusGeometry.circular(48),
                  ),
                ),
                onPressed: () {
                  Navigator.pop(context);
                },
                child: Text(
                  "Continue Shopping",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: .bold,
                  ),
                ),
              ),
              SizedBox(width: 10),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor:  Color.fromARGB(255, 233, 233, 233),
                  minimumSize: Size(115, 48),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadiusGeometry.circular(48),
                  ),
                ),
                onPressed: () {
                  Navigator.pop(context);
                },
                child: Text(
                  "View Cart",
                  style: TextStyle(
                    color: Color(0xff54408C),
                    fontSize: 18,
                    fontWeight: .bold,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 30),
        ],
      ),
    );
  }
}
