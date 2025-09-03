import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class AuthenticatedLayout extends StatelessWidget {
  final Widget? body;
  final Widget? drawer;
  final Widget? appbar;
  final Widget? floatingActionButton;
  final Widget? bottomNavigationBar;
  const AuthenticatedLayout({super.key,
  this.body,
  this.drawer,
  this.appbar, 
  this.floatingActionButton, 
  this.bottomNavigationBar});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: drawer,
      appBar: AppBar(),
      body: body,
      floatingActionButton: floatingActionButton,
      bottomNavigationBar: bottomNavigationBar,
    );
  }
}