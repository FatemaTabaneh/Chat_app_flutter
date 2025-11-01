import 'package:flutter/material.dart';

import '../Constants.dart';
import '../Models/message.dart';

class chatBubble extends StatelessWidget {
Message? messages;
chatBubble({this.messages});
  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Container(
        margin: EdgeInsets.all(8),
        padding: EdgeInsets.symmetric(vertical: 20, horizontal: 10),
        decoration: BoxDecoration(
          color: kPrimaryColor,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(20),
            topRight: Radius.circular(20),
            bottomRight: Radius.circular(20),
          ),
        ),
        child: Text(messages!.message, style: TextStyle(color: Colors.white)),
      ),
    );
  }
}
class chatBubbleForFriend extends StatelessWidget {
  Message? messages;
  chatBubbleForFriend({this.messages});
  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerRight,
      child: Container(
        margin: EdgeInsets.all(8),
        padding: EdgeInsets.symmetric(vertical: 20, horizontal: 10),
        decoration: BoxDecoration(
          color: Colors.orange,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(20),
            topRight: Radius.circular(20),
            bottomLeft: Radius.circular(20),
          ),
        ),
        child: Text(messages!.message, style: TextStyle(color: Colors.white)),
      ),
    );
  }
}
