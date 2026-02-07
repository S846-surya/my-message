import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:wave_chat/controllers/main_controller.dart';
import 'package:wave_chat/theme/app_theme.dart';
import 'package:wave_chat/views/auth/profile/profile_view.dart';
import 'package:wave_chat/views/find_people_view.dart';
import 'package:wave_chat/views/widgets/friends_view.dart';

class MainView extends GetView<MainController> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageView(
        controller: controller.pageController,
        onPageChanged: controller.onPageChanged,
        children: [
          //  HomeView(),
          //  FriendsView(),
          //  UserListView(),
          Container(),
          FriendsView(),
          FindPeopleView(),
          ProfileView(),
        ],
      ),
      bottomNavigationBar: Obx(
        () => BottomNavigationBar(
          currentIndex: controller.currentIndex,
          onTap: controller.changeTableIndex,
          type: BottomNavigationBarType.fixed,
          selectedItemColor: AppTheme.primaryColor,
          unselectedItemColor: AppTheme.secondaryColor,
          backgroundColor: Colors.white,
          elevation: 8,
          items: [
            BottomNavigationBarItem(
              icon: _builIconWithbadge(
                Icons.chat_outlined,
                controller.getUnreadCount(),
              ),
              activeIcon: _builIconWithbadge(
                Icons.chat,
                controller.getUnreadCount(),
              ),
              label: 'Chats',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.people_alt_rounded),
              activeIcon: Icon(Icons.people),
              label: 'Friends',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.person_add_alt_1),
              activeIcon: Icon(Icons.person_search),
              label: 'Find Friends',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.account_circle_outlined),
              activeIcon: Icon(Icons.person_3),
              label: 'Profile',
            ),
          ],
        ),
      ),
    );
  }

  Widget _builIconWithbadge(IconData icon, int count) {
    return Stack(
      children: [
        Icon(icon),
        if (count > 0) Positioned(right: 0, top: 0, child: Container(

          padding: EdgeInsets.all(2),
          decoration: BoxDecoration(
            color: AppTheme.errorColor,
            borderRadius: BorderRadius.circular(0),
          ),
          constraints:  BoxConstraints(minWidth: 12, minHeight: 12),
          child: Text(
            count > 99 ? '99+': count.toString(),
            style: TextStyle(color: Colors.white, fontSize: 8),
            textAlign: TextAlign.center,
          ),
        )),
      ],
    );
  }
}
