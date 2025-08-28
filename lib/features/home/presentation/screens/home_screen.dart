import 'package:flutter/material.dart';
import 'package:tdesign_flutter/tdesign_flutter.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(56),
        child: SafeArea(
          child: TDSearchBar(
            placeHolder: '搜索预设文案',
            style: TDSearchStyle.round,
            alignment: TDSearchAlignment.left,
            onTextChanged: (String text) {
              // setState(() {
              //   inputText = text;
              // });
            },
          ),
        ),
      ),
    );
  }
}
