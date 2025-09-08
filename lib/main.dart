import 'dart:math';

import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'app.dart';//
void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Supabase.initialize(
    url: 'https://beuyccyusgrudpfxwrsn.supabase.co',
    anonKey:
    'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImJldXljY3l1c2dydWRwZnh3cnNuIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NTE4MjYyNzQsImV4cCI6MjA2NzQwMjI3NH0.sUK7cahg6Q8fFPif8pSyB55vCBLtWvvIO0EtbVbfyW0',
  );
  runApp(app());
}