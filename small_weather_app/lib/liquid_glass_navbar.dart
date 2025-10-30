import 'dart:ui'; // Required for ImageFilter
import 'package:flutter/material.dart';

class LiquidGlassNavBar extends StatelessWidget {
  final int selectedIndex;
  final Function(int) onItemTapped;

  // Define the colors for the items
  final Color selectedColor = Colors.blue.shade800  ;
  final Color unselectedColor = Colors.white;

  // Define the animation duration
  final Duration animationDuration = const Duration(milliseconds: 300); // 300ms is a good speed

  LiquidGlassNavBar({
    super.key,
    required this.selectedIndex,
    required this.onItemTapped, required BoxDecoration decoration,
  });

  @override
  Widget build(BuildContext context) {
    // 1. Clip the widget for rounded corners
    return ClipRRect(
      borderRadius: const BorderRadius.vertical(top: Radius.circular(30.0)),

      // 2. Apply the blur filter
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10.0, sigmaY: 10.0),

        // 3. The semi-transparent container
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.3), // The "glass" color
            border: Border(
              top: BorderSide(color: Colors.white.withOpacity(0.5), width: 0.5),
            ),
          ),
          height: 80, // Increased height
          // Use SafeArea to avoid system intrusions (like the iPhone home bar)
          padding: EdgeInsets.only(bottom: MediaQuery.of(context).padding.bottom > 0 ? 0 : 8.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: <Widget>[
              _buildNavItem(Icons.wb_sunny_outlined, "Weather", 0),
              _buildNavItem(Icons.location_on_outlined, "Cities", 1),
              _buildCentralActionButton(2), // Central action button
              _buildNavItem(Icons.settings_outlined, "Settings", 3),
              _buildNavItem(Icons.person_outline, "Profile", 4),
            ],
          ),
        ),
      ),
    );
  }

  //
  // This widget now contains the "liquid" micro-interactions
  //
  Widget _buildNavItem(IconData icon, String label, int index) {
    final bool isSelected = index == selectedIndex;

    return Expanded(
      child: GestureDetector(
        onTap: () => onItemTapped(index),
        behavior: HitTestBehavior.translucent, // Ensures the whole expanded area is tappable
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[

            // 4. ANIMATED ICON
            // This Tween animates the color change smoothly
            TweenAnimationBuilder<Color?>(
              tween: ColorTween(
                end: isSelected ? selectedColor : unselectedColor,
              ),
              duration: animationDuration,
              builder: (context, color, child) {
                return Icon(
                  icon,
                  color: color,
                  size: 26,
                );
              },
            ),

            // 5. ANIMATED TEXT
            // This widget animates the text style (color and weight)
            AnimatedDefaultTextStyle(
              style: TextStyle(
                color: isSelected ? selectedColor : unselectedColor,
                fontSize: 12,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
              ),
              duration: animationDuration,
              curve: Curves.easeOut, // Use a smooth curve
              child: Text(label),
            ),
          ],
        ),
      ),
    );
  }

  //
  // Central button, also with "liquid" animation
  //
  Widget _buildCentralActionButton(int index) {
    final bool isSelected = index == selectedIndex;

    return Expanded(
      child: GestureDetector(
        onTap: () => onItemTapped(index),
        behavior: HitTestBehavior.translucent,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Container(
              width: 55,
              height: 55,
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.5),
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 10,
                    spreadRadius: 2,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              // Animate the icon color here as well
              child: TweenAnimationBuilder<Color?>(
                tween: ColorTween(
                  end: isSelected ? selectedColor : unselectedColor,
                ),
                duration: animationDuration,
                builder: (context, color, child) {
                  return Icon(
                    Icons.add,
                    color: color,
                    size: 30,
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}