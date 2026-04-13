import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

/**
 * Created by Eng.Eyad AlSayed on 11/04/2026.
 * Working with Assets (Images and SVGs).
 */

void main() {
  runApp(const AssetsExampleApp());
}

class AssetsExampleApp extends StatelessWidget {
  const AssetsExampleApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const AssetsScreen(),
    );
  }
}

class AssetsScreen extends StatelessWidget {
  const AssetsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Assets Example')),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SectionHeader(title: '1. Local Image Asset'),
              const Text('Using Image.asset() to load PNG/JPG:'),
              const SizedBox(height: 10),

              Center(
                child: Image.asset(
                  'assets/images/batter_fly.jpg',
                  height: 150,
                  errorBuilder: (context, error, stackTrace) {
                    return const ErrorBox(
                      message:
                          'Image not found at assets/images/batter_fly.jpg',
                    );
                  },
                ),
              ),

              const Divider(height: 40),

              const SectionHeader(title: '2. Local SVG Asset'),
              const Text('Using SvgPicture.asset() from flutter_svg:'),
              const SizedBox(height: 10),

              Center(
                child: SvgPicture.asset(
                  'assets/icons/user.svg',
                  height: 150,
                  placeholderBuilder: (BuildContext context) =>
                      const CircularProgressIndicator(),
                  // SVGs can be easily recolored
                  colorFilter: const ColorFilter.mode(
                    Colors.blue,
                    BlendMode.srcIn,
                  ),
                  semanticsLabel: 'User SVG',
                ),
              ),

              const Divider(height: 40),

              const SectionHeader(title: '3. Network Image'),
              const Text('Using Image.network() for remote URLs:'),
              const SizedBox(height: 10),

              Center(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.network(
                    'https://picsum.photos/400/200',
                    loadingBuilder: (context, child, loadingProgress) {
                      if (loadingProgress == null) return child;
                      return const CircularProgressIndicator();
                    },
                  ),
                ),
              ),

              const SizedBox(height: 40),
              const InfoBox(),
            ],
          ),
        ),
      ),
    );
  }
}

// Helper UI Components
class SectionHeader extends StatelessWidget {
  final String title;

  const SectionHeader({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.bold,
        color: Colors.blueGrey,
      ),
    );
  }
}

class ErrorBox extends StatelessWidget {
  final String message;

  const ErrorBox({super.key, required this.message});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      color: Colors.red.shade50,
      child: Text(message, style: const TextStyle(color: Colors.red)),
    );
  }
}

class InfoBox extends StatelessWidget {
  const InfoBox({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.blue.shade50,
        borderRadius: BorderRadius.circular(8),
      ),
      child: const Column(
        children: [
          Text(
            'Check pubspec.yaml!',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 5),
          Text(
            'Make sure you have declared your asset folders in the "flutter" section.',
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
