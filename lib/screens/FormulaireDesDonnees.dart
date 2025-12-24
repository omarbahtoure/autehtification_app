import 'dart:async';

import 'package:flutter/material.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const MyHomePage(title: 'test'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  double poids = 0.0;
  bool genre = false;
  String? age;
  double taille = 170.0;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: (() => FocusScope.of(context).requestFocus(FocusNode())),
      child: Scaffold(
        appBar: AppBar(title: Text(widget.title), backgroundColor: setColor()),

        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              texAvcStyle(
                "Remplisser tous les champ pour continuer",
                color: setColor(),
              ),
              Card(
                elevation: 10.0,
                child: Column(
                  children: [
                    padding(),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        texAvcStyle("Femme", color: Colors.pink),
                        Switch(
                          inactiveTrackColor: Colors.pink,
                          activeTrackColor: Colors.blue,
                          value: genre,
                          onChanged: (bool b) {
                            setState(() {
                              genre = b;
                            });
                          },
                        ),
                        texAvcStyle("Homme", color: Colors.blue),
                      ],
                    ),
                    padding(),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: setColor(),
                      ),
                      onPressed: () {
                        montrePicker();
                      },

                      child: texAvcStyle(
                        (age == null)
                            ? "Apuyer pour entrer votre date de naissance"
                            : "Votre Age est de $age",
                        color: Colors.white,
                      ),
                    ),
                    padding(),
                    texAvcStyle(
                      "votre taille est de ${taille.toStringAsFixed(2)} cm",
                      color: setColor(),
                    ),
                    padding(),
                    Slider(
                      value: taille,
                      onChanged: (double d) {
                        setState(() {
                          taille = d;
                        });
                      },
                      max: 215.0,
                      min: 100.0,
                      activeColor: setColor(),
                    ),
                    TextField(
                      keyboardType: TextInputType.number,
                      onChanged: (String string) {
                        setState(() {
                          poids = double.tryParse(string)!;
                        });
                      },
                      decoration: InputDecoration(
                        hintText: "Entrer votre poids",
                      ),
                    ),
                    padding(),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Padding padding() {
    return Padding(padding: EdgeInsetsGeometry.only(top: 20));
  }

  Future<void> montrePicker() async {
    DateTime? choix = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
      initialDatePickerMode: DatePickerMode.year,
    );

    if (choix != null) {
      Duration diff = DateTime.now().difference(choix);
      int jours = diff.inDays;
      int ans = jours ~/ 365;
      int mois = (diff.inDays % 365) ~/ 30;

      setState(() {
        age = "$ans ans et $mois mois";
      });
    }
  }

  Color setColor() {
    return genre ? Colors.blue : Colors.pink;
  }

  Text texAvcStyle(String data, {color = Colors.black, fontSize = 15.0}) {
    return Text(
      data,
      textAlign: TextAlign.center,
      style: TextStyle(color: color, fontSize: fontSize),
    );
  }
}
