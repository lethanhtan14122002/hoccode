// lib/result_page.dart
import 'package:flutter/material.dart';

class ResultPage extends StatelessWidget {
  final String? selectedAnswer;
  final String correctAnswer;
  final String explanation;
  final Function loadNextQuestion;

  ResultPage({
    required this.selectedAnswer,
    required this.correctAnswer,
    required this.explanation,
    required this.loadNextQuestion,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Kết quả')),
      body: SingleChildScrollView(
        // Sử dụng SingleChildScrollView để cuộn nội dung
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                selectedAnswer == correctAnswer ? 'Đúng rồi!' : 'Sai rồi!',
                style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 20),
              Text(
                'Đáp án đúng: $correctAnswer',
                style: TextStyle(fontSize: 20),
              ),
              SizedBox(height: 10),
              Text('Giải thích: $explanation', style: TextStyle(fontSize: 20)),
              SizedBox(height: 30),
              ElevatedButton(
                onPressed: () {
                  loadNextQuestion(); // Tải câu hỏi ngẫu nhiên tiếp theo
                  Navigator.pop(context); // Quay lại trang câu hỏi
                },
                child: Text('Câu hỏi tiếp theo'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
