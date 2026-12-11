import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:inventory_system/shared/Cubit/Cubit.dart';
import 'package:inventory_system/shared/Cubit/states.dart';
import 'package:url_launcher/url_launcher.dart';

class Settingsscreen extends StatelessWidget {
  final VoidCallback? onResetDemoData;

  const Settingsscreen({
    super.key,
    this.onResetDemoData,
  });

  static const String _phoneNumber = '01026182047';
  static const String _emailAddress = 'rtech.info78@gmail.com';
  static const String _facebookUrl = 'https://www.facebook.com/share/1PwdNem3r6/';
  static const String _instagramUrl =
      'https://www.instagram.com/rtechinfo2026?gwpx=Z243NzFsejdxYmw1';

  Future<void> _launchExternal(BuildContext context, Uri uri) async {
    try {
      final bool launched = await launchUrl(
        uri,
        mode: LaunchMode.externalApplication,
      );
      if (!launched && context.mounted) {
        ScaffoldMessenger.of(context)
          ..hideCurrentSnackBar()
          ..showSnackBar(
            const SnackBar(
              behavior: SnackBarBehavior.floating,
              content: Text('Could not open link.'),
            ),
          );
      }
    } catch (_) {
      if (!context.mounted) return;
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(
          const SnackBar(
            behavior: SnackBarBehavior.floating,
            content: Text('Unable to launch action on this device.'),
          ),
        );
    }
  }

