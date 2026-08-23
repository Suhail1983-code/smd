import 'package:flutter/material.dart'; // Core Flutter package

class RowScreen extends StatelessWidget {
  // Screen showing advanced UI spacing
  const RowScreen({super.key}); // Constructor

  @override // Override build method
  Widget build(BuildContext context) {
    // UI builder
    return Container(
      // Full screen wrapper
      color: Colors.grey[200], // Light background to see elements
      child: Column(
        // Vertical arrangement
        children: [
          // --- TOP SECTION: Visualizing PADDING ---
          Container(
            // Container to show padding effect
            margin: const EdgeInsets.only(
              top: 50,
              bottom: 20,
            ), // Outer space for status bar
            decoration: BoxDecoration(
              color: Colors.indigo,
            ), // Dark background for contrast
            child: Padding(
              // PADDING: Creates internal buffer
              padding: const EdgeInsets.symmetric(
                // Symmetric internal spacing
                horizontal: 30.0,
                vertical: 20.0,
              ),
              child: const Text(
                // Header Text
                'Visualizing Padding & Spacers',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  decoration: TextDecoration.none,
                ),
              ),
            ),
          ),

          // --- MIDDLE SECTION: 3x3 Grid with SPACERS ---
          Expanded(
            // Take up available middle space
            child: Padding(
              // Padding around the grid
              padding: const EdgeInsets.all(20.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center, // Vertical center
                children: [
                  _buildRow(['1', '2', '3'], Colors.pink[100]!), // Row 1
                  const SizedBox(height: 15), // Fixed vertical gap
                  _buildRow(['4', '5', '6'], Colors.orange[100]!), // Row 2
                  const SizedBox(height: 15), // Fixed vertical gap
                  _buildRow(['7', '8', '9'], Colors.cyan[100]!), // Row 3
                ],
              ),
            ),
          ),

          // --- BOTTOM SECTION: Visualizing SPACERS ---
          Container(
            // Bottom toolbar area
            height: 80,
            padding: const EdgeInsets.symmetric(
              horizontal: 20,
            ), // Padding for the row itself
            decoration: BoxDecoration(color: Colors.white), // White footer bar
            child: Row(
              // Horizontal bar
              children: [
                const Icon(Icons.menu, color: Colors.indigo), // Left icon
                const Spacer(), // SPACER: Pushes items to opposite ends
                const Text(
                  // Centered-looking text
                  'Dashboard Menu',
                  style: TextStyle(
                    color: Colors.indigo,
                    fontWeight: FontWeight.w600,
                    decoration: TextDecoration.none,
                    fontSize: 16,
                  ),
                ),
                const Spacer(), // SPACER: Balances the push
                const Icon(Icons.settings, color: Colors.indigo), // Right icon
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Helper to build a Row with Spacers for visual balance
  Widget _buildRow(List<String> labels, Color bgColor) {
    return Row(
      children: [
        const Spacer(), // Start space
        for (var label in labels) ...[
          // Loop through labels
          _buildBox(label, bgColor), // The cell
          const Spacer(), // Intermediate spaces
        ],
      ],
    );
  }

  // Helper to build a Box with internal Padding
  Widget _buildBox(String label, Color color) {
    return Container(
      width: 80,
      height: 80,
      decoration: BoxDecoration(
        color: color, // Background color
        borderRadius: BorderRadius.circular(15), // Curved corners
        boxShadow: const [
          BoxShadow(color: Colors.black12, blurRadius: 8, offset: Offset(3, 3)),
        ],
      ),
      child: Padding(
        // PADDING: Space inside the box
        padding: const EdgeInsets.all(12.0), // Ensures text stays safe
        child: Center(
          child: Text(
            label,
            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.indigo,
              decoration: TextDecoration.none,
            ),
          ),
        ),
      ),
    );
  }
}
