import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:reckit_flutter_task/core/extensions/ctx_extension.dart';
import 'package:reckit_flutter_task/core/styles/sizes.dart';

class SlugLoadingWidget extends StatelessWidget {
  const SlugLoadingWidget({
    super.key,
    this.itemCount = 50,
    this.widthVariations,
    this.spacing = Sizes.s6,
  });

  /// Number of shimmer lines to render
  final int itemCount;

  /// List of width variations for items
  final List<double>? widthVariations;

  /// Space between shimmer lines
  final double spacing;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: context.height,
      child: ShimmerUiLoadingAnimation(
        length: 1,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: _generateShimmerLines(context),
        ),
      ),
    );
  }

  /// Generates a list of shimmer line widgets with randomized or varied width patterns.
  List<Widget> _generateShimmerLines(BuildContext context) {
    final List<double> defaultWidths = [
      0.2,
      0.5,
      0.8,
      1.0,
      0.6,
      0.9,
      0.4,
      0.7,
      0.3,
    ]; // Default width variations

    // Shuffle the default widths to create a non-descending random order.
    final List<double> widths = (widthVariations ?? defaultWidths)
      ..shuffle(Random());

    return List.generate(itemCount, (index) {
      // Cycle through the widths randomly without descending patterns
      final widthFactor = widths[index % widths.length];
      return Padding(
        padding: EdgeInsets.only(bottom: spacing.h),
        child: _buildText(
          width: context.width * widthFactor,
          height: Sizes.s16.h, // Default height for shimmer lines
        ),
      );
    });
  }

  /// Creates a single shimmer line widget.
  Widget _buildText({double? width, double? height}) {
    return Container(
      width: width ?? double.infinity,
      height: height ?? Sizes.s10.h,
      decoration: BoxDecoration(
        color: Colors.black,
        borderRadius: BorderRadius.circular(Sizes.s8.r),
      ),
    );
  }
}

const _shimmerGradient = LinearGradient(
  colors: [Color(0xFFEBEBF4), Color(0xFFF4F4F4), Color(0xFFEBEBF4)],
  stops: [0.1, 0.3, 0.4],
  begin: Alignment(-1.0, -0.3),
  end: Alignment(1.0, 0.3),
);

class ShimmerUiLoadingAnimation extends StatefulWidget {
  const ShimmerUiLoadingAnimation({
    super.key,
    required this.child,
    required this.length,
    this.isGrid = false,
    this.crossAxisCount = 2,
  });
  final Widget child;
  final int length;
  final bool isGrid;
  final int crossAxisCount;

  @override
  State<ShimmerUiLoadingAnimation> createState() =>
      _ShimmerUiLoadingAnimationState();
}

class _ShimmerUiLoadingAnimationState extends State<ShimmerUiLoadingAnimation> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Shimmer(
        linearGradient: _shimmerGradient,
        child: !widget.isGrid
            ? ListView(
                physics: const NeverScrollableScrollPhysics(),
                padding: EdgeInsets.only(top: Sizes.s20.h),
                children: List.generate(
                  widget.length,
                  (index) => ListItemWidget(child: widget.child),
                ),
              )
            : GridView.builder(
                itemCount: widget.length,
                padding: EdgeInsets.symmetric(
                  horizontal: Sizes.s24.w,
                  vertical: Sizes.s10.h,
                ).copyWith(bottom: Sizes.s100.h),
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: widget.crossAxisCount,
                  crossAxisSpacing: Sizes.s24.w,
                  mainAxisSpacing: Sizes.s24.h,
                  childAspectRatio: 1 / 1.1,
                ),
                itemBuilder: (context, index) {
                  return ListItemWidget(child: widget.child);
                },
              ),
      ),
    );
  }
}

class Shimmer extends StatefulWidget {
  static ShimmerState? of(BuildContext context) {
    return context.findAncestorStateOfType<ShimmerState>();
  }

  const Shimmer({super.key, required this.linearGradient, this.child});

  final LinearGradient linearGradient;
  final Widget? child;

  @override
  ShimmerState createState() => ShimmerState();
}

class ShimmerState extends State<Shimmer> with SingleTickerProviderStateMixin {
  late AnimationController _shimmerController;

  @override
  void initState() {
    super.initState();

    _shimmerController = AnimationController.unbounded(vsync: this)
      ..repeat(min: -0.5, max: 1.5, period: const Duration(milliseconds: 1000));
  }

  @override
  void dispose() {
    _shimmerController.dispose();
    super.dispose();
  }
  // code-excerpt-closing-bracket

  LinearGradient get gradient => LinearGradient(
    colors: widget.linearGradient.colors,
    stops: widget.linearGradient.stops,
    begin: widget.linearGradient.begin,
    end: widget.linearGradient.end,
    transform: _SlidingGradientTransform(
      slidePercent: _shimmerController.value,
    ),
  );

  bool get isSized =>
      (context.findRenderObject() as RenderBox?)?.hasSize ?? false;

  Size get size => (context.findRenderObject() as RenderBox).size;

  Offset getDescendantOffset({
    required RenderBox descendant,
    Offset offset = Offset.zero,
  }) {
    final shimmerBox = context.findRenderObject() as RenderBox;
    return descendant.localToGlobal(offset, ancestor: shimmerBox);
  }

  Listenable get shimmerChanges => _shimmerController;

  @override
  Widget build(BuildContext context) {
    return widget.child ?? const SizedBox();
  }
}

class _SlidingGradientTransform extends GradientTransform {
  const _SlidingGradientTransform({required this.slidePercent});

  final double slidePercent;

  @override
  Matrix4? transform(Rect bounds, {TextDirection? textDirection}) {
    return Matrix4.translationValues(bounds.width * slidePercent, 0.0, 0.0);
  }
}

class ShimmerLoading extends StatefulWidget {
  const ShimmerLoading({super.key, required this.child});

  final Widget child;

  @override
  State<ShimmerLoading> createState() => _ShimmerLoadingState();
}

class _ShimmerLoadingState extends State<ShimmerLoading> {
  Listenable? _shimmerChanges;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_shimmerChanges != null) {
      _shimmerChanges!.removeListener(_onShimmerChange);
    }
    _shimmerChanges = Shimmer.of(context)?.shimmerChanges;
    if (_shimmerChanges != null) {
      _shimmerChanges!.addListener(_onShimmerChange);
    }
  }

  @override
  void dispose() {
    _shimmerChanges?.removeListener(_onShimmerChange);
    super.dispose();
  }

  void _onShimmerChange() {
    setState(() {
      // update the shimmer painting.
    });
  }

  @override
  Widget build(BuildContext context) {
    // Collect ancestor shimmer info.
    final shimmer = Shimmer.of(context)!;
    if (!shimmer.isSized) {
      // The ancestor Shimmer widget has not laid
      // itself out yet. Return an empty box.
      return const SizedBox();
    }
    final shimmerSize = shimmer.size;
    final gradient = shimmer.gradient;
    final offsetWithinShimmer = shimmer.getDescendantOffset(
      descendant: context.findRenderObject() as RenderBox,
    );

    return ShaderMask(
      blendMode: BlendMode.srcATop,
      shaderCallback: (bounds) {
        return gradient.createShader(
          Rect.fromLTWH(
            -offsetWithinShimmer.dx,
            -offsetWithinShimmer.dy,
            shimmerSize.width,
            shimmerSize.height,
          ),
        );
      },
      child: widget.child,
    );
  }
}

class ListItemWidget extends StatelessWidget {
  const ListItemWidget({super.key, required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return ShimmerLoading(child: child);
  }
}
