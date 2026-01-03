import 'package:flutter/material.dart';

class VedioSection extends StatelessWidget {
  List vediolists = [
    'Introdction to Flutter',
    'Installing Flutter on windows',
    'Set up Emulator',
    'Creating our First App',
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: vediolists.length,
      physics: NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      itemBuilder: (context, index) {
        return ListTile(
          leading: Container(
            padding: EdgeInsets.all(5),
            decoration: BoxDecoration(
              color: index == 0
                  ? Color(0xFF674AEF)
                  : Color(0xFF674AEF).withOpacity(0.6),
              shape: BoxShape.circle,
            ),
            child: Icon(Icons.play_arrow_rounded,
              color: Colors.white, size: 30,
            ),

          ),
          title: Text(vediolists[index]),
          subtitle: Text('2 Mins 50 sec'),
        );
      },
    );
  }
}
