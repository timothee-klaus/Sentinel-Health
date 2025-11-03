import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class DotProgressIndicator extends StatelessWidget {
  final int param;
  const DotProgressIndicator({super.key, required this.param});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(3, (index) {
        return Container(
          margin: EdgeInsets.symmetric(horizontal: 4.w),
          width: index == param ? 24.w : 8.w,
          height: 8.h,
          decoration: BoxDecoration(
            color: index == param
                ? colorScheme.onBackground
                : colorScheme.onSurfaceVariant.withOpacity(0.2),
            borderRadius: BorderRadius.circular(4.r),
          ),
        );
      }),
    );
  }
}