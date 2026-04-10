import 'package:chat_app/Constants.dart';
import 'package:chat_app/Models/message.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../Componets/ChatBubble.dart';

class chat_page extends StatelessWidget {
  static String id = 'Chat_page';
  TextEditingController controller = TextEditingController();

  final _controllerList = ScrollController();

  CollectionReference message = FirebaseFirestore.instance.collection(
    KMessageCollection,
  );

  @override
  Widget build(BuildContext context) {
    //String email = ModalRoute.of(context)!.settings.arguments as String;
    final String email = ModalRoute.of(context)!.settings.arguments as String;    return StreamBuilder<QuerySnapshot>(
      stream: message.orderBy('createdAt',descending: true).snapshots(),
      builder: (context, snapshot) {
        if (snapshot.hasData) {
          List<Message> messagesList = [];
          for (int i = 0; i < snapshot.data!.docs.length; i++) {
            try {
              messagesList.add(Message.fromjson(snapshot.data!.docs[i]));
            } catch (e) {
              print('Error parsing message: $e');
              print(snapshot.data!.docs[i].data());
            }
          }
          return Scaffold(
            appBar: AppBar(
              automaticallyImplyLeading: false,
              backgroundColor: kPrimaryColor,
              centerTitle: true,
              title: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset(
                    'assets/images/scholar.png',
                    height: 50,
                    width: 50,
                  ),
                  Text('Chat', style: TextStyle(color: Colors.white)),
                ],
              ),
            ),
            body: ListView.builder(
              reverse: true,
              controller: _controllerList,
              itemCount: messagesList.length,
              itemBuilder: (context, index) {
                return messagesList[index].id==email ?
                  chatBubble(messages: messagesList[index]) : chatBubbleForFriend(messages: messagesList[index],);
              },
            ),

            bottomNavigationBar: BottomAppBar(
              child: TextField(
                controller: controller,
                onSubmitted: (data) {
                  message.add({'message': data,
                    'createdAt': DateTime.now(),
                    'id': email,
                  });
                  controller.clear();
                  //scroll list view to end
                  _controllerList.animateTo(
                    0,
                    duration: Duration(milliseconds: 500),
                    curve: Curves.easeIn,
                  );
                },
                decoration: InputDecoration(
                  hintText: 'Send Message',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: BorderSide(color: kPrimaryColor),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: BorderSide(color: kPrimaryColor),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: BorderSide(color: kPrimaryColor),
                  ),
                  suffixIcon: IconButton(
                    onPressed: () {},
                    icon: Icon(Icons.send),
                  ),
                ),
              ),
            ),
          );
        } else {
          return Text('Loading...');
        }
      },
    );
  }
}
