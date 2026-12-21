import 'package:flutter/material.dart';

import '../constants/app_enum.dart';
import 'empty_hint.dart';

/// Loading, error and content states from a bloc's [RequestStatus].
class RequestView extends StatelessWidget {
  const RequestView({super.key, required this.status, required this.child, this.onRetry, this.loading});

  final RequestStatus status;
  final Widget child;
  final VoidCallback? onRetry;

  /// Optional skeleton shown while loading instead of a spinner.
  final Widget? loading;

  @override
  Widget build(BuildContext context) {
    switch (status) {
      case RequestStatus.init || RequestStatus.loading:
        return loading ?? const Center(child: CircularProgressIndicator.adaptive());
      case RequestStatus.failed:
        return LoadError(onRetry: onRetry ?? () {});
      case RequestStatus.success:
        return child;
    }
  }
}
