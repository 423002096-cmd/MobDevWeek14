import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';

import 'firebase_options.dart';
import 'notification_service.dart';

void main() async {

  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {

  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {

    return MaterialApp(

      debugShowCheckedModeBanner: false,

      title: 'Monochrome Push Notification',

      theme: ThemeData(

        brightness: Brightness.dark,

        scaffoldBackgroundColor: Colors.black,

        fontFamily: 'Roboto',
      ),

      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {

  const HomePage({super.key});

  @override
  State<HomePage> createState() =>
      _HomePageState();
}

class _HomePageState
    extends State<HomePage> {

  final NotificationService
      _notificationService =
      NotificationService();

  @override
  void initState() {

    super.initState();

    WidgetsBinding.instance
        .addPostFrameCallback((_) {

      _notificationService.initialize(
        context,
      );
    });
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      body: Center(

        child: Padding(

          padding:
              const EdgeInsets.all(25),

          child: Container(

            padding:
                const EdgeInsets.all(30),

            decoration: BoxDecoration(

              color:
                  const Color(0xFF111111),

              borderRadius:
                  BorderRadius.circular(25),

              border: Border.all(
                color: Colors.white12,
              ),
            ),

            child: Column(

              mainAxisSize:
                  MainAxisSize.min,

              children: [

                const Icon(
                  Icons.notifications_active,
                  size: 90,
                  color: Colors.white,
                ),

                const SizedBox(height: 25),

                const Text(

                  "PUSH NOTIFICATION",

                  textAlign:
                      TextAlign.center,

                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight:
                        FontWeight.bold,
                    letterSpacing: 2,
                  ),
                ),

                const SizedBox(height: 10),

                const Text(

                  "Firebase Cloud Messaging",

                  style: TextStyle(
                    color: Colors.white54,
                    fontSize: 14,
                    letterSpacing: 1,
                  ),
                ),

                const SizedBox(height: 30),

                Container(

                  padding:
                      const EdgeInsets.all(15),

                  decoration: BoxDecoration(

                    color: Colors.black,

                    borderRadius:
                        BorderRadius.circular(15),

                    border: Border.all(
                      color: Colors.white10,
                    ),
                  ),

                  child: const Row(

                    children: [

                      Icon(
                        Icons.circle,
                        size: 12,
                        color:
                            Colors.white70,
                      ),

                      SizedBox(width: 10),

                      Expanded(
                        child: Text(

                          "Waiting for notifications...",

                          style: TextStyle(
                            color:
                                Colors.white70,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 25),

                const Divider(
                  color: Colors.white12,
                ),

                const SizedBox(height: 15),

                const Text(

                  "Check terminal for FCM token",

                  textAlign:
                      TextAlign.center,

                  style: TextStyle(
                    color: Colors.white38,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}