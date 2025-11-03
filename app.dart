import 'package:app_1/custom_title.dart';
import 'package:app_1/flutter_logo_anim.dart';
import 'package:flutter/material.dart';
import 'custom_counter.dart';

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  final GlobalKey<AnimatedListState> _listKey = GlobalKey<AnimatedListState>();
  final List<String> _items = [];
  bool _isDarkMode = false;
  bool _toggled = false;
  bool _pressed = false;
  Color _setColor = Colors.white;

  void _addItem() {
    final int index = _items.length;
    _items.add('Item ${index + 1}');
    _listKey.currentState!.insertItem(
      index,
      duration: const Duration(milliseconds: 400),
    );
  }

  void _toggleTheme(bool value) {
    setState(() {
      _isDarkMode = value;
    });
  }

  void _moveFlutterLogo() {
    setState(() {
      _pressed = !_pressed;
    });
  }

  void _animatedCont() {
    setState(() {
      _toggled = !_toggled;
    });
  }

  void _singleTap() {
    setState(() {
      _setColor = Colors.yellow;
    });
  }

  void _doubleTap() {
    setState(() {
      _setColor = Colors.green;
    });
  }

  void _longPress() {
    setState(() {
      _setColor = Colors.red;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Lab mobile programming',
      theme: _isDarkMode ? ThemeData.dark() : ThemeData.light(),
      home: Scaffold(
        appBar: AppBar(
          title: Text('Lab mobile programming'),
          actions: [
            Switch(
              value: _isDarkMode,
              onChanged: _toggleTheme,
              activeColor: Colors.white,
            ),
          ],
        ),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: SingleChildScrollView(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Wrap(
                    children: [
                      CustomTitle(title: "Task 1", color: Colors.lightBlue),
                      Container(color: Colors.green),
                      Row(
                        children: [
                          Container(color: Colors.red, width: 100, height: 100),
                          Container(
                            color: Colors.blue,
                            width: 100,
                            height: 100,
                          ),
                        ],
                      ),
                      Column(
                        children: [
                          Container(
                            color: Colors.yellow,
                            width: 100,
                            height: 100,
                          ),
                          Container(
                            color: Colors.purple,
                            width: 100,
                            height: 100,
                          ),
                        ],
                      ),
                    ],
                  ),
                  SizedBox(height: 20),
                  Wrap(
                    children: [
                      CustomTitle(title: "Task 4", color: Colors.orange),
                      // Assuming CustomCounter is defined in custom_counter.dart
                      CustomCounter(),
                    ],
                  ),
                  SizedBox(height: 20),
                  Wrap(
                    children: [
                      CustomTitle(
                        title: 'Task 5',
                        color: Colors.deepPurpleAccent,
                      ),
                      GestureDetector(
                        onTap: _animatedCont,
                        child: AnimatedContainer(
                          duration: Duration(seconds: 1),
                          curve: Curves.easeInOut,
                          width: _toggled ? 200 : 100,
                          height: _toggled ? 200 : 100,
                          decoration: BoxDecoration(
                            color: _toggled ? Colors.tealAccent : Colors.teal,
                            borderRadius: BorderRadius.circular(
                              _toggled ? 50 : 0,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 20),
                  Column(
                    children: [
                      CustomTitle(title: 'Task 6', color: Colors.pinkAccent),
                      ElevatedButton(
                        onPressed: _moveFlutterLogo,
                        child: Text("Move Flutter Logo"),
                      ),
                      if (_pressed) MoveFlutterLogo(),
                    ],
                  ),
                  SizedBox(height: 20),
                  Column(
                    children: [
                      CustomTitle(title: 'Task 7', color: Colors.cyan),
                      GestureDetector(
                        onTap: _singleTap,
                        onDoubleTap: _doubleTap,
                        onLongPress: _longPress,
                        child: Container(
                          width: 200,
                          height: 200,
                          color: _setColor,
                          alignment: Alignment.center,
                          child: Text(
                            'Tap, Double Tap or Long Press',
                            textAlign: TextAlign.center,
                            style: TextStyle(color: Colors.black),
                          ),
                        ),
                      ),
                      SizedBox(height: 20),
                      SizedBox(
                        height: 300,
                        child: AnimatedList(
                          key: _listKey,
                          initialItemCount: _items.length,
                          itemBuilder: (context, index, animation) {
                            return SlideTransition(
                              position: animation.drive(
                                Tween<Offset>(
                                  begin: const Offset(1, 0),
                                  end: Offset.zero,
                                ).chain(CurveTween(curve: Curves.easeOut)),
                              ),
                              child: Card(
                                color: Colors.blueAccent,
                                margin: const EdgeInsets.symmetric(
                                  vertical: 5,
                                  horizontal: 10,
                                ),
                                child: ListTile(
                                  title: Text(
                                    _items[index],
                                    style: const TextStyle(color: Colors.white),
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                      ElevatedButton(
                        onPressed: _addItem,
                        child: const Text('Add Item'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
