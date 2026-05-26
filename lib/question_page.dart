// lib/question_page.dart
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'result_page.dart'; // Trang kết quả

class QuestionPage extends StatefulWidget {
  @override
  _QuestionPageState createState() => _QuestionPageState();
}

class _QuestionPageState extends State<QuestionPage> {
  String? selectedAnswer;
  String question = '';
  List<String> options = [];
  String correctAnswer = '';
  String explanation = '';
  List<String> answeredQuestions = []; // Lưu các câu hỏi đã trả lời

  // Hàm tải câu hỏi ngẫu nhiên từ Firestore
  void _loadRandomQuestion() async {
    var snapshot = await FirebaseFirestore.instance
        .collection('questions')
        .get();

    if (snapshot.docs.isNotEmpty) {
      // Lọc các câu hỏi chưa được trả lời
      var remainingQuestions = snapshot.docs.where((doc) {
        return !answeredQuestions.contains(doc.id);
      }).toList();

      if (remainingQuestions.isNotEmpty) {
        var randomIndex =
            (remainingQuestions..shuffle()).first; // Chọn ngẫu nhiên câu hỏi
        setState(() {
          question = randomIndex['question'];
          options = randomIndex['options'].toString().split(
            ',',
          ); // Chuyển chuỗi thành list
          correctAnswer = randomIndex['correct_answer'];
          explanation = randomIndex['explanation'];
        });
      } else {
        // Nếu không còn câu hỏi nào chưa trả lời
        setState(() {
          question = 'Bạn đã trả lời hết câu hỏi!';
          options = [];
        });
      }
    }
  }

  @override
  void initState() {
    super.initState();
    _loadRandomQuestion(); // Tải câu hỏi ngẫu nhiên khi trang được khởi tạo
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Trả lời câu hỏi')),
      body: ListView(
        // Thay Column bằng ListView để tạo thanh cuộn
        padding: const EdgeInsets.all(16.0),
        children: [
          Container(
            padding: EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: Colors.grey[300],
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              question.isEmpty ? 'Đang tải câu hỏi...' : question,
              style: TextStyle(fontSize: 20),
            ),
          ),
          SizedBox(height: 20),
          // Hiển thị các đáp án
          for (var option in options)
            GestureDetector(
              onTap: () {
                setState(() {
                  selectedAnswer = option;
                });

                // Lưu câu hỏi đã trả lời
                answeredQuestions.add(question);

                // Chuyển sang trang kết quả ngay sau khi chọn đáp án
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => ResultPage(
                      selectedAnswer: selectedAnswer,
                      correctAnswer: correctAnswer,
                      explanation: explanation,
                      loadNextQuestion: _loadRandomQuestion,
                    ),
                  ),
                );
              },
              child: Container(
                margin: EdgeInsets.symmetric(vertical: 8),
                padding: EdgeInsets.all(15),
                decoration: BoxDecoration(
                  color: selectedAnswer == option
                      ? Colors.blue
                      : Colors.grey[300],
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(option, style: TextStyle(fontSize: 18)),
              ),
            ),
        ],
      ),
    );
  }
}
