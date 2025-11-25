import 'package:flutter/material.dart';

class CustomDrawer extends StatelessWidget {
  final String buttonTitle;
  final Icon icon;
  final VoidCallback callback;

  const CustomDrawer(this.buttonTitle, this.icon, this.callback, {super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Header image
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Center(
                child: Image.asset(
                  "assets/images.jpeg",
                  width: 120,
                  height: 120,
                  fit: BoxFit.cover,
                ),
              ),
            ),
            const Divider(),

            // Single button inside the drawer
            ListTile(leading: icon, title: Text(buttonTitle), onTap: callback),
          ],
        ),
      ),
    );
  }
}
