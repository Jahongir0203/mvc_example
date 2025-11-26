// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_icons.dart';

// **************************************************
// ResIconsGenerator
// **************************************************

abstract class AppIcons {
  const AppIcons._();

  static final manageTask = SvgPicture.asset('assets/icons/manage_task.svg');
  static final splash = SvgPicture.asset('assets/icons/splash.svg');
  static final createDaily = SvgPicture.asset('assets/icons/create_daily.svg');
  static final organizeTask = SvgPicture.asset('assets/icons/organize_task.svg');

  static const list = <String>['assets/icons/manage_task.svg', 'assets/icons/splash.svg', 'assets/icons/create_daily.svg', 'assets/icons/organize_task.svg'];
}

extension ExtensionAppIcons on SvgPicture {
  SvgPicture copyWith({
    double? width,
    double? height,
    BoxFit? fit,
    ColorFilter? colorFilter,
  }) {
    return SvgPicture.asset(
      path,
      width: width ?? this.width,
      height: height ?? this.height,
      fit: fit ?? this.fit,
      colorFilter: colorFilter ?? this.colorFilter,
    );
  }
  
  String get path => (this.bytesLoader as SvgAssetLoader).assetName;
}

