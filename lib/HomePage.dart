import 'dart:math';

import 'package:flutter/material.dart';
import 'package:zego_uikit_prebuilt_call/zego_uikit_prebuilt_call.dart';
import 'package:zego_uikit/zego_uikit.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  TextEditingController userId  = TextEditingController();
  TextEditingController userName = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("Home"),
            SizedBox(height: 20),
            TextFormField(
              controller: userId,
              onChanged: (_) => setState(() {}),
              decoration: InputDecoration(
                hintText: "Enter Id",
              ),
            ),
            TextFormField(
              controller: userName,
              onChanged: (_) => setState(() {}),
              decoration: InputDecoration(
                hintText: "Enter User Name",
              ),
            ),
            ZegoSendCallInvitationButton(
              isVideoCall: true,
              //You need to use the resourceID that you created in the subsequent steps.
              //Please continue reading this document.
              resourceID: "videocallapp",
              invitees: [ZegoUIKitUser(id: userId.text, name: userName.text)],
            ),
          ],
        ),
      ),
    );
  }
}
