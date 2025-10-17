import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  int currentCount = 0;
  int allahuAkbarCount = 0;
  int alhamdulillallahCount = 0;
  int subhanAllahCount = 0;
  String currentPhrase = " ابدأ قراءة أذكارك";
  void user_chooce(String Chooce) {
    setState(() {
      currentPhrase = Chooce;
      if (Chooce == 'الله أكبر') {
        allahuAkbarCount++;
        currentCount = allahuAkbarCount;
      } else if (Chooce == 'سبحان الله') {
        subhanAllahCount++;
        currentCount = subhanAllahCount;
      } else if (Chooce == 'الحمد لله') {
        alhamdulillallahCount++;
        currentCount = alhamdulillallahCount;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          toolbarHeight: 70,
          title: Text(
            'سبحة إلكترونية',
            style: TextStyle(
              color: const Color.fromARGB(255, 230, 184, 241),
              fontSize: 30,
              fontWeight: FontWeight.bold,
            ),
          ),
          centerTitle: true,
          backgroundColor: const Color.fromARGB(255, 153, 74, 135),
        ),

        ///////body------******-----
        body: Container(
          margin: EdgeInsets.all(20),
          padding: EdgeInsets.all(20),
          height: 750,
          width: 500,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.all(Radius.circular(20)),
            color: const Color.fromARGB(255, 193, 159, 195),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                currentPhrase,
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: const Color.fromARGB(255, 108, 83, 108),
                ),
              ),
              SizedBox(height: 20),
              Text(
                '$currentCount',
                style: TextStyle(
                  fontSize: 38,
                  color: const Color.fromARGB(255, 96, 79, 97),
                ),
              ),
              SizedBox(height: 40),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  ElevatedButton(
                    onPressed: () {
                      user_chooce('سبحان الله');
                    },
                    child: Text('سبحان الله', style: TextStyle(fontSize: 15)),
                  ),
                  ElevatedButton(
                    onPressed: () {
                      user_chooce('الحمد لله');
                    },
                    child: Text('الحمد لله', style: TextStyle(fontSize: 15)),
                  ),
                  ElevatedButton(
                    onPressed: () {
                      user_chooce('الله أكبر');
                    },
                    child: Text('الله أكبر', style: TextStyle(fontSize: 15)),
                  ),
                  SizedBox(height: 40),
                ],
              ),
              SizedBox(height: 40),
              Container(
                width: 180,
                child: ElevatedButton(
                  onPressed: () {
                    setState(() {
                      currentPhrase = " ابدأ قراءة أذكارك";
                      currentCount = 0;
                      currentCount = 0;
                      allahuAkbarCount = 0;
                      alhamdulillallahCount = 0;
                      subhanAllahCount = 0;
                    });
                  },
                  child: Text('تصفير العداد', style: TextStyle(fontSize: 18)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
