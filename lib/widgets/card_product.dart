import 'package:flutter/material.dart';
import 'package:session8_program/Model/card_product_dtaModel.dart';

class CardProduct extends StatefulWidget {
  final List<CardProductDtamodel> productData;
  CardProduct({super.key, required this.productData, required this.update});
  final VoidCallback update;         
   //   set stateعشان تعمل التجديث بتاع     
   // CardProduct  الموجود جوه
  @override
  State<CardProduct> createState() => _CardProductState();
}

class _CardProductState extends State<CardProduct> {
  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: widget.productData.length,
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      itemBuilder: (context, index) {
        final product = widget.productData[index];

        return Padding(
          padding: const EdgeInsets.all(16),
          child: Container(
            padding: EdgeInsets.all(12),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey.shade300),
              borderRadius: BorderRadius.circular(15),
            ),
            child: Row(
              children: [
                Image.asset(product.image, height: 80, width: 80),
                SizedBox(width: 15),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Text(
                            product.title,
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                          Spacer(),
                          Icon(Icons.delete_outline, color: Colors.red),
                        ],
                      ),
                      SizedBox(height: 10),
                      Row(
                        children: [
                          Text(
                            "\$${(product.counter * product.price).toStringAsFixed(2)}",
                          ),
                          Spacer(),
                          Container(
                            width: 40,
                            height: 40,
                            decoration: BoxDecoration(
                              border: Border.all(color: Color(0xff54408C)),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: IconButton(
                              padding: EdgeInsets.zero,
                              icon: Icon(Icons.remove),
                              onPressed: () {
                                setState(() {
                                  if (product.counter > 0) {
                                    product.counter--;
                                  }
                                });
                                widget.update();
                              },
                            ),
                          ),
                          SizedBox(width: 8),
                          Text(product.counter.toString()),
                          SizedBox(width: 8),
                          Container(
                            width: 40,
                            height: 40,
                            decoration: BoxDecoration(
                              border: Border.all(color: Color(0xff54408C)),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: IconButton(
                              padding: EdgeInsets.zero,
                              icon: Icon(Icons.add),
                              onPressed: () {
                                setState(() {
                                  product.counter++;
                                });
                                widget.update();  // عشان تحدث بيانات الصفحه كلها 
                              },
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
