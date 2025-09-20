// lib/screens/settings_screen.dart

import 'package:flutter/material.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  // 나중에 실제 데이터로 바꿀 임시 데이터
  final List<Map<String, String>> characters = [
    {'name': '캐릭터 1', 'image': 'assets/images/character1.png'},
    {'name': '캐릭터 2', 'image': 'assets/images/character2.png'},
  ];

  //final List<String> stickers = ['😀', '😴', '😎', '😂', '😍', '😭'];

  final List<String> stickerImages = [
    'assets/images/stickers/loopy1.png',
    'assets/images/stickers/loopy2.png',
    'assets/images/stickers/loopy3.png',
    'assets/images/stickers/loopy4.png',
    'assets/images/stickers/loopy5.png',
    'assets/images/stickers/loopy6.png',
  ];

  int selectedCharacterIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          '내 캐릭터',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        foregroundColor: Colors.black,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 캐릭터 선택 섹션
            _buildCharacterSelector(),
            const SizedBox(height: 32),
            // 스티커 섹션
            const Text(
              '스티커',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            _buildStickerGrid(),
          ],
        ),
      ),
    );
  }

  Widget _buildCharacterSelector() {
    return SizedBox(
      height: 120,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: characters.length + 1,
        itemBuilder: (context, index) {
          if (index == characters.length) {
            return _buildAddCharacterButton();
          }

          final character = characters[index];
          bool isSelected = (index == selectedCharacterIndex);

          return GestureDetector(
            onTap: () => setState(() => selectedCharacterIndex = index),
            child: Container(
              width: 90,
              margin: const EdgeInsets.only(right: 12),
              decoration: BoxDecoration(
                color: isSelected ? Colors.blue.shade50 : Colors.grey.shade100,
                borderRadius: BorderRadius.circular(12),
                border: isSelected
                    ? Border.all(color: Colors.blue, width: 2)
                    : null,
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset(
                    character['image']!,
                    height: 50,
                    errorBuilder: (context, error, stackTrace) =>
                        const Icon(Icons.person, size: 50),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    character['name']!,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildAddCharacterButton() {
    return Container(
      width: 90,
      margin: const EdgeInsets.only(right: 12),
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade300, width: 1.5),
      ),
      child: const Icon(Icons.add, size: 40, color: Colors.grey),
    );
  }

  // _buildStickerGrid 함수를 찾으세요.

  Widget _buildStickerGrid() {
    return Expanded(
      child: GridView.builder(
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 4,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
        ),
        itemCount: stickerImages.length, // <<-- stickerImages.length로 변경
        itemBuilder: (context, index) {
          return Container(
            decoration: BoxDecoration(
              color: Colors.grey.shade100,
              borderRadius: BorderRadius.circular(12),
            ),
            // child 부분을 아래와 같이 수정합니다.
            child: Padding(
              padding: const EdgeInsets.all(8.0), // 이미지에 여백을 줘서 보기 좋게
              child: Image.asset(
                stickerImages[index], // Text 대신 Image.asset 사용
              ),
            ),
          );
        },
      ),
    );
  }
}
