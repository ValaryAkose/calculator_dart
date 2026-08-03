import 'package:flutter/material.dart';

class CounterScreen extends StatefulWidget {
  const CounterScreen({super.key});

  @override
  State<CounterScreen> createState() {
      print('createState');
      return _CounterScreenState();
  }
}

class _CounterScreenState extends State<CounterScreen> {
  late int _counter;

  @override
  void initState() {
    print("initState");
    _counter = 0;
    super.initState();
  }

  void _increment() {
    setState(() {
      _counter += 1;
    });
  }

  @override
  void deactivate() {
    print('deactivate');
    super.deactivate();
  }

  @override
  void dispose() {
    print('dispose');
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    print('build');
    return Scaffold(
      appBar: AppBar(title :Text('Widget Lifecycle Demo')),
      body:SafeArea(
        child:Column(
        children:[
          Text(_counter.toString()),

          ElevatedButton(onPressed: _increment,
          child: Text('Increment')),
        ],
        ),
      ),
      );
  }
}

