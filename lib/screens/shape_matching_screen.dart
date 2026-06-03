import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../utils/app_colors.dart';

class ShapeMatchingScreen extends StatefulWidget {
  const ShapeMatchingScreen({super.key});

  @override
  State<ShapeMatchingScreen> createState() => _ShapeMatchingScreenState();
}

class _ShapeMatchingScreenState extends State<ShapeMatchingScreen> {
  final Map<String, bool> score = {};
  final List<String> shapes = ['🔴', '🟦', '🔺', '⭐', '💚'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFCE4EC),
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(),
            const Text(
              'IDENTIFICA LAS FORMAS',
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: AppColors.pink),
            ).animate().fadeIn(),
            const SizedBox(height: 40),
            Expanded(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  // Drag sources
                  Column(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: shapes.map((shape) {
                      return Draggable<String>(
                        data: shape,
                        feedback: _buildShape(shape, 80, true),
                        childWhenDragging: _buildShape(shape, 80, false, opacity: 0.3),
                        child: score[shape] == true 
                          ? const SizedBox(width: 80, height: 80)
                          : _buildShape(shape, 80, false),
                      );
                    }).toList(),
                  ),
                  // Drop targets
                  Column(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: shapes.map((shape) {
                      return DragTarget<String>(
                        onAcceptWithDetails: (details) {
                          if (details.data == shape) {
                            setState(() {
                              score[shape] = true;
                            });
                          }
                        },
                        builder: (context, candidateData, rejectedData) {
                          return score[shape] == true
                            ? _buildShape(shape, 80, false)
                                .animate().scale(duration: 400.ms, curve: Curves.elasticOut)
                            : Container(
                                width: 85,
                                height: 85,
                                decoration: BoxDecoration(
                                  color: Colors.grey[300],
                                  borderRadius: BorderRadius.circular(15),
                                  border: Border.all(color: Colors.grey, width: 2, style: BorderStyle.solid),
                                ),
                                child: Center(
                                  child: Opacity(
                                    opacity: 0.2,
                                    child: Text(shape, style: const TextStyle(fontSize: 40)),
                                  ),
                                ),
                              );
                        },
                      );
                    }).toList(),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          IconButton(
            icon: const Icon(Icons.arrow_back_ios, color: AppColors.pink, size: 30),
            onPressed: () => Navigator.pop(context),
          ),
          const Spacer(),
          const Text('🦁', style: TextStyle(fontSize: 50)),
        ],
      ),
    );
  }

  Widget _buildShape(String shape, double size, bool isDragging, {double opacity = 1.0}) {
    return Opacity(
      opacity: opacity,
      child: Material(
        color: Colors.transparent,
        child: Container(
          width: size,
          height: size,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(15),
            boxShadow: isDragging ? [const BoxShadow(color: Colors.black26, blurRadius: 10)] : null,
            border: Border.all(color: AppColors.purple, width: 3),
          ),
          child: Center(
            child: Text(shape, style: TextStyle(fontSize: size / 2)),
          ),
        ),
      ),
    );
  }
}
