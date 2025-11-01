import 'package:flutter/material.dart';

class text_field_comp extends StatelessWidget {
final String? text;
bool? obScure;
Function(String)? onchange;
 text_field_comp({this.text,this.onchange,this.obScure=false});
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      obscureText: obScure!,
      validator: (data){
        if(data!.isEmpty){
          return 'there is wrong';
        }
      },
      onChanged: onchange,
      decoration: InputDecoration(

        hintText: '$text',
        hintStyle: TextStyle(
          color: Colors.white,
        ),
        border: OutlineInputBorder(
          borderSide: BorderSide(
            color: Colors.white
          )
        ),
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(
            color: Colors.white
          )
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(
            color:Color(0xff708993),
          )
        )
      ),
    );
  }
}
