sealed class OtexBottomNavigationIntent {
  const OtexBottomNavigationIntent();
}

final class ChangeIndexIntent extends OtexBottomNavigationIntent {
  final int index;
  const ChangeIndexIntent({required this.index});
}
