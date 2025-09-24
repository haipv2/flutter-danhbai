import 'package:flutter/material.dart';
import 'package:tala/AppDAO.dart';

import 'AppDetail.dart';
import 'AppModel.dart';


/// The base class for the different types of items the list can contain.
abstract class ListItem {
  /// The title line to show in a list item.
  Widget buildTitle(BuildContext context);

  /// The subtitle line, if any, to show in a list item.
  Widget buildSubtitle(BuildContext context);
}

/// A ListItem that contains data to display a heading.
class HeadingItem implements ListItem {
  final String heading;

  HeadingItem(this.heading);

  @override
  Widget buildTitle(BuildContext context) {
    return Text(
      heading,
      style: Theme.of(context).textTheme.headlineSmall,
    );
  }

  @override
  Widget buildSubtitle(BuildContext context) => const SizedBox.shrink();
}

/// A ListItem that contains data to display a message.
class MessageItem implements ListItem {
  final String sender;
  final String body;

  MessageItem(this.sender, this.body);

  @override
  Widget buildTitle(BuildContext context) => Text(sender);

  @override
  Widget buildSubtitle(BuildContext context) => Text(body);
}


class AppListScreen  extends StatefulWidget {
  final List<AppModel> apps;
  final String totalAll;
  AppListScreen (this.apps, this.totalAll, {Key? key});

  @override
  State<AppListScreen > createState() => _AppListScreenState();
}

class _AppListScreenState extends State<AppListScreen > {

  AppDAO? appDAO;

  @override
  void initState() {
    super.initState();
    appDAO = new AppDAO();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
  }

  void initData ()async {
    var apps = await appDAO?.getAllApp();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios),
          onPressed: (){
            Navigator.of(context).pop();
          },
        ),
      ),
      body: Container(
        height: MediaQuery.of(context).size.height,
        child:  ListView.builder(
          // Let the ListView know how many items it needs to build.
          itemCount: widget.apps.length,
          // Provide a builder function. This is where the magic happens.
          // Convert each item into a widget based on the type of item it is.
          itemBuilder: (context, index) {
            final item = widget.apps[index];
            var title = item.sum;

            if(item.sum==null || item.sum=='') {
              title = widget.totalAll ?? 'Đang diễn ra';
            }
            return ListTile(
              onTap: ()async{
                if(index == widget.apps.length-1) return;
                var app = await appDAO?.getApp(item.id);
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => AppDetail(app)),
                );
              },
              title:
              index < widget.apps.length-1 ? Text(title, style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),) :
              Column(
                crossAxisAlignment:CrossAxisAlignment.start,
                children:[
                  Text("TỔNG KẾT", textAlign: TextAlign.start,style: TextStyle(fontSize: 20, color: Colors.redAccent),),
                  Text(title, style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),),
                ],
              ),
              subtitle: index == widget.apps.length-1 ? Text('') : Text(item.date),
            );
          },
        ),
      ),
    );
  }


}

