import 'package:flutter/material.dart';
import 'dart:async';

class AppStreamListener<T> extends StatefulWidget {
  final Stream<T> stream;
  final void Function(T data) onData;
  final Widget child;

  const AppStreamListener({
    super.key,
    required this.stream,
    required this.onData,
    required this.child,
  });

  @override
  State<AppStreamListener<T>> createState() => _AppStreamListenerState<T>();
}

class _AppStreamListenerState<T> extends State<AppStreamListener<T>> {
  StreamSubscription<T>? _subscription;

  @override
  void initState() {
    super.initState();
    _subscription = widget.stream.listen((data) {
      widget.onData(data);
    });
  }

  @override
  void dispose() {
    _subscription?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return widget.child;
  }
}
