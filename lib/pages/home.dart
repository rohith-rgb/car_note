import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:firrebase_car/pages/car.dart';
import 'package:firrebase_car/service/authservice.dart';
import 'package:firrebase_car/service/database.dart';
import 'package:firrebase_car/service/notificattion.dart';
import 'package:firrebase_car/utils/message.dart';
import 'package:flutter/material.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  TextEditingController carversionController = TextEditingController();
  TextEditingController kilometerController = TextEditingController();
  TextEditingController companyController = TextEditingController();
  TextEditingController priceController = TextEditingController();

  Stream? carStream;
  dynamic getinfoINit() async {
    // just s a meaning full name getinfoinit
    carStream = await DataBaseHelper().getAllCarDetail();
    setState(() {});
  }

  @override
  void initState() {
    getinfoINit();
    super.initState();
  }

  Widget allCarInfo() {
    return StreamBuilder(
      builder: (context, AsyncSnapshot snapshot) {
        return snapshot.hasData
            ? ListView.builder(
                itemCount: snapshot.data.docs.length,
                itemBuilder: (context, index) {
                  DocumentSnapshot documentSnapshot = snapshot.data.docs[index];
                  return Container(
                    margin: EdgeInsets.only(bottom: 20.0),
                    child: Material(
                      elevation: 5.0,
                      borderRadius: BorderRadius.circular(20),
                      child: Container(
                        padding: EdgeInsets.all(20),

                        width: MediaQuery.of(context).size.width,

                        decoration: BoxDecoration(
                          color: Colors.amber,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,

                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Icon(
                                  Icons.car_rental_sharp,
                                  size: 20,
                                  color: Colors.white,
                                  shadows: [
                                    Shadow(
                                      blurRadius: 10,
                                      color: Colors.blueGrey,
                                    ),
                                  ],
                                ),
                                InkWell(
                                  onTap: () {
                                    carversionController.text =
                                        documentSnapshot["Company"];
                                    kilometerController.text =
                                        documentSnapshot["Kilometr"];
                                    companyController.text =
                                        documentSnapshot["Name"];
                                    priceController.text =
                                        documentSnapshot["Price"];
                                    eaditCar(documentSnapshot["id"]);
                                  },
                                  child: Icon(
                                    Icons.edit,
                                    size: 25,
                                    color: Colors.white38,
                                  ),
                                ),
                                InkWell(
                                  onTap: () async {
                                    // to do
                                    ShowDelete(context, documentSnapshot['id']);
                                  },
                                  child: Icon(
                                    Icons.delete,
                                    size: 20,
                                    color: Colors.red,
                                  ),
                                ),
                              ],
                            ),
                            Text(
                              'CAR NAME:  ${documentSnapshot['Company']}',
                              style: TextStyle(
                                fontSize: 19,
                                color: Colors.black,
                              ),
                            ),
                            Text(
                              'Kilometer:  ${documentSnapshot['Kilometr']}',
                              style: TextStyle(
                                fontSize: 19,
                                color: Colors.black,
                              ),
                            ),
                            Text(
                              'CAR Company:  ${documentSnapshot['Name']}',
                              style: TextStyle(
                                fontSize: 19,
                                color: Colors.black,
                              ),
                            ),
                            Text(
                              'CAR Price:  ${documentSnapshot['Price']}',
                              style: TextStyle(
                                fontSize: 19,
                                color: Colors.black,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              )
            : Container();
      },
      stream: carStream,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [
          IconButton(
            onPressed: () async {
              await AuthserviceHelper.logout();
              Navigator.pushReplacementNamed(context, "/login");
            },
            icon: Icon(Icons.exit_to_app),
          ),
        ],
        title: const Text('CARS'),
        backgroundColor: Colors.greenAccent,
      ),
      body: Container(
        margin: EdgeInsets.only(left: 10, right: 10, top: 20),
        child: Column(children: [Expanded(child: allCarInfo())]),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => Cars()),
          );
        },
        child: Icon(Icons.add),
      ),
    );
  }

  Future eaditCar(String id) {
    return showDialog(
      context: context,
      builder: (context) => AlertDialog(
        content: Column(
          children: [
            Row(
              children: [
                Text(
                  'Eadit Car',
                  style: TextStyle(fontSize: 20, color: Colors.black),
                ),
                InkWell(
                  onTap: () {
                    Navigator.pop(context);
                  },
                  child: Icon(Icons.cancel, size: 20, color: Colors.red),
                ),
              ],
            ),
            Divider(height: 10.0, thickness: 4),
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

            Row(
              children: [
                OutlinedButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  child: Text(
                    'cancel',
                    style: TextStyle(fontSize: 20, color: Colors.red),
                  ),
                ),
                OutlinedButton(
                  onPressed: () async {
                    Map<String, dynamic> updateDetails = {
                      "Company": carversionController.text,

                      'Kilometr': kilometerController.text,
                      "Name": companyController.text,
                      "Price": priceController.text,
                      "Id": id,
                    };
                    //see
                    //its
                    //notification
                    //implemenation
                    NotificationService.instance.showNotification(
                      RemoteMessage(
                        notification: RemoteNotification(
                          title: 'detail updated',
                        ),
                        data: {'type': 'chat'},
                      ),
                    );
                    await DataBaseHelper().updateCar(id, updateDetails).then((
                      value,
                    ) {
                      Message().showe(message: 'Details Update Completely');
                      Navigator.pop(context);
                    });
                  },
                  child: Text(
                    'UPdate',
                    style: TextStyle(fontSize: 20, color: Colors.blueAccent),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  void ShowDelete(BuildContext context, String id) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('DELET'),
          content: Text('DO YOU CONFIRM THE DELETE?'),
          actions: [
            TextButton(
              onPressed: () async {
                await DataBaseHelper().deleteCar(id);
                Navigator.pop(context);
              },
              child: Text('Delete'),
            ),
            TextButton(
              onPressed: () {
                Navigator.of(
                  context,
                ).pop(false); // its for just closse the dailog box
              },
              child: Text('No'),
            ),
          ],
        );
      },
    );
  }
}
