import 'package:court_booking/Payment_method.dart';
import 'package:court_booking/booking_receipt.dart';
import 'package:court_booking/home_page.dart';
import 'package:court_booking/landing_page.dart';
import 'package:court_booking/order_summary.dart';
import 'package:court_booking/package_duration.dart';
import 'package:court_booking/qris_payment.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyWidget());
} 
class MyWidget extends StatelessWidget {
  const MyWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Court Booking',
      debugShowCheckedModeBanner: false,  
      initialRoute: '/',
      routes: {
        '/': (context) => const LandingPage(),
        '/home': (context) => const HomePage(),
        '/package_duration': (context) => const PackageDuration(),
        '/order_summary': (context) =>const OrderSummary(),
        '/payment_method': (context) => const PaymentMethod(),
        '/booking_receipt': (context) => const BookingReceipt(),
        '/qris_payment': (context) => const QrisPaymentPage (),
      },
    );
  }
}