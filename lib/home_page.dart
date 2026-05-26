// lib/home_page.dart
import 'package:flutter/material.dart';
import 'question_form.dart'; // Trang nhập câu hỏi
import 'question_page.dart'; // Trang trả lời câu hỏi

class HomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Trang chính')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Nút điều hướng đến trang nhập câu hỏi
            ElevatedButton(
              onPressed: () {
                // Dùng Navigator để chuyển đến trang nhập câu hỏi
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => QuestionForm(),
                  ), // Truyền trang QuestionForm
                );
              },
              child: Text('Nhập câu hỏi'),
            ),
            SizedBox(height: 20),
            // Nút điều hướng đến trang trả lời câu hỏi
            ElevatedButton(
              onPressed: () {
                // Dùng Navigator để chuyển đến trang trả lời câu hỏi
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => QuestionPage(),
                  ), // Truyền trang QuestionPage
                );
              },
              child: Text('Trả lời câu hỏi'),
            ),
          ],
        ),
      ),
    );
  }
}
