sealed class ProfileIntent {
  const ProfileIntent();
}

final class LoadProfileDataIntent extends ProfileIntent {
  const LoadProfileDataIntent();
}

final class TogglePackageIntent extends ProfileIntent {
  final int packageId;
  const TogglePackageIntent({required this.packageId});
}
