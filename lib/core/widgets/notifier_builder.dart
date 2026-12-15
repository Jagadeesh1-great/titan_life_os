import 'package:flutter/widgets.dart';

import '../notifier.dart';

/// Rebuilds [builder] whenever [notifier] announces a change.
class NotifierBuilder extends StatefulWidget {
  const NotifierBuilder({super.key, required this.notifier, required this.builder});

  final Notifier notifier;
  final WidgetBuilder builder;

  @override
  State<NotifierBuilder> createState() => _NotifierBuilderState();
}

class _NotifierBuilderState extends State<NotifierBuilder> {
  @override
  void initState() {
    super.initState();
    widget.notifier.addListener(_onChange);
  }

  @override
  void didUpdateWidget(NotifierBuilder oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.notifier != widget.notifier) {
      oldWidget.notifier.removeListener(_onChange);
      widget.notifier.addListener(_onChange);
    }
  }

  @override
  void dispose() {
    widget.notifier.removeListener(_onChange);
    super.dispose();
  }

  void _onChange() {
    if (mounted) setState(() {});
  }

  @override
  Widget build(BuildContext context) => widget.builder(context);
}
