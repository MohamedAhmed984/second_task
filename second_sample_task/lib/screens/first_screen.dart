import 'package:flutter/material.dart';

class FirstScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.cyan,
        leading: Icon(Icons.apartment, size: 50, color: Colors.white),
        title: Text(
          'Appointments',
          style: TextStyle(color: Colors.white, fontSize: 30),
        ),
        actions: [Icon(Icons.list, size: 50, color: Colors.white)],
      ),
      body: Column(
        children: [
          Container(
            margin: EdgeInsets.only(left: 0, top: 30, right: 0, bottom: 50),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'Wednesday, 22 May 2019',
                  style: TextStyle(
                    color: Colors.grey,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),

          Expanded(
            child: ListView.separated(
              itemBuilder: (context, index) {
                return ListTile(
                  title: Text('Mohamed Ahmed',style: TextStyle(color: Colors.grey,fontSize: 22),),
                  subtitle: Row(
                    children: [
                      Icon(Icons.lock_clock),
                      SizedBox(width: 10),
                      Text('10:50',style: TextStyle(color: Colors.grey,fontSize: 20)),
                    ],
                  ),
                  trailing: index == 4
                      ? Icon(Icons.close, color: Colors.red, size: 40)
                      : (index == 5
                            ? Icon(Icons.star, color: Colors.amber, size: 40)
                            : null),
                );
              },
              separatorBuilder: (context, index) {
                return Divider(thickness: 2, color: Colors.grey);
              },
              itemCount: 10,
            ),
          ),
        ],
      ),
    );
  }
}
