import 'package:flutter/material.dart';

import '../load_state.dart';
import 'status_views.dart';

/// Renders the right UI for a [LoadState]: spinner, error with Retry, or data.
class AsyncView<T> extends StatelessWidget {
  const AsyncView({
    super.key,
    required this.state,
    required this.data,
    this.onRetry,
    this.loadingLabel = 'Loading',
  });

  final LoadState<T> state;
  final Widget Function(BuildContext context, T value) data;
  final VoidCallback? onRetry;
  final String loadingLabel;

  @override
  Widget build(BuildContext context) {
    final s = state;
    if (s is Loaded<T>) return data(context, s.value);
    if (s is LoadError<T>) {
      return MessageView(
        icon: Icons.error_outline,
        title: 'Something went wrong',
        message: s.failure.message,
        actionLabel: onRetry == null ? null : 'Retry',
        onAction: onRetry,
      );
    }
    return LoadingView(label: loadingLabel);
  }
}
