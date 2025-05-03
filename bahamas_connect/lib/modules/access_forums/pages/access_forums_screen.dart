import 'package:bahamas_connect/components/Common_appbar.dart';
import 'package:bahamas_connect/components/bahamas_text_field.dart';
import 'package:bahamas_connect/components/sizes_box.dart';
import 'package:bahamas_connect/modules/access_forums/widgets/access_forums_widget.dart';
import 'package:flutter/material.dart';

class AccessForumsScreen extends StatefulWidget {
  const AccessForumsScreen({super.key});

  @override
  State<AccessForumsScreen> createState() => _AccessForumsScreenState();
}

class _AccessForumsScreenState extends State<AccessForumsScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CommonAppbar(title: "Access Forums"),
      body: ListView(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
            child: Column(
              children: [
                BahamasTextFormField(
                  hintText: "Search",
                  prefixIcon: Icon(Icons.search),
                ),
                hSizedBox1,
                AccessForumsWidget(
                  title: "Health",
                ),
                AccessForumsWidget(
                  title: "Education",
                ),
                AccessForumsWidget(
                  title: "Roads",
                ),
                AccessForumsWidget(
                  title: "Infrastructure",
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}
