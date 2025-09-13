import 'package:doc_care/core/routing/appRouter.dart';
import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Supabase.initialize(
      url: 'https://lpuqhsgcbjjrbbocljqy.supabase.co',
      anonKey:
          'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImxwdXFoc2djYmpqcmJib2NsanF5Iiwicm9sZSI6ImFub24iLCJpYXQiOjE3NTQzMTI4MTQsImV4cCI6MjA2OTg4ODgxNH0.d4RJLKy5cgNcJcZjdTD7EWyIRVhf8FXLCnfK4QuP-68');
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      routerConfig: Approuter.goRouter,
    );
  }
}
