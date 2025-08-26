import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:note_app/pages/favorite_page.dart';
import 'package:note_app/pages/home_page.dart';
import '../../domain/cubits/themecubit.dart';
import '../../domain/cubits/themestates.dart';

class UpperNavigationBar extends StatelessWidget {
   const UpperNavigationBar({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Notes'),
          actions: [
            IconButton(
              icon: const Icon(Icons.notifications),
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Notifications clicked!")),
                );
              },
            ),
            PopupMenuButton<String>(
              icon: const Icon(Icons.more_vert),
              onSelected: (value) {
                ScaffoldMessenger.of(
                  context,
                ).showSnackBar(SnackBar(content: Text('$value selected')));
              },
              itemBuilder: (BuildContext context) {
                return [
                  const PopupMenuItem(
                    value: 'Profile',
                    child: ListTile(
                      leading: Icon(Icons.person),
                      title: Text('Profile'),
                    ),
                  ),
                  const PopupMenuItem(
                    value: 'Settings',
                    child: ListTile(
                      leading: Icon(Icons.settings),
                      title: Text('Settings'),
                    ),
                  ),
                  const PopupMenuItem(
                    value: 'Logout',
                    child: ListTile(
                      leading: Icon(Icons.logout),
                      title: Text('Logout'),
                    ),
                  ),
                ];
              },
            ),
          ],
          automaticallyImplyLeading: true,
          bottom: const TabBar(
            tabs: [
              Tab(icon: Icon(Icons.home), text: 'Home'),
              Tab(icon: Icon(Icons.favorite), text: 'Favorite'),
            ],
          ),
        ),

          drawer: Drawer(
            child: Column(
              children: [
                Expanded(
                  child: ListView(

                    children: [
                      _buildDrawerItem(
                        context,
                        icon: Icons.person,
                        title: 'Profile',
                        onTap: () {
                          Navigator.pop(context);
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('Profile selected')),
                          );
                        },
                        isDark: isDark,
                      ),
                      _buildDrawerItem(
                        context,
                        icon: isDark ? Icons.dark_mode : Icons.light_mode,
                        title: 'Dark Mode',
                        trailing: BlocBuilder<ThemeCubit, ThemeStates>(
                          builder: (context, state) {
                            final isDark = state is DarkThemeStates;
                            return Switch.adaptive(
                              value: isDark,
                              onChanged: (value) {
                                BlocProvider.of<ThemeCubit>(context).toggletheme();
                              },
                            );
                          },
                        ),
                        isDark: isDark,
                      ),
                      _buildDrawerItem(
                        context,
                        icon: Icons.settings,
                        title: 'Settings',
                        onTap: () {
                          Navigator.pop(context);
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('Settings selected')),
                          );
                        },
                        isDark: isDark,
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: _buildDrawerItem(
                    context,
                    icon: Icons.logout,
                    title: 'Logout',
                    onTap: () {
                      Navigator.pop(context);
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Logout selected')),
                      );
                    },
                    isDark: isDark,
                  ),
                ),
              ],
            ),
          ),
          body:  TabBarView(children: [HomePage(), FavoritePage()]),
      ),
    );
  }
}

Widget _buildDrawerItem(
    BuildContext context, {
      required IconData icon,
      required String title,
      Widget? trailing,
      VoidCallback? onTap,
      required bool isDark,
    }) {
  return Container(
    margin: const EdgeInsets.symmetric(horizontal: 4, vertical: 4),
    decoration: BoxDecoration(
      color: isDark ?  Color(0xff292929) : Colors.white,
      borderRadius: BorderRadius.circular(12),
      boxShadow: [
        BoxShadow(
          color: isDark
              ? Colors.black.withOpacity(0.2)
              : Colors.grey.withOpacity(0.1),
          blurRadius: 8,
          offset: const Offset(0, 2),
        ),
      ],
    ),
    child: ListTile(
      leading: Icon(icon),
      title: Text(title),
      trailing: trailing,
      onTap: onTap,
    ),
  );
}

