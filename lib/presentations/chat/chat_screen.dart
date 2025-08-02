//importM
import 'package:flutter/material.dart';
import 'package:yes_no_app/presentations/widgets/chat/her_message_bubble.dart';
import 'package:yes_no_app/presentations/widgets/chat/my_message_bubble.dart';
import 'package:yes_no_app/presentations/widgets/shared/message_field_box.dart';

//stles
class ChatScreen extends StatelessWidget {
  const ChatScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        //el leading normalmente va antes del tittle
        leading: Padding(
          padding: const EdgeInsets.all(4.0),
          child: CircleAvatar(
            backgroundImage: NetworkImage(
              'https://scontent.flim2-6.fna.fbcdn.net/v/t39.30808-6/482054477_2126739061111078_819452291358332054_n.jpg?_nc_cat=107&ccb=1-7&_nc_sid=a5f93a&_nc_eui2=AeHoWi1s9duOoAw-pqz5E7YltI-ngy-3bw-0j6eDL7dvDy7SAkLv-Xd5QcL1ttPMF_94nGUzENZ8-Urk76ebFnEm&_nc_ohc=dUoPAJzQMWYQ7kNvwG_8OPA&_nc_oc=AdkAvBRk8wG93CWc4o3Pn0357zMcN3sFafdr66M5yejeSf0fFvSSLDfG73JC7p0bsvunInFnKtYx8bsoJIcM9WT-&_nc_zt=23&_nc_ht=scontent.flim2-6.fna&_nc_gid=r53K43MPIQIiIC8XWkRGRQ&oh=00_AfSruDTsjwa4ax6KxbKVAFUbxnaqgNYYXZO0JXffIsS5Mw&oe=6892F55D',
            ),
          ),
        ),
        title: Text('Mi Peque<3'),
      ),
      //container es un DIV
      body: _ChatView(),
    );
  }
}

class _ChatView extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10),
        child: Column(
          children: [
            Expanded(
              child: ListView.builder(
                itemCount: 10,
                //el index viene hacer como la linea dentro la lista o la fila
                itemBuilder: (context, index) {
                  return (index % 2 == 0)
                      ? HerMessageBubble()
                      : MyMessageBubble();
                },
              ),
            ),
          /// Caja de Texto de Mensajes
            MessageFieldBox()//2
          ],
        ),
      ),
    );
  }
}
