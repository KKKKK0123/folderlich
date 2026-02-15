import 'package:flutter/material.dart';
import 'fooderlich_theme.dart';

class Card1 extends StatelessWidget {
  const Card1({super.key});

  final String category = 'Editor\'s Choice';
  final String title = 'The Art of Dough';
  final String description = 'Learn to make the perfect bread dough.';
  final String chef = 'Ray Wenderlich';

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        width: 350,
        height: 450,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16.0),
          image: const DecorationImage(
            image: AssetImage('images/mag.jpg'),
            fit: BoxFit.cover,
          ),
        ),
        child: Stack(
          children: [

            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16.0),
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.black.withOpacity(0.6),
                    Colors.transparent,
                    Colors.black.withOpacity(0.8),
                  ],
                ),
              ),
            ),
       
            Positioned(
              top: 20,
              left: 20,
              child: Text(
                category,
                style: FooderlichTheme.darkTextTheme.bodyLarge?.copyWith(
                  color: Colors.orangeAccent,
                  letterSpacing: 1.2,
                ),
              ),
            ),

             
            Positioned(
              top: 55,
              left: 20,
              right: 20,
              child: Text(
                title,
                style: FooderlichTheme.darkTextTheme.titleLarge?.copyWith(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),

             
            Positioned(
              bottom: 45,
              left: 20,
              right: 20,
              child: Text(
                description,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  height: 1.4,
                  shadows: [
                    Shadow(
                      blurRadius: 6,
                      color: Colors.black,
                      offset: Offset(2, 2),
                    ),
                  ],
                ),
              ),
            ),

             
            Positioned(
              bottom: 20,
              left: 20,
              child: Text(
                chef,
                style: FooderlichTheme.darkTextTheme.bodyLarge?.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
