import 'package:calendar_appbar/calendar_appbar.dart';
import 'package:classpay/pages/home_page.dart';
import 'package:classpay/pages/list_page.dart';
import 'package:classpay/pages/setting_page.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  final List<Widget> _children = [HomePage(), ListPage(), SettingPage()];
  int currentIndex = 0;
  final List<PreferredSizeWidget> _appBars = [
    // AppBar untuk index 0 (HomePage)
    CalendarAppBar(
      backButton: false,
      locale: 'id',
      onDateChanged: (value) => print(value),
      firstDate: DateTime.now().subtract(Duration(days: 140)),
      lastDate: DateTime.now(),
    ),

    // AppBar untuk index 1 (ListPage)
    PreferredSize(
      preferredSize: Size.fromHeight(100),
      child: Container(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 36, horizontal: 16),
          child: Text(
            'Daftar Transaksi',
            style: GoogleFonts.montserrat(fontSize: 20),
          ),
        ),
      ),
    ),

    // AppBar untuk index 2 (SettingPage)
    PreferredSize(
      preferredSize: Size.fromHeight(100),
      child: Container(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 36, horizontal: 16),
          child: Text(
            'Pengaturan',
            style: GoogleFonts.montserrat(fontSize: 20),
          ),
        ),
      ),
    ),
  ];
  // --- BATAS TAMBAHAN ---

  void onTapTapped(int index) {
    setState(() {
      currentIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _appBars[currentIndex],
      floatingActionButton: (currentIndex == 0)
          ? FloatingActionButton(
              onPressed: () {},
              backgroundColor: const Color.fromARGB(150, 31, 71, 228),
              elevation: 0,
              child: Icon(Icons.add),
            )
          : null,
      body: _children[currentIndex],

      bottomNavigationBar: BottomAppBar(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            IconButton(
              onPressed: () {
                onTapTapped(0);
              },
              icon: Icon(Icons.home_filled),
            ),
            SizedBox(width: 20),
            IconButton(
              onPressed: () {
                onTapTapped(1);
              },
              icon: Icon(Icons.list_rounded),
            ),
            SizedBox(width: 20),
            IconButton(
              onPressed: () {
                onTapTapped(2);
              },
              icon: Icon(Icons.settings),
            ),
          ],
        ),
      ),
    );
  }
}
