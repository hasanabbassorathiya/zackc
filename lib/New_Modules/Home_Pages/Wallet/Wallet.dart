// ignore_for_file: library_private_types_in_public_api, file_names

import 'package:cryptoandcoapp/custom/custom_switch.dart';
import 'package:flutter/material.dart';

import 'Balance_screen.dart';

class WalletScreen extends StatefulWidget {
  const WalletScreen({super.key}); // Null safety

  @override
  _WalletScreenState createState() => _WalletScreenState();
}

class _WalletScreenState extends State<WalletScreen>
    with SingleTickerProviderStateMixin {
  bool loading = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: Stack(
          children: <Widget>[
            AbsorbPointer(
              absorbing: loading,
              child: Opacity(
                opacity: loading ? 0.9 : 1.0,
                child: const BalanceScreen(),
              ),
            ),
            CustomLoader(isloading: loading)
          ],
        ));
  }
}
