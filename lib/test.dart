import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class LearnProvider extends StatefulWidget {
  const LearnProvider({super.key});

  @override
  State<LearnProvider> createState() => _LearnProviderState();
}

class _LearnProviderState extends State<LearnProvider> {
  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => CounterProvider(),
      child: Scaffold(
        appBar: AppBar(title: Text("mohamed"), backgroundColor: Colors.blue),
        body: Builder(
          builder: (context) {
            return Center(
              child: Container(
                padding: EdgeInsets.all(10),
                  child: ListView(
                  children: [
                    Selector<CounterProvider, int>(
                      selector: (context, Provider) => Provider.counter,
                      builder: (context, count, child) {
                        return Text("$count", style: TextStyle(fontSize: 20));
                      },
                    ),
                    Selector<CounterProvider, String>(
                      selector: (context, Provider) => Provider.message,
                      builder: (context, text, child) {
                        return Text("$text", style: TextStyle(fontSize: 20));
                      },
                    ),
                    MaterialButton(
                      onPressed: () {
                        context.read<CounterProvider>().increament();
                      },
                      child: Text("increase 1"),
                      color: Colors.blue,
                    ),
                    MaterialButton(
                      onPressed: () {
                        context.read<CounterProvider>().deccreament();
                      },
                      child: Text("deccrease 1"),
                      color: Colors.blue,
                    ),
                    MaterialButton(
                      onPressed: () {
                        context.read<CounterProvider>().changename();
                      },
                      child: Text("change"),
                      color: Colors.blue,
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class CounterProvider extends ChangeNotifier {
  int counter = 1;
  String message = "mohamed";

  void increament() {
    counter++;
    notifyListeners();
  }

  void deccreament() {
    counter--;
    notifyListeners();
  }

  void changename() {
    message = "FLUTTER";
    notifyListeners();
  }
}
