import 'package:flutter/material.dart';

class AppPageScaffold extends StatelessWidget {
  const AppPageScaffold({
    super.key,
    required this.title,
    required this.child,
    this.onBack,
    this.maxWidth = 980,
    this.actions,
    this.subtitle,
    this.headerAction,
    this.appBarTitle = 'Healthy Food Tracker',
  });

  final String title;
  final Widget child;
  final VoidCallback? onBack;
  final double maxWidth;
  final List<Widget>? actions;
  final String? subtitle;
  final Widget? headerAction;
  final String appBarTitle;

  @override
  Widget build(BuildContext context) {
    final showHeader = subtitle != null || headerAction != null;
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        centerTitle: false,
        toolbarHeight: 68,
        leadingWidth: onBack == null ? 24 : 56,
        leading: onBack == null
            ? null
            : IconButton(
                onPressed: onBack,
                icon: const Icon(Icons.arrow_back_rounded),
                tooltip: 'Back',
              ),
        title: Text(appBarTitle),
        actions: actions,
        bottom: const PreferredSize(
          preferredSize: Size.fromHeight(1),
          child: Divider(height: 1, thickness: 1, color: Color(0xFFE7DED1)),
        ),
      ),
      body: SafeArea(
        top: false,
        child: Align(
          alignment: Alignment.topCenter,
          child: ConstrainedBox(
            constraints: BoxConstraints(maxWidth: maxWidth),
            child: Padding(
              padding: const EdgeInsets.fromLTRB(24, 24, 24, 32),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (showHeader) ...[
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                title,
                                style: Theme.of(context)
                                    .textTheme
                                    .headlineMedium
                                    ?.copyWith(fontWeight: FontWeight.w700),
                              ),
                              if (subtitle case final text?) ...[
                                const SizedBox(height: 8),
                                Text(
                                  text,
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodyLarge
                                      ?.copyWith(
                                        color: const Color(0xFF5E675E),
                                      ),
                                ),
                              ],
                            ],
                          ),
                        ),
                        if (headerAction != null) ...[
                          const SizedBox(width: 16),
                          headerAction!,
                        ],
                      ],
                    ),
                    const SizedBox(height: 24),
                  ],
                  Expanded(child: child),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
