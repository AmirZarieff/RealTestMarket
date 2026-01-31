import 'package:flutter/material.dart';

/// Recycling Guide Screen - Educational content and recycling tips
class RecyclingGuideScreen extends StatelessWidget {
  const RecyclingGuideScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Recycling Guide'), elevation: 0),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              color: Colors.green[600],
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(Icons.eco, size: 48, color: Colors.white),
                  const SizedBox(height: 16),
                  Text(
                    'Recycling 101',
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Learn how to recycle responsibly and make a difference',
                    style: TextStyle(color: Colors.white70),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildGuideSection(
                    context,
                    title: 'What Can Be Recycled?',
                    icon: Icons.check_circle,
                    content: '''
• Paper & Cardboard: Newspapers, magazines, cardboard boxes, office paper
• Glass: Clear and colored glass bottles and jars (rinse first)
• Plastic: #1 and #2 plastics (bottles, containers)
• Metal: Aluminum cans, steel cans, metal foil
• Electronics: Old phones, computers, and e-waste (special handling)
''',
                  ),
                  const SizedBox(height: 16),
                  _buildGuideSection(
                    context,
                    title: 'What Should NOT Be Recycled',
                    icon: Icons.cancel,
                    content: '''
✗ Food waste and contaminated items
✗ Plastic bags (they jam machinery)
✗ Broken glass or ceramics
✗ Hazardous materials (batteries, paint, chemicals)
✗ Wet or greasy cardboard
✗ Styrofoam or packing peanuts
✗ Diapers and other personal hygiene products
''',
                  ),
                  const SizedBox(height: 16),
                  _buildGuideSection(
                    context,
                    title: 'Preparation Steps',
                    icon: Icons.build,
                    content: '''
1. RINSE: Clean all containers to remove food residue
2. SORT: Separate materials by type
3. REMOVE: Take off caps, lids, and labels
4. FLATTEN: Crush cans and flatten cardboard boxes
5. DRY: Ensure items are completely dry
6. PLACE: Put in appropriate recycling bins
''',
                  ),
                  const SizedBox(height: 16),
                  _buildGuideSection(
                    context,
                    title: 'Common Recycling Mistakes',
                    icon: Icons.warning,
                    content: '''
❌ "Wish-cycling" - recycling items you're unsure about
❌ Bagging items - use open bins or bundles
❌ Recycling pizza boxes with grease
❌ Including plastic bags in bins
❌ Tossing in lids without containers
❌ Mixing different materials in one bundle
❌ Not rinsing containers properly
''',
                  ),
                  const SizedBox(height: 16),
                  _buildGuideSection(
                    context,
                    title: 'Eco-Friendly Tips',
                    icon: Icons.lightbulb,
                    content: '''
💚 Reduce: Buy less, choose minimal packaging
💚 Reuse: Use bags, containers, and items multiple times
💚 Repair: Fix items instead of replacing them
💚 Compost: Organic waste becomes nutrient-rich soil
💚 Buy Recycled: Support products made from recycled materials
💚 Share: Give away items you no longer need
💚 Educate: Teach others about proper recycling
''',
                  ),
                  const SizedBox(height: 16),
                  _buildGuideSection(
                    context,
                    title: 'Material-Specific Tips',
                    icon: Icons.category,
                    content: '''
🟦 PLASTIC
   - Check recycling symbol (#1-7)
   - #1 & #2 plastics are most recyclable
   - Remove pump dispensers

🟫 PAPER
   - Keep dry and clean
   - No receipts (non-recyclable coating)
   - Shred sensitive documents first

🟩 GLASS
   - Separate colors if required
   - Remove caps and rings
   - Never mix with regular trash

⚫ METAL
   - Aluminum most valuable
   - Remove sharp edges
   - Lids can stay on cans
''',
                  ),
                  const SizedBox(height: 16),
                  _buildGuideSection(
                    context,
                    title: 'E-Waste Handling',
                    icon: Icons.phone_android,
                    content: '''
🔌 Electronics need special care:
   - Never throw in regular trash
   - Contains toxic materials
   - Find certified e-waste recyclers
   - Data may need secure deletion
   - Components have valuable materials (gold, copper)
''',
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildGuideSection(
    BuildContext context, {
    required String title,
    required IconData icon,
    required String content,
  }) {
    return Container(
      decoration: BoxDecoration(
        border: Border(left: BorderSide(color: Colors.green[600]!, width: 4)),
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(8),
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: Colors.green[600], size: 24),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  title,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: Colors.green[700],
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(content, style: Theme.of(context).textTheme.bodyMedium),
        ],
      ),
    );
  }
}
