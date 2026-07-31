import 'package:get/get_navigation/src/routes/transitions_type.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

var constants = Constants._shared;

class Constants {
  static final _shared = Constants();

  static final double cornerRadius4 = 4.sp;
  static final double cornerRadius6 = 6.sp;
  static final double cornerRadius8 = 8.sp;
  static final double cornerRadius = 10.sp;
  static final double cornerRadius12 = 12.sp;
  static final double cornerRadius14 = 14.sp;
  static final double cornerRadius16 = 16.sp;
  static final double cornerRadius18 = 18.sp;
  static final double cornerRadius20 = 20.sp;
  static final double cornerRadius24 = 24.sp;
  static final double cornerRadius30 = 30.sp;
  static final double cornerRadius40 = 40.sp;
  static final double cardCornerRadius = 18.sp;

  static final double controlHeight = 28.sp;
  static final double buttonHeight = 4.sp;

  static final double loginButtonHeight = 30.sp;
  static final double expandedHeight = 76.sp;

  static final double padding4 = 4.sp;
  static final double padding6 = 6.sp;
  static final double padding8 = 8.sp;
  static final double padding10 = 10.sp;
  static final double padding12 = 12.sp;
  static final double padding14 = 14.sp;
  static final double padding16 = 16.sp;
  static final double padding20 = 20.sp;

  static final double borderWidth = 4.sp;
  static final double navBarHeight = 4.sp;
  static final double size28px = 22.sp;
  static final double size24px = 20.sp;
  static final double size20px = 18.sp;
  static final double size16px = 16.sp;
  static final double size15px = 15.sp;
  static final double size14px = 14.sp;
  static final double size12px = 14.sp;
  static final double movieCardHeight = Device.screenType == ScreenType.tablet
      ? 50.sp
      : 50.sp;
   static final double movieImageWidth = Device.screenType == ScreenType.tablet
      ? 50.sp
      : 40.sp;
   static final double similarCardHeight = Device.screenType == ScreenType.tablet
      ? 50.sp
      : 70.sp;

  static final double castCard = 27.sp;
  final double fontSize28px = 22.sp;
  final double fontSize24px = 20.sp;
  final double fontSize20px = 18.sp;
  final double fontSize18px = 17.sp;
  final double fontSize16px = 16.sp;
  final double fontSize15px = 15.sp;
  final double fontSize14px = 14.sp;
  final double fontSize12px = 14.sp;
  final double fontSize10px = 12.sp;

  static final Transition transition = Transition.rightToLeftWithFade;
  static double bottomNavHeight = 44.sp;
  final int pageSize = 10;
  static final int otherTypeId = 101;

  static final int maxLength3 = 3;
  static final int maxLength5 = 5;
  static final int maxLength6 = 6;
  static final int maxLength10 = 10;
  static final int maxLength12 = 12;
  static final int maxLength14 = 14;
  static final int maxLength15 = 15;
  static final int maxLength17 = 17;
  static final int maxLength20 = 20;
  static final int maxLength30 = 30;
  static final int maxLength34 = 34;
  static final int maxLength40 = 40;
  static final int maxLength50 = 50;
  static final int maxLength64 = 64;
  static final int maxLength100 = 100;
  static final int maxLength150 = 150;
  static final int maxLength200 = 200;
  static final int maxLength300 = 300;
  static final int maxLength400 = 400;
  static final int maxLength500 = 500;
  static final int maxLength1000 = 1000;
}