  Future<void> _copyText(
      BuildContext context,
      String value,
      String label,
      ) async {
    await Clipboard.setData(ClipboardData(text: value));
    if (!context.mounted) return;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          behavior: SnackBarBehavior.floating,
          content: Text('$label copied to clipboard.'),
        ),
      );
  }

  Future<void> _confirmResetDemoData(
      BuildContext context,
      AppCubit cubit,
      ) async {
    final bool? confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Reset Demo Data'),
        content: const Text(
          'This will clear current local data on this device. Are you sure?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            style: TextButton.styleFrom(foregroundColor: Colors.red),
            child: const Text('Reset'),
          ),
        ],
      ),
    );

    if (confirmed != true) return;

    await cubit.resetDemoData(seedSampleData: false);
    onResetDemoData?.call();

    if (!context.mounted) return;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        const SnackBar(
          behavior: SnackBarBehavior.floating,
          content: Text('Demo data has been reset.'),
        ),
      );
  }

  Widget _buildContactRow({
    required BuildContext context,
    required IconData icon,
    required String label,
    required String value,
    required Color titleColor,
    required Color subtitleColor,
    required Color pillBgColor,
    required Color borderColor,
    required bool isDark,
    VoidCallback? onTap,
    VoidCallback? onLongPress,
  }) {
    const Color accentBlue = Color(0xFF2563EB);

    return InkWell(
      borderRadius: BorderRadius.circular(14),
      onTap: onTap,
      onLongPress: onLongPress,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        decoration: BoxDecoration(
          color: isDark
              ? const Color(0xFF1E140F).withValues(alpha: 0.75)
              : pillBgColor.withValues(alpha: 0.65),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: borderColor.withValues(alpha: 0.7)),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: accentBlue.withValues(alpha: isDark ? 0.2 : 0.12),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(
                icon,
                size: 18,
                color: isDark ? const Color(0xFF60A5FA) : accentBlue,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    label,
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: subtitleColor,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    value,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 13.5,
                      fontWeight: FontWeight.w600,
                      color: titleColor,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            Icon(
              Icons.arrow_forward_ios_rounded,
              size: 14,
              color: subtitleColor,
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AppCubit, AppStates>(
      builder: (context, state) {
        final AppCubit cubit = AppCubit.get(context);
        final bool isDark = cubit.isDark;

        final Color cardColor =
        isDark ? const Color(0xFF140D0A) : const Color(0xFFFDF9F4);
        final Color borderColor =
        isDark ? const Color(0xFF36261D) : const Color(0xFFE6D8C8);
        final Color titleColor =
        isDark ? const Color(0xFFF5EFE6) : const Color(0xFF231710);
        final Color subtitleColor =
        isDark ? const Color(0xFFB8A394) : const Color(0xFF7A685B);
        final Color pillBgColor =
        isDark ? const Color(0xFF1E140F) : const Color(0xFFF3E9DD);

        return SingleChildScrollView(
          padding: const EdgeInsets.only(bottom: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Settings',
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  color: titleColor,
                ),
              ),
              const SizedBox(height: 16),

              // Dark Mode Toggle
              InkWell(
                borderRadius: BorderRadius.circular(18),
                onTap: () {
                  cubit.changeAppMode();
                },
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    color: cardColor,
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(color: borderColor),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Dark Mode',
                              style: TextStyle(
                                fontSize: 17,
                                fontWeight: FontWeight.w700,
                                color: titleColor,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'Change application theme',
                              style: TextStyle(
                                fontSize: 13.5,
                                color: subtitleColor,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 12),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 10,
                        ),
                        decoration: BoxDecoration(
                          color: isDark
                              ? const Color(0xFF2563EB).withValues(alpha: 0.18)
                              : pillBgColor,
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(
                            color: isDark
                                ? const Color(0xFF2563EB)
                                : borderColor,
                          ),
                        ),
                        child: Text(
                          isDark ? 'On' : 'Off',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                            color: isDark ? Colors.white : titleColor,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 12),

              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: cardColor,
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: borderColor),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Icon(
                          Icons.storage_rounded,
                          size: 18,
                          color: Color(0xFF2563EB),
                        ),
                        const SizedBox(width: 8),
                        Text(
                          'Inventory Database',
                          style: TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.w700,
                            color: titleColor,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'Data is saved on this device using local storage.',
                      style: TextStyle(
                        fontSize: 13.5,
                        color: subtitleColor,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 12),

              // App Info + Created by RTech + Contact & Social Links
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: cardColor,
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: borderColor),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Stockly',
                          style: TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.w700,
                            color: titleColor,
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: isDark
                                ? const Color(0xFF2563EB).withValues(alpha: 0.18)
                                : pillBgColor,
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(
                              color: isDark
                                  ? const Color(0xFF2563EB).withValues(alpha: 0.6)
                                  : borderColor,
                            ),
                          ),
                          child: Text(
                            'create by RTech',
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                              color: isDark
                                  ? const Color(0xFF93C5FD)
                                  : const Color(0xFF2563EB),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'Version 1.0.0 • Offline prototype',
                      style: TextStyle(
                        fontSize: 13.5,
                        color: subtitleColor,
                      ),
                    ),
                    const SizedBox(height: 14),
                    Divider(color: borderColor, height: 1),
                    const SizedBox(height: 14),
                    Text(
                      'Contact RTech',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                        color: titleColor,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Tap to open or long-press to copy.',
                      style: TextStyle(
                        fontSize: 12.5,
                        color: subtitleColor,
                      ),
                    ),
                    const SizedBox(height: 12),

                    _buildContactRow(
                      context: context,
                      icon: Icons.phone_rounded,
                      label: 'Phone',
                      value: _phoneNumber,
                      titleColor: titleColor,
                      subtitleColor: subtitleColor,
                      pillBgColor: pillBgColor,
                      borderColor: borderColor,
                      isDark: isDark,
                      onTap: () => _launchExternal(
                        context,
                        Uri(scheme: 'tel', path: _phoneNumber),
                      ),
                      onLongPress: () => _copyText(
                        context,
                        _phoneNumber,
                        'Phone number',
                      ),
                    ),
                    const SizedBox(height: 10),

                    _buildContactRow(
                      context: context,
                      icon: Icons.email_rounded,
                      label: 'Email',
                      value: _emailAddress,
                      titleColor: titleColor,
                      subtitleColor: subtitleColor,
                      pillBgColor: pillBgColor,
                      borderColor: borderColor,
                      isDark: isDark,
                      onTap: () => _launchExternal(
                        context,
                        Uri(scheme: 'mailto', path: _emailAddress),
                      ),
                      onLongPress: () => _copyText(
                        context,
                        _emailAddress,
                        'Email address',
                      ),
                    ),
                    const SizedBox(height: 10),

                    _buildContactRow(
                      context: context,
                      icon: Icons.facebook_rounded,
                      label: 'Facebook',
                      value: _facebookUrl,
                      titleColor: titleColor,
                      subtitleColor: subtitleColor,
                      pillBgColor: pillBgColor,
                      borderColor: borderColor,
                      isDark: isDark,
                      onTap: () => _launchExternal(
                        context,
                        Uri.parse(_facebookUrl),
                      ),
                      onLongPress: () => _copyText(
                        context,
                        _facebookUrl,
                        'Facebook link',
                      ),
                    ),
                    const SizedBox(height: 10),

                    _buildContactRow(
                      context: context,
                      icon: Icons.camera_alt_rounded,
                      label: 'Instagram',
                      value: _instagramUrl,
                      titleColor: titleColor,
                      subtitleColor: subtitleColor,
                      pillBgColor: pillBgColor,
                      borderColor: borderColor,
                      isDark: isDark,
                      onTap: () => _launchExternal(
                        context,
                        Uri.parse(_instagramUrl),
                      ),
                      onLongPress: () => _copyText(
                        context,
                        _instagramUrl,
                        'Instagram link',
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 14),

              // Reset Demo Data Button
              InkWell(
                borderRadius: BorderRadius.circular(18),
                onTap: () => _confirmResetDemoData(context, cubit),
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 18,
                    vertical: 18,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.red.withValues(alpha: 0.08),
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(
                      color: Colors.red.withValues(alpha: 0.45),
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.restart_alt_rounded,
                        size: 20,
                        color: Colors.red.shade400,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        'Reset Demo Data',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          color: Colors.red.shade400,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}