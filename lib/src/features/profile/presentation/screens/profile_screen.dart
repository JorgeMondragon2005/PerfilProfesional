import 'package:flutter/material.dart';
import '../../../../core/theme/app_theme.dart';
import '../widgets/profile_avatar.dart';
import '../widgets/user_info_section.dart';
import '../widgets/stats_row.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // 👇 Cambio aquí: un fondo oscuro para resaltar la tarjeta
      backgroundColor: Colors.grey.shade900,
      appBar: AppBar(
        title: const Text('Profile'),
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          return SingleChildScrollView(
            child: ConstrainedBox(
              constraints: BoxConstraints(
                minHeight: constraints.maxHeight,
              ),
              child: Center(
                child: Padding(
                  padding: const EdgeInsets.all(AppTheme.spacingMedium),
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 400),
                    child: Container(
                      padding: const EdgeInsets.all(AppTheme.spacingLarge),
                      decoration: BoxDecoration(
                        gradient: AppTheme.cardGradient,
                        borderRadius: BorderRadius.circular(15.0),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withAlpha(51),
                            spreadRadius: 5,
                            blurRadius: 7,
                            offset: const Offset(0, 3),
                          ),
                        ],
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: const <Widget>[
                          ProfileAvatar(imageUrl: 'assets/images/profile_pic.jpg'),
                          SizedBox(height: AppTheme.spacingMedium),
                          UserInfoSection(name: 'Jorge Mondragon', handle: '@jorgee_a.m.'),
                          SizedBox(height: AppTheme.spacingLarge),
                          StatsRow(),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}