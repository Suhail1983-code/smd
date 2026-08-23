import 'package:flutter/material.dart'; // Core Flutter material package

class HomeScreen extends StatelessWidget {
  // Stateless screen widget
  const HomeScreen({super.key}); // Constructor

  @override // Override build method
  Widget build(BuildContext context) {
    // UI builder
    return Container(
      // Parent container wrapper
      width: 350, // Fixed width
      height: 450, // Fixed height
      margin: const EdgeInsets.all(20.0), // Outer spacing
      padding: const EdgeInsets.all(20.0), // Inner spacing
      decoration: BoxDecoration(
        // Box styling
        color: Colors.green.withAlpha(25), // Background tint
        border: Border.all(color: Colors.green, width: 2), // Green border
        borderRadius: BorderRadius.circular(12), // Rounded corners
      ),
      child: Column(
        // Vertical layout
        mainAxisAlignment: MainAxisAlignment.center, // Center alignment
        children: [
          Text(
            // Title text
            'Home Screen (Parent)', // String content
            textAlign: TextAlign.center, // Horizontal center
            style: TextStyle(
              // Text styling
              fontSize: 20.0, // Font size
              fontWeight: FontWeight.bold, // Bold font
              color: Colors.green[800], // Dark green color
              decoration: TextDecoration.none, // Remove underlines
            ),
          ),
          const SizedBox(height: 20), // Vertical gap
          Container(
            // Inner child container
            width: 250, // Child width
            height: 150, // Child height
            alignment: Alignment.center, // Center child text
            decoration: BoxDecoration(
              // Child styling
              color: Colors.white, // White background
              border: Border.all(color: Colors.blue, width: 3), // Blue border
              borderRadius: BorderRadius.circular(20), // Child rounded corners
              boxShadow: [
                // Shadow effect
                BoxShadow(
                  color: Colors.black.withAlpha(50), // Shadow color
                  blurRadius: 10, // Blur amount
                  offset: const Offset(5, 5), // Shadow position
                ),
              ],
            ),
            child: Text(
              // Child content
              'Dashboard', // String content
              textAlign: TextAlign.center, // Text alignment
              style: TextStyle(
                // Child text styling
                fontSize: 18.0, // Small font size
                fontWeight: FontWeight.bold, // Bold font
                color: Colors.blueAccent, // Blue color
                decoration: TextDecoration.none, // Remove underlines
              ),
            ),
          ),
        ],
      ),
    );
  }
}
