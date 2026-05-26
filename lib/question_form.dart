// question_form.dart
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class QuestionForm extends StatefulWidget {
  @override
  _QuestionFormState createState() => _QuestionFormState();
}

class _QuestionFormState extends State<QuestionForm> {
  // Controllers cho form nhập liệu
  final TextEditingController _questionController = TextEditingController();
  final TextEditingController _optionsController = TextEditingController();
  final TextEditingController _correctAnswerController =
      TextEditingController();
  final TextEditingController _explanationController = TextEditingController();

  // Firebase Firestore instance
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // Hàm để gửi dữ liệu vào Firestore
  void _submitForm() async {
    var questionCollection = _firestore.collection('questions');
    var querySnapshot = await questionCollection.get();
    int questionCount = querySnapshot.size;

    // Tạo ID cho câu hỏi mới
    String newQuestionId = 'question_${questionCount + 1}';

    // Thêm tài liệu vào Firestore với ID câu hỏi tự tạo
    _firestore
        .collection('questions')
        .doc(newQuestionId) // Sử dụng ID tự tạo
        .set({
          'question': _questionController.text,
          'options': _optionsController.text,
          'correct_answer': _correctAnswerController.text,
          'explanation': _explanationController.text,
        })
        .then((value) {
          // Hiển thị thông báo thành công và reset form
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Câu hỏi đã được thêm thành công!')),
          );
          _questionController.clear();
          _optionsController.clear();
          _correctAnswerController.clear();
          _explanationController.clear();
        })
        .catchError((error) {
          // Hiển thị thông báo lỗi
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Lỗi khi thêm câu hỏi: $error')),
          );
        });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Nhập Câu Hỏi')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Trường nhập câu hỏi
            TextField(
              controller: _questionController,
              decoration: InputDecoration(labelText: 'Câu hỏi'),
            ),
            SizedBox(height: 10),

            // Trường nhập các đáp án
            TextField(
              controller: _optionsController,
              decoration: InputDecoration(
                labelText: 'Đáp án (cách nhau bằng dấu phẩy)',
              ),
            ),
            SizedBox(height: 10),

            // Trường nhập câu trả lời đúng
            TextField(
              controller: _correctAnswerController,
              decoration: InputDecoration(labelText: 'Đáp án đúng'),
            ),
            SizedBox(height: 10),

            // Trường nhập giải thích
            TextField(
              controller: _explanationController,
              decoration: InputDecoration(labelText: 'Giải thích'),
            ),
            SizedBox(height: 20),

            // Nút gửi
            ElevatedButton(onPressed: _submitForm, child: Text('Thêm câu hỏi')),
          ],
        ),
      ),
    );
  }
}
