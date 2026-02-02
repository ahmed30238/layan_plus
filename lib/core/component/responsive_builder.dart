import 'package:flutter/material.dart';
import '../utils/responsive_helper.dart';

class ResponsiveBuilder extends StatelessWidget {
  final Widget Function(
      BuildContext context,
      DeviceType deviceType,
      Orientation orientation,
      ) builder;

  const ResponsiveBuilder({
    super.key,
    required this.builder,
  });

  @override
  Widget build(BuildContext context) {
    return OrientationBuilder(
      builder: (context, orientation) {
        final deviceType = ResponsiveHelper.getDeviceType(context);
        return builder(context, deviceType, orientation);
      },
    );
  }
}