import 'package:flutter/material.dart';
import 'package:tala/AppModel.dart';

class AppDetail extends StatelessWidget {
  final AppModel? appModel;
  const AppDetail(this.appModel,{Key? key}) : super(key: key);

  buildAppModel() {
    List<TableRow> result = [];
    if (appModel != null) {
      var users = appModel!.users;
      var user1 = appModel!.user1;
      var user2 = appModel!.user2;
      var user3 = appModel!.user3;
      var user4 = appModel!.user4;
      var arr1 = user1.length == 0 ? [] : user1.toString().split(",");
      var arr2 = user2.length == 0 ? [] : user2.toString().split(",");
      var arr3 = user3.length == 0 ? [] : user3.toString().split(",");
      var arr4 = user4.length == 0 ? [] : user4.toString().split(",");

      var arrUsers = users.toString().split(",");
      var name1 = arrUsers[0];
      var name2 = arrUsers[1];
      var name3 = arrUsers[2];
      var name4 = arrUsers[3];

      result.add(TableRow(children: [
        Column(),
        Column(mainAxisAlignment: MainAxisAlignment.center, children: [
          Text(name1,
            textAlign: TextAlign.center,
            style: TextStyle(fontWeight: FontWeight.bold, color: Colors.red),
          )
        ]),
        Column(mainAxisAlignment: MainAxisAlignment.center, children: [
          Text(name2,
            textAlign: TextAlign.center,
            style: TextStyle(fontWeight: FontWeight.bold, color: Colors.blue),
          )
        ]),
        Column(mainAxisAlignment: MainAxisAlignment.center, children: [
          Text(name3,
            style: TextStyle(fontWeight: FontWeight.bold, color: Colors.amber),
            textAlign: TextAlign.center,
          )
        ]),
        Column(mainAxisAlignment: MainAxisAlignment.center, children: [
          Text(name4,
            style: TextStyle(
                fontWeight: FontWeight.bold, color: Colors.purpleAccent),
            textAlign: TextAlign.center,
          )
        ]),
      ]));

      arr1.asMap().forEach((idx, value) {
        num no = idx + 1;
        result.add(TableRow(children: [
          Column(
            children: [Text('${no}')],
          ),
          Column(
            children: [
              Text(
                arr1[idx],
                textAlign: TextAlign.start,
              )
            ],
          ),
          Column(
            children: [
              Text(
                arr2[idx],
                textAlign: TextAlign.start,
              )
            ],
          ),
          Column(
            children: [
              Text(
                arr3[idx],
                textAlign: TextAlign.start,
              )
            ],
          ),
          Column(
            children: [
              Text(
                arr4[idx],
                textAlign: TextAlign.start,
              )
            ],
          ),
        ]));
      });
      num total1 = 0;
      if (arr1.length > 0) {
        arr1.forEach((element) {
          total1 += int.parse(element);
        });
      }

      num total2 = 0;
      if (arr2.length > 0) {
        arr2.forEach((element) {
          total2 += int.parse(element);
        });
      }

      num total3 = 0;
      if (arr3.length > 0) {
        arr3.forEach((element) {
          total3 += int.parse(element);
        });
      }

      num total4 = 0;
      if (arr4.length > 0) {
        arr4.forEach((element) {
          total4 += int.parse(element);
        });
      }
      result.add(TableRow(children: [
        Column(),
        Column(
          children: [
            Text(
              total1.toString(),
              style: TextStyle(
                  color: Colors.redAccent,
                  fontSize: 20,
                  fontWeight: FontWeight.bold),
              textAlign: TextAlign.start,
            )
          ],
        ),
        Column(
          children: [
            Text(
              total2.toString(),
              style: TextStyle(
                  color: Colors.redAccent,
                  fontSize: 20,
                  fontWeight: FontWeight.bold),
              textAlign: TextAlign.start,
            )
          ],
        ),
        Column(
          children: [
            Text(
              total3.toString(),
              style: TextStyle(
                  color: Colors.redAccent,
                  fontSize: 20,
                  fontWeight: FontWeight.bold),
              textAlign: TextAlign.start,
            )
          ],
        ),
        Column(
          children: [
            Text(
              total4.toString(),
              style: TextStyle(
                  color: Colors.redAccent,
                  fontSize: 20,
                  fontWeight: FontWeight.bold),
              textAlign: TextAlign.start,
            )
          ],
        ),
      ]));

    }
    return result;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        resizeToAvoidBottomInset :false,
        appBar: AppBar(
          leading: IconButton(
            icon: Icon(Icons.arrow_back_ios),
            onPressed: (){
              Navigator.of(context).pop();
            },
          ),
        ),
        body: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Table(
                defaultVerticalAlignment: TableCellVerticalAlignment.middle,
                children: buildAppModel(),
              ),
              Container(
                width: 30,
                height: 30,
              )
            ],
          ),
        ),
      );
  }
}
