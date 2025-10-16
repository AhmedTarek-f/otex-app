import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

final class OtexBottomNavigationState extends Equatable {
  final List<Widget> taps = const [
    Center(
      child: Text(
        "Home Screen",
        style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
      ),
    ),
    Center(
      child: Text(
        "Chat Screen",
        style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
      ),
    ),
    RSizedBox(),
    Center(
      child: Text(
        "Ad Screen",
        style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
      ),
    ),
    Center(
      child: Text(
        "Profile Screen",
        style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
      ),
    ),
  ];
  final int currentIndex;
  const OtexBottomNavigationState({this.currentIndex = 0});
  OtexBottomNavigationState copyWith({int? currentIndex}) {
    return OtexBottomNavigationState(
      currentIndex: currentIndex ?? this.currentIndex,
    );
  }

  @override
  List<Object?> get props => [currentIndex];
}
