import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:to_do_list/page/sign_up_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Supabase.initialize(
    anonKey:
        'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImJtcnFteHV4c3JydHN1Ymp1Y2FqIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NTc5MDE3MjQsImV4cCI6MjA3MzQ3NzcyNH0.eymXIuYVzgghsay7jxSSA_iuGGxaa8biSbjDqZfyTrs',
    url: 'https://bmrqmxuxsrrtsubjucaj.supabase.co',
  );

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: SignupPage(),
    );
  }
}
