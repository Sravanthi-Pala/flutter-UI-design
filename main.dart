import 'package:flutter/material.dart';

void main() {
  runApp(TextDemoApp());
}

class TextDemoApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Text Widget Demo',
      home: Scaffold(
        appBar: AppBar(
          title: Text('Text Widget Examples'),
        ),
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Simple Text
              Text('Hello, Flutter!'),

              SizedBox(height: 20),

              // Text with style
              Text(
                'Styled Text',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.blue,
                ),
              ),

              SizedBox(height: 20),

              // Text with alignment and overflow
              Text(
                'This is a very long text that will overflow if not handled properly.',
                textAlign: TextAlign.center,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),

              SizedBox(height: 20),

              // Text with different font styles
              Text(
                'Italic & Underlined',
                style: TextStyle(
                  fontStyle: FontStyle.italic,
                  decoration: TextDecoration.underline,
                  fontSize: 18,
                  color: Colors.green,
                ),
              ),

              SizedBox(height: 20),

              // Text.rich with multiple styles
              Text.rich(
                TextSpan(
                  text: 'This is ',
                  children: <TextSpan>[
                    TextSpan(
                      text: 'bold',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    TextSpan(text: ' and '),
                    TextSpan(
                      text: 'colored',
                      style: TextStyle(color: Colors.red),
                    ),
                    TextSpan(text: ' text.'),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
