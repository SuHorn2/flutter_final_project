import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
class StyleTitle extends StatelessWidget {
  const StyleTitle(this.text,{super.key});
      final String text;
  @override
  Widget build(BuildContext context) {
    return Text(text,
        style: TextStyle(fontWeight: FontWeight.w600, fontSize: 20),
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
    );
  }
}
class StyleSubtitle extends StatelessWidget {
  const StyleSubtitle(this.text,{super.key});
  final String text;
  @override
  Widget build(BuildContext context) {
    return Text(text,
        style: TextStyle(fontWeight: FontWeight.w600, fontSize: 15),
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
    );
  }
}
class StyledText extends StatelessWidget {
  const StyledText(this.text,{super.key});
  final String text;
  @override
  Widget build(BuildContext context) {
    return Text(text,
      style: TextStyle(fontWeight: FontWeight.w400, fontSize: 15),
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
    );
  }
}
