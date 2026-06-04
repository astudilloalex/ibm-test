import 'package:accrue_ui/accrue_ui.dart';
import 'package:flutter/material.dart';

class ShellFooter extends StatelessWidget {
  const ShellFooter({
    super.key,
    required this.copyrightText,
    required this.footerLinks,
  });

  final String copyrightText;
  final List<AccrueFooterLink> footerLinks;

  @override
  Widget build(BuildContext context) {
    return AccrueFooter(copyrightText: copyrightText, links: footerLinks);
  }
}
