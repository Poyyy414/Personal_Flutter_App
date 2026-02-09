import 'package:flutter_test/flutter_test.dart';
import 'package:cambiado/main.dart'; 
import 'package:flutter/material.dart';

void main() {
  testWidgets('App loads Home page', (WidgetTester tester) async {
    
    await tester.pumpWidget(const MyPersonalApp()); 

   
    expect(find.text('Home'), findsOneWidget);
    expect(find.text('About Me'), findsNothing);

   
    await tester.tap(find.byIcon(Icons.menu));
    await tester.pumpAndSettle(); 

    await tester.tap(find.text('About'));
    await tester.pumpAndSettle();

    expect(find.text('About Me'), findsOneWidget);
  });
}
