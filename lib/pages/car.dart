import 'package:firrebase_car/service/database.dart';
import 'package:firrebase_car/utils/message.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:random_string/random_string.dart';

class Cars extends StatefulWidget {
  const Cars({super.key});

  @override
  State<Cars> createState() => _CarsState();
}

class _CarsState extends State<Cars> {
  TextEditingController carversionController = TextEditingController();
  TextEditingController kilometerController = TextEditingController();
  TextEditingController companyController = TextEditingController();
  TextEditingController priceController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: Text(
          'CARS',
          style: TextStyle(fontSize: 20, color: Colors.black38),
        ),
      ),
      body: Container(
        margin: EdgeInsets.only(left: 10.0, right: 20.0, top: 10.0),
        child: Column(
          children: [
            SizedBox(height: 20),
            Text('CAR VERSION'),
            SizedBox(height: 10),
            Container(
              padding: EdgeInsets.only(left: 10.0),
              decoration: BoxDecoration(
                border: Border.all(),
                borderRadius: BorderRadius.circular(20),
              ),
              child: TextField(
                controller: carversionController,
                decoration: InputDecoration(border: InputBorder.none),
              ),
            ),
            SizedBox(height: 20),
            Text('KILOMETER RUN', style: TextStyle(fontSize: 20)),
            SizedBox(height: 10),
            Container(
              padding: EdgeInsets.only(left: 10),
              decoration: BoxDecoration(
                border: Border.all(),
                borderRadius: BorderRadius.circular(20),
              ),
              child: TextField(
                controller: kilometerController,
                decoration: InputDecoration(border: InputBorder.none),
              ),
            ),
            SizedBox(height: 20),
            Text('CAR COMPANY'),
            SizedBox(height: 10),
            Container(
              padding: EdgeInsets.only(left: 10.0),
              decoration: BoxDecoration(
                border: Border.all(),
                borderRadius: BorderRadius.circular(20),
              ),
              child: TextField(
                controller: companyController,
                decoration: InputDecoration(border: InputBorder.none),
              ),
            ),
            SizedBox(height: 20),
            Text('CAR PRICE'),
            SizedBox(height: 10),
            Container(
              padding: EdgeInsets.only(left: 10.0),
              decoration: BoxDecoration(
                border: Border.all(),
                borderRadius: BorderRadius.circular(20),
              ),
              child: TextField(
                controller: priceController,
                decoration: InputDecoration(border: InputBorder.none),
              ),
            ),
            SizedBox(height: 10),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.greenAccent,
              ),
              onPressed: () async {
                String id = randomAlphaNumeric(10);
                Map<String, dynamic> carInfo = {
                  "Name": carversionController.text,
                  "Kilometr": kilometerController.text,
                  "Company": companyController.text,
                  "Price": priceController.text,
                  "id": id,
                };
                await DataBaseHelper().addCarDetail(carInfo, id).then((value) {
                  Message().showe(message: 'Complete');
                  Navigator.pop(context);
                });
              },

              child: Text('Add'),
            ),
          ],
        ),
      ),
    );
  }
}
