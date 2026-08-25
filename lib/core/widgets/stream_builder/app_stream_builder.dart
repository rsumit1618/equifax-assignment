import 'package:flutter/material.dart';

class AppStreamBuilder<T> extends StatelessWidget {
  final Stream<T> stream;
  final Widget Function(BuildContext context, T data) onData;
  final Widget Function(BuildContext context, Object error)? onError;
  final Widget Function(BuildContext context)? onLoading;
  final T? initialData;

  const AppStreamBuilder({
    super.key,
    required this.stream,
    required this.onData,
    this.onError,
    this.onLoading,
    this.initialData,
  });

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<T>(
      stream: stream,
      initialData: initialData,
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          if (onError != null) {
            return onError!(context, snapshot.error!);
          }
          return Center(child: Text('Error: ${snapshot.error}'));
        }

        if (snapshot.connectionState == ConnectionState.waiting && !snapshot.hasData) {
          if (onLoading != null) {
            return onLoading!(context);
          }
          return const Center(child: CircularProgressIndicator());
        }

        if (snapshot.hasData) {
          return onData(context, snapshot.data as T);
        }

        return const SizedBox.shrink();
      },
    );
  }
}
