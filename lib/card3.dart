import 'package:flutter/material.dart';
import 'fooderlich_theme.dart';

class Card3 extends StatelessWidget {
  const Card3({super.key});

  final String category = 'Editor\'s Choice';
  final String title = 'The Art of Sushi';
  final String description = 'Learn to roll fresh and authentic Japanese sushi with perfectly balanced flavors.';
  final String chef = 'Uchiha Itachi';

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        width: 350,
        height: 450,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          image: const DecorationImage(
            image: AssetImage('images/mag3.jpg'),
            fit: BoxFit.cover,
          ),
        ),
        child: Stack(
          children: [

              
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.black.withOpacity(0.6),
                    Colors.transparent,
                    Colors.black.withOpacity(0.85),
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
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),

              
            Positioned(
              bottom: 50,
              left: 20,
              right: 20,
              child: Text(
                description,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 15,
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
              child: Row(
                children: [
                  const Icon(Icons.restaurant_menu,
                      color: Colors.white, size: 18),
                  const SizedBox(width: 8),
                  Text(
                    chef,
                    style: FooderlichTheme.darkTextTheme.bodyLarge?.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
