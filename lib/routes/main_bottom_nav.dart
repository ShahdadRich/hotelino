import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:hotelino/core/constans/constans.dart';
import 'package:hotelino/core/utils/unfocus_keyboard.dart';
import 'package:hotelino/features/booking/presentation/booking_page.dart';
import 'package:hotelino/features/favorite/presentation/favorite_page.dart';
import 'package:hotelino/features/home/presentation/home_page.dart';
import 'package:hotelino/routes/test_pages.dart';
import 'package:persistent_bottom_nav_bar/persistent_bottom_nav_bar.dart';

class MainBottomNav extends StatefulWidget {
  const MainBottomNav({super.key});

  @override
  State<MainBottomNav> createState() => _MainBottomNavState();
}

class _MainBottomNavState extends State<MainBottomNav> {
  late PersistentTabController _controller;
  @override
  void initState() {
    super.initState();
    _controller = PersistentTabController(initialIndex: 0);
  }

  List<Widget> _builderNav() {
    return [
      const Homepage(),
      const FavoritePage(),
      BookingPage(),
      const ProfilePage(),
    ];
  }

  List<PersistentBottomNavBarItem> _bottomItem() {
    return [
      PersistentBottomNavBarItem(
        icon: SvgPicture.asset(
          'assets/images/nav_home.svg',
          width: 20,
          height: 20,
          colorFilter: const ColorFilter.mode(
            AppColors.lightInputFill,
            BlendMode.srcIn,
          ),
        ),
        activeColorPrimary: AppColors.primeryColor,
        inactiveIcon: SvgPicture.asset(
          'assets/images/nav_home.svg',
          width: 20,
          height: 20,
          colorFilter: const ColorFilter.mode(Colors.grey, BlendMode.srcIn),
        ),
        title: 'home',
        activeColorSecondary: AppColors.darkText,
      ),
      PersistentBottomNavBarItem(
        icon: SvgPicture.asset(
          'assets/images/nav_favorite.svg',
          width: 20,
          height: 20,
          colorFilter: const ColorFilter.mode(
            AppColors.lightInputFill,
            BlendMode.srcIn,
          ),
        ),
        activeColorPrimary: AppColors.primeryColor,
        inactiveIcon: SvgPicture.asset(
          'assets/images/nav_favorite.svg',
          width: 20,
          height: 20,
          colorFilter: const ColorFilter.mode(Colors.grey, BlendMode.srcIn),
        ),
        title: 'favorite',
        activeColorSecondary: AppColors.darkText,
      ),
      PersistentBottomNavBarItem(
        icon: SvgPicture.asset(
          'assets/images/nav_booking.svg',
          width: 20,
          height: 20,
          colorFilter: const ColorFilter.mode(
            AppColors.lightInputFill,
            BlendMode.srcIn,
          ),
        ),
        activeColorPrimary: AppColors.primeryColor,
        inactiveIcon: SvgPicture.asset(
          'assets/images/nav_booking.svg',
          width: 20,
          height: 20,
          colorFilter: const ColorFilter.mode(Colors.grey, BlendMode.srcIn),
        ),
        title: 'booking',
        activeColorSecondary: AppColors.darkText,
      ),
      PersistentBottomNavBarItem(
        icon: SvgPicture.asset(
          'assets/images/nav_profile.svg',
          width: 20,
          height: 20,
          colorFilter: const ColorFilter.mode(
            AppColors.lightInputFill,
            BlendMode.srcIn,
          ),
        ),
        activeColorPrimary: AppColors.primeryColor,
        inactiveIcon: SvgPicture.asset(
          'assets/images/nav_profile.svg',
          width: 20,
          height: 20,
          colorFilter: const ColorFilter.mode(Colors.grey, BlendMode.srcIn),
        ),
        title: 'profile',
        activeColorSecondary: AppColors.darkText,
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return PersistentTabView(
      context,
      screens: _builderNav(),
      controller: _controller,
      items: _bottomItem(),
      onItemSelected: (index) {
        if (index != 2) {
          BookingPage.bookingPageKey.currentState?.resetForm();
        }
        unfocusKeyboard(context);
      },
      hideNavigationBarWhenKeyboardAppears: true,
      handleAndroidBackButtonPress: true,
      backgroundColor: Theme.of(context).colorScheme.surface,
      navBarStyle: NavBarStyle.style7,
      confineToSafeArea: true,
      animationSettings: const NavBarAnimationSettings(
        navBarItemAnimation: ItemAnimationSettings(
          duration: Duration(milliseconds: 300),
          curve: Curves.easeIn,
        ),
      ),
    );
  }
}
