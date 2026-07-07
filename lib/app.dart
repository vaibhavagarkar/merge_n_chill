import 'package:flutter/material.dart';

import 'core/theme/app_theme.dart';
import 'presentation/screens/merge_board_screen.dart';

class MergeNChillApp extends StatelessWidget {
  const MergeNChillApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Merge & Chill',
      theme: AppTheme.light,
      home: const MergeBoardScreen(),
    );
  }
}
