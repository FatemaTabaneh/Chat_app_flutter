class Message{
  final String message;
  final String id;// gmail
  Message(this.message,this.id);
  factory Message.fromjson(jsonData){
    if(jsonData['message']==null || jsonData['id']==null){
      throw Exception('Invalid data');}

    return Message(jsonData['message'],jsonData['id']);
  }
}