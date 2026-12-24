import 'package:flutter/material.dart';

import '../chats/chats_screen.dart';
import '../screens/contacts_screen.dart';
import '../screens/map_screen.dart';
import 'route_transitions.dart';

/// Positions of the main screens in the bottom bar.
const int mainTabChats = 0;
const int mainTabContacts = 1;
const int mainTabMap = 2;

/// Shows the main screen at [index] as the only route: the Map can also be a
/// page on top of another main screen. Tapping the tab already shown ([from])
/// does nothing.
void switchMainTab(BuildContext context, int index, {required int from}) {
  FocusManager.instance.primaryFocus?.unfocus();
  if (index == from) return;
  Navigator.of(context).pushAndRemoveUntil(
    buildQuickSwitchRoute<void>(switch (index) {
      mainTabChats => const ChatsScreen(),
      mainTabContacts => const ContactsScreen(hideBackButton: true),
      _ => const MapScreen(hideBackButton: true),
    }),
    (_) => false,
  );
}

/// Shows the main screens as the only route once a radio has connected.
void navigateToMainAfterConnect(BuildContext context) {
  Navigator.of(context).pushAndRemoveUntil(
    MaterialPageRoute<void>(builder: (_) => const ChatsScreen()),
    (_) => false,
  );
}
