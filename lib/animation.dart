import 'package:flutter/material.dart';
import 'package:flutter_3d_controller/flutter_3d_controller.dart';




class AnimationScreen extends StatefulWidget {
  const AnimationScreen({super.key, required this.title});
  final String title;

  @override
  State<AnimationScreen> createState() => _AnimationScreenState();
}

class _AnimationScreenState extends State<AnimationScreen> {
  final Flutter3DController controller = Flutter3DController();
  String src = 'assets/3D/earth.glb'; // Path to your 3D model
  String? chosenAnimation;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
      ),
      body: Column(
        children: [
          Expanded(
            child: Flutter3DViewer(
              src: src,
              controller: controller,
              
              onProgress: (double progress) {
                debugPrint('Model loading progress: $progress');
              },
              onLoad: (String modelAddress) {
                debugPrint('Model loaded: $modelAddress');
                // Fetch available animations after model loads
                controller.getAvailableAnimations().then((animations) {
                  setState(() {
                    chosenAnimation = animations.isNotEmpty ? animations[0] : null;
                  });
                });
              },
              onError: (String error) {
                debugPrint('Model failed to load: $error');
              },
            ),
          ),
          // Control buttons
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              IconButton(
                onPressed: () {
                  controller.playAnimation(animationName: chosenAnimation);
                },
                icon: const Icon(Icons.play_arrow),
              ),
              IconButton(
                onPressed: () {
                  controller.pauseAnimation();
                },
                icon: const Icon(Icons.pause),
              ),
              IconButton(
                onPressed: () {
                  controller.setCameraOrbit(20, 20, 5);
                },
                icon: const Icon(Icons.camera_alt_outlined),
              ),
              IconButton(
                onPressed: () {
                  controller.resetCameraOrbit();
                },
                icon: const Icon(Icons.cameraswitch_outlined),
              ),
            ],
          ),
        ],
      ),
    );
  }
}