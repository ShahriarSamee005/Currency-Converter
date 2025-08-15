import 'package:flutter/material.dart';

class ConverterPage extends StatefulWidget {
  const ConverterPage({super.key});

  @override
  State<ConverterPage> createState() => _ConverterPageState();
}

class _ConverterPageState extends State<ConverterPage> {
  TextEditingController controller = TextEditingController();
  String? errorText;
  double result = 0;

void convert(){
  String text = controller.text;
  if(text.isEmpty)
  {
    errorText = "Enter Amount!!";

  }

  else
  {
    errorText= null;
    result = double.parse(text)*121.64;
  }
  
  setState(() {});
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text("Currency Converter"),
        backgroundColor: const Color.fromARGB(255, 23, 79, 126),
      ),
      body: Center(
        child: SizedBox(
          width: 400,
          height: 500,
          child: Card(
            color: const Color.fromARGB(255, 23, 79, 126),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text("USD "),
                    Icon(Icons.swap_horiz),
                    Text(" BDT")
                  ],
                ),
                SizedBox(height: 20),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: TextField(
                    keyboardType: TextInputType.numberWithOptions(decimal: true),
                    controller: controller,
                    decoration: InputDecoration(
                      labelText: "Amount",
                      prefixIcon: Icon(Icons.monetization_on),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.all(
                          Radius.circular(50)
                        )
                      ),
                      errorText: errorText
                    ),
                  ),
                ),
                SizedBox(height: 20),

                ElevatedButton(onPressed: convert, child: Text("Convert")),
                SizedBox(height: 20),

                Text("BDT $result"),
              ],
            ),
          ),
        ),
      ),
    );
  }
}