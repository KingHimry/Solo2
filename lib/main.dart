import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => ColorProvider(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: const HomeScreen());
  }
}

class ColorProvider extends ChangeNotifier {
  Color _primaryColor = Colors.blue;
  Color _textColor = Colors.white;

  final List<Color> colors = [
    Colors.blue,
    Colors.red,
    Colors.green,
    Colors.pink,
    Colors.yellow,
  ];

  final List<Color> textColors = [
    Colors.white,
    Colors.white,
    Colors.black,
    Colors.white,
    Colors.black,
  ];

  Color get primaryColor => colors[index];
  int index = 0;

  void changeColor() {
    _primaryColor = colors[index];
    _textColor = textColors[index];
    index = (index + 1) % colors.length;
    notifyListeners();
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late final colorProvider = context.watch<ColorProvider>();

  final TextEditingController totalPriceController = TextEditingController();
  final TextEditingController tipPercentageController = TextEditingController();

  bool isValidOne = false;
  bool isValidTwo = false;

  String fieldOneCheck = "";
  String fieldTwoCheck = "";

  late double totalPrice = 0;
  late double tipPercentage = 0;
  late double totalTip = 0;
  late double finalPrice = 0;

  @override
  void dispose() {
    totalPriceController.dispose();
    tipPercentageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        context.read<ColorProvider>().changeColor();
      },

      child: Scaffold(

        appBar: AppBar(
          title: Center(
            child: Text(
              "Tip Calculator",
              style: TextStyle(
                color: colorProvider._textColor,
                fontSize: 60,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          backgroundColor: colorProvider._primaryColor,
        ),

        backgroundColor: colorProvider._primaryColor,

        body: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                children: [
                  Icon(Icons.monetization_on,color: colorProvider._textColor,),
                  Text(
                      "  Total amount",
                    style: TextStyle(
                    color: colorProvider._textColor,
                    fontWeight: FontWeight.bold,
                    fontSize: 30,
                  ),),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8),
              child: TextField(
                controller: totalPriceController,
                decoration: InputDecoration(
                  border: const OutlineInputBorder(),
                  hintText: 'Enter Total Price \$',
                  hintStyle: TextStyle(
                    color: colorProvider._textColor,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                keyboardType: TextInputType.number,
                style: TextStyle(color: colorProvider._textColor),
                onChanged: (value) {
                  if (value.isEmpty) {
                    isValidOne = false;
                    setState(() {
                      fieldOneCheck = "Value cannot be empty!";
                    });
                    throw Exception("Value cannot be empty!");
                  }

                  if (num.tryParse(value) == null) {
                    isValidOne = false;
                    setState(() {
                      fieldOneCheck = "Value must enter a number!";
                    });
                    throw Exception("Value must enter a number!");
                  }

                  if (num.tryParse(value) != null) {
                    if (double.parse(value) < 0) {
                      isValidOne = false;
                      setState(() {
                        fieldOneCheck = "Value must not be negative!";
                      });
                      throw Exception("Value must not be negative!");
                    }
                    isValidOne = true;
                    setState(() {
                      totalPrice = double.parse(value);
                      fieldOneCheck = "";
                    });
                  }
                },
              ),
            ),

            Text(
              isValidOne ? " " : fieldOneCheck,
              style: TextStyle(
                color: Colors.red,
                backgroundColor: Colors.black,
                fontWeight: FontWeight.bold
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                children: [
                  Icon(Icons.percent,color: colorProvider._textColor,),
                  Text("  Tip Percentage",
                  style: TextStyle(
                    color: colorProvider._textColor,
                    fontWeight: FontWeight.bold,
                    fontSize: 30,
                  ),),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8),
              child: TextField(
                decoration: InputDecoration(
                  border: const OutlineInputBorder(),
                  hintText: 'Enter Tip Percentage %',
                  hintStyle: TextStyle(
                    color: colorProvider._textColor,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                keyboardType: TextInputType.number,

                style: TextStyle(color: colorProvider._textColor),
                onChanged: (value) {
                  if (value.isEmpty) {
                    isValidTwo = false;
                    setState(() {
                      fieldTwoCheck = "Value cannot be empty!";
                    });
                    throw Exception("Value cannot be empty!");
                  }

                  if (num.tryParse(value) == null) {
                    isValidTwo = false;
                    setState(() {
                      fieldTwoCheck = "Value must enter a number!";
                    });
                    throw Exception("Value must enter a number!");
                  }

                  if (num.tryParse(value) != null) {
                    if (double.parse(value) < 0) {
                      isValidTwo = false;
                      setState(() {
                        fieldTwoCheck = "Value must not be negative!";
                      });
                      throw Exception("Value must not be negative!");
                    }
                    isValidTwo = true;
                    setState(() {
                      tipPercentage = double.parse(value);
                      fieldTwoCheck = "";
                    });
                  }
                },
              ),
            ),

            Text(
              isValidTwo ? " " : fieldTwoCheck,
              style: TextStyle(
                color: Colors.red,
                backgroundColor: Colors.black,
                fontWeight: FontWeight.bold
              ),
            ),
            SizedBox(height: 10),
            Center(
              child: SizedBox(
                width: 200,
                child: FloatingActionButton(
                  onPressed: () {
                    if (isValidOne && isValidTwo) {
                      setState(() {
                        totalTip = totalPrice * (tipPercentage / 100);
                        finalPrice = totalPrice + totalTip;
                        print("Tip: $totalTip");
                      });
                    }
                  },
                  backgroundColor: Colors.grey,
                  child: Text(
                    "Submit",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1,
                      color: colorProvider._textColor,
                      fontSize: 25,
                    ),
                  ),
                ),
              ),
            ),
            SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.monetization_on_outlined,color: colorProvider._textColor,),
                Center(
                  child: Text(
                    "Tip: \$${totalTip.toStringAsFixed(2)}",
                    style: TextStyle(
                      fontSize: 20,
                      color: colorProvider._textColor,
                      //backgroundColor: Colors.grey.withAlpha(400),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.monetization_on,color: colorProvider._textColor,),
                Center(
                  child: Text(
                    "Total Price: \S${finalPrice.toStringAsFixed(2)}",
                    style: TextStyle(
                      fontSize: 20,
                      color: colorProvider._textColor,
                      // backgroundColor: Colors.grey.withAlpha(400),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
