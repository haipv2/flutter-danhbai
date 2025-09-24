import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'AppDAO.dart';
import 'AppListScreen.dart';
import 'AppModel.dart';
import 'Const.dart';

class HomePage extends StatefulWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  AppDAO? appDAO;
  AppModel? appModel;
  int winner = 0;

  late TextEditingController _controller1 = TextEditingController();
  late TextEditingController _controller2 = TextEditingController();
  late TextEditingController _controller3 = TextEditingController();
  late TextEditingController _controller4 = TextEditingController();

  TextEditingController _controller11 = TextEditingController();
  TextEditingController _controller22 = TextEditingController();
  TextEditingController _controller33 = TextEditingController();
  TextEditingController _controller44 = TextEditingController();

  final Future<SharedPreferences> _prefs = SharedPreferences.getInstance();

  @override
  void initState() {
    super.initState();
    appDAO = new AppDAO();
    initData();
  }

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
      _controller1.text = arrUsers[0];
      _controller2.text = arrUsers[1];
      _controller3.text = arrUsers[2];
      _controller4.text = arrUsers[3];

      result.add(TableRow(children: [
        Column(),
        Column(mainAxisAlignment: MainAxisAlignment.center, children: [
          TextField(
            textAlign: TextAlign.center,
            style: TextStyle(fontWeight: FontWeight.bold, color: Colors.red),
            controller: _controller1,
            inputFormatters: <TextInputFormatter>[
              FilteringTextInputFormatter.allow(RegExp("[0-9a-zA-Z]")),
            ],
            textCapitalization: TextCapitalization.sentences,
            onSubmitted: (val) async {
              arrUsers[0] = val;
              String s = arrUsers.join(',');
              await appDAO?.changeName(s, appModel!.id);
              var a = await appDAO?.getApp(appModel!.id);
              this.setState(() {
                appModel = a;
              });
            },
          )
        ]),
        Column(mainAxisAlignment: MainAxisAlignment.center, children: [
          Focus(
            child: TextField(
              textAlign: TextAlign.center,
              decoration: new InputDecoration(
                  hintText: 'User1',
                  hintStyle: TextStyle(color: Colors.black12)),
              style: TextStyle(fontWeight: FontWeight.bold, color: Colors.blue),
              controller: _controller2,
              inputFormatters: <TextInputFormatter>[
                FilteringTextInputFormatter.allow(RegExp("[0-9a-zA-Z]")),
              ],
              textCapitalization: TextCapitalization.sentences,
              onSubmitted: (val) async {
                arrUsers[1] = val;
                String s = arrUsers.join(',');
                await appDAO?.changeName(s, appModel!.id);
                var a = await appDAO?.getApp(appModel!.id);
                this.setState(() {
                  appModel = a;
                });
              },
            ),
            onFocusChange: (hasFocus) async {
              if (!hasFocus) {
                if (_controller2.text.trim() != '' &&
                    arrUsers[1] != _controller2.text) {
                  arrUsers[1] = _controller2.text;
                  String s = arrUsers.join(',');
                  await appDAO?.changeName(s, appModel!.id);
                  var a = await appDAO?.getApp(appModel!.id);
                  this.setState(() {
                    appModel = a;
                  });
                }
              }
            },
          )
        ]),
        Column(mainAxisAlignment: MainAxisAlignment.center, children: [
          Focus(
            child: TextField(
              style:
                  TextStyle(fontWeight: FontWeight.bold, color: Colors.amber),
              decoration: new InputDecoration(
                  hintText: 'User2',
                  hintStyle: TextStyle(color: Colors.black12)),
              textAlign: TextAlign.center,
              controller: _controller3,
              inputFormatters: <TextInputFormatter>[
                FilteringTextInputFormatter.allow(RegExp("[0-9a-zA-Z]")),
              ],
              textCapitalization: TextCapitalization.sentences,
              onSubmitted: (val) async {
                arrUsers[2] = val;
                String s = arrUsers.join(',');
                await appDAO?.changeName(s, appModel!.id);
                var a = await appDAO?.getApp(appModel!.id);
                this.setState(() {
                  appModel = a;
                });
              },
            ),
            onFocusChange: (hasFocus) async {
              if (!hasFocus) {
                if (_controller3.text.trim() != '' &&
                    arrUsers[1] != _controller3.text) {
                  arrUsers[2] = _controller3.text;
                  String s = arrUsers.join(',');
                  await appDAO?.changeName(s, appModel!.id);
                  var a = await appDAO?.getApp(appModel!.id);
                  this.setState(() {
                    appModel = a;
                  });
                }
              }
            },
          )
        ]),
        Column(mainAxisAlignment: MainAxisAlignment.center, children: [
          Focus(
            child: TextField(
              decoration: new InputDecoration(
                  hintText: 'User3',
                  hintStyle: TextStyle(color: Colors.black12)),
              style: TextStyle(
                  fontWeight: FontWeight.bold, color: Colors.purpleAccent),
              textAlign: TextAlign.center,
              controller: _controller4,
              inputFormatters: <TextInputFormatter>[
                FilteringTextInputFormatter.allow(RegExp("[0-9a-zA-Z]")),
              ],
              textCapitalization: TextCapitalization.sentences,
              onSubmitted: (val) async {
                arrUsers[3] = val;
                String s = arrUsers.join(',');
                await appDAO?.changeName(s, appModel!.id);
                var a = await appDAO?.getApp(appModel!.id);
                this.setState(() {
                  appModel = a;
                });
              },
            ),
            onFocusChange: (hasFocus) async {
              if (!hasFocus) {
                if (_controller4.text.trim() != '' &&
                    arrUsers[1] != _controller4.text) {
                  arrUsers[3] = _controller4.text;
                  String s = arrUsers.join(',');
                  await appDAO?.changeName(s, appModel!.id);
                  var a = await appDAO?.getApp(appModel!.id);
                  this.setState(() {
                    appModel = a;
                  });
                }
              }
            },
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

      result.add(TableRow(children: [
        Column(),
        Column(mainAxisAlignment: MainAxisAlignment.center, children: [
          TextField(
            decoration: InputDecoration(
              hintText: 'Input',
            ),
            textAlign: TextAlign.center,
            keyboardType: TextInputType.number,
            controller: _controller11,
            onChanged: (val) {
              _controller11.text = val;
              _controller11.selection =
                  TextSelection.collapsed(offset: _controller11.text.length);
            },
          )
        ]),
        Column(mainAxisAlignment: MainAxisAlignment.center, children: [
          TextField(
            textAlign: TextAlign.center,
            decoration: InputDecoration(
              hintText: 'Input',
            ),
            keyboardType: TextInputType.number,
            controller: _controller22,
            onChanged: (val) {
              _controller22.text = val;
              _controller22.selection =
                  TextSelection.collapsed(offset: _controller22.text.length);
            },
          )
        ]),
        Column(mainAxisAlignment: MainAxisAlignment.center, children: [
          TextField(
            textAlign: TextAlign.center,
            decoration: InputDecoration(
              hintText: 'Input',
            ),
            keyboardType: TextInputType.number,
            controller: _controller33,
            onChanged: (val) {
              _controller33.text = val;
              _controller33.selection =
                  TextSelection.collapsed(offset: _controller33.text.length);
            },
          )
        ]),
        Column(mainAxisAlignment: MainAxisAlignment.center, children: [
          TextField(
            textAlign: TextAlign.center,
            decoration: InputDecoration(
              hintText: 'Input',
            ),
            keyboardType: TextInputType.number,
            controller: _controller44,
            onChanged: (val) {
              _controller44.text = val;
              _controller44.selection =
                  TextSelection.collapsed(offset: _controller44.text.length);
            },
          )
        ]),
      ]));

      result.add(TableRow(children: [
        Column(),
        Column(mainAxisAlignment: MainAxisAlignment.center, children: [
          TextButton(
              style: const ButtonStyle(
                backgroundColor: MaterialStatePropertyAll(Colors.amberAccent),
              ),
              onPressed: () async {
                if (_controller1.text == '' ||
                    _controller2.text == '' ||
                    _controller3.text == '' ||
                    _controller4.text == '') {
                  final snackbar1 = SnackBar(
                      content: Text(
                    'CHƯA VÀO ĐỦ USER KÌA.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 15,
                    ),
                  ));
                  ScaffoldMessenger.of(context).showSnackBar(snackbar1);
                  return;
                }

                if (_controller11.text == '' ||
                    _controller22.text == '' ||
                    _controller33.text == '' ||
                    _controller44.text == '') {
                  // showSnack('CHƯA VÀO ĐỦ TIỀN KÌA.');
                  final snackbar1 = SnackBar(
                      content: Text(
                    'CHƯA VÀO ĐỦ KÌA.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 15,
                    ),
                  ));
                  ScaffoldMessenger.of(context).showSnackBar(snackbar1);
                  return;
                } else {
                  int val = int.parse(_controller11.text) +
                      int.parse(_controller22.text) +
                      int.parse(_controller33.text) +
                      int.parse(_controller44.text);
                  if (val != 0) {
                    final snackbar1 = SnackBar(
                        content: Text(
                      'NHẬP SAI KÌA. CỘNG LẠI XEM ',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 15,
                      ),
                    ));
                    ScaffoldMessenger.of(context).showSnackBar(snackbar1);
                    return;
                  }
                }

                if (appModel != null) {
                  appModel?.user1 = appModel?.user1.length == 0
                      ? _controller11.text
                      : '${appModel?.user1}, ${_controller11.text}';
                  appModel?.user2 = appModel?.user2.length == 0
                      ? _controller22.text
                      : '${appModel?.user2}, ${_controller22.text}';
                  appModel?.user3 = appModel?.user3.length == 0
                      ? _controller33.text
                      : '${appModel?.user3}, ${_controller33.text}';
                  appModel?.user4 = appModel?.user4.length == 0
                      ? _controller44.text
                      : '${appModel?.user4}, ${_controller44.text}';

                  await appDAO?.saveApp(appModel?.user1, appModel?.user2,
                      appModel?.user3, appModel?.user4, appModel!.id);
                  _controller11.text = '';
                  _controller22.text = '';
                  _controller33.text = '';
                  _controller44.text = '';
                  var app = await appDAO?.getApp(appModel!.id);
                  this.setState(() {
                    appModel = app;
                  });
                }
              },
              child: Text(
                'Save',
                style: TextStyle(fontSize: 20),
              ))
        ]),
        Column(),
        Column(),
        Column(),
      ]));
    }
    return result;
  }

  @override
  void dispose() {
    _controller11.dispose();
    _controller22.dispose();
    _controller33.dispose();
    _controller44.dispose();
    _controller1.dispose();
    _controller2.dispose();
    _controller3.dispose();
    _controller4.dispose();
    super.dispose();
  }

  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        resizeToAvoidBottomInset: false,
        appBar: AppBar(
          title: Text('BẢNG ĐIỂM'),
          centerTitle: true,
          actions: [
            IconButton(
                onPressed: () {
                  var a = showDialog(
                      context: context,
                      builder: (BuildContext context) {
                        return AlertDialog(
                          title: Text('Xoa het'),
                          actions: [
                            TextButton(
                              onPressed: ()=> Navigator.pop(context),
                              child: Text("Close"),
                            ),
                            TextButton(
                                onPressed: () async {
                                  await appDAO?.deleteAll();
                                  final DateTime now = DateTime.now();
                                  final DateFormat formatter =
                                      DateFormat('dd-MM-yyyy');
                                  final String formatted =
                                      formatter.format(now);
                                  appModel = AppModel(
                                    1,
                                    1,
                                    'Hai,,,',
                                    '',
                                    '',
                                    '',
                                    '',
                                    DEFAULT_SETTINGS,
                                    formatted,
                                    '',
                                  );
                                  await appDAO?.insertApp(appModel!);
                                  final SharedPreferences prefs = await _prefs;
                                  prefs.setInt('app', 1);
                                  this.setState(() {
                                    appModel = appModel;
                                  });
                                  Navigator.pop(context);
                                },
                                child: Text("OK"))
                          ],
                          content: Text('XÓA HẾT LỊCH SỬ. CHẮC CHƯA'),
                        );
                      });
                },
                icon: Icon(Icons.delete))
          ],
          leading: IconButton(
            icon: Icon(Icons.menu),
            onPressed: () async {
              List<AppModel>? apps = await appDAO?.getAllApp();
              Map<String, int> maps = new Map();
              apps?.forEach((item) {
                if (item.sum != null && item.sum != '') {
                  var arrs = item.sum.split("|");
                  arrs.forEach((element) {
                    var arrsSub = element.split(":");
                    if (arrsSub.length > 1) {
                      var name = arrsSub[0].trim();
                      var val = int.parse(arrsSub[1].trim());
                      if (maps.containsKey(name)) {
                        maps[name] = (maps[name]! + val);
                      } else {
                        maps[name] = val;
                      }
                    }
                  });
                }
              });

              String totalAll = "";
              maps.forEach((key, value) {
                totalAll += '${key}: ${value} | ';
              });
              if (apps == null) apps = [];
              Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (context) => AppListScreen(apps!, totalAll)),
              );
            },
          ),
        ),
        floatingActionButton: FloatingActionButton(
          child: Icon(Icons.add),
          onPressed: () {
            showCupertinoDialog(
                context: context,
                builder: (BuildContext context) => AlertDialog(
                      actions: [
                        TextButton(
                          onPressed: ()=> Navigator.pop(context),
                          child: Text("Close"),
                        ),
                        TextButton(
                            onPressed: () async {

                              if (_controller1.text == '' ||
                                  _controller2.text == '' ||
                                  _controller3.text == '' ||
                                  _controller4.text == '') {
                                final snackbar1 = SnackBar(
                                    content: Text(
                                      'CHƯA VÀO ĐỦ USER KÌA.',
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                        fontSize: 15,
                                      ),
                                    ));
                                ScaffoldMessenger.of(context).showSnackBar(snackbar1);
                                return;
                              }


                              final DateTime now = DateTime.now();
                              final DateFormat formatter =
                                  DateFormat('dd-MM-yyyy');
                              final String formatted = formatter.format(now);

                              final SharedPreferences prefs = await _prefs;
                              int? defaultAppId = prefs.getInt('app') ?? 1;

                              await saveCurrentApp(defaultAppId, formatted);

                              defaultAppId += 1;
                              if (appDAO != null) {
                                appModel = AppModel(
                                  defaultAppId,
                                  1,
                                  'Hai,,,',
                                  '',
                                  '',
                                  '',
                                  '',
                                  DEFAULT_SETTINGS,
                                  formatted,
                                  '',
                                );
                                await appDAO?.insertApp(appModel!);
                                prefs.setInt('app', defaultAppId);
                                this.setState(() {
                                  this.appModel = appModel!;
                                });
                              }
                              _controller11.text = '';
                              _controller22.text = '';
                              _controller33.text = '';
                              _controller44.text = '';
                              Navigator.pop(context);
                            },
                            child: Text('OK'))
                      ],
                      content: Text("Chơi ván mới à ? "),
                    ));
          },
        ),
        floatingActionButtonLocation: FloatingActionButtonLocation.startFloat,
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
      ),
    );
    ;
  }

  void initData() async {
    final SharedPreferences prefs = await _prefs;
    int? defaultAppId = prefs.getInt('app');
    if (defaultAppId == null) {
      prefs.setInt('app', 1);
      defaultAppId = 1;
    }
    if (appDAO != null) {
      var appModel = await appDAO?.getApp(defaultAppId);
      if (appModel == null) {
        final DateTime now = DateTime.now();
        final DateFormat formatter = DateFormat('dd-MM-yyyy');
        final String formatted = formatter.format(now);
        appModel = AppModel(
          1,
          1,
          'Hai,,,',
          '',
          '',
          '',
          '',
          DEFAULT_SETTINGS,
          formatted,
          '',
        );
        await appDAO?.insertApp(appModel);
      }
      this.setState(() {
        this.appModel = appModel!;
      });
    }
  }

  saveCurrentApp(int defaultAppId, String currentDate) async {
    var users = appModel!.users;
    var user1 = appModel!.user1;
    var user2 = appModel!.user2;
    var user3 = appModel!.user3;
    var user4 = appModel!.user4;
    var arr1 = user1.length == 0 ? [] : user1.toString().split(",");
    var arr2 = user2.length == 0 ? [] : user2.toString().split(",");
    var arr3 = user3.length == 0 ? [] : user3.toString().split(",");
    var arr4 = user4.length == 0 ? [] : user4.toString().split(",");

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
    var sum =
        '${_controller1.text}: $total1 | ${_controller2.text}: $total2 | ${_controller3.text}: $total3 | ${_controller4.text}: $total4';
    appModel?.sum = sum;
    appModel?.date = currentDate;

    await appDAO?.updateSum(appModel!);
  }
}
