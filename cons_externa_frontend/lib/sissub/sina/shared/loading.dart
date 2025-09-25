import 'package:flutter/material.dart';

class Loading extends StatefulWidget {
  final String messge;
  const Loading(
    this.messge, {
    Key? key,
  }) : super(key: key);

  @override
  State<Loading> createState() => _LoadingState();
}

class _LoadingState extends State<Loading> {
  @override
  Widget build(BuildContext context) {
    return Center(
        child: Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: <Widget>[
        const CircularProgressIndicator(),
        Text(widget.messge)
      ],
    ));
  }
}
