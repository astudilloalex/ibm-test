import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lottie/lottie.dart';

class LottieLoading extends StatelessWidget {
  final double? size;
  const LottieLoading({super.key, this.size});

  @override
  Widget build(BuildContext context) {
    final double adaptive = 0.22.sw.clamp(200.0, 300.0);
    final double width = size ?? adaptive;
    return Center(
      child: Lottie.network(
        'https://public.alexastudillo.com/media/lotties/accrue-loading.json',
        width: width,
      ),
    );
  }
}
