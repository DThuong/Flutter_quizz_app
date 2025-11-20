import 'package:flutter/material.dart';

class StartScreen extends StatelessWidget {
  const StartScreen(this.startQuiz,{super.key});

  final void Function() startQuiz;
  @override
   Widget build(BuildContext context) {
    return Center(
      // sử dụng comlumn chia cột hình ảnh với text trong flutter
      child: Column(mainAxisSize:MainAxisSize.min,children: [
        Image.asset('assets/images/quiz-logo.png', width: 300,),
        const SizedBox(height: 80),
        const Text(
          'Learn Flutter the fun way!',
          style: TextStyle( // chỉnh sửa text
            color: Colors.white,
            fontSize: 24,
          ),
        ),
        const SizedBox(height: 30), // tạo khoảng cách giữa text và button
        OutlinedButton.icon( // tạo button có icon
          onPressed: startQuiz,
          style: OutlinedButton.styleFrom(
            foregroundColor: Colors.white,
          ),
          icon: const Icon(Icons.arrow_right_alt),
          label: const Text('Start Quiz'),
        ),
      ],)
    );
}
}