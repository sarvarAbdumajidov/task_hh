import 'package:flutter/material.dart';

class TabViewPage extends StatefulWidget {
  const TabViewPage({super.key});

  @override
  State<TabViewPage> createState() => _TabViewPageState();
}

class _TabViewPageState extends State<TabViewPage> with TickerProviderStateMixin {
  int _selectedIndex = 0;
  late TabController _tabController;

  final List<Widget> _tabContents = [
    Container(
      padding: EdgeInsets.all(16),
      color: Colors.amber[100],
      child: Center(child: Text("Tab1", style: TextStyle(fontSize: 20))),
    ),
    Container(
      padding: EdgeInsets.all(16),
      color: Colors.green[100],
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: 150),
          Center(child: Text("Tab2", style: TextStyle(fontSize: 20))),
          SizedBox(height: 150),
        ],
      ),
    ),
    Container(
      padding: EdgeInsets.all(16),
      color: Colors.blue[100],
      child: Center(child: Text("Tab3", style: TextStyle(fontSize: 20))),
    ),
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: _tabContents.length, vsync: this);
    _tabController.addListener(() {
      if (_tabController.indexIsChanging) {
        setState(() {
          _selectedIndex = _tabController.index;
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('HH')),
      body: DefaultTabController(
        length: 3,
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            SizedBox(height: 100, child: Card(color: Colors.blueAccent)),
            SizedBox(
              height: 50,
              child: TabBar(
                controller: _tabController,
                tabs: [Tab(text: 'Tab 1'), Tab(text: 'Tab 2'), Tab(text: 'Tab 3')],
              ),
            ),
            // Dynamic content
            AnimatedSize(
              duration: Duration(milliseconds: 300),
              curve: Curves.easeInOut,
              child: _tabContents[_selectedIndex],
            ),
            // Other content
            SizedBox(height: 100, child: Card(color: Colors.blueAccent)),
            SizedBox(height: 100, child: Card(color: Colors.blueAccent)),
            SizedBox(height: 100, child: Card(color: Colors.blueAccent)),
            SizedBox(height: 100, child: Card(color: Colors.blueAccent)),
          ],
        ),
      ),
    );
  }
}
