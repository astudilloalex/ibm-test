import 'package:flutter/material.dart';

/// Individual feature information card widget.
///
/// Displays a feature with a custom icon stack, title, and description.
/// Used in the features section of the empty workspace page.
class FeatureInfoCard extends StatelessWidget {
  const FeatureInfoCard({
    super.key,
    required this.iconWidget,
    required this.title,
    required this.description,
  });

  /// The custom widget to display for this feature icon.
  final Widget iconWidget;

  /// The title of the feature.
  final String title;

  /// The description of the feature.
  final String description;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Row(
          spacing: 16.0,
          children: [
            iconWidget,
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  const Divider(),
                  Text(description),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
